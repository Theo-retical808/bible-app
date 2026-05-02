import '../models/article.dart';

final List<String> articleCategories = [
  'Anxiety',
  'Stress',
  'Depression',
  'Motivation',
  'Burnout',
  'Self-Esteem',
  'Relationships',
  'Mindfulness',
];

final Map<String, String> categoryIcons = {
  'Anxiety': '😟',
  'Stress': '😤',
  'Depression': '🌧️',
  'Motivation': '🔥',
  'Burnout': '🪫',
  'Self-Esteem': '💪',
  'Relationships': '❤️',
  'Mindfulness': '🧘',
};

List<Article> getSampleArticles() {
  return [
    // Anxiety
    Article(
      id: 'anx-1',
      title: 'Understanding Anxiety: What Your Body Is Telling You',
      category: 'Anxiety',
      summary: 'Learn to recognize anxiety signals and respond with compassion.',
      readTimeMinutes: 6,
      content: '''Anxiety is not your enemy — it's your body's alarm system. When you feel your heart racing, palms sweating, or thoughts spiraling, your nervous system is trying to protect you.

The problem isn't that you feel anxious. The problem is when anxiety shows up at the wrong times, or stays too long.

**What Happens in Your Body**

When your brain perceives a threat (real or imagined), it activates the "fight or flight" response. Adrenaline floods your system. Your muscles tense. Your breathing quickens.

This was useful when our ancestors faced predators. Today, the same response can be triggered by an email, a social situation, or even a thought.

**Recognizing the Signs**

Physical signs of anxiety include:
• Rapid heartbeat
• Shallow breathing
• Muscle tension
• Stomach discomfort
• Difficulty sleeping

Emotional signs include:
• Constant worry
• Feeling on edge
• Irritability
• Difficulty concentrating

**What You Can Do**

1. **Name it.** Simply saying "I'm feeling anxious" can reduce its power.
2. **Breathe slowly.** Try 4-7-8 breathing: inhale for 4 seconds, hold for 7, exhale for 8.
3. **Ground yourself.** Use the 5-4-3-2-1 technique: notice 5 things you see, 4 you hear, 3 you touch, 2 you smell, 1 you taste.
4. **Move your body.** Even a short walk can help discharge anxious energy.
5. **Talk to someone.** Sharing your feelings with a trusted person can lighten the load.

Remember: anxiety is a signal, not a sentence. With practice, you can learn to listen to it without being controlled by it.''',
    ),
    Article(
      id: 'anx-2',
      title: 'Breathing Techniques for Anxious Moments',
      category: 'Anxiety',
      summary: 'Simple breathing exercises you can do anywhere, anytime.',
      readTimeMinutes: 4,
      content: '''Your breath is the most powerful tool you carry with you at all times. When anxiety strikes, your breathing becomes shallow and rapid. By consciously slowing it down, you send a signal to your brain that you are safe.

**Box Breathing (4-4-4-4)**

Used by Navy SEALs to stay calm under pressure:
1. Inhale for 4 seconds
2. Hold for 4 seconds
3. Exhale for 4 seconds
4. Hold for 4 seconds
5. Repeat 4 times

**4-7-8 Breathing**

Developed by Dr. Andrew Weil:
1. Inhale through your nose for 4 seconds
2. Hold your breath for 7 seconds
3. Exhale slowly through your mouth for 8 seconds
4. Repeat 3-4 times

**Belly Breathing**

1. Place one hand on your chest, one on your belly
2. Breathe in slowly through your nose — your belly should rise
3. Exhale slowly through your mouth — your belly should fall
4. Your chest should stay relatively still
5. Continue for 5-10 minutes

**When to Use These**

• Before a stressful meeting or event
• When you feel panic rising
• Before sleep
• During a break at work
• Anytime you feel overwhelmed

The beauty of breathing exercises is their simplicity. No one needs to know you're doing them. You can practice on a bus, at your desk, or lying in bed.

Start with just 2 minutes a day. Build the habit when you're calm, so it's automatic when you need it most.''',
    ),
    // Stress
    Article(
      id: 'str-1',
      title: 'The Stress Cycle: How to Complete It',
      category: 'Stress',
      summary: 'Understanding why stress lingers and how to release it from your body.',
      readTimeMinutes: 7,
      content: '''Stress isn't just in your head — it lives in your body. Even after the stressful situation is over, your body may still be running the stress response. This is called an incomplete stress cycle.

**The Stress Cycle**

Think of stress like a tunnel. You enter it when a stressor appears. But many of us get stuck in the middle — the stressor may be gone, but our body hasn't gotten the "all clear" signal.

**How to Complete the Cycle**

1. **Physical activity.** This is the most efficient way. Even 20 minutes of movement tells your body the threat has passed.

2. **Deep breathing.** Slow, deep breaths activate your parasympathetic nervous system.

3. **Positive social interaction.** A genuine conversation, a hug, or even a friendly exchange with a stranger.

4. **Laughter.** Real, deep laughter — not forced. Watch something funny.

5. **Affection.** A 20-second hug, holding hands, or cuddling with a pet.

6. **Crying.** Tears are not weakness. They are your body's way of processing and releasing stress.

7. **Creative expression.** Art, music, writing, dancing — anything that lets emotions flow through you.

**Why This Matters**

Chronic incomplete stress cycles lead to burnout, illness, and emotional exhaustion. Your body keeps score. By regularly completing the cycle, you prevent stress from accumulating.

Make it a daily practice. Not because something bad happened, but because stress is a normal part of life that needs regular processing.''',
    ),
    // Depression
    Article(
      id: 'dep-1',
      title: 'Small Steps When Everything Feels Heavy',
      category: 'Depression',
      summary: 'Gentle guidance for days when getting out of bed feels impossible.',
      readTimeMinutes: 5,
      content: '''Some days, the weight of everything feels unbearable. The thought of a full day ahead can feel overwhelming. If that's where you are right now, this is for you.

**You don't have to do everything. You just have to do one thing.**

**The Smallest Step**

When depression makes everything feel impossible, shrink the task until it feels doable:
• Can't clean the house? Clean one dish.
• Can't exercise? Stand up and stretch.
• Can't socialize? Send one text.
• Can't eat a full meal? Have a glass of water.

**Be Gentle With Yourself**

Depression lies to you. It tells you that you're lazy, worthless, or broken. These are symptoms, not truths.

You are not lazy for struggling. You are fighting a battle that others can't see.

**Things That Might Help**

• Open a curtain and let light in
• Take a warm shower
• Put on clean clothes
• Step outside for 2 minutes
• Listen to a song you love
• Text someone "thinking of you"

**What NOT to Do**

• Don't compare your progress to others
• Don't set unrealistic goals for the day
• Don't punish yourself for resting
• Don't isolate completely — even small connections matter

**Remember**

Bad days are not permanent. They feel endless, but they pass. Every small step you take is an act of courage.

If you've been feeling this way for more than two weeks, please consider reaching out to a mental health professional. You deserve support.''',
    ),
    // Motivation
    Article(
      id: 'mot-1',
      title: 'Finding Motivation When You Have None',
      category: 'Motivation',
      summary: 'Why waiting for motivation is a trap, and what to do instead.',
      readTimeMinutes: 5,
      content: '''Here's a secret most people don't know: motivation doesn't come before action. It comes after.

We wait to "feel like it" before starting. But that feeling rarely arrives on its own. Action creates motivation, not the other way around.

**The Motivation Myth**

We imagine motivated people wake up energized and ready. The truth? They've built systems that make starting easier.

**How to Start Without Motivation**

1. **The 2-Minute Rule.** Commit to just 2 minutes of the task. Often, starting is the hardest part.

2. **Remove friction.** Make the desired action as easy as possible. Want to exercise? Sleep in your workout clothes.

3. **Stack habits.** Attach a new habit to an existing one. "After I brush my teeth, I'll meditate for 2 minutes."

4. **Celebrate small wins.** Your brain needs positive reinforcement. Acknowledge every step forward.

5. **Lower the bar.** Instead of "write a chapter," try "write one sentence." Instead of "run 5km," try "put on running shoes."

**When Lack of Motivation Is Something More**

Sometimes, persistent lack of motivation signals something deeper:
• Depression
• Burnout
• Unmet needs
• Misaligned goals

If you've been struggling for weeks, be curious about what's underneath. You might need rest, not productivity.

**A Gentle Reminder**

You don't need to be productive every day to have value. Your worth isn't measured by your output. Sometimes the most motivated thing you can do is rest.''',
    ),
    // Burnout
    Article(
      id: 'bur-1',
      title: 'Recognizing Burnout Before It Breaks You',
      category: 'Burnout',
      summary: 'The warning signs of burnout and how to start recovering.',
      readTimeMinutes: 6,
      content: '''Burnout doesn't happen overnight. It creeps in slowly, disguised as dedication, until one day you realize you have nothing left to give.

**The Three Dimensions of Burnout**

1. **Exhaustion** — Physical and emotional depletion
2. **Cynicism** — Detachment from work and people
3. **Inefficacy** — Feeling like nothing you do matters

**Warning Signs**

• You dread every workday
• You feel tired even after sleeping
• Small tasks feel overwhelming
• You've lost interest in things you used to enjoy
• You're more irritable than usual
• You get sick more often
• You feel empty or numb

**What Burnout Is NOT**

Burnout is not laziness. It's not a character flaw. It's the result of prolonged stress without adequate recovery.

**Steps Toward Recovery**

1. **Acknowledge it.** Stop pushing through. Name what's happening.
2. **Set boundaries.** Learn to say no. Protect your time and energy.
3. **Rest without guilt.** Rest is not a reward — it's a necessity.
4. **Reconnect with joy.** What did you love before burnout? Start there.
5. **Seek support.** Talk to someone — a friend, therapist, or counselor.
6. **Evaluate your situation.** Sometimes recovery requires changing your environment, not just your mindset.

**Prevention**

• Regular breaks during work
• Clear boundaries between work and personal time
• Activities that recharge you
• Meaningful connections
• Regular check-ins with yourself

You cannot pour from an empty cup. Taking care of yourself is not selfish — it's essential.''',
    ),
    // Self-Esteem
    Article(
      id: 'se-1',
      title: 'You Are Enough: Rebuilding Self-Worth',
      category: 'Self-Esteem',
      summary: 'How to quiet the inner critic and build genuine self-compassion.',
      readTimeMinutes: 6,
      content: '''That voice in your head that says you're not good enough? It's loud, but it's not telling the truth.

Low self-esteem often develops from early experiences — criticism, comparison, rejection, or trauma. Over time, these experiences become beliefs we carry as facts.

**The Inner Critic**

Your inner critic sounds like:
• "I'm not smart enough"
• "Everyone is doing better than me"
• "I don't deserve good things"
• "If people really knew me, they wouldn't like me"

**Challenging the Critic**

1. **Notice it.** Awareness is the first step. When the critic speaks, pause and recognize it.
2. **Name it.** "That's my inner critic talking, not the truth."
3. **Question it.** "Would I say this to a friend? What evidence contradicts this thought?"
4. **Replace it.** Not with toxic positivity, but with balanced truth. "I'm struggling, AND I'm doing my best."

**Building Self-Worth**

• Keep a daily "wins" list — even tiny ones count
• Set boundaries with people who diminish you
• Practice self-compassion like you would with a friend
• Celebrate progress, not perfection
• Surround yourself with people who see your value

**Self-Esteem vs. Self-Compassion**

Self-esteem says: "I'm great!"
Self-compassion says: "I'm human, and that's okay."

Self-compassion is more sustainable. It doesn't depend on achievement or comparison. It simply acknowledges that you deserve kindness — especially from yourself.

**A Daily Practice**

Each morning, look in the mirror and say one kind thing to yourself. It will feel awkward at first. Do it anyway. You're rewiring years of negative self-talk. Be patient with the process.''',
    ),
    // Relationships
    Article(
      id: 'rel-1',
      title: 'Healthy Boundaries in Relationships',
      category: 'Relationships',
      summary: 'Why boundaries are acts of love, not walls of rejection.',
      readTimeMinutes: 5,
      content: '''Boundaries are not about keeping people out. They're about defining where you end and another person begins.

**What Are Boundaries?**

Boundaries are the limits you set to protect your emotional, physical, and mental well-being. They communicate what you're comfortable with and what you're not.

**Types of Boundaries**

• **Physical** — Personal space, touch, privacy
• **Emotional** — Protecting your feelings, not taking on others' emotions
• **Time** — How you spend your time and energy
• **Digital** — Social media, messaging, availability
• **Material** — Your belongings, money, resources

**Signs You Need Better Boundaries**

• You feel resentful toward people you help
• You say yes when you want to say no
• You feel responsible for others' emotions
• You feel drained after social interactions
• People regularly take advantage of your kindness

**How to Set Boundaries**

1. **Identify your limits.** What makes you uncomfortable? What drains you?
2. **Communicate clearly.** "I need..." or "I'm not comfortable with..."
3. **Be consistent.** Boundaries only work if you maintain them.
4. **Expect pushback.** People used to no boundaries may resist. Stay firm.
5. **Start small.** You don't have to overhaul everything at once.

**Remember**

Setting boundaries is not selfish. It's self-respect. The people who truly care about you will respect your boundaries. Those who don't were benefiting from you having none.

Healthy relationships require two whole people — not two halves trying to complete each other.''',
    ),
    // Mindfulness
    Article(
      id: 'min-1',
      title: 'Mindfulness for Beginners: Being Present',
      category: 'Mindfulness',
      summary: 'A gentle introduction to mindfulness and how to practice it daily.',
      readTimeMinutes: 5,
      content: '''Mindfulness is not about emptying your mind. It's about noticing what's already there — without judgment.

**What Is Mindfulness?**

Mindfulness is the practice of paying attention to the present moment, on purpose, without judgment. It's noticing your thoughts, feelings, and sensations as they are, not as you wish they were.

**Why Practice Mindfulness?**

Research shows mindfulness can:
• Reduce stress and anxiety
• Improve focus and concentration
• Enhance emotional regulation
• Improve sleep quality
• Boost immune function
• Increase self-awareness

**Simple Practices to Start**

**1. Mindful Breathing (2 minutes)**
Sit comfortably. Close your eyes. Focus on your breath. When your mind wanders (it will), gently bring it back. No judgment.

**2. Body Scan (5 minutes)**
Lie down. Starting from your toes, slowly move your attention up through your body. Notice any tension, warmth, or sensation. Don't try to change anything — just notice.

**3. Mindful Eating**
Choose one meal or snack. Eat slowly. Notice the colors, textures, smells, and flavors. Put your phone away. Just eat.

**4. Walking Meditation**
Walk slowly. Feel your feet touching the ground. Notice the air on your skin. Look at your surroundings as if seeing them for the first time.

**5. The STOP Technique**
• **S**top what you're doing
• **T**ake a breath
• **O**bserve your thoughts and feelings
• **P**roceed with awareness

**Common Misconceptions**

• "I can't meditate because I can't stop thinking" — That's normal. The practice IS noticing thoughts and returning to the present.
• "I don't have time" — Start with 2 minutes. Everyone has 2 minutes.
• "It's not working" — If you noticed your mind wandering, it IS working.

Mindfulness is a skill, not a talent. The more you practice, the easier it becomes.''',
    ),
  ];
}
