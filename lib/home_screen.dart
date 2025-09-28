import 'package:flutter/material.dart';
import 'package:screen_2/category_screen.dart';
import 'package:screen_2/favourites.dart';
import 'package:screen_2/loginsreen.dart';
import 'package:screen_2/models/recipes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();
  String searchtext = '';
  List<Map<String, dynamic>> categories = [
    {
      "title": "Non-Veg Dishes",
      "image": "assets/nv1.jpg",
      "items": [
        "Butter Chicken",
        "Chicken Curry",
        "Fish Fry",
        "Mutton Rogan Josh",
        "Egg Curry",
      ],
    },
    {
      "title": "Veg Dishes",
      "image": "assets/v1.jpeg",
      "items": [
        "Paneer Butter Masala",
        "Mix Veg Curry",
        "Aloo Gobi",
        "Sambar",
        "Rajma Masala",
      ],
    },
    {
      "title": "Breads & Rotis",
      "image": "assets/r5.jpeg",
      "items": ["Chapati", "Paratha", "Naan", "Poori", "Thepla"],
    },
    {
      "title": "Starters and Snacks",
      "image": "assets/s5.jpg",
      "items": ["Samosa", "Pakoda", "Veg Cutlet", "Chicken 65", "Spring Rolls"],
    },
    {
      "title": "Desserts & Sweets",
      "image": "assets/d2.jpg",
      "items": ["Gulab Jamun", "Kheer", "Rasgulla", "Ice Cream", "Halwa"],
    },
    {
      "title": "Beverages",
      "image": "assets/b6.jpeg",
      "items": [
        "Lassi",
        "Masala Chai",
        "Filter Coffee",
        "Smoothies",
        "Milkshakes",
      ],
    },
  ];
  @override
  Widget build(BuildContext context) {
    final query = searchtext.toLowerCase();
    final filtered =
        categories.where((cat) {
          return cat['title'].toLowerCase().contains(query) ||
              (cat['items'] as List<String>).any(
                (item) => item.toLowerCase().contains(query),
              );
        }).toList();

    final List<Recipe> recipes = [
      Recipe(
        'assets/v1.jpg',
        'Paneer Butter Masala',
        'Paneer Butter Masala is a popular North Indian vegetarian dish known for its rich, creamy, and mildly spiced tomato-based gravy. It is a beloved choice in Indian cuisine, especially in restaurants and festive meals.',
        'assets/v2.jpg',
        '🧈 Step 1: Prepare the Base\n Heat 1 tbsp butter and 1 tbsp oil in a pan.\nSauté 1 chopped onion, 2 chopped tomatoes, 10 cashews, 1 green chili, and 1 tsp ginger-garlic paste.\nCook until soft. Cool and blend into a smooth paste.\n🍅Step 2: Make the Gravy\nIn the same pan, add 1 tbsp butter.\nAdd the prepared paste and cook for 5-6 minutes on medium flame.\nAdd 1 tsp red chili powder, ½ tsp turmeric, 1 tsp garam masala, and salt to taste.\n🧀 Step 3: Add Paneer\nAdd 200g paneer cubes (lightly fried or raw) to the gravy.\nMix gently and cook for 2–3 minutes.\n🥛 Step 4: Add Cream and Flavor\nAdd ¼ cup fresh cream and 1 tsp crushed kasuri methi (dried fenugreek leaves).\nMix well and simmer for 2 minutes.\n🌿 Step 5: Garnish and Serve\nGarnish with coriander leaves and a drizzle of cream.\nServe hot with chapathi, naan,or jeera rice.',
        'Paneer,Tomatoes,Onions,,Garlic and Ginger ,Flavor Enhancers,Butter,Cashews,Garam  Masala,Coriander and Cumin Powders,  Red Chili Powder,Oil,Salt and Sugar,Optional.',
        'assets/vb.jpg',
      ),
      Recipe(
        'assets/v3.jpg',
        'Mix Veg Curry',
        'Mix Veg Curry is a wholesome and colorful Indian dish made by combining a variety of vegetables cooked in a flavorful and mildly spiced gravy. It is a staple in many Indian households and is known for its nutritional value, vibrant appearance, and versatility.',
        'assets/v4.jpg',
        'Step 1: Preparation of Vegetables\nChop vegetables:\n1 potato (diced)\n1 carrot (chopped)1 cupcauliflowerflorets\n10–12 beans (chopped)\n½ capsicum (chopped)\n½ cup green peas (fresh or frozen)\nBoil or steam the vegetables until they are soft but not mushy. Set aside.\nStep 2: Sauté Onions and Tomatoes\nHeat 2 tbsp oil or ghee in a pan.\nAdd 1 tsp cumin seeds and let them splutter.\nAdd 1 finely chopped onion, sauté till golden brown.\nAdd 1 tsp ginger-garlic paste and 1 chopped green chili. Cook for 1 minute.\nAdd 2 chopped tomatoes and cook until soft and mushy.\nStep 3: Add Spices\nAdd the following spices:\n½ tsp turmeric powder\n1 tsp red chili powder\n1 tsp coriander powder\nSalt to taste\nCook till oil starts separating from the masala.\nStep 4: Add Vegetables and Cook\nAdd the boiled vegetables to the masala.\nGarnish with chopped fresh coriander leaves.\nServe hot with chapathi, roti, naan, or rice.',
        'Vegetables,Potatoes,Carrots,Cauliflower,Peas,Beans,Bell peppers,vegetables,other vegetables like broccoli, cabbage, or sweet potatoes,Gravy base,Onions,sweet,Tomatoes,(Optional) Can be added for a deeper flavor.',
        'assets/vb.jpg',
      ),
      Recipe(
        'assets/v5.jpg',
        'Sambar',
        'Sambar is a traditional South Indian lentil-based vegetable stew, known for its tangy, spicy, and aromatic flavor. It is a staple dish in Tamil, Telugu, Kannada, and Malayalam cuisines and is enjoyed across India with various accompaniments.',
        'assets/v6.jpg',
        'Step 1: Cook the Dal (Lentils)\nTake ½ cup toor dal (arhar dal) and wash it thoroughly.\nPressure cook with:\n1½ cups water\n¼ tsp turmeric\n1 tsp oil\nCook for 3–4 whistles or until soft and mushy.\nMash the cooked dal and set aside.\nStep 2: Prepare the Vegetables\nChop vegetables like:\nDrumstick, carrot, brinjal, pumpkin, okra, or radish (choose 2–4 types)\nBoil or cook them in 2 cups of water with a pinch of salt and turmeric until soft.\nStep 3: Make Tamarind Extract\nSoak small lemon-sized tamarind in warm water (½ cup) for 10 minutes.\nSqueeze and extract the juice. Discard pulp.\nStep 4:Cooked vegetables\n½ to 1 cup water (adjust consistency).\nSimmer for another 5–10 minutes until everything blends well.1 dried red chili\nFew curry leaves\nPinch of hing (asafoetida)\nLet them splutter, then pour over the sambar.\n✅ Serve hot with steamed rice, idli, dosa, or vada',
        'Core Ingredients:\nPigeon pea (Toor Dal): The primary lentil base, providing protein and a creamy texture. \nTamarind: Adds a tangy, sour flavor thats essential to sambars taste. \nSambar Masala Vegetables:\nMixed Vegetables:\nA variety of vegetables, such as carrots, potatoes, drumsticks, pumpkin, eggplant, and more. \nOnions and Tomatos',
        'assets/vb.jpg',
      ),
      Recipe(
        'assets/v7.jpg',
        'Aloo Gobi',
        'Aloo Gobi is a classic North Indian dry curry made with potatoes (aloo) and cauliflower (gobi), cooked with aromatic spices. This simple yet flavorful dish is widely loved for its comforting taste and ease of preparation.',
        'assets/v8.jpg',
        'Step 1: Prepare the Vegetables\nPeel and dice 2 medium potatoes\nCut 1 medium cauliflower into small florets\nWash both thoroughly\nOptional: Parboil or steam cauliflower for 3–4 minutes to remove worms and soften slightly\nStep2:tsp cumin seeds\nA pinch of hing (asafoetida)\nAdd 1 chopped onion and sauté till golden brown\nAdd 1 tsp ginger-garlic paste, cook for 1 minute\nStep 3: Add Tomatoes and Spices\nAdd 2 chopped tomatoes\nCook till soft and mushy\nAdd the following spices:\n½ tsp turmeric powder\n1 tsp red chili powder\n1 tsp coriander powder\nSalt to taste\nStep 4: Add Potatoes and Cauliflower\nServe hot with roti, paratha, or rice',
        '\nPotatoes,Cauliflower,Onions,Tomatoes,Green Chilies,Optional Powder,Garam Masala,Ginger & Garlic,Mashed or minced, added for fragrance and flavor,Fresh Cilantro (Coriander Leaves),Other Oil,Salt,Water: May be added during cooking, especially in wetter versions.',
        'assets/vb.jpg',
      ),
      Recipe(
        'assets/v9.jpg',
        'Rajma Masala',
        'Rajma Masala is a hearty and comforting North Indian curry made with red kidney beans (rajma) simmered in a thick, spiced tomato-onion gravy. It is a staple dish in Punjabi households and widely',
        'assets/v10.jpg',
        'Step 1: Soak and Cook RajmaTake 1 cup rajma (kidney beans)Rinse and soak overnight in 3–4 cups waterNext day, drain and pressure cook with:3 cups water¼ tsp saltCook for 5–6 whistles or until soft and mashableStep 2: Prepare the Gravy Base Heat 2 tbsp oil or ghee in a panAdd:1 tsp cumin seeds1 finely chopped onionSauté until golden brownAdd:1 tsp ginger-garlic paste1 chopped green chili (optional)Sauté for 1 minuteStep 3: Cook Tomatoes and SpicesAdd 2 finely chopped tomatoes or tomato pureeCook until oil starts separatingAdd spices:½ tsp turmeric powder1 tsp red chili powder 1½ tsp coriander powderSalt to tasteCook for 3–5 minutesStep 4: Add Cooked RajmaAdd the boiled rajma along with the water it was cooked inMix well and simme \nStep 5: Garnish and ServeGarnish with chopped coriander leaves Serve hot with steamed rice (rajma chawal) or roti',
        'Core Ingredients:\nRed Kidney Beans (Rajma): The star of the dish, providing protein and a hearty texture. \nOnions: Form the base of the masala, adding flavor and richness. \nTomatoes: Provide acidity, tanginess, and a vibrant color to the gravy. \nGinger and Garlic: Add aromatic depth and flavor. \nSpices and Masala:\nCumin (Jeera): Aromatic and\nadds a warm, earthy flavor. \nCoriander: Adds a fresh, slightly citrusy flavor. \nTurmeric: Adds color and a\nsubtle, earthy taste. \nChili Powder: Contributes heat and a vibrant red color. .\nWater: Used for cooking the beans\n and adjusting the gravy consistency.',
        'assets/vb.jpg',
      ),
    ];
    final List<Recipe> recipes2 = [
      Recipe(
        'assets/nv1.jpg',
        'Butter Chicken',
        'Butter Chicken, also known as Murgh Makhani, is a rich and creamy North Indian dish made with marinated chicken cooked in a spiced tomato-based gravy enriched with butter and cream. It is one of the most popular Indian curries worldwide.',
        'assets/nv.jpg',
        'Step1: Marinate Chicken: Mix chicken pieces with yogurt, ginger-garlic, spices, salt, and lemon juice. Marinate for at least 30 minutes (or longer, refrigerated).\nStep 2: Cook Chicken (Partially): Lightly pan-fry or grill the marinated chicken until partly cooked and slightly browned. Set aside.\n Step 3:Prepare Gravy Base: In a pot, cook chopped onions until soft. Add ginger-garlic paste, then chopped tomatoes, cashews, and a few basic spices. Cook until tomatoes are mushy.\nStep 4: Blend Gravy: Let the tomato-onion mixture cool slightly, then blend it into a smooth puree. Strain for a smoother gravy if desired.\n Step5: Simmer Gravy: Return the strained puree to the pot. Add more butter, red chili powder, and other main spices (coriander, turmeric, garam masala, kasoori methi). Simmer for 10-15 minutes until it thickens and oil\nStep 6: Add Chicken & Cream: Add the partially cooked chicken pieces to the gravy. Stir in cream. Simmer for another 5-10 minutes until chicken is cooked through and gravy is well combined.\nStep 7: Serve: Garnish with fresh coriander. Serve hot with Naan, Roti, or rice.',
        'Chicken: 500g, boneless, cut into pieces (thigh or breast).\nMarinade: Yogurt, ginger-garlic paste, red chili powder, turmeric, garam masala, salt, lemon juice.\nGravy Base: Tomatoes (fresh or canned puree), onion, ginger-garlic paste, cashews (for richness), green chilies.\nSpices: Red chili powder, turmeric, coriander powder, garam masala, fenugreek leaves (kasoori methi).\nRichness: Butter, cream.\nGarnish: Fresh coriander leaves.',
        'assets/nvb.jpg',
      ),
      Recipe(
        'assets/nv3.jpg',
        'Chicken Curry',
        'Chicken Curry is a flavorful and aromatic dish made by cooking chicken pieces in a spiced gravy. It is a versatile dish found in various regional styles across India and other parts of Asia, with variations in ingredients and spice levels.',
        'assets/nv4.jpg',
        'Step 1. Prepare Chicken: Wash and pat dry chicken pieces. Marinate lightly with a pinch of turmeric and salt if desired.\n Step 2. Sauté Aromatics: Heat oil/ghee in a pot. Add whole spices. Then add chopped/pureed onions and sauté until golden brown. Add ginger-garlic paste and cook for a minute.\n Step 3. Cook Tomatoes & Spices: Add chopped/pureed tomatoes and cook until they break down and oil separates. Add all the powdered spices (turmeric, chili, coriander,ginger coriander, cumin) and a splash of water to prevent burning. Cook the spices for a few minutes.\nStep 4. Add Chicken: Add the chicken pieces to the pot. Mix well with the  (masala - spice mix). Cook for 5-7 minutes until chicken changes color.\nStep 5. Simmer: Add enough water for the desired gravy consistency. Bring to a boil, then reduce heat, cover, and simmer for 20-30 minutes (or until chicken is tender and cooked through).\nStep 6. Finish: Stir in garam masala. Garnish with fresh coriander.\n Step 7. Serve: Hot with Rice, Roti, or Naan.',
        'Chicken: 500g, bone-in or boneless, cut into pieces.\nOnions: 2-3 medium, finely chopped or pureed.\nTomatoes: 2-3 medium, chopped or pureed.\nGinger-Garlic Paste: 1-2 tbsp.\nSpices: Turmeric powder, red chili powder, coriander powder cumin powder garam masala, whole spices (cinnamon, cloves, cardamom, bay leaf).\nOil/Ghee: For cooking.\nWater: As needed for gravy.\nGarnish: Fresh coriander leaves.',
        'assets/nvb.jpg',
      ),
      Recipe(
        'assets/nv5.jpg',
        'Fish Fry',
        'Fish Fry is a popular dish made by marinating fish in spices and shallow or deep-frying it until crisp and golden. It is enjoyed in various regional cuisines across India and around the world, often as a snack, appetizer, or side dish.',
        'assets/nv6.jpg',
        'Step 1. Prepare Fish: Wash fish pieces thoroughly and pat dry. Make a few slits on the fish for better marinade absorption.\nStep 2. Make Marinade: In a bowl, mix ginger-garlic paste, all the powdered spices, lemon juice,salt, and a little rice flour/corn flour with a splash of water to make a thick paste.\nStep 3.Marinate Fish: Apply the marinade evenly on all fish pieces, coating them well. Marinate for at least 30 minutes (or longer, refrigerated).\n Step 4. Heat Oil: Heat oil in a pan for shallow or deep frying.\n Step 5. Fry Fish: Carefully place marinated fish pieces in the hot oil. Fry on medium heat until golden brown and crispy on both sides, and cooked through (time varies by fish thickness, usually 3-5 minutes per side).\nStep 6. Drain & Serve: Remove fried fish and drain excess oil on paper towels. Serve hot with lemon wedges.',
        'Fish: 500g, cleaned and cut into steaks or fillets (e.g., Kingfish, Pomfret, Salmon).\nMarinade: Ginger-garlic paste, red chili powder, turmeric powder, coriander powder, cumin powder, black pepper powder, lemon juice, salt, rice flour/corn flour (for crispiness).\nOil: For frying.\nOptional: Curry leaves, green chilies (for flavor while frying).',
        'assets/nvb.jpg',
      ),
      Recipe(
        'assets/nv7.jpg',
        'Mutton Rogan Josh',
        'Mutton Rogan Josh is a traditional Kashmiri curry made with tender mutton (goat meat or lamb) cooked in a rich, aromatic gravy. The dish is known for its deep red color, intense flavor, and use of warming spices.',
        'assets/nv8.jpg',
        'Step 1. Brown Mutton: Heat oil/ghee in a heavy-bottomed pot. Add whole spices. Add mutton pieces and brown them on all sides. Remove mutton and set aside.\nStep 2. Sauté Aromatics: In the same oil, add sliced onions and sauté until light brown. Add ginger-garlic paste and cook for a minute.\n Step 3. Cook Spices: Lower the heat. Add Kashmiri red chili powder (mixed with a little water to form a paste) and cook for a minute to release color. Add fennel powder, ginger powder, and a pinch of turmeric.\nStep 4. Add Yogurt: Turn off the heat. Add whisked yogurt gradually, stirring continuously to prevent curdling. Turn heat back on low.\nStep 5. Add Mutton & Simmer: Return the browned mutton to the pot. Mix well. Add enough water to cover the mutton.\nStep 6. Slow Cook: Bring to a boil, then reduce heat to low, cover, and simmer slowly for 1-1.5 hours (or until mutton is very tender), stirring\nStep 7. Finish: Adjust salt. Stir in garam masala.\nStep 8. Serve:  Garnish and serve hot with Rice or Naan.',
        'Mutton/Lamb: 500g, bone-in, cut into curry pieces.\nOnions: 2 medium, thinly sliced or paste.\nGinger-Garlic Paste: 1-2 tbsp.\nYogurt: 1½ cup, whisked (plain, full-fat).\nSpices: Kashmiri red chili powder (for color and mild heat), fennel powder (saunf), ginger powder (saunth), turmeric (pinch), garam masala, whole spices (cinnamon, cardamom, cloves, bay leaf).\nOil/Ghee: For cooking.\nWater: As needed.\nGarnish: Fresh coriander leaves or ginger juliennes.',
        'assets/nvb.jpg',
      ),
      Recipe(
        'assets/nv9.jpg',
        'Egg Curry',
        'Egg Curry is a flavorful and protein-rich dish made by simmering boiled eggs in a spiced gravy. It is a popular vegetarian alternative to meat curries in Indian cuisine and is known for its rich taste and versatility.',
        'assets/nv10.jpg',
        'Step 1. Prepare Eggs: Hard boil the eggs, peel them, and make a few slits on the white with a knife to allow gravy to seep in. You can also lightly pan-fry them for a golden exterior (optional).\nStep 2. Sauté Aromatics: Heat oil/ghee in a pan. Add whole spices (if using). Add chopped/pureed onions and sauté until golden brown. Add ginger-garlic paste and cook for a minute.\nStep 3. Cook Tomatoes & Spices: Add chopped/pureed tomatoes and cook until they break down and oil separates. Add all the powdered spices (turmeric, chili, coriander, cumin) and a splash of water to prevent burning. Cook spices for a few minutes.\nStep 4. Add Water & Simmer: Add enough water to create your desired gravy consistency. Bring the gravy to a simmer. Adjust salt.\nStep5. Add Eggs: Gently add the boiled eggs to the simmering gravy.\nStep6. Cook Together: Cover and simmer for 5-10 minutes to allow the eggs to absorb the flavors.\nStep 7. Finish: Stir in garam masala. Garnish with fresh coriander.\nStep 8. Serve: Hot with Rice or Roti.',
        'Eggs: 4-6, hard-boiled and peeled.\nOnions: 2 medium, finely chopped or pureed.\nTomatoes: 2 medium, finely chopped or pureed.\nGinger-Garlic Paste: 1 tbsp.\nSpices: Turmeric powder, red chili powder, coriander powder, cumin powder, garam masala, whole spices (optional: bay leaf, cardamom).\nOil/Ghee: For cooking.\nWater: As needed for gravy.',
        'assets/nvb.jpg',
      ),
    ];
    final List<Recipe> recipes3 = [
      Recipe(
        'assets/r1.jpg',
        'chapati',
        'Chapati is a soft, unleavened Indian flatbread made from whole wheat flour, water, and salt, cooked on a hot griddle until lightly browned and puffed.',
        'assets/r2.jpg',
        'Step 1. Prepare Dough: Mix whole wheat flour, salt, and water to form a soft, pliable dough. Knead well and let it rest.\nStep 2. Roll & Shape: Divide the dough into small balls, flatten them, and roll each into a thin, even circle.\nStep 3. Cook on Griddle: Cook each chapati on a hot tawa (griddle) until light brown spots appear on both sides and it puffs up',
        'Whole wheat flour (atta),\nwater,\nand a pinch of salt.\nA little oil/ghee for cooking.',
        'assets/rb.jpg',
      ),
      Recipe(
        'assets/r3.jpg',
        'paratha',
        'Paratha is a flaky, layered Indian flatbread made by rolling whole wheat dough with oil or ghee, sometimes stuffed with veggies or spices, and cooked on a griddle until golden and crispy.',
        'assets/r4.jpg',
        'Step 1. Prepare Dough & Fill (Optional): Make a soft dough similar to chapati. If making stuffed parathas, enclose a spiced filling within a dough ball.\nStep 2. Roll & Flatten: Roll the dough ball (plain or stuffed) into a flat, round or triangular shape, using a little dry flour to prevent sticking.\nStep 3. Pan Fry: Cook the paratha on a hot tawa with oil or ghee until golden brown and crispy spots appear on both sides.',
        'Whole wheat flour (atta),\nwater, \nsalt,\nand oil/ghee for kneading and frying.\nOptional fillings like mashed potatoes or paneer',
        'assets/rb.jpg',
      ),
      Recipe(
        'assets/r5.jpg',
        'naaan',
        'Naan is a soft, leavened Indian flatbread made with refined flour and yogurt, traditionally cooked in a tandoor, often brushed with butter or garlic.',
        'assets/r6.jpg',
        'Step1. Prepare Dough: Mix flour, yeast (or leavening agents), sugar, salt, yogurt, and warm milk/water to form a soft, slightly sticky dough. Knead and let it rise.\nStep 2. Shape & Stretch: Divide the risen dough into portions. Roll or stretch each portion into an elongated or teardrop shape.\nStep 3. Cook High Heat: Cook naans in a very hot tandoor (traditional) or on a hot cast iron griddle, or in a very hot oven, until bubbly and lightly charred.',
        'All-purpose flour, yeast (or baking powder/soda), \nyogurt, \nsugar, \nsalt, \nmilk/water, and oil/ghee.',
        'assets/rb.jpg',
      ),
      Recipe(
        'assets/r7.jpg',
        'poori',
        'Poori is a deep-fried Indian bread made from whole wheat dough, rolled into small circles, and puffed up to a golden, soft, and crispy texture.',
        'assets/r8.jpg',
        'Step 1. Prepare Stiff Dough: Combine flour, salt, and just enough water to form a firm, stiff dough. Knead well and let it rest briefly.\nStep 2 . Roll Small Discs: Divide the dough into small, equal portions. Roll each portion into a small, thick disc.\nStep 3. Deep Fry: Heat oil in a deep pan until very hot. Carefully slide each rolled poori into the hot oil, pressing gently to make it puff up, then flip and fry until golden brown on both sides.',
        'Whole wheat flour (atta) or all-purpose flour,\nwater,\nsalt, and m\noil for deep frying.',
        'assets/rb.jpg',
      ),
      Recipe(
        'assets/r9.jpg',
        'thepla',
        'Thepla is a spiced Gujarati flatbread made from whole wheat flour mixed with fenugreek leaves (methi), yogurt, and spices, cooked on a griddle until soft and golden.',
        'assets/r10.jpg',
        'Step 1. Prepare Spiced Dough: Combine whole wheat flour with finely chopped fenugreek leaves, ginger-garlic-chili paste, yogurt, all the dry spices, and a little oil/ghee. Knead into a soft, pliable dough using minimal water if needed.\nStep 2. Roll Thin Discs: Divide the dough into small balls. Roll each ball into a thin, round disc, using a little dry flour if necessary.\nStep 3. Cook on Griddle: Cook each thepla on a hot tawa with a little oil or ghee until golden brown spots appear on both sides, pressing gently to ensure even cooking.',
        'Whole wheat flour,\nfenugreek \nleaves (fresh or dried), \nginger-garlic-green chili paste, \nyogurt,\nturmeric, \nred chili powder,\ncumin-coriander powder, and \noil/ghee.',
        'assets/rb.jpg',
      ),
    ];
    final List<Recipe> recipes4 = [
      Recipe(
        'assets/s1.jpg',
        'sprinrolls',
        'Spring rolls are thin pastry wrappers filled with a mix of vegetables and/or meat, rolled tightly, and deep-fried until crispy and golden.',
        'assets/s2.jpg',
        'Step 1: Make Filling: Heat oil in a pan. Stir-fry garlic, ginger, onion, and all vegetables until tender-crisp. Add soy sauce, vinegar, pepper, salt. Cool completely.\nStep 2: Assemble Rolls: Lay out a wrapper. Place filling at one corner. Fold the bottom corner over, then fold in the sides, and roll tightly. Seal the end with flour paste.\nStep 3: Fry Rolls: Heat oil (medium-high). Fry spring rolls until golden brown and crispy. Drain.\nStep 4. Serve: Hot with dipping sauce.',
        'Wrappers: Spring roll wrappers (store-bought).\nFilling: Shredded mixed vegetables (cabbage, carrot, bell pepper), onion, garlic, ginger, soy sauce, vinegar, black pepper, salt, oil. (Optional: cooked noodles or chicken).\nSealing: Flour paste (flour + water).\nFrying: Oil.',
        'assets/ssb.jpg',
      ),
      Recipe(
        'assets/s3.jpg',
        'chicken65🐔',
        'Chicken 65 is a spicy, deep-fried South Indian chicken snack marinated with yogurt, red chili, and aromatic spices, known for its crispy texture and bold flavors.',
        'assets/s4.jpg',
        'Step 1: Marinate Chicken: Mix chicken pieces with all marinade ingredients. Let sit for at least 30 minutes.\nStep 2:Deep Fry: Heat oil (medium-high). Fry marinated chicken pieces until golden brown and cooked through. Drain.\nStep 3: Tempering (Optional): In a small pan, heat oil, add mustard seeds, curry leaves, chilies, ginger-garlic. Sauté. Add fried chicken and toss.Step 4: Serve: Hot as an appetizer.',
        'Chicken: Boneless chicken, cut into small pieces.\nMarinade: Ginger-garlic paste, chili powder, turmeric, cumin, coriander, black pepper, curry leaves, green chilies, lemon juice, egg white (optional), cornstarch, rice flour, salt, red food color (optional).\nFrying: Oil.\nTempering (Optional): Oil, mustard seeds, curry leaves, green chilies, ginger-garlic.',
        'assets/ssb.jpg',
      ),
      Recipe(
        'assets/s5.jpg',
        'samosa',
        'Samosa is a crispy, deep-fried pastry filled with a spicy mixture of mashed potatoes, peas, and spices, wrapped in a flour-based dough and shaped into triangles before frying.',
        'assets/s6.jpg',
        'Step1:Prepare the Dough:In a large bowl, combine flour, ajwain, and salt.Add oil/ghee and rub it into the flour until the mixture resembles breadcrumbs.Gradually add water and knead into a firm, smooth dough. Cover with a damp cloth and let it rest for 20-30 minutes.\nStep2:Prepare the Filling:Heat oil in a pan. Add cumin seeds and fennel seeds; let them splutter.Add ginger-garlic paste and chopped green chilies. Sauté for a minute until aromatic.Add green peas and cook for 2-3 minutes.Add turmeric powder, coriander powder, cumin powder, garam masala, amchur, and salt. Sauté for 1 minute.Add the coarsely mashed potatoes.Mixwell, ensuring all spices are evenly distributed. Cook for 3-5 minutes, mashing any large potato chunks.Stir in fresh coriander leaves. Let the filling cool completely.\nStep 3: Shape the Samosas:Divide the dough into equal portions (lemon-sized). Roll each portion into an oval shape (approx. 6-7 inches long).Cut the oval into two halves to form two semi-circles.Take one semi-circle. Apply water along the straight edge. Fold the straight edge over itself to form a cone shape, pressing the seam firmly to seal.\n4. Fry the Samosas:Heat oil for deep frying in a Kadai or deep pan on medium-low heat. The oil should not be too hot, as this will cook the outside too quickly and leave the inside raw.\nStep 5:Serve:Serve hot with green chutney (coriander-mint chutney) and sweet tamarind chutney.',
        'All-purpose flour (maida): 2 cups\nCarom seeds (ajwain): 1½ tsp\nSalt: 1½ tsp\nOil or ghee: 1¼ cup\nWater: as needed for kneading\nFor the Potato Filling (Aloo Samosa):Potatoes: 3-4 medium, boiled, peeled, and mashed coarsely\nGreen peas: 1½ cup (fresh or frozen)\nGinger-garlic paste: 1 tsp\nGreen chilies: 1-2, finely chopped\nCumin seeds: 1½ tsp\nCoriander powder: 1 tsp\nGaram masala: 1½ tsp\nTurmeric powder: ¼ tsp\nSalt: to taste\nFresh coriander leaves: 2 tbsp, chopped\nOil: 2 tbsp (for tempering)',
        'assets/ssb.jpg',
      ),
      Recipe(
        'assets/s7.jpg',
        'vegcutlet',
        'Veg cutlet is a crunchy snack made from a mix of boiled vegetables, mashed potatoes, and spices, shaped into patties, coated with breadcrumbs, and shallow or deep-fried until golden brown.',
        'assets/s8.jpg',
        'Step 1:Mix Veggies: Combine mashed vegetables, soaked bread, ginger-garlic, chilies, onion, spices, salt, and coriander. Mix well.Step 2: Shape Cutlets: Form small patties or desired shapes from the mixture.\nStep3: Coat: Roll each cutlet in breadcrumbs until fully coated.\nStep4: Chill (Optional): Refrigerate for 20-30 mins to firm up.\nStep 5: Fry Cutlets: Heat oil (medium). Fry cutlets until golden brown and crispy on both sides.\nStep 6:Serve: Hot with ketchup or chutney.',
        'Mixture: Boiled & mashed mixed vegetables (potato, carrot, peas, etc.)\nsoaked bread (or breadcrumbs)\nginger-garlic\ngreen chilies\nonion (optional),\nspices (chili, turmeric, cumin\ngaram masala, amchur)\nsalt\ncoriander leaves.\nCoating: Breadcrumbs.\nFrying: Oil.',
        'assets/ssb.jpg',
      ),
      Recipe(
        'assets/s9.jpg',
        'pakoda',
        'Pakoda is a crispy Indian snack made by coating sliced vegetables (like onions, potatoes, or spinach) in a spiced gram flour batter and deep-frying until golden and crunchy.',
        'assets/s10.jpg',
        'Step 1: Prepare Veggies: Slice/chop chosen vegetables.\nstep 2. Make Batter: Mix chickpea flour, rice flour, spices, ginger-garlic, chilies, salt, and water to make a thick batter. Add coriander leaves.\nStep3: Coat Veggies: Add vegetables to the batter and mix well.\nStep 4:Fry Pakodas: Heat oil (medium-high). Drop spoonfuls of batter-coated veggies into hot oil.\n5. Cook: Fry until golden and crispy. Drain excess oil.\n6. Serve: Hot with chutney or ketchup.',
        'Vegetables: Sliced/chopped vegetables (onion, potato, spinach, etc.).\nBatter: Chickpea flour (besan), rice flour (optional), ginger-garlic, green chilies, spices (chili, turmeric, cumin, carom seeds, hing), salt, water, coriander leaves.\nFrying: Oil.',
        'assets/ssb.jpg',
      ),
    ];
    final List<Recipe> recipes5 = [
      Recipe(
        'assets/d1.jpg',
        'gulab jamunn',
        'Gulab Jamun is a classic Indian dessert made from milk powder dough, shaped into balls, deep-fried until golden, and soaked in a fragrant sugar syrup flavored with cardamom and rose water.',
        'assets/d1.jpg',
        'Step 1: Make Syrup: Boil sugar, water, cardamom. Simmer until slightly sticky. Add rose water. Keep warm.\nStep 2: Make Dough: Knead khoya/milk powder, flour, baking soda (and milk if using powder) gently into a smooth, crack-free dough.\nStep 3: Shape Balls: Roll small, smooth balls from the dough.\nStep 4. Fry Jamuns: Heat ghee/oil (very low heat). Fry jamun balls slowly until dark golden brown and cooked through.\nStep 5. Soak: Immediately put hot fried jamuns into the warm sugar syrup. Let soak until they swell up.\nStep 6. Serve: Warm or chilled.',
        'Jamuns: Khoya (milk solids) or Milk powder, flour, baking soda, milk (if using powder).\nSyrup: Sugar, water, cardamom, rose water, saffron (optional).\nFrying: Ghee or oil.',
        'assets/db.jpg',
      ),
      Recipe(
        'assets/d6.jpg',
        'Rasgulla',
        'payasam is a refreshing traditional Indian drink made by blending yogurt with water, sugar or salt, and optional flavors like cardamom, rose, or fruit.',
        'assets/d7.jpg',
        'Step 1: Make Chhena: Boil milk, add lemon juice to curdle. Strain curdled milk through cloth. Rinse and squeeze out excess water.\nStep 2: Knead Chhena: Knead the chhena very well (8-10 mins) until smooth and soft.\n Step 3: Shape Balls: Roll small, smooth, crack-free balls from the chhena.\nStep 4. Make Syrup: In a large pot, boil sugar, water and cardamom.\n Step 5. Cook Rasgullas: Gently drop chhena balls into the vigorously boiling syrup. Cover and cook (high heat) for 15-20 minutes until they swell and become spongy.\nStep 6:Cool & Serve: Let them cool completely in the syrup. Serve chilled.',
        'Chhena (Cheese): Full-fat milk, lemon juice/vinegar (for curdling).\nSyrup: Sugar, water, cardamom',
        'assets/db.jpg',
      ),
      Recipe(
        'assets/d4.jpg',
        'icecream',
        'Ice cream is made by whipping together cream, milk, and sugar, then flavoring (like vanilla or chocolate) is added. The mixture is chilled and churned until smooth and frozen to set.',
        'assets/d5.jpg',
        'Step 1:Mix Base: Whisk cream, milk, sugar, vanilla, and salt until sugar dissolves.Step 2: Chill: Refrigerate the mixture until very cold (at least 2 hours)\n Step 3: Churn: Pour chilled mix into a frozen ice cream maker bowl. Churn until it reaches soft-serve consistency.\nStep 4: Freeze: Transfer to a container and freeze until firm.\nStep 5: Serve: Scoop and enjoy.',
        'Base: Heavy cream, whole milk, sugar, vanilla extract, pinch of salt.\nNo-Churn Option: Heavy cream, sweetened condensed milk, vanilla extract',
        'assets/db.jpg',
      ),
      Recipe(
        'assets/d2.jpg',
        'halwa',
        'Halwa is a rich, sweet dish made by roasting flour (like semolina or wheat) or grated vegetables (like carrot) in ghee, then cooking it with sugar, water or milk, and garnishing with nuts and cardamom.',
        'assets/d3.jpg',
        'Step 1: Roast Sooji: Heat ghee. Roast nuts/raisins, then remove. Add sooji and roast in the same ghee until golden and fragrant.\nStep 2:Boil Water: In a separate pot, boil water with sugar and cardamom.\nStep 3: Combine & Cook: Slowly pour hot sugar water into roasted sooji while stirring constantly. Cook until water is absorbed and halwa thickens.\nStep 4:Serve: Hot, garnished with nuts.',
        'Semolina (sooji)\nGhee\nSugar\nWater\nFlavorings: Cardamom, nuts, raisins (optional).',
        'assets/db.jpg',
      ),
      Recipe(
        'assets/d8.jpg',
        'kheer',
        'Kheer is a creamy Indian rice pudding made by simmering rice in milk with sugar, flavored with cardamom, and garnished with nuts and raisins.',
        'assets/d9.jpg',
        'Step 1: Cook Rice & Milk: In a heavy pot, bring milk to a boil. Add soaked rice.\nStep 2:Simmer: Reduce heat to low. Cook, stirring often, until rice is very soft and milk thickens to a creamy pudding.\nStep 3. Add Sweeteners & Flavor: Add sugarcardamom,saffron (if using), nuts, and raisins. Cook for a few more minutes until sugar dissolves.\nStep 4. Serve: Warm or chilled.',
        'Rice: Washed & soaked.\nMilk: Full-fat.\nSugar: To taste.\nFlavorings: Cardamom powder, saffron (optional), chopped nuts, raisins (optional)',
        'assets/db.jpg',
      ),
    ];
    final List<Recipe> recipes6 = [
      Recipe(
        'assets/b1.jpg',
        'filter cofee',
        'Filter coffee is a South Indian beverage made by brewing finely ground coffee in a metal filter, then mixing the strong decoction with hot milk and sugar for a rich, aromatic drink.',
        'assets/b2.jpg',
        'Step 1:Prepare the filter: Place the top chamber of the filter over the bottom chamber. Add the coffee powder to the top chamber. Gently tap it to level the powder, but do not press it down.\nStep 2:Pour hot water: Place the plunger (disk with a handle) on top of the coffee powder. Slowly pour the hot water (just off the boil) over the plunger.\nStep3 :Extract decoction: Cover the filter and let the coffee decoction drip slowly into the bottom chamber. This process can take 15-30 minutes, or even longer, depending on the coffee grind and filter.\nStep 4:Heat milk: While the decoction is dripping, heat the milk in a separate saucepan until its very hot but not boiling.\nStep 5:Combine and froth: Once the decoction is ready, in a traditional South Indian coffee "dabara" and "tumbler" set (or two steel tumblers), combine the desired amount of hot milk, coffee decoction, and sugar.\nStep 6:Froth the coffee: Pour the mixture back and forth between the two tumblers from a height. This process aerates the coffee, creating a frothy top layer and cooling it to drinking temperature. Repeat several times till funth\nStep 7: Serve: Serve the frothy filter coffee hot.',
        'Coarsely ground dark roasted coffee powder: 2-3 tbsp (specifically for filter coffee)\nHot water: 1 cup\nMilk: 34 - 1 cup (full-fat milk is traditionally preferred)\nSugar: 1-2 tsp (or to taste)',
        'assets/la.jpg',
      ),
      Recipe(
        'assets/b3.jpg',
        'Lassi',
        'Lassi is a refreshing traditional Indian drink made by blending yogurt with water, sugar or salt, and optional flavors like cardamom, rose, or fruit.',
        'assets/b4.jpg',
        'Step 1:Prepare the base: In a blender or a large bowl, combine the plain yogurt and water/milk.\nStep2: Add flavorings (Sweet Lassi): If making sweet lassi, add sugar (start with 2-3 tablespoons and adjust to taste), and optional flavorings like a pinch of cardamom powder, a few drops of rose water, or chopped fruit.\nStep 3: Add flavorings (Savory Lassi): If making savory lassi, add salt (start with 1½ teaspoon and adjust to taste), roasted cumin powder, and optional black salt or chopped mint leaves.\nStep 4: Blend/Whisk: Blend the mixture until smooth and frothy. If using a hand whisk, whisk vigorously until well combined and frothy.\nStep 5: Chill and Serve: Pour the lassi into glasses.\nFor sweet lassi, you can garnish with a few saffron strands or chopped nuts. For savory lassi, a sprinkle of roasted cumin powder or a mint leaf. Serve chilled.',
        'Plain yogurt (dahi): 1 cup (full-fat or low-fat)\nWater or milk: 1½ cup (for desired consistency)\nSugar or salt: To taste (sugar for sweet lassi, salt for savory)\nOptional for Sweet Lassi: Cardamom powder, rose water, fruit (mango, banana)\nsaffronOptional for Savory Lassi: Roasted cumin powder, black salt, mint leaves',
        'assets/la.jpg',
      ),
      Recipe(
        'assets/b5.jpg',
        'smoothies',
        'Smoothies are thick, creamy drinks made by blending fruits (and sometimes vegetables) with yogurt, milk, or juice, often sweetened and served chilled.',
        'assets/b6.jpg',
        'Step 1: Prepare ingredients: wash and chop any fresh fruits or vegetables. If using frozen fruit, no chopping is  usually needed.\nStep 2:Add liquids first: Pour the liquid base into the blender jar first. This helps the blades move more easily.\nStep3: Add fruits/vegetables: Add the fruits and vegetables to the blender.\nStep 4:Add boosters (optional): Add any desired boosters like protein powder, seeds, nut butter, or sweeteners.\nStep 5: Blend: Secure the lid on the blender and blend on high speed until completely smooth and creamy. If the mixture is too thick, add a little more liquid. If its too thin, add a little more fruit or ice.\nStep 6: Adjust consistency/sweetness: Taste and adjust for sweetness or consistency as needed. Add more liquid to thin or more frozen fruit/ice to thicken. Add more sweetener if desired.\nStep 7: Serve immediately the smoothie',
        'Main Ingredients (Varies widely, heres a general guide):Fruit: 1-2 cups (fresh or frozen) - e.g., banana, berries, mango, pineapple, spinach\nLiquid Base: 1/2½ 1 cup e.g., milk (dairy or non-dairy like almond, soy, oat), water, coconut water, yogurt, fruit juice\nOptional Boosters: Protein powder, chia seeds, flax seeds, nut butter, oats, honey, maple syrup, spices (cinnamon, ginger)',
        'assets/la.jpg',
      ),
      Recipe(
        'assets/b7.jpg',
        'masalachaii',
        'Masala chai is a spiced Indian tea made by brewing black tea with milk, sugar, and aromatic spices like ginger, cardamom, cloves, and cinnamon.',
        'assets/b8.jpg',
        'Step 1:Prepare spices: Lightly crush the ginger and whole spices (cardamom, cloves, cinnamon, peppercorns if using) using a mortar and pestle.\nStep 2: Boil water and spices: In a saucepan, bring water to a boil. Add the crushed ginger and whole spices. Let it simmer for 2-3 minutes to allow the flavors to infuse.\nStep3 :Add tea leaves: Add the black tea leaves to the simmering water. Continue to boil for another 1-2 minutes until the tea decoction darkens.\nStep 4: Add milk and sugar: Pour in the milk and add sugar. Bring the mixture to a boil again.\nStep 5: Simmer: Reduce the heat and let it simmer for 2-3 minutes, stirring occasionally, until the chai develops a rich color and aroma. Be careful not to let it boil over.\nStep 6: Strain and Serve: Place a fine-mesh strainer over a cup. Pour the chai through the strainer to catch the tea leaves and spices. Serve hot.',
        'Water: 1 cup\nMilk: 1/2-3½ cup (dairy or non-dairy)\nBlack tea leaves: 1-2 tsp (strong Indian black tea like Assam or Darjeeling)\nSugar: 1-2 tsp (or to taste)\nFresh ginger: 1½ inch piece, crushed\nWhole spices: 2-3 green cardamom pods (crushed)\n 1-2 cloves\n A small piece of cinnamon stick\n S few black peppercorns (optional, crushed)',
        'assets/la.jpg',
      ),
      Recipe(
        'assets/b8.jpg',
        'chaii',
        ' chai is a spiced Indian tea made by brewing black tea with milk, sugar, and aromatic spices like ginger, cardamom, cloves, and cinnamon.',
        'assets/b7.jpg',
        'Step 1:Prepare spices: Lightly crush the ginger and whole spices (cardamom, cloves, cinnamon, peppercorns if using) using a mortar and pestle.\nStep 2: Boil water and spices: In a saucepan, bring water to a boil. Add the crushed ginger and whole spices. Let it simmer for 2-3 minutes to allow the flavors to infuse.\nStep3 :Add tea leaves: Add the black tea leaves to the simmering water. Continue to boil for another 1-2 minutes until the tea decoction darkens.\nStep 4: Add milk and sugar: Pour in the milk and add sugar. Bring the mixture to a boil again.\nStep 5: Simmer: Reduce the heat and let it simmer for 2-3 minutes, stirring occasionally, until the chai develops a rich color and aroma. Be careful not to let it boil over.\nStep 6: Strain and Serve: Place a fine-mesh strainer over a cup. Pour the chai through the strainer to catch the tea leaves and spices. Serve hot.',
        '1 cup\nMilk: 1/2-3½ cup (dairy or non-dairy)\nBlack tea leaves: 1-2 tsp (strong Indian black tea like Assam or Darjeeling)\nSugar: 1-2 tsp (or to taste)\nFresh ginger: 1½ inch piece, crushed\nWhole spices: 2-3 green cardamom pods (crushed)\n 1-2 cloves\n A small piece of cinnamon stick\n S few black peppercorns (optional, crushed)',
        'assets/la.jpg',
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF4E342E),
        centerTitle: true,
        title: const Text(
          'Hello Hungry!',
          style: TextStyle(
            color: Color(0xFFFFF8E1),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {},
          ),
          const CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.person, color: Colors.black),
          ),
          const SizedBox(width: 10),
        ],

        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(45),
          child: Padding(
            padding: const EdgeInsets.only(left: 12, right: 12, bottom: 8),
            child: SizedBox(
              height: 36,
              child: TextField(
                controller: searchController,
                onChanged: (val) {
                  setState(() {
                    searchtext = val;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search for items...',
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(Icons.search, size: 20),
                ),
              ),
            ),
          ),
        ),
      ),
      backgroundColor: Color(0xFFD7CCC8),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child:
            searchtext.isEmpty
                ? GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1,
                  children: [
                    // =======================Card 1=================================
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => CategoryScreen(recipes: recipes2),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 10,
                        shadowColor: const Color.fromARGB(255, 8, 8, 8),
                        color: Color(0xFF4E342E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(15),
                                ),
                                child: Image.asset(
                                  'assets/nv.jpg',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.all(6.0),
                              child: Text(
                                "Non-Veg Dishes",
                                style: TextStyle(
                                  color: Color(0xFFFFF8E1),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // ==============================Card 2==========================
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => CategoryScreen(recipes: recipes),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 10,
                        color: Color(0xFF4E342E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(15),
                                ),
                                child: Image.asset(
                                  'assets/vd.jpg',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.all(6.0),
                              child: Text(
                                "Veg Dishes",
                                style: TextStyle(
                                  color: Color(0xFFFFF8E1),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // ============Card 3==========================================
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => CategoryScreen(recipes: recipes3),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 10,
                        color: Color(0xFF4E342E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(15),
                                ),
                                child: Image.asset(
                                  'assets/br.jpg',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.all(6.0),
                              child: Text(
                                "Breads & Rotis",
                                style: TextStyle(
                                  color: Color(0xFFFFF8E1),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // ========================Card 4=============================
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => CategoryScreen(recipes: recipes4),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 10,
                        color: Color(0xFF4E342E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(15),
                                ),
                                child: Image.asset(
                                  'assets/ss.jpg',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.all(6.0),
                              child: Text(
                                "Starters and Snacks",
                                style: TextStyle(
                                  color: Color(0xFFFFF8E1),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // =================Card 5=====================================
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => CategoryScreen(recipes: recipes5),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 10,
                        color: Color(0xFF4E342E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(15),
                                ),
                                child: Image.asset(
                                  'assets/ds.jpg',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.all(6.0),
                              child: Text(
                                "Desserts & Sweets",
                                style: TextStyle(
                                  color: Color(0xFFFFF8E1),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // ==========================Card 6==============================
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => CategoryScreen(recipes: recipes6),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 10,
                        color: Color(0xFF4E342E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(15),
                                ),
                                child: Image.asset(
                                  'assets/b.jpg',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.all(6.0),
                              child: Text(
                                "Beverages",
                                style: TextStyle(
                                  color: Color(0xFFFFF8E1),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
                : ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final cat = filtered[index];
                    final matchedItems =
                        (cat['items'] as List<String>)
                            .where(
                              (item) => item.toLowerCase().contains(
                                query.toLowerCase(),
                              ),
                            )
                            .toList();

                    return Card(
                      color: const Color.fromARGB(255, 54, 58, 67),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ExpansionTile(
                        title: Text(
                          cat['title'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        children:
                            matchedItems
                                .map(
                                  (item) => ListTile(
                                    title: Text(
                                      item,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                    );
                  },
                ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Color(0xFFFFF8E1),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
        ),
        child: Expanded(
          flex: 3,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.home, color: Color(0xFF4E342E), size: 30),
              ),

              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Favourites(recipes: recipes),
                    ),
                  );
                },
                icon: Icon(Icons.favorite, color: Color(0xFF4E342E), size: 30),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => ProfileScreen(
                            name: 'pravallika',
                            password: '1234',
                            email: '',
                          ),
                    ),
                  );
                },
                icon: Icon(
                  Icons.account_circle,
                  color: Color(0xFF4E342E),
                  size: 30,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
