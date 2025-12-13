import 'package:travel/models/category.dart';
import 'package:travel/models/poststatique.dart';

import 'package:travel/models/trip.dart';

// ignore: constant_identifier_names
const Categories_data = [
  Category(idd: 'c1', title: 'mountains', imagess: 'images/mountains.png'),
  Category(idd: 'c2', title: 'Lakes', imagess: 'images/Lakes.jpg'),
  Category(idd: 'c3', title: 'beaches', imagess: 'images/beaches.png'),
  Category(idd: 'c4', title: 'deserts', imagess: 'images/deserts.png'),
  Category(
    idd: 'c5',
    title: ' historic cities',
    imagess: 'images/historic_cities.png',
  ),
  Category(idd: 'c6', title: 'others', imagess: 'images/snow.png'),
];

const List<Poststatique> Poststatique_data = [
  Poststatique(
    authorName: 'Michael Johnson',
    authorAvatar: 'images/boy.jpg',
    postImage: 'images/kk.webp',
    location: 'la ville bleue chefchaouen',
    description:
        'I visited Chefchaouen and was amazed by its calm vibe and blue streets. Walking through the old medina felt peaceful, with friendly locals, beautiful views, and fresh mountain air everywhere.',
  ),
  Poststatique(
    authorName: 'Shivam Gupta',
    authorAvatar: 'images/images.jfif',
    postImage: 'images/Medina.jpg',
    location: ' Jamaa el Fna, Marrakech',
    description:
        'Jemaa el-Fna felt alive and unforgettable. The sounds, colors, and energy were everywhere—street performers, food smells, and people from all over the world. It was a bit chaotic, but exciting, and it really showed',
  ),
  Poststatique(
    authorName: 'Emily Johnson',
    authorAvatar: 'images/imag.jfif',
    postImage: 'images/casa.webp',
    location: ' Casablanca, Maorroco',
    description:
        'Visiting Casablanca felt modern and energetic. I loved the mix of busy streets, ocean views, and big buildings. The Hassan II Mosque was impressive and peaceful, and walking along the Corniche gave me a fresh, relaxing feeling. Casablanca feels like the economic heart of Morocco.',
  ),
];

const Trips_data = [
  Trip(
    id: 'm1',
    categories: ['c1'],
    title: 'Atlas Mountains',
    triptype: Triptype.Exploration,
    season: Season.Winter,
    image: 'images/image0.png',
    duration: 20,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm2',
    categories: ['c1'],
    title: 'Southern Mountains',
    triptype: Triptype.Exploration,
    season: Season.Winter,
    image: 'images/image9.webp',
    duration: 10,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm3',
    categories: ['c1'],
    title: 'High mountains',
    triptype: Triptype.Recovery,
    season: Season.Winter,
    image: 'images/image84.jpg',
    duration: 45,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm4',
    categories: ['c2', 'c1'],
    title: 'The Great Lake',
    triptype: Triptype.Activities,
    season: Season.Spring,
    image: 'images/image8.jpg',
    duration: 60,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm5',
    categories: ['c2', 'c1'],
    title: 'The Little Lakes',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image: 'images/image2.jfif',
    duration: 15,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm6',
    categories: ['c2'],
    title: 'Emerald Lake',
    triptype: Triptype.Exploration,
    season: Season.Summer,
    image: 'images/images1.jfif',
    duration: 240,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm7',
    categories: ['c3'],
    title: 'First Beach',
    triptype: Triptype.Exploration,
    season: Season.Winter,
    image: 'images/image3.jpeg',
    duration: 20,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm8',
    categories: ['c3'],
    title: 'The Big Beach',
    triptype: Triptype.Recovery,
    season: Season.Spring,
    image: 'images/image4.jpg',
    duration: 35,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm9',
    categories: ['c3'],
    title: 'Rocky Beach',
    triptype: Triptype.Exploration,
    season: Season.Summer,
    image: 'images/image5.jpg',
    duration: 45,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm10',
    categories: ['c4'],
    title: 'The Sahara',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image: 'images/image6.jpg',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm11',
    categories: ['c4', 'c1'],
    title: 'Western Sahara',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image: 'images/image7.jpg',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm12',
    categories: ['c4'],
    title: 'Sandy desert',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image: 'images/image10.jpg',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm13',
    categories: ['c5'],
    title: 'The First City',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image: 'images/image13.jfif',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm14',
    categories: ['c5'],
    title: 'The Second City',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image: 'images/image11.jfif',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm15',
    categories: ['c5'],
    title: 'The Old City',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image: 'images/image12.jpg',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm16',
    categories: ['c6'],
    title: 'Snow sport',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image: 'images/image14.jpg',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
  Trip(
    id: 'm17',
    categories: ['c6', 'c2'],
    title: 'Skydiving',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image: 'images/image15.jpg',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      'Arrival at the destination and hotel check-in. '
          'Free time to relax and explore the surroundings.',

      'Explore natural landscapes such as lakes, mountains, or parks. '
          'Enjoy sightseeing and photography.',

      'Visit historical and cultural landmarks. '
          'Discover local traditions and lifestyle.',

      'Participate in outdoor activities or guided tours. '
          'Afternoon free for relaxation or shopping.',

      'Experience local life through markets and traditional food. '
          'Enjoy a cultural evening.',

      'Free time before hotel check-out. '
          'Transfer to the departure point and end of the trip.',
    ],
  ),
];
