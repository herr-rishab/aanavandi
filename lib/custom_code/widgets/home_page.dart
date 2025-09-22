// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<HomePage> createState() => _HomePageState();
}

/* ----------------------------- Minimal custom theme ----------------------------- */

class K {
  static const Color red = Color(0xFFE53935);
  static const Color redDark = Color(0xFFC62828);
  static const Color bg = Color(0xFFF6F7FB);
  static const Color card = Colors.white;
  static const Color text = Color(0xFF1B1B1B);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color border = Color(0xFFE6E8EE);

  static const Color sheetBg = Colors.white;
  static const Color sheetDivider = Color(0xFFE9ECF2);
}

class T {
  static const h1 =
      TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: K.text);
  static const sub = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w700,
      color: K.textMuted,
      letterSpacing: .2);
  static const title =
      TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: K.text);
  static const label =
      TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: K.textMuted);
  static const body = TextStyle(fontSize: 15, color: K.text);
  static const button =
      TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white);
}

/* ----------------------------------- UI ----------------------------------- */

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  String? _from;
  String? _to;
  String _busType = 'ALL';

  late final AnimationController _swapCtrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 220));
  late final Animation<double> _swapTurn = Tween<double>(begin: 0, end: 1)
      .animate(CurvedAnimation(parent: _swapCtrl, curve: Curves.easeInOut));

  // Bus type list
  static const List<String> _busTypes = [
    'ALL',
    'SWIFT GAJARAJ VOLVO MULTI-AXLE A/C SLEEPER',
    'SCANIA/VOLVO MULTI-AXLE A/C SEMI SLEEPER',
    'SWIFT GARUDA A/C SEATER',
    'LOW FLOOR VOLVO A/C',
    'SWIFT DELUXE AIR BUS',
    'SUPER DELUXE AIR BUS',
    'MINNAL SUPER DELUXE AIR BUS',
    'SUPER EXPRESS AIR BUS',
    'SUPER FAST',
    'SWIFT SUPER FAST AIR BUS',
    'LS FAST PASSENGER',
    'FAST PASSENGER',
    'TOWN - TOWN ORDINARY',
    'LF NON A/C',
    'LS ORDINARY',
    'ORDINARY',
    'DOUBLE DECKER',
    'KMRL METRO FEEDER',
    'SETC A/C SLEEPER',
    'SETC NON A/C SLEEPER',
    'SETC ULTRA DELUXE',
  ];

  // Small sample; replace with your full list.
  static const List<String> _places = [
    "ACHANKOVIL",
    "ADICHERY",
    "ADICHILY",
    "ADIMALY",
    "ADIVAARAM",
    "ADIVAARAM(ERATTUPETTA)",
    "ADOOR",
    "ADUKKAM",
    "AGALY",
    "ALAKODE",
    "ALAPPUZHA",
    "ALATHUR",
    "ALTHARA",
    "ALUMKADAVU",
    "ALUVA",
    "ALUVA METRO",
    "AMBA",
    "AMBALAKANDY",
    "AMBALAPUZHA",
    "AMBALATHARA",
    "AMBALAVAYAL",
    "AMBALLUR",
    "AMBAYATHODU",
    "AMMADOM",
    "AMRITHA HOSPITAL",
    "AMRITHA SETHU",
    "ANACHAL",
    "ANAKALLU",
    "ANAKKAMPOYIL",
    "ANAKKATTY",
    "ANAKULAM",
    "ANAYADI",
    "ANAYADI TEMPLE",
    "ANCHAL",
    "ANCHALUMMOODU",
    "ANDHAKARANAZHY",
    "ANGAMALY",
    "ANGAMOOZHI",
    "ANJARAKANDY",
    "ANNAMANNADA",
    "ARAKKAL",
    "ARALAM",
    "ARANMULA",
    "ARANTTUKARA",
    "AREEKODE",
    "ARIVILANJAPOIL",
    "AROOR",
    "ARTHUNKAL",
    "ARUVIPURAM",
    "ARYANAD",
    "ARYANKAVU",
    "ASMABI COLLEGE",
    "ATHIKKAYAM",
    "ATHIRAPILLY",
    "ATHOLI",
    "ATTAKKUNDU",
    "ATTAMALA",
    "ATTAPPADY",
    "ATTAPPILLY",
    "ATTINGAL",
    "ATTINKARAPALLI",
    "AYAMPARA",
    "AYANKAVU",
    "AYARKKUNNAM",
    "AYOOR",
    "AYYAMPARA",
    "AYYANKOLLY",
    "AYYANTHOLE",
    "AZHAKIYAKAVU",
    "AZHEEKKAL",
    "BADIYADKA",
    "BAIRAKUPPA",
    "BALAL",
    "BALANPILLA CITY",
    "BALUSSERY",
    "BANDADKA",
    "BANGALORE",
    "BAVALI",
    "BEKAL",
    "BELINJE",
    "BEVOORI",
    "BHARANANGANAM",
    "BHARANIKKAVU",
    "BHEEMANADY",
    "BISON VALLEY",
    "BITTIKKAL",
    "BLATHY",
    "BODI",
    "BODI METTU",
    "BODINAYAKANUR",
    "BONACAUD",
    "BRIMORE",
    "CALICUT UNIVERSITY",
    "CHADAYAMANGALAM",
    "CHAKKITTAPARA",
    "CHAKKULATHUKAVU",
    "CHAKKUVARAKKAL",
    "CHALA",
    "CHALAKUDY",
    "CHALINGADU",
    "CHALIYAKKARA",
    "CHAMPAKULAM",
    "CHAMRAJANAGAR",
    "CHAMRAVATTOM",
    "CHANDANAKKAMPARA",
    "CHANGANASSERY",
    "CHANNAPETTA",
    "CHANOTHU",
    "CHAPPATH",
    "CHARUMMOODU",
    "CHARUPARA",
    "CHATHANNUR",
    "CHATHANOOR",
    "CHATTANCHAL",
    "CHAVAKKAD",
    "CHAVARA",
    "CHEEMENI",
    "CHEERKKAYAM",
    "CHEKADI",
    "CHELACHUVADU",
    "CHELAKKARA",
    "CHELLANAM",
    "CHEMBAKAPPARA",
    "CHEMBIRIKA",
    "CHEMBOOR",
    "CHEMBUCHIRA",
    "CHEMBUKADAVU",
    "CHEMMANNAR",
    "CHEMPANARUVI",
    "CHEMPERI",
    "CHENGANNUR",
    "CHENGANNUR RAILWAY STATION",
    "CHENNAD",
    "CHENNAI",
    "CHENNAIKAVALA",
    "CHERAI",
    "CHERAMBADY",
    "CHERANDATHUR",
    "CHERKALA",
    "CHERPU",
    "CHERPULASSERY",
    "CHERTHALA",
    "CHERUKOLPUZHA",
    "CHERUPUZHA",
    "CHERUTHONI",
    "CHERUVADI",
    "CHERUVATHOOR",
    "CHERUVATHOOR BS",
    "CHETHUKAYAM",
    "CHIRATTAKONAM",
    "CHITTAR",
    "CHITTARIKKAL",
    "CHITTUMALA",
    "CHITTUR",
    "CHONAMALA",
    "CHOORALMALA",
    "CHOORUPARA",
    "CHOTTANIKKARA",
    "CHOVOOR",
    "CHOWKKAKADAVU",
    "CHUNAKKARA",
    "CHUZHALI",
    "COIMBATORE",
    "CUMBUM",
    "CUMBUMMETTU",
    "DESAMANGALAM",
    "DEVIKULAM",
    "DHARMASALA",
    "DINDIGAL",
    "EAST FORT TRIVANDRUM",
    "EATTITHOPPU",
    "EDAMURI",
    "",
    "EDAPPAL",
    "EDATHUVA",
    "ELAMBILAD",
    "ELAMKADU",
    "ELANAD",
    "ELANJI",
    "ELAPPARA",
    "ELATHUR",
    "ELERI",
    "ELERITHATTU",
    "ERATTAYAR",
    "ERATTUPETTA",
    "ERAVATHOOR",
    "ERNAKULAM",
    "ERNAKULAM JETTY",
    "ERNAKULAM SOUTH",
    "ERUMELY",
    "ETTUKUDUKKA",
    "ETTUMANOOR",
    "EZHUKONE",
    "FORT KOCHI",
    "GAVI",
    "GONIKUPPA",
    "GOPALAPURAM",
    "GOVT COLLEGE KALPETTA",
    "GUDALLUR",
    "GUNDULPET",
    "GURUVAYOOR",
    "HANUMARAMBALAM",
    "HARIPPAD",
    "HD KOTTA",
    "HIGH COURT",
    "IDIYAMVAYAL",
    "INFOPARK KOCHI",
    "INJAKUNDU",
    "IRANIKULAM",
    "IRIKKUR",
    "IRINJALAKUDA",
    "IRINJALAKUDA CS",
    "IRITTY",
    "ITTONAM",
    "JALSOOR",
    "JOSEGIRI",
    "KABANIGIRI",
    "KADAKKAL",
    "KADAMAKKUDY",
    "KADAMAKUZHY",
    "KADAMANITTA",
    "KADAMPUZHA",
    "KADAPPARA",
    "KADAPUZHA",
    "KADUMENI",
    "KADUTHURUTHY",
    "KAINAKARY",
    "KAINATTY",
    "KAIPPALLY",
    "KAIVELY",
    "KAJAMPADY",
    "KAKAYANGAD",
    "KAKKADAMPOYIL",
    "KAKKANAD",
    "KAKKODI",
    "KALADY",
    "KALADY PLANTATIO",
    "KALATHWA",
    "KALIYIKKAVILA",
    "KALLALY",
    "KALLANPULLU",
    "KALLAR",
    "KALLARA",
    "KALLARKUTTY",
    "KALLELI",
    "KALLETTUMKARA",
    "KALLUMVALAPP",
    "KALOOR",
    "KALPETTA",
    "KALTHOTTY",
    "KAMBALAKKAD",
    "KAMBALLUR",
    "KAMBAR",
    "KAMUKUMCHERY",
    "KANAMVAYAL",
    "KANDERI",
    "KANHANGAD",
    "KANIYAPURAM",
    "KANJIKODE",
    "KANJIRAPILLY",
    "KANKOLE",
    "KANNAPURAM",
    "KANNUR",
    "KANNUR RAILWAY STATION",
    "KANTHALOOR",
    "KANYAKUMARI",
    "KAPPIMALA",
    "KARALAM",
    "KARAPPARA",
    "KARAVALOOR",
    "KARAVOOR",
    "KARIKOTTAKARAI",
    "KARIMANTHODU",
    "KARIMBA",
    "KARIMBU",
    "KARIVELLUR",
    "KARUKACHAL",
    "KARUNAGAPALLY",
    "KARUVANCHAL",
    "KASARAGOD",
    "KASARAGOD BS",
    "KASARAGOD CIVIL STATION",
    "KASARAGOD RAILWAY STATION",
    "KATTAKKADA",
    "KATTAPPANA",
    "KATTILMEKKATHIL",
    "KATTUKUKKE",
    "KAVALAM",
    "KAYAKKODI",
    "KAYAMKULAM",
    "KAYYOOR",
    "KAZHIMBRAM",
    "KAZHUTHURUTTY",
    "KEEZHAROOR",
    "KEEZHPALLY",
    "KILIMANOOR",
    "KINNINGAR",
    "KOCHUMATTOM",
    "KODAKARA",
    "KODAKKATTUPARA",
    "KODALIPARA",
    "KODALY",
    "KODENCHERY",
    "KODIMOOTTIL TEMPLE",
    "KODIYATHUR",
    "KODUNGALLUR",
    "KODUVAYUR",
    "KOILANDI",
    "KOKKADU",
    "KOKKATHODU",
    "KOKRI",
    "KOLAHAMEDU",
    "KOLENCHERY",
    "KOLLAKADAVU",
    "KOLLAM",
    "KOLLENGODE",
    "KOLLUR MOOKAMBIKA TEMPLE",
    "KOLOTH JETTY",
    "KOMBAYAR",
    "KONDAYUR",
    "KONGAD",
    "KONNAKKAD",
    "KONNAKKALKADAVU",
    "KONNI",
    "KOOLENDE",
    "KOOMBARA",
    "KOORACHUND",
    "KOOTHATTUKULAM",
    "KOOTHUPARAMBA",
    "KOOTTAPPU",
    "KOOTTAR",
    "KORATTY",
    "KORUTHODU",
    "KOSHNAKAVU",
    "KOTHAD FERRY",
    "KOTHAMANGALAM",
    "KOTTAIKULAM",
    "KOTTAKKAL",
    "KOTTAKKULAM",
    "KOTTARAKKARA",
    "KOTTATHARA",
    "KOTTAVATTOM",
    "KOTTAYAM",
    "KOTTAYAM MEDICAL COLLEGE",
    "KOTTIYAM",
    "KOTTIYOOR",
    "KOTTOOR",
    "KOVALAM",
    "KOVILOOR",
    "KOZHENCHERY",
    "KOZHICHAL",
    "KOZHIKODE",
    "KOZHIKODE AIRPORT",
    "KOZHIMALA",
    "KOZHINJAMPARA",
    "KOZHIPPARA",
    "KRISHNAN KOTTA",
    "KUDIYANMALA",
    "KULAMAVU",
    "KULATHUMO",
    "KULATHUPUZHA",
    "KUMARAKOM",
    "KUMBALA",
    "KUMBALACHOLA",
    "KUMBALAM",
    "KUMBLA",
    "KUMILY",
    "KUMMANNOOR",
    "KUNDARA",
    "KUNDOOR",
    "KUNDUKADAVU",
    "KUNIYA",
    "KUNNAMANGALAM",
    "KUNNAMKULAM",
    "KUNNIKODE",
    "KUNNONNI",
    "KURANDANKADAVU",
    "KUROTTUPARA",
    "KURUMASSERY",
    "KURUMBALAKOTTA",
    "KURUMULLOOR",
    "KUTTA",
    "KUTTIADY",
    "KUTTICHIRA",
    "KUTTIKKANAM",
    "KUTTIPPURAM",
    "KUTTIPURAM",
    "KUTTIYADI",
    "KUYILMALA",
    "KUZHALMANTAM",
    "KUZHITHOLU",
    "LAHA",
    "LAKKIDI",
    "MADAPALLIKUNNU",
    "MADATHARA",
    "MADIKERI",
    "MADURAI",
    "MAHE",
    "MALA.",
    "MALAKKALLU",
    "MALAKKAPPARA",
    "MALAMPUZHA DAM",
    "MALAPPURAM",
    "MALAYALAPUZHA",
    "MALAYATTOOR",
    "MALIANKARA",
    "MALLAM",
    "MALLAPALLY",
    "MALOM",
    "MAMALAKANDAM",
    "MAMPARA",
    "MAMPAZHATHARA",
    "MANAKADAVU",
    "MANANTHAVADY",
    "MANAPPARAI",
    "MANGALAM DAM",
    "MANGALORE",
    "MANGALORE BS",
    "MANIKANDANCHAL",
    "MANIMALA",
    "MANIYAMKODE",
    "MANIYARA",
    "MANIYUR",
    "MANJANIKKARA",
    "MANJAPRA",
    "MANJERI",
    "MANJESHWARAM",
    "MANKOMPU",
    "MANKULAM",
    "MANNADISALA",
    "MANNADY",
    "MANNARASSALA",
    "MANNARKKAD",
    "MANNEERA",
    "MANNUTHY",
    "MARAKKADAVU",
    "MARARIKULAM",
    "MARAYOOR",
    "MARIPUZHA",
    "MARTHANDOM",
    "MARUTHAKADAVU",
    "MATHAMANGALAM",
    "MATHIL",
    "MATHILAKAM",
    "MATTANNUR",
    "MATTARA",
    "MATTUPETTY",
    "MAVADY",
    "MAVELIKKARA",
    "MEENAKSHIPURAM",
    "MEENANGADI",
    "MELEDUKKAM",
    "MEPPADI",
    "MERKARA",
    "METTUPALAYAM",
    "MG UNIVERSITY",
    "MOOLAMATTAM",
    "MOONNILAVU",
    "MOONUPEEDIKA",
    "MOOZHIYAR",
    "MUHAMMA",
    "MUKKAM",
    "MUKKATHANKADA",
    "MULLANKOLLI",
    "MULLERIA",
    "MUNAMBAM BEACH",
    "MUNDAKAI",
    "MUNDAKKAYAM",
    "MUNDAKUTTY",
    "MUNDANPARA",
    "MUNDELA",
    "MUNDYATHADKA",
    "MUNIYARA",
    "MUNNAR",
    "MUPLIYAM",
    "MURIKKASSERY",
    "MUTHAPPANPUZHA",
    "MUTHUKULAM",
    "MUTTOM",
    "MUTTUKAD",
    "MUVATTUPUZHA",
    "MYSORE",
    "NADAPURAM",
    "NADAVAYAL",
    "NADUKANI",
    "NADUVIL",
    "NAGAPATTANAM",
    "NAGERCOIL",
    "NALLOMPUZHA",
    "NAMBYANKAVU",
    "NARIKUNI",
    "NATYAMANGALAM",
    "NAYADAMPOYIL",
    "NEDUMANGAD",
    "NEDUMBASSERY AIRPORT",
    "NEDUMKANDAM",
    "NEDUMPOIL",
    "NEELESWARAM",
    "NEERIKKADU",
    "NELLIMOODU",
    "NELLIYAMPATHY",
    "NENMARA",
    "NERIYAMANGALAM",
    "NEYYAR DAM",
    "NEYYATTINKARA",
    "NIDAMANGALAM",
    "NILAKKAL",
    "NILAMBUR",
    "NIRCHAL",
    "NJARAKAVALA",
    "NOORADY",
    "NORTH PARAVOOR",
    "OACHIRA",
    "ODAYANCHAL",
    "ODUVALITHATTU",
    "OLAVARA",
    "OLAYAMBADI",
    "OLIPPARA",
    "OLIVE MOUNT",
    "OMASSERY",
    "OOTY",
    "ORIKKADAVU",
    "OTTAKANDAM",
    "OTTAPPALAM",
    "OTTASEKHARAMANGALAM",
    "OVERBRIDGE",
    "PAALCHURAM",
    "PAARAMADA",
    "PACHOOR",
    "PADANNAKKARA",
    "PADAPPANAL",
    "PADICHIRA",
    "PADINJARATHARA",
    "PADY",
    "PAINGOTTOOR",
    "PAINTTOOR",
    "PAKKOM PERIYA",
    "PALA.",
    "PALAKKAD",
    "PALAKKAYAM",
    "PALAKKAYAM THATTU",
    "PALAKUNNU",
    "PALAKUZHY",
    "PALANI",
    "PALAPILLY",
    "PALCHURAM",
    "PALLASSENA",
    "PALLIPPARA",
    "PALODE",
    "PAMBA",
    "PAMBA VALLEY",
    "PANAMARAM",
    "PANAMBUKADU",
    "PANAMPATTA",
    "PANATHOOR",
    "PANAYAM",
    "PANDALAM",
    "PANDAMKODE",
    "PANDIKKAD",
    "PANJIKKAL",
    "PANOOR",
    "PANTHA",
    "PAPPINISSERI",
    "PARAKKADAVU",
    "PARAMBA",
    "PARAMBIKULAM",
    "PARAPPA",
    "PARASSALA",
    "PARASSINIKADAVU",
    "PARAYAKADAVU",
    "PERLA",
    "PAREEKANNI",
    "PARIPPU",
    "PARIPPUTHODE",
    "PARIYARAM MEDICAL COLLEGE",
    "PARUMALA",
    "PARUTHIPPALLY",
    "PATHANAMTHITTA",
    "PATHANAPURAM",
    "PATHIRAPPALA",
    "PATTAMBI",
    "PATTAVAYAL",
    "PATTAYAKUDY",
    "PATTAZHY",
    "PAYYAMPALLY",
    "PAYYANNUR",
    "PAYYANNUR RAILWAY STATION",
    "PAYYAVOOR",
    "PAZHAYANGADI",
    "PAZHAYANNUR",
    "PEECHI DAM",
    "PEERUMEDU",
    "PENGAMUKKU",
    "PERAMBRA",
    "PERAVOOR",
    "PERIKKALLUR",
    "PERINGAMALA",
    "PERINJANAM",
    "PERINTHALMANNA",
    "PERUL",
    "PERUMALA",
    "PERUMANOOR",
    "PERUMBALA",
    "PERUMBAVOOR",
    "PERUMBOOLA",
    "PERUMTHENARUVI",
    "PERUNAD",
    "PILATHARA",
    "PIRAVOM",
    "PIUS NAGAR",
    "POINACHY",
    "POLLACHI",
    "PONANNI",
    "PONDICHERY",
    "PONKUNNAM",
    "PONKUZHI",
    "PONMUDI",
    "PONNANI",
    "PONNANKAYAM",
    "PONNUKKARA",
    "POOCHAKKAL",
    "POONJAR",
    "POOPPARA",
    "POOTHOTTA",
    "POOVAR",
    "POOVATHUSSERY",
    "POOYAMKUTTY",
    "POOZHANAD",
    "POOZHITHODU",
    "POTHENCODE",
    "POTHUNDI DAM",
    "POYYA",
    "PUDUNAGARAM",
    "PULINGOME",
    "PULINKUNNU",
    "PULLIKKANAM",
    "PULLURAMPARA",
    "PULPALLY",
    "PUNALUR",
    "PUNKOTTARAKKARAALUR",
    "PUTHANANGADI",
    "PUTHENKURISH",
    "PUTHENVELIKKARA",
    "PUTHOOR",
    "PUTHUCODE",
    "PUTHUKKAD",
    "PUTHUKULAM",
    "PUTHUNAGARAM",
    "PUTTAD",
    "PUTTUR",
    "RAJAGIRI",
    "RAJAKKAD",
    "RAJAKUMARI",
    "RAMNAD",
    "RANNI",
    "ROSEMALA",
    "SALEM",
    "SANTHANPARA",
    "SANTHIGIRI ASRAMAM",
    "SASTHAMKOTTA",
    "SASTHAMNADA",
    "SEETHA MOUNT",
    "SEETHATHODE",
    "SENAPATHY",
    "SETTUKUNNU",
    "SHANGUMUGHAM",
    "SHENKOTTAI",
    "SHOLAYUR",
    "SHORNUR",
    "SILENT VALLEY MUNNAR",
    "SIVAGIRI",
    "SNEHATHEERAM BEACH",
    "SREEKANDAPURAM",
    "SREEKRISHNAPURAM",
    "SRIRANGAM",
    "SUBRAMANYA",
    "SULLYA",
    "SULTHAN BATHERY",
    "SURYANELLI",
    "TANUR",
    "TAZHATHU KULAKKADA",
    "TECHNOPARK",
    "TEEKOY",
    "THABORE",
    "THAKAZHY",
    "THALACHIRA",
    "THALAKULAM",
    "THALANADU",
    "THALAPPADI",
    "THALAPPUZHA",
    "THALASSERY",
    "THALAYAD",
    "THALAYOLAPARAMBU",
    "THALIPARAMBA",
    "THAMARAKULAM",
    "THAMARASSERY",
    "THANIKKAMUNNAYAM",
    "THANJAVOOR",
    "THANNEERMUKKOM",
    "THAVALAM",
    "THAYYENI",
    "THEKKADY",
    "THEKKAN GURUVAYOOR",
    "THENGAMAM",
    "THENI",
    "THENKASI",
    "THENMALA",
    "THERTHALLY",
    "THEVARA FERRY",
    "THIMIRI",
    "THIRUCHIRAPALLY",
    "THIRUMANDHAMKUNNU",
    "THIRUMENI",
    "THIRUNELLI",
    "THIRUNELVELI",
    "THIRUPPUR",
    "THIRUVAIRANIKULAM",
    "THIRUVALLA",
    "THIRUVAMBADY",
    "THIRUVANANTHAPURAM",
    "THIRUVANANTHAPURAM AIRPORT",
    "THIRUVANANTHAPURAM MEDICAL COLLEGE",
    "THIRUVARPU",
    "THIRUVARUR",
    "THIRUVILVAMALA",
    "THODUPUZHA",
    "THOLLAYIRAM",
    "THOOTHUKUDI",
    "THOPPUMPADY",
    "THOPRAMKUDY",
    "THOTTILPALAM",
    "THOTTUMUKKAM",
    "THOVALA",
    "THRIKARIPUR",
    "THRIPPARAPPU",
    "THRIPRAYAR",
    "THRISSUR",
    "THRISSUR MEDICAL COLLEGE",
    "THULAPPALLY",
    "THURAVOOR",
    "THURUTHIPURAM",
    "THUSHARAGIRI",
    "THYKKATTUSSERY",
    "TIRUCHENDUR",
    "TIRUR",
    "TRICHY",
    "TRIVANDRUM",
    "UDAYAGIRI",
    "UDUMALPET",
    "UDUMBANCHOLA",
    "UDUPPI",
    "ULLIKKAL",
    "ULLIYERI",
    "UPPALA",
    "UPPUTHURA",
    "URUPPUMKUTTY",
    "UZHAVOOR",
    "VADACKAL",
    "VADACKKAL",
    "VADAKARA",
    "VADAKKANCHERY",
    "VADAKKENCHERY",
    "VADANAPALLY",
    "VADASSERIKKARA",
    "VADATTUPARA",
    "VAGAMON",
    "VAIKKOM",
    "VAISYAMBHAGOM",
    "VAKKALA",
    "VALAKOM",
    "VALANCHERY",
    "VALIYA AREEKAMALA",
    "VALIYAKADU",
    "VALIYAPARAMBU",
    "",
    "VALIYAPERUMPUZHA",
    "VALIYAVELICHAM",
    "VALLIKKAVU",
    "VALLUR",
    "VALLYENTHA",
    "VALOOK",
    "VANDANAM MEDICAL COLLEGE HOSPITAL",
    "VANDANMEDU",
    "VANDIPERIYAR",
    "VANNAPURAM",
    "VARANDARAPPILLY",
    "VARAPUZHA",
    "VARKALA",
    "VATTAKKANNIPARA",
    "VATTAPPARA",
    "VATTAVADA",
    "VATTOLLY",
    "VAYALADA",
    "VAYYATTUPUZHA",
    "VAZHANI DAM",
    "VAZHIKADAVU",
    "VEDAGIRI",
    "VELANKANNI",
    "VELANTHAVALAM",
    "VELIYANNOOR",
    "VELLACHAL",
    "VELLAKAYAM",
    "VELLANAD",
    "VELLANI",
    "VELLANIKODE",
    "VELLARADA",
    "VELLARAMKUTH",
    "VELLARIKUNDU",
    "VELLIKULANGARA",
    "VELLIMUNDA",
    "VELLORE",
    "VELLUR",
    "VENGAD",
    "VENJARAMOODU",
    "VENMANY",
    "VENNIKULAM",
    "VENNIYOD",
    "VETTILAPPARA",
    "VETTINARY COLLEGE WAYANAD",
    "RAJAPURAM",
    "VICTORIA",
    "VILAKKUPARA",
    "VIRAJPET",
    "VITHURA",
    "VIZHINJAM",
    "VLATHANKARA",
    "VYPPI",
    "VYTHIRI",
    "VYTTILA HUB",
    "WALAYAR",
    "WANDOOR",
    "WILLINGTON ISLAND",
    "WIMS HOSPITAL",
    "WONDERLA KOCHI"
  ];

  void _swap() {
    _swapCtrl
      ..reset()
      ..forward();
    setState(() {
      final t = _from;
      _from = _to;
      _to = t;
    });
  }

  void _openHelpline() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const HelplinePage(),
        fullscreenDialog: true,
      ),
    );
  }

  // ⟶ Updated: Save to FFAppState and navigate to 'SearchResults'
  void _search() {
    if ((_from ?? '').isEmpty || (_to ?? '').isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please select both From and To.'),
            backgroundColor: K.redDark),
      );
      return;
    }

    // Save to global app state
    FFAppState().FROM = _from!;
    FFAppState().TO = _to!;
    FFAppState().BUS = _busType;

    // Navigate by route name defined in FlutterFlow
    context.pushNamed('SearchResults');
  }

  Future<void> _pickFrom() async {
    final sel = await _openListSheet(
        title: 'Select origin', items: _places, initial: _from);
    if (sel != null && mounted) setState(() => _from = sel);
  }

  Future<void> _pickTo() async {
    final sel = await _openListSheet(
        title: 'Select destination', items: _places, initial: _to);
    if (sel != null && mounted) setState(() => _to = sel);
  }

  Future<void> _pickBusType() async {
    final sel = await _openListSheet(
        title: 'Select bus type', items: _busTypes, initial: _busType);
    if (sel != null && mounted) setState(() => _busType = sel);
  }

  Future<String?> _openListSheet({
    required String title,
    required List<String> items,
    String? initial,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: K.sheetBg,
      showDragHandle: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (ctx) {
        return FractionallySizedBox(
          heightFactor: 0.78, // leaves a gap at the top
          child: _SelectListSheet(
            title: title,
            items: items,
            initial: initial,
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _swapCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.width ?? MediaQuery.sizeOf(context).width;
    final h = widget.height ?? MediaQuery.sizeOf(context).height;

    return SizedBox(
      width: w,
      height: h,
      child: Scaffold(
        backgroundColor: K.bg,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Helpline CTA (no number)
                _HelplineCard(onTap: _openHelpline),
                const SizedBox(height: 12),

                // Search card
                Container(
                  decoration: BoxDecoration(
                    color: K.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: K.border),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      // From + Divider + To in a Stack so the swap FAB overlaps
                      Stack(
                        alignment: Alignment.centerRight,
                        children: [
                          Column(
                            children: [
                              _RowField(
                                icon: Icons.directions_bus_filled_rounded,
                                child: _InlineSelector(
                                  label: 'From',
                                  value: _from,
                                  placeholder: 'Select origin',
                                  onTap: _pickFrom,
                                ),
                              ),
                              const Divider(height: 1, color: K.border),
                              _RowField(
                                icon: Icons.directions_bus_filled_rounded,
                                child: _InlineSelector(
                                  label: 'To',
                                  value: _to,
                                  placeholder: 'Select destination',
                                  onTap: _pickTo,
                                ),
                              ),
                            ],
                          ),

                          // circular red swap that straddles both rows (color unchanged)
                          const Padding(
                            padding: EdgeInsets.only(right: 20),
                            child: _SwapFabWrapper(),
                          ),
                        ],
                      ),

                      const Divider(height: 1, color: K.border),

                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Bus type', style: T.label),
                            const SizedBox(height: 8),
                            _ModernSelector(
                              value: _busType,
                              placeholder: 'Select bus type',
                              onTap: _pickBusType,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Search button
                SizedBox(
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _search,
                    icon: const Icon(Icons.search_rounded, color: Colors.white),
                    label: const Text('Search buses', style: T.button),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: K.red,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                  ),
                ),

                const Spacer(),
              ],
            ),
          ),
        ),
        // ⟵ Ad banner completely removed
      ),
    );
  }
}

