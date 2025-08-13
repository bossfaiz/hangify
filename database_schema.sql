-- Hangify Database Schema for Supabase
-- Run this in your Supabase SQL editor

-- Enable necessary extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Users table (extends Supabase auth.users)
CREATE TABLE IF NOT EXISTS public.users (
    id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
    email TEXT NOT NULL,
    username TEXT UNIQUE NOT NULL,
    full_name TEXT,
    avatar_url TEXT,
    xp INTEGER DEFAULT 0,
    level INTEGER DEFAULT 1,
    weekly_streak INTEGER DEFAULT 0,
    monthly_streak INTEGER DEFAULT 0,
    badges TEXT[] DEFAULT '{}',
    group_ids UUID[] DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    last_active TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Groups table
CREATE TABLE IF NOT EXISTS public.groups (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    creator_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    member_ids UUID[] DEFAULT '{}',
    admin_ids UUID[] DEFAULT '{}',
    avatar_url TEXT,
    is_private BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Events table
CREATE TABLE IF NOT EXISTS public.events (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    type TEXT NOT NULL,
    start_time TIMESTAMP WITH TIME ZONE NOT NULL,
    end_time TIMESTAMP WITH TIME ZONE NOT NULL,
    location TEXT NOT NULL,
    creator_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    invited_user_ids UUID[] DEFAULT '{}',
    rsvp_statuses JSONB DEFAULT '{}',
    privacy TEXT DEFAULT 'public',
    group_id UUID REFERENCES public.groups(id) ON DELETE SET NULL,
    is_recurring BOOLEAN DEFAULT false,
    recurring_pattern TEXT,
    photos TEXT[] DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Event RSVPs table (for better querying)
CREATE TABLE IF NOT EXISTS public.event_rsvps (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    event_id UUID REFERENCES public.events(id) ON DELETE CASCADE,
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    status TEXT NOT NULL CHECK (status IN ('pending', 'accepted', 'declined', 'maybe')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(event_id, user_id)
);

-- Event photos table
CREATE TABLE IF NOT EXISTS public.event_photos (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    event_id UUID REFERENCES public.events(id) ON DELETE CASCADE,
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    photo_url TEXT NOT NULL,
    caption TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- User achievements table
CREATE TABLE IF NOT EXISTS public.user_achievements (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    achievement_type TEXT NOT NULL,
    achievement_data JSONB,
    earned_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Notifications table
CREATE TABLE IF NOT EXISTS public.notifications (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    message TEXT NOT NULL,
    type TEXT NOT NULL,
    is_read BOOLEAN DEFAULT false,
    related_event_id UUID REFERENCES public.events(id) ON DELETE SET NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Row Level Security (RLS) Policies

-- Enable RLS on all tables
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.groups ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.events ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.event_rsvps ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.event_photos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_achievements ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

-- Users policies
CREATE POLICY "Users can view their own profile" ON public.users
    FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update their own profile" ON public.users
    FOR UPDATE USING (auth.uid() = id);

-- Groups policies
CREATE POLICY "Group members can view group" ON public.groups
    FOR SELECT USING (
        auth.uid() = creator_id OR 
        auth.uid() = ANY(member_ids) OR 
        auth.uid() = ANY(admin_ids) OR
        is_private = false
    );

CREATE POLICY "Group creators and admins can update group" ON public.groups
    FOR UPDATE USING (
        auth.uid() = creator_id OR 
        auth.uid() = ANY(admin_ids)
    );

-- Events policies
CREATE POLICY "Users can view events they're invited to or public events" ON public.events
    FOR SELECT USING (
        auth.uid() = creator_id OR 
        auth.uid() = ANY(invited_user_ids) OR
        privacy = 'public'
    );

CREATE POLICY "Event creators can update their events" ON public.events
    FOR UPDATE USING (auth.uid() = creator_id);

-- Event RSVPs policies
CREATE POLICY "Users can view RSVPs for events they're part of" ON public.event_rsvps
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.events 
            WHERE id = event_rsvps.event_id 
            AND (auth.uid() = creator_id OR auth.uid() = ANY(invited_user_ids))
        )
    );

CREATE POLICY "Users can update their own RSVPs" ON public.event_rsvps
    FOR UPDATE USING (auth.uid() = user_id);

-- Functions for XP and level management

-- Function to calculate user level based on XP
CREATE OR REPLACE FUNCTION calculate_user_level(xp INTEGER)
RETURNS INTEGER AS $$
BEGIN
    RETURN (xp / 100) + 1;
END;
$$ LANGUAGE plpgsql;

-- Function to award XP to user
CREATE OR REPLACE FUNCTION award_xp(user_uuid UUID, xp_amount INTEGER)
RETURNS VOID AS $$
BEGIN
    UPDATE public.users 
    SET xp = xp + xp_amount,
        level = calculate_user_level(xp + xp_amount),
        updated_at = NOW()
    WHERE id = user_uuid;
END;
$$ LANGUAGE plpgsql;

-- Function to update user streaks
CREATE OR REPLACE FUNCTION update_user_streaks(user_uuid UUID)
RETURNS VOID AS $$
BEGIN
    -- This would be called by a cron job or trigger
    -- Implementation depends on your specific streak logic
    NULL;
END;
$$ LANGUAGE plpgsql;

-- Triggers for automatic updates

-- Trigger to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_users_updated_at 
    BEFORE UPDATE ON public.users 
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_groups_updated_at 
    BEFORE UPDATE ON public.groups 
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_events_updated_at 
    BEFORE UPDATE ON public.events 
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Indexes for better performance
CREATE INDEX IF NOT EXISTS idx_users_username ON public.users(username);
CREATE INDEX IF NOT EXISTS idx_users_email ON public.users(email);
CREATE INDEX IF NOT EXISTS idx_events_creator_id ON public.events(creator_id);
CREATE INDEX IF NOT EXISTS idx_events_start_time ON public.events(start_time);
CREATE INDEX IF NOT EXISTS idx_events_group_id ON public.events(group_id);
CREATE INDEX IF NOT EXISTS idx_event_rsvps_event_id ON public.event_rsvps(event_id);
CREATE INDEX IF NOT EXISTS idx_event_rsvps_user_id ON public.event_rsvps(user_id);
CREATE INDEX IF NOT EXISTS idx_notifications_user_id ON public.notifications(user_id);

-- Insert some sample data for testing
INSERT INTO public.users (id, email, username, full_name, xp, level, weekly_streak, monthly_streak, badges)
VALUES 
    (uuid_generate_v4(), 'john@example.com', 'hangout_master', 'John Doe', 450, 5, 3, 2, ARRAY['Weekend Warrior', 'Brunch Master']),
    (uuid_generate_v4(), 'jane@example.com', 'party_animal', 'Jane Smith', 320, 4, 2, 1, ARRAY['Weekend Warrior']),
    (uuid_generate_v4(), 'bob@example.com', 'adventure_seeker', 'Bob Johnson', 280, 3, 1, 1, ARRAY['Adventure Seeker']);

-- Note: You'll need to update the user IDs in the sample data to match your actual auth.users

-- Friends (follow-style friendships with requests)
CREATE TABLE IF NOT EXISTS public.friendships (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    requester_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    addressee_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    status TEXT NOT NULL CHECK (status IN ('pending','accepted','blocked')) DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(requester_id, addressee_id)
);

ALTER TABLE public.friendships ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their friendships" ON public.friendships
    FOR SELECT USING (auth.uid() = requester_id OR auth.uid() = addressee_id);

CREATE POLICY "Users can create friendship requests" ON public.friendships
    FOR INSERT WITH CHECK (auth.uid() = requester_id);

CREATE POLICY "Users can update their friendship as addressee" ON public.friendships
    FOR UPDATE USING (auth.uid() = addressee_id);

-- User availability for Smart Planner
CREATE TABLE IF NOT EXISTS public.user_availability (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    day_of_week SMALLINT NOT NULL CHECK (day_of_week BETWEEN 1 AND 7),
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

ALTER TABLE public.user_availability ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage their availability" ON public.user_availability
    USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- Polls for scheduling or decisions
CREATE TABLE IF NOT EXISTS public.polls (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    title TEXT NOT NULL,
    creator_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    event_id UUID REFERENCES public.events(id) ON DELETE SET NULL,
    is_closed BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.poll_options (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    poll_id UUID REFERENCES public.polls(id) ON DELETE CASCADE,
    label TEXT NOT NULL,
    sort_order INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS public.poll_votes (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    poll_id UUID REFERENCES public.polls(id) ON DELETE CASCADE,
    option_id UUID REFERENCES public.poll_options(id) ON DELETE CASCADE,
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(poll_id, user_id)
);

ALTER TABLE public.polls ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.poll_options ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.poll_votes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "View polls related to accessible events or own" ON public.polls
    FOR SELECT USING (
        creator_id = auth.uid() OR
        EXISTS (
          SELECT 1 FROM public.events e
          WHERE e.id = polls.event_id AND (
            e.creator_id = auth.uid() OR auth.uid() = ANY(e.invited_user_ids) OR e.privacy = 'public'
          )
        )
    );

CREATE POLICY "Create polls" ON public.polls
    FOR INSERT WITH CHECK (creator_id = auth.uid());

CREATE POLICY "Vote in polls" ON public.poll_votes
    FOR INSERT WITH CHECK (
        EXISTS (
          SELECT 1 FROM public.polls p
          WHERE p.id = poll_votes.poll_id AND p.is_closed = false
        ) AND user_id = auth.uid()
    );

CREATE INDEX IF NOT EXISTS idx_friendships_requester ON public.friendships(requester_id);
CREATE INDEX IF NOT EXISTS idx_friendships_addressee ON public.friendships(addressee_id);
CREATE INDEX IF NOT EXISTS idx_user_availability_user ON public.user_availability(user_id);
CREATE INDEX IF NOT EXISTS idx_polls_creator ON public.polls(creator_id);
CREATE INDEX IF NOT EXISTS idx_poll_votes_poll ON public.poll_votes(poll_id);

-- Bills and split
CREATE TABLE IF NOT EXISTS public.bills (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    creator_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL,
    currency TEXT DEFAULT 'MYR',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.bill_shares (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    bill_id UUID REFERENCES public.bills(id) ON DELETE CASCADE,
    user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    amount NUMERIC(10,2) NOT NULL,
    is_paid BOOLEAN DEFAULT false
);

ALTER TABLE public.bills ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.bill_shares ENABLE ROW LEVEL SECURITY;

CREATE POLICY "View bills you participate in" ON public.bills
    FOR SELECT USING (
      creator_id = auth.uid() OR EXISTS (
        SELECT 1 FROM public.bill_shares s WHERE s.bill_id = bills.id AND s.user_id = auth.uid()
      )
    );

CREATE POLICY "Create bills" ON public.bills
    FOR INSERT WITH CHECK (creator_id = auth.uid());

CREATE POLICY "Manage your share" ON public.bill_shares
    FOR UPDATE USING (user_id = auth.uid());

CREATE INDEX IF NOT EXISTS idx_bills_creator ON public.bills(creator_id);
CREATE INDEX IF NOT EXISTS idx_bill_shares_bill ON public.bill_shares(bill_id);

