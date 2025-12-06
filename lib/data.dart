import 'package:flutter/material.dart';
import 'package:travel/models/category.dart';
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
  Category(idd: 'c6', title: 'snow', imagess: 'images/snow.png'),
];
const Trips_data = [
   Trip(
    id: 'm1',
    categories: [
      'c1',
    ],
    title: 'Atlas Mountains',
    triptype: Triptype .Exploration,
    season: Season.Winter,
    image:
        'images/image0.png',
    duration: 20,
    activities: [
     'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
    ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: false,
    isForFamiliers: true,
    isInWinter: true,
  ),
  Trip(
    id: 'm2',
    categories: [
      'c1',
    ],
    title: 'Southern Mountains',
    triptype: Triptype.Exploration,
    season: Season.Winter,
    image:
        'images/image9.webp',
    duration: 10,
    activities: [
     'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: false,
    isForFamiliers: false,
    isInWinter: false,
  ),
  Trip(
    id: 'm3',
    categories: [
      'c1',
    ],
    title: 'High mountains',
    triptype: Triptype.Recovery,
    season: Season.Winter,
    image:
        'images/image84.jpg',
    duration: 45,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
      ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: false,
    isForFamiliers: false,
    isInWinter: true,
  ),
  Trip(
    id: 'm4',
    categories: [
      'c2',
      'c1',
    ],
    title:'The Great Lake' ,
    triptype: Triptype.Activities,
    season: Season.Spring,
    image:
        'images/image8.jpg',
    duration: 60,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
     ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: false,
    isForFamiliers: false,
    isInWinter: false,
  ),
  Trip(
    id: 'm5',
    categories: [
      'c2',
      'c1',
    ],
    title: 'The Little Lakes',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image:
        'images/image2.jfif',
    duration: 15,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
   ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: false,
    isInWinter: true,
  ),
  Trip(
    id: 'm6',
    categories: [
      'c2',
    ],
    title: 'Emerald Lake',
    triptype: Triptype.Exploration,
    season: Season.Summer,
    image:
        'images/images1.jfif',
    duration: 240,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
    ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: false,
    isInWinter: false,
  ),
  Trip(
    id: 'm7',
    categories: [
      'c3',
    ],
    title: 'First Beach',
    triptype: Triptype.Exploration,
    season: Season.Winter,
    image:
        'images/image3.jpeg',
    duration: 20,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
     ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: false,
    isInWinter: false,
  ),
  Trip(
    id: 'm8',
    categories: [
      'c3',
    ],
    title: 'The Big Beach',
    triptype: Triptype.Recovery,
    season: Season.Spring,
    image:
        'images/image4.jpg',
    duration: 35,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
     ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: false,
    isInWinter: true,
  ),
  Trip(
    id: 'm9',
    categories: [
      'c3',
    ],
    title: 'Rocky Beach',
    triptype: Triptype.Exploration,
    season: Season.Summer,
    image:
        'images/image5.jpg',
    duration: 45,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
     ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: false,
    isInWinter: false,
  ),
  Trip(
    id: 'm10',
    categories: [
      'c4',
    ],
    title: 'The Sahara',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image:
        'images/image6.jpg',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
     ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: true,
    isInWinter: true,
  ),
  Trip(
    id: 'm11',
    categories: [
      'c4',
      'c1',
    ],
    title: 'Western Sahara',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image:
        'images/image7.jpg',
    duration: 30,
    activities: [
     'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
   ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: true,
    isInWinter: true,
  ),
  Trip(
    id: 'm12',
    categories: [
      'c4',
    ],
    title: 'Sandy desert',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image:
        'images/image10.jpg',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
    ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: true,
    isInWinter: true,
  ),
  Trip(
    id: 'm13',
    categories: [
      'c5',
    ],
    title: 'The First City',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image:
        'images/image13.jfif',
    duration: 30,
    activities: [
     'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
    ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: true,
    isInWinter: true,
  ),
  Trip(
    id: 'm14',
    categories: [
      'c5',
    ],
    title: 'The Second City',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image:
        'images/image11.jfif',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
     ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: true,
    isInWinter: true,
  ),
  Trip(
    id: 'm15',
    categories: [
      'c5',
    ],
    title: 'The Old City',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image:
        'images/image12.jpg',
    duration: 30,
    activities: [
     'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
    ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.'
    ],
    isInSummer: true,
    isForFamiliers: true,
    isInWinter: true,
  ),
  Trip(
    id: 'm16',
    categories: [
      'c6',
    ],
    title: 'Snow sport',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image:
        'images/image14.jpg',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
     ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.',
    ],
    isInSummer: true,
    isForFamiliers: true,
    isInWinter: true,
  ),
  Trip(
    id: 'm17',
    categories: [
      'c6',
      'c2',
    ],
    title: 'Skydiving',
    triptype: Triptype.Activities,
    season: Season.Winter,
    image:
        'images/image15.jpg',
    duration: 30,
    activities: [
      'Visiting archaeological sites',
      'A walking tour',
      'Visiting shopping centers',
      'Have lunch',
      'Enjoying the beautiful scenery',
    ],
    program: [
     ' Alayet,set du ayosmod tembur inkaididiontiot laburi et dollar magna alikua.',
      'Yesking allite set du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum Dollar Et Dollar Magna Aliquiwa.',
      'Lor du iosmode tempur uncaidetuit labor et dollar magna aliquia.',
      'Lorem Ipsum dollar set amet, constructor adaiba escuing allite, set du aiosmod tempor encaedidonteut labor at dollar magna aliquia.',
      'Lorem Ipsum Dollar Set Amet, Tempur Inca Deuteronomy Laboris At Dollar Magna Alikiwa.',
    ],
    isInSummer: true,
    isForFamiliers: true,
    isInWinter: true,
  ),
];