// Little wrapper so we can access the parent state's animation without rebuilding a lot.
class _SwapFabWrapper extends StatelessWidget {
  const _SwapFabWrapper();

  @override
  Widget build(BuildContext context) {
    final state = context.findAncestorStateOfType<_HomePageState>()!;
    return _SwapFab(turns: state._swapTurn, onTap: state._swap);
  }
}

/* --------------------------------- Parts --------------------------------- */

class _RowField extends StatelessWidget {
  const _RowField({required this.icon, required this.child});
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Row(
        children: [
          Icon(icon, color: K.text, size: 22),
          const SizedBox(width: 10),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _InlineSelector extends StatelessWidget {
  const _InlineSelector({
    required this.label,
    required this.value,
    required this.placeholder,
    required this.onTap,
  });

  final String label;
  final String? value;
  final String placeholder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasValue = (value ?? '').isNotEmpty;
    final display = hasValue ? value! : placeholder;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: T.label),
              const SizedBox(height: 6),
              Text(
                display,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hasValue
                    ? T.title.copyWith(fontSize: 20) // bold value
                    : T.body.copyWith(color: K.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModernSelector extends StatelessWidget {
  const _ModernSelector({
    required this.value,
    required this.placeholder,
    required this.onTap,
  });

  final String? value;
  final String placeholder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final showPlaceholder = value == null || value!.isEmpty;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(color: K.border),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  showPlaceholder ? placeholder : value!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: showPlaceholder
                      ? T.body.copyWith(color: K.textMuted)
                      : T.body,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.expand_more_rounded, color: K.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

// circular red swap that overlaps both fields
class _SwapFab extends StatelessWidget {
  const _SwapFab({required this.turns, required this.onTap});
  final Animation<double> turns;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: turns,
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        elevation: 4,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Ink(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: K.red, // color unchanged per request
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(Icons.swap_vert_rounded, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectListSheet extends StatefulWidget {
  const _SelectListSheet({
    required this.title,
    required this.items,
    this.initial,
  });

  final String title;
  final List<String> items;
  final String? initial;

  @override
  State<_SelectListSheet> createState() => _SelectListSheetState();
}

class _SelectListSheetState extends State<_SelectListSheet> {
  late String? current = widget.initial;
  String q = '';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.items
        .where((e) => e.toLowerCase().contains(q.toLowerCase()))
        .toList();

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 8),
          Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                  color: K.sheetDivider,
                  borderRadius: BorderRadius.circular(999))),
          const SizedBox(height: 12),

          // Title + Close
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(child: Text(widget.title, style: T.title)),
                IconButton(
                  // Close without selecting anything (cancel)
                  onPressed: () => Navigator.pop<String?>(context, null),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
          ),

          // Search
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              style: T.body.copyWith(color: K.text),
              cursorColor: K.red,
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: T.body.copyWith(color: K.textMuted),
                prefixIcon: const Icon(Icons.search_rounded, color: K.red),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: K.sheetDivider),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: K.sheetDivider),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: K.border),
                ),
              ),
              onChanged: (v) => setState(() => q = v),
            ),
          ),
          const SizedBox(height: 8),

          // Items (tap = select and auto-close)
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              itemCount: filtered.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 0, color: K.sheetDivider),
              itemBuilder: (_, i) {
                final item = filtered[i];
                final selected = item == current;
                return ListTile(
                  title: Text(item, style: T.body),
                  trailing: selected
                      ? const Icon(Icons.check_circle_rounded, color: K.red)
                      : null,
                  onTap: () => Navigator.pop<String>(context, item),
                );
              },
            ),
          ),
          // Done button removed (auto-select on tap)
        ],
      ),
    );
  }
}

class _HelplineCard extends StatelessWidget {
  const _HelplineCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: K.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: K.border),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFFFE3E1),
            child: Icon(Icons.support_agent_rounded, color: K.red),
          ),
          const SizedBox(width: 12),
          const Expanded(child: Text('Helpline', style: T.title)),
          TextButton(
            onPressed: onTap,
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: K.red,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Open',
                style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }
}
