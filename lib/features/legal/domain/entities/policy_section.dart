class PolicyBlock {
  const PolicyBlock({this.heading, this.bullets = const []});

  final String? heading;      
  final List<String> bullets;  
}

class PolicySection {
  const PolicySection({
    required this.title,
    this.intro,
    this.blocks = const [],
  });

  final String title;      
  final String? intro;       
  final List<PolicyBlock> blocks;
}