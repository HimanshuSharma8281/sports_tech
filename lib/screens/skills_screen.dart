import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/skill.dart';
import 'skill_detail_screen.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  Map<String, List<Skill>> skillsByLevel = {
    'Basic': [],
    'Intermediate': [],
    'Advanced': [],
  };

  // Sample JSON data - replace this with your actual JSON source
  final String jsonData = '''
  [
    {
      "name": "Dribbling", 
      "level": "Basic", 
      "image": "https://images.unsplash.com/photo-1551958219-acbc608c6377?w=400",
      "description": "Master the art of ball control and movement. Learn fundamental dribbling techniques to navigate through defenders with confidence.",
      "duration": "25 mins",
      "difficulty": 3,
      "benefits": ["Improves ball control", "Enhances footwork", "Builds confidence", "Better game awareness"],
      "requirements": ["Soccer ball", "Athletic shoes", "Open space", "Water bottle"]
    },
    {
      "name": "Passing", 
      "level": "Basic", 
      "image": "https://images.unsplash.com/photo-1543326727-cf6c39e8f84c?w=400",
      "description": "Develop accurate passing skills with proper technique. Focus on both short and long-range passes to become a reliable playmaker.",
      "duration": "30 mins",
      "difficulty": 2,
      "benefits": ["Accuracy improvement", "Better vision", "Team coordination", "Strategic thinking"],
      "requirements": ["Soccer ball", "Training partner", "Markers or cones", "Open field"]
    },
    {
      "name": "Ball Control", 
      "level": "Basic", 
      "image": "https://images.unsplash.com/photo-1579952363873-27f3bade9f55?w=400",
      "description": "Perfect your first touch and ball manipulation skills. Essential foundation for all soccer techniques.",
      "duration": "20 mins",
      "difficulty": 2,
      "benefits": ["Better first touch", "Improved confidence", "Quick reactions", "Ball mastery"],
      "requirements": ["Soccer ball", "Flat surface", "Comfortable shoes", "Practice space"]
    },
    {
      "name": "Vault", 
      "level": "Intermediate", 
      "image": "https://images.unsplash.com/photo-1517438322307-e67111335449?w=400",
      "description": "Build explosive power and dynamic movement skills. Learn proper vaulting techniques for parkour and athletic training.",
      "duration": "35 mins",
      "difficulty": 6,
      "benefits": ["Explosive power", "Core strength", "Coordination", "Spatial awareness"],
      "requirements": ["Vault box or platform", "Gym mat", "Proper footwear", "Spotter recommended"]
    },
    {
      "name": "Sprint Training", 
      "level": "Intermediate", 
      "image": "https://images.unsplash.com/photo-1571902943202-507ec2618e8f?w=400",
      "description": "Enhance speed and acceleration with structured sprint workouts. Perfect for improving your game pace and endurance.",
      "duration": "40 mins",
      "difficulty": 5,
      "benefits": ["Increased speed", "Better acceleration", "Improved stamina", "Leg power"],
      "requirements": ["Running track", "Timer", "Athletic shoes", "Hydration"]
    },
    {
      "name": "Coordination", 
      "level": "Intermediate", 
      "image": "https://images.unsplash.com/photo-1552674605-db6ffd4facb5?w=400",
      "description": "Develop body control and multi-limb coordination. Essential for complex athletic movements and sports performance.",
      "duration": "30 mins",
      "difficulty": 5,
      "benefits": ["Better balance", "Smooth movements", "Injury prevention", "Athletic grace"],
      "requirements": ["Agility ladder", "Cones", "Open space", "Training mat"]
    },
    {
      "name": "Agility", 
      "level": "Advanced", 
      "image": "https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=400",
      "description": "Master quick direction changes and rapid movements. Advanced drills for elite-level agility and reaction time.",
      "duration": "45 mins",
      "difficulty": 8,
      "benefits": ["Lightning reflexes", "Quick footwork", "Direction change mastery", "Game-changing speed"],
      "requirements": ["Agility equipment", "Proper training shoes", "Large space", "High fitness level"]
    },
    {
      "name": "Power Training", 
      "level": "Advanced", 
      "image": "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=400",
      "description": "Build explosive strength with compound movements. High-intensity training for maximum power output.",
      "duration": "50 mins",
      "difficulty": 9,
      "benefits": ["Maximum strength", "Explosive power", "Muscle growth", "Athletic performance"],
      "requirements": ["Weight equipment", "Gym access", "Proper form knowledge", "Spotter for safety"]
    },
    {
      "name": "Plyometrics", 
      "level": "Advanced", 
      "image": "https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?w=400",
      "description": "Elite jump training for explosive athletic power. Advanced techniques for vertical leap and dynamic movements.",
      "duration": "40 mins",
      "difficulty": 8,
      "benefits": ["Higher vertical jump", "Explosive legs", "Fast-twitch development", "Athletic superiority"],
      "requirements": ["Plyo box", "Padded surface", "Advanced fitness", "Proper warm-up"]
    }
  ]
  ''';

  @override
  void initState() {
    super.initState();
    _loadSkills();
  }

  void _loadSkills() {
    try {
      final List<dynamic> jsonList = json.decode(jsonData);
      final List<Skill> skills = jsonList.map((json) => Skill.fromJson(json)).toList();
      
      // Group skills by level
      for (var skill in skills) {
        if (skillsByLevel.containsKey(skill.level)) {
          skillsByLevel[skill.level]!.add(skill);
        }
      }
      
      setState(() {});
    } catch (e) {
      debugPrint('Error loading skills: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Skills Training',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1E3A8A),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLevelSection('Basic', skillsByLevel['Basic']!, Colors.green),
              const SizedBox(height: 32),
              _buildLevelSection('Intermediate', skillsByLevel['Intermediate']!, Colors.orange),
              const SizedBox(height: 32),
              _buildLevelSection('Advanced', skillsByLevel['Advanced']!, Colors.red),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLevelSection(String level, List<Skill> skills, Color levelColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  color: levelColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                level,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: levelColor,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: levelColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${skills.length} skills',
                  style: TextStyle(
                    fontSize: 12,
                    color: levelColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: skills.length,
            itemBuilder: (context, index) {
              return _buildSkillCard(skills[index], levelColor);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSkillCard(Skill skill, Color levelColor) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SkillDetailScreen(skill: skill),
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 160,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SkillDetailScreen(skill: skill),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Hero(
                      tag: 'skill_${skill.name}',
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: skill.image,
                          height: 120,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: Colors.grey[300],
                            child: const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.sports,
                              size: 40,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.arrow_forward,
                          size: 16,
                          color: levelColor,
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          skill.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: levelColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                skill.level,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: levelColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Icon(
                              Icons.timer_outlined,
                              size: 12,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 2),
                            Text(
                              skill.duration.isNotEmpty 
                                  ? skill.duration.split(' ')[0] 
                                  : '30',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
