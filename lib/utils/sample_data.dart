import '../models/product.dart';

const List<String> appCategories = [
  'Apparel',
  'Accessories',
  'Footwear',
  'Jewelry',
];

final List<Product> featuredProducts = [
  Product(
    id: 'editor-choice',
    name: 'Neon Noir Collection',
    category: 'Featured',
    tagline: "Editor's Choice",
    description:
        'An elevated edit of dark avant-garde pieces designed for late-night glamour.',
    price: 1250,
    rating: 4.9,
    reviews: 175,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDAvY0grbuNHrBhv8S4aqTvmaG-sV09i70I-5lrX40kzR1Yc-zb_XgO0LS96Ir4iLFqMsz3TNGfV1EcufH1vG1FOei9MPN2qVchXX_UUfy5sxQyCUc1U7uCIz3HFtShiC9AownCJpz0HtOcjT2COt4noEIlDG-md_5GJMo52P6d4AvuogAsmJ1PrascG9ilaiu4hPEwB2VRgbZaB1IeTZFBZGRkwmrZytTsHW6GTIvV2fIlORnHJsy4NL8obnwD6hGEHwut_GqSU6s',
    tags: ["Editor's Choice", 'New'],
  ),
  Product(
    id: 'chrome-pulse',
    name: 'The Chrome Pulse',
    category: 'Featured',
    tagline: 'New Arrivals',
    description:
        'A futuristic capsule built with reflective textures and nighttime energy.',
    price: 980,
    rating: 4.7,
    reviews: 84,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCUfGOK1oOh44HfNWaMyibM9MATjzgCsk6H0aFPHVNhlM3ErLDrFawhvuz03wZuCvMdwSgwB94YeWWtrQE6BrFId07KuM9wGoolf3WBA96KH8pMno_ZyHpf6O9f2AazxhfvznNTqS8p7bsDAlBVDorzV6UUxJ9yANi8p2F602e-9lgXOxX9DJj71GAJGjvj3bZwxfMA3SaNGXqXoiQQpvwgDKWX8wDT9MTTObEO37VL8XcVIN80io1tfTWkbu57PZQzeZgc5nlakQA',
    tags: ['New Arrivals', 'Capsule'],
  ),
];

final List<Product> curatedProducts = [
  Product(
    id: 'midnight-orbit',
    name: 'Midnight Orbit Stilettos',
    category: 'Apparel',
    tagline: 'Boutique Exclusive',
    description: 'Hyper-detailed high-end stilettos with violet accents.',
    price: 1250,
    rating: 4.9,
    reviews: 14,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBWY9uaxNuzGsNm3V4C_KcF8ZsbtMheJgXlRB6mOcrH-Jn0psXce3DBCLP03_LsRVKc2KTZhVRZcRHkJtvy_kT7ZMyHQi9LyhyhU6F0M9Hgx1cqAJ2QmJSaa94wNDx8MLsSY-2Yzsg5AHCI8o2DS14bWAB-uthUibY5pDmNEMfaABzNXkgjgiV7mNlw_wMNcGXn9OB69ZUo3Uyls58Z_EW6jiO7NJ44w8on7mzZPBmmJLWT9mwlEGEnR1LmR2yAKUYWnTHXSAzWFYw',
    tags: ['Exclusive'],
  ),
  Product(
    id: 'void-clutch',
    name: 'Void Clutch',
    category: 'Accessories',
    tagline: 'Luxury accessory with minimal edge.',
    description: 'Matte black leather clutch with violet silk lining.',
    price: 480,
    rating: 4.8,
    reviews: 93,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBlV_N-aXvc73JKa9oGkQfWOx4N7TiI8BAQ-RWED2f7zuFLVJsLUJtl62qB7BY8ZkO_INxQYY_b4nS67jZXyGdluapESn5X4LH6z0-YMb7NvS65gOsc3ACw4JZd3csJegPpz_07oSfgXzdLlJW9AxXe6MLtKdG0BuCRpvchOYLfzvWCjGsaSgoO4r2wdvindak57j_WrwRN9G5jHCQKWVne3eFJzfYIVO7RaMAYTeqI55Hbb5iR-Ha09btnWK7ek1tD88bjJJJWGL8',
    tags: ['Top Pick'],
  ),
  Product(
    id: 'aura-scarf',
    name: 'Aura Scarf',
    category: 'Jewelry',
    tagline: 'Lightweight editorial statement.',
    description: 'Sheer violet scarf that glows under evening lights.',
    price: 220,
    rating: 4.7,
    reviews: 52,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDyHUnJe0I2A-dAcMfHJGO0cAxZmszFSLlqoAyaJ6rhaS7OnI3EZb9kAI5XngSkE9rRHDzwUSSiQreUOQ1ur7qLqiDX8ZL3b1RzUN6Zc3r3pA9JtC9oZvoi0njsejRZpFPGFRKZmBWdLS22eL4WBj1ASIe8b6Gqt6rRPW8As_vBUG92QPE-gDlK9eiBIq_n1DvfNgll4s3L-kRzQdHsT6MMTcPFVWFabkge-B966jhhrPsqXgjbe_a3UJNCm3mv6b4TO1-JRRPXfnM',
    tags: ['Accessory'],
  ),
];

