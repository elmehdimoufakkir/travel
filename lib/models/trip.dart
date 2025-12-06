enum Season { Winter, Spring, Summer, Autumn }

enum Triptype { Exploration, Recovery, Activities, Therapy }

class Trip {
  final String id;
  final List<String> categories;
  final String title;
  final String image;
  final List<String> activities;
  final List<String> program;
  final int duration;
  final Season season;
  final Triptype triptype;
  final bool isInSummer;
  final bool isInWinter;
  final bool isForFamiliers;

   const Trip({
    required this.id,
    required this.categories,
    required this.title,
    required this.image,
    required this.activities,
    required this.program,
    required this.duration,
    required this.season,
    required this.triptype,
    required this.isInSummer,
    required this.isInWinter,
    required this.isForFamiliers,
  });
  
}