final List<Product> listingProducts = [
  Product(
    id: 'midnight-silk-slip',
    name: 'Midnight Silk Slip',
    category: 'Vivid Signature',
    tagline: 'High fashion nightwear',
    description:
        'A luxurious slip dress made from silk with dramatic violet tones.',
    price: 42500,
    rating: 4.9,
    reviews: 124,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBY_eY6DFRdWXHKyW-lJ70Pw69z70rXhDGwuZMu96JyVbPKAFGs0wlQAKETliTfVpgO33KJ0JZ3R5ig0THaj-pyEPLtgsejF0X7ejZrzpZfTAelC-C3OXczPwf5J1k7Wru1mTzzjXdObt2Dic7kDMHkUTv0t_K-2uQqsgAAQwBjWq1NFzqV-kZ2wIlPDbkmKXrFevBnvTm7MWMZrmr6audwaePExZjXcbwzdWkHBD5lEXjDG1I0t8aBRlCxWgveKRSezM4N0juLqTM',
    tags: ['Dresses'],
  ),
  Product(
    id: 'noir-wool-blazer',
    name: 'Noir Wool Blazer',
    category: 'Tailored',
    tagline: 'Sharp, structured, refined.',
    description: 'Premium wool blazer cut for midnight silhouettes.',
    price: 89000,
    rating: 4.8,
    reviews: 89,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDPezUscGM4HHoNronUbK-6oLfAiZ-5r3SJnYBI3T4-vOoUtlCO6qBZc3N2UU3R99Hy26RLJpyaA7W7DgsKWSwCpoqH5yUMTQUC47UMwFX5EopJ6si49tlcFBMiwOoVjG7m7iabJFcATf1GJVNjvQ95hpGkKd2noPE9RHpxNtL6xB3RmaF8O9VvQHWuboFOfAE4L2W5AOL5p_Yb3xIm0iFGBgngmosMnsh3l5IPdwyHTAObgrRkRvhHePVHaOZqyY68sJUGBVMbnZ0',
    tags: ['Outerwear'],
  ),
  Product(
    id: 'architectural-overcoat',
    name: 'Architectural Overcoat',
    category: 'Limited Edition',
    tagline: 'Oversized statement coat.',
    description: 'A sculptural coat in midnight black with tailored edges.',
    price: 154000,
    rating: 4.9,
    reviews: 44,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuAL0kUTe-hRuzKWz8NiC5NV-3WCoTb3_VECPO3Uud8TNPg3vEKGHZkGum0oabi9NvdBPsAP3HdUWHaf_gVcXgTwNbkQqZ25MuRRNOVd_rvqlgVtHvhGefyrs6dgF_oDvr3phfbzx_z-48cFtI_3DlDXVRpmVbkD3MIBvDj9eX5xBartaBpMWZO5sYvFRHMZYzqQG1i36fCZS__e-1dORg8VSPvFRcpq3VVhI2JYkinxhk5dZdrkCXnZ5MHl2fLVoZG1X9tBwzW-R80',
    tags: ['Outerwear'],
  ),
  Product(
    id: 'obsidian-clutch',
    name: 'Obsidian Clutch',
    category: 'Accessories',
    tagline: 'Polished minimal leather.',
    description: 'Sleek black clutch with violet hardware detail.',
    price: 65000,
    rating: 5.0,
    reviews: 42,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBRz5jNTjBwDrTN2cMeSX30ROKzX-DtlemChxAw7ZmKoDMTN70lIS_rsuYVhrJ4p7LbLfoqz9nppjC6ZmhcQL6ndN-QewskuRx2asx77U9rdHbip2k_tSe-KhKqPD6Cs4iVTkJ71YUCMfv3f9-vpDDkr5gJciRRO35vZ_8A8D73bvEUAz11oc9dYYHRW8k2uHk0xvr9jd0SXOq1rFeu9nhVapowLl86Orbm4eFuC7RkjX6kTiKg-6a_dAUfECfjg9Fgj2gUQDw8e0Y',
    tags: ['Accessories'],
  ),
  Product(
    id: 'lunar-silver-hoops',
    name: 'Lunar Silver Hoops',
    category: 'Jewelry',
    tagline: 'Statement hoops in metallic.',
    description: 'Sculptural silver hoops with an obsidian finish.',
    price: 18500,
    rating: 4.7,
    reviews: 61,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuB1WgzZH3DfXDTcn7biNFNRffoYxZb9YhWCDdl_61DNkfeYOi6TWDmbKnOaKU2IQuQC8FezK_gXE_HschcBcyupgStCZ354SrOH8vzEvNwqWWesrzC7vjhEkb1uNsVZ8AdhUfkSdsD3Fi7lQ6wwDCwc_t9ByoqP7L0q_VB53_68tvlvQUht3gOd3eT0U5ew8bf16EcSxBWFICt_mpwn75gqzzEeRuRkjeQUcsDL6Bn4oIZQfzrgj4Jh4-y2sSeYwwT-7bGAZWIqtkQ',
    tags: ['Jewelry'],
  ),
  Product(
    id: 'eclipse-pleated-dress',
    name: 'Eclipse Pleated Dress',
    category: 'Occasion',
    tagline: 'Luxurious evening silhouette.',
    description: 'A structured pleated dress with luminous sheen.',
    price: 54000,
    rating: 4.9,
    reviews: 15,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCFXYvOpJNkRX4kKgrAmjd5Kbu7LymaisCIkpkvyHIULSKJertN29LiJys37tqbUf216DFWC1FbbNHT-MU-LipiMIvI235kmiB9WXDtnjLoQUipJMUe-_MRUZZ8EiCSHUmI_C5t_-aRNL8LsZCNe9JnkZVkabg5nzY5vt8sM-9Ouvg4y3FYw7jBV8aYJhwdimDku75FdznnFCv8pGoC6o3MMZIitswi1dMtHDJztDC-QHVDNa9UOQIO_nVpVOm00LfA98UkUH0tr30',
    tags: ['Dresses'],
  ),
];
