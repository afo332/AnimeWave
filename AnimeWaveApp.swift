import SwiftUI
import Combine

@main
struct AnimeWaveApp: App {
    @StateObject private var favorites = FavoritesStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(favorites)
                .preferredColorScheme(.dark)
        }
    }
}

struct Anime: Identifiable, Hashable {
    let id: String
    let title: String
    let romanizedTitle: String
    let description: String
    let genres: [String]
    let rating: Double
    let year: Int
    let episodes: Int
    let status: String
    let duration: String
    let cover: String
    let accent: Color
    let progress: Double?
}

let animeCatalog: [Anime] = [
    Anime(id: "skybound-ronin", title: "رونين السماء", romanizedTitle: "Skybound Ronin", description: "في مدينة معلقة فوق السحب، يعود محارب بلا سيد ليحمي آخر بوابة تربط عالم البشر بمملكة الأرواح.", genres: ["أكشن", "مغامرات", "خيال"], rating: 9.2, year: 2026, episodes: 12, status: "مستمر", duration: "24 دقيقة", cover: "skybound-ronin", accent: .cyan, progress: 0.64),
    Anime(id: "neon-eclipse", title: "كسوف نيون", romanizedTitle: "Neon Eclipse", description: "حين يختفي القمر للمرة السابعة، تكتشف هايا أن أضواء المدينة تخفي رسالة قادمة من المستقبل.", genres: ["غموض", "أكشن", "خيال"], rating: 8.8, year: 2025, episodes: 24, status: "مكتمل", duration: "23 دقيقة", cover: "neon-eclipse", accent: .pink, progress: nil),
    Anime(id: "moonlit-atelier", title: "مشغل ضوء القمر", romanizedTitle: "Moonlit Atelier", description: "فتاة تصنع ذكريات قابلة للّمس في مشغل صغير، وتتعلم أن بعض القصص لا تحتاج إلى نهاية مثالية.", genres: ["دراما", "خيال"], rating: 8.6, year: 2026, episodes: 10, status: "مستمر", duration: "25 دقيقة", cover: "moonlit-atelier", accent: .mint, progress: nil),
    Anime(id: "crimson-circuit", title: "الدائرة القرمزية", romanizedTitle: "Crimson Circuit", description: "فريق من المتسابقين يطارد أسرع مسار في المجرة، لكن الفوز يتطلب كسر القواعد التي صنعتهم.", genres: ["أكشن", "مغامرات"], rating: 8.4, year: 2025, episodes: 13, status: "مكتمل", duration: "22 دقيقة", cover: "crimson-circuit", accent: .orange, progress: nil),
    Anime(id: "spiritbound", title: "رابط الأرواح", romanizedTitle: "Spiritbound", description: "طالب هادئ يسمع أصوات الأرواح في محطة القطار، ثم يجد نفسه مسؤولًا عن حمايتها من صياد مجهول.", genres: ["دراما", "غموض", "خيال"], rating: 8.9, year: 2024, episodes: 26, status: "مكتمل", duration: "24 دقيقة", cover: "spiritbound", accent: .green, progress: nil),
    Anime(id: "aether-echoes", title: "أصداء الأثير", romanizedTitle: "Aether Echoes", description: "موسيقي شاب يكتشف أن نغمته الجديدة تفتح ممرات إلى عوالم لا تظهر إلا عند منتصف الليل.", genres: ["مغامرات", "كوميديا", "خيال"], rating: 8.1, year: 2023, episodes: 11, status: "مكتمل", duration: "21 دقيقة", cover: "aether-echoes", accent: .purple, progress: nil)
]

let categories = ["أكشن", "مغامرات", "خيال", "كوميديا", "دراما", "غموض"]

final class FavoritesStore: ObservableObject {
    @Published private(set) var ids: Set<String>
    private let key = "animewave.favorites"

    init() {
        ids = Set(UserDefaults.standard.stringArray(forKey: key) ?? [])
    }

    func toggle(_ anime: Anime) {
        if ids.contains(anime.id) {
            ids.remove(anime.id)
        } else {
            ids.insert(anime.id)
        }
        UserDefaults.standard.set(Array(ids), forKey: key)
    }

    func contains(_ anime: Anime) -> Bool { ids.contains(anime.id) }
}

struct RootView: View {
    var body: some View {
        TabView {
            NavigationStack { HomeView() }
                .tabItem { Label("الرئيسية", systemImage: "house.fill") }
            NavigationStack { SearchView() }
                .tabItem { Label("بحث", systemImage: "magnifyingglass") }
            NavigationStack { CategoriesView() }
                .tabItem { Label("التصنيفات", systemImage: "square.grid.2x2.fill") }
            NavigationStack { FavoritesView() }
                .tabItem { Label("المفضلة", systemImage: "bookmark.fill") }
        }
        .tint(.cyan)
        .background(Color.animeBackground.ignoresSafeArea())
    }
}

struct HomeView: View {
    private let featured = animeCatalog[0]

    var body: some View {
        ScrollView {
            VStack(alignment: .trailing, spacing: 22) {
                HStack {
                    Image(systemName: "bell")
                        .padding(12)
                        .background(Color.animeSurface)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    Spacer()
                    VStack(alignment: .trailing, spacing: 3) {
                        Text("ANIMEWAVE").font(.system(size: 16, weight: .black, design: .rounded)).tracking(2)
                        Text("مرحباً يا أوتاكو •").font(.caption).foregroundStyle(.secondary)
                    }
                }
                .foregroundStyle(.white)

                FeaturedCard(anime: featured)
                HStack {
                    Stat(value: "+120", label: "عنوان مختار")
                    Divider().frame(height: 38)
                    Stat(value: "4K", label: "جودة العرض")
                    Divider().frame(height: 38)
                    Stat(value: "24/7", label: "رحلة مستمرة")
                }
                .padding().background(Color.animeSurface).clipShape(RoundedRectangle(cornerRadius: 18))

                SectionTitle(title: "وصل حديثاً", action: "عرض الكل")
                HorizontalCards(anime: Array(animeCatalog[1...3]))
                ContinueCard(anime: featured)
                SectionTitle(title: "الأعلى تقييماً", action: "كل العناوين")
                HorizontalCards(anime: [animeCatalog[4], animeCatalog[0], animeCatalog[5]])
            }
            .padding(.horizontal, 18).padding(.top, 12).padding(.bottom, 30)
        }
        .scrollIndicators(.hidden)
        .background(Color.animeBackground)
        .toolbar(.hidden, for: .navigationBar)
    }
}

struct FeaturedCard: View {
    let anime: Anime

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            CoverImage(name: anime.cover, accent: anime.accent)
                .frame(height: 350)
                .overlay(LinearGradient(colors: [.clear, .black.opacity(0.88)], startPoint: .center, endPoint: .bottom))
                .clipShape(RoundedRectangle(cornerRadius: 26))
            VStack(alignment: .trailing, spacing: 8) {
                Text("✦ مختار لك").font(.caption.bold()).foregroundStyle(.black)
                    .padding(.horizontal, 10).padding(.vertical, 6).background(.cyan).clipShape(Capsule())
                Text(anime.title).font(.system(size: 30, weight: .black)).foregroundStyle(.white)
                Text("\(anime.romanizedTitle)  ·  موسم 1").font(.caption.bold()).foregroundStyle(.cyan)
                Text(anime.description).font(.caption).foregroundStyle(.white.opacity(0.9)).multilineTextAlignment(.trailing)
                NavigationLink(destination: WatchView(anime: anime)) {
                    Label("شاهد الآن", systemImage: "play.fill").font(.subheadline.bold())
                        .foregroundStyle(.black).padding(.horizontal, 16).padding(.vertical, 12)
                        .background(.cyan).clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding(20)
        }
    }
}

struct SearchView: View {
    @State private var query = ""
    @State private var selected: String?

    private var results: [Anime] {
        animeCatalog.filter { anime in
            let matchesQuery = query.isEmpty || anime.title.localizedCaseInsensitiveContains(query) || anime.romanizedTitle.localizedCaseInsensitiveContains(query)
            let matchesGenre = selected == nil || anime.genres.contains(selected ?? "")
            return matchesQuery && matchesGenre
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .trailing, spacing: 18) {
                Header(eyebrow: "اكتشف عالمك", title: "ابحث عن أنميك القادم", subtitle: "اكتب اسم العمل أو اختر نوعاً للبدء")
                HStack {
                    Image(systemName: "magnifyingglass").foregroundStyle(.cyan)
                    TextField("ابحث بالاسم...", text: $query).multilineTextAlignment(.trailing)
                }
                .padding().background(Color.animeSurface).clipShape(RoundedRectangle(cornerRadius: 16))

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        FilterChip(title: "الكل", active: selected == nil) { selected = nil }
                        ForEach(categories, id: \.self) { genre in
                            FilterChip(title: genre, active: selected == genre) { selected = selected == genre ? nil : genre }
                        }
                    }
                }
                .environment(\.layoutDirection, .rightToLeft)

                if query.isEmpty && selected == nil {
                    DiscoveryCard()
                    SectionTitle(title: "الأكثر بحثاً", action: nil)
                }

                if results.isEmpty {
                    ContentUnavailableView.search(text: query)
                        .foregroundStyle(.secondary)
                } else {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        ForEach(results) { anime in AnimeCard(anime: anime) }
                    }
                }
            }
            .padding(18)
        }
        .background(Color.animeBackground)
        .navigationTitle("بحث")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct CategoriesView: View {
    @State private var selected = "أكشن"
    private var filtered: [Anime] { animeCatalog.filter { $0.genres.contains(selected) } }

    var body: some View {
        ScrollView {
            VStack(alignment: .trailing, spacing: 16) {
                Header(eyebrow: "استكشف حسب المزاج", title: "التصنيفات", subtitle: "اختر بوابتك إلى الحكاية التالية")
                ForEach(categories, id: \.self) { genre in
                    Button { selected = genre } label: {
                        HStack {
                            Image(systemName: "chevron.left")
                            Spacer()
                            VStack(alignment: .trailing) {
                                Text(genre).font(.headline.bold())
                                Text("\(animeCatalog.filter { $0.genres.contains(genre) }.count) أعمال متاحة")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Image(systemName: "sparkles").foregroundStyle(.cyan).padding(12)
                                .background(Color.cyan.opacity(0.15)).clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .padding()
                        .background(selected == genre ? Color.cyan.opacity(0.14) : Color.animeSurface)
                        .overlay(RoundedRectangle(cornerRadius: 17).stroke(selected == genre ? Color.cyan : .clear))
                        .clipShape(RoundedRectangle(cornerRadius: 17))
                    }
                    .buttonStyle(.plain)
                }
                SectionTitle(title: "\(selected)  ·  \(filtered.count) أعمال", action: nil)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(alignment: .top) { ForEach(filtered) { anime in AnimeCard(anime: anime) } }
                }
                .environment(\.layoutDirection, .rightToLeft)
            }
            .padding(18)
        }
        .background(Color.animeBackground)
        .navigationTitle("التصنيفات")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct FavoritesView: View {
    @EnvironmentObject private var favorites: FavoritesStore
    private var saved: [Anime] { animeCatalog.filter { favorites.contains($0) } }

    var body: some View {
        ScrollView {
            VStack(alignment: .trailing, spacing: 18) {
                Header(eyebrow: "قائمتك الشخصية", title: "الأنميات المفضلة", subtitle: "كل الأعمال التي حفظتها في مكان واحد")
                if saved.isEmpty {
                    ContentUnavailableView("لا توجد مفضلات بعد", systemImage: "bookmark", description: Text("اضغط علامة الحفظ على أي أنمي لإضافته إلى قائمتك."))
                        .frame(maxWidth: .infinity, minHeight: 260)
                } else {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        ForEach(saved) { anime in AnimeCard(anime: anime) }
                    }
                }
            }
            .padding(18)
        }
        .background(Color.animeBackground)
        .navigationTitle("المفضلة")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct WatchView: View {
    let anime: Anime
    @EnvironmentObject private var favorites: FavoritesStore

    var body: some View {
        ScrollView {
            VStack(alignment: .trailing, spacing: 18) {
                CoverImage(name: anime.cover, accent: anime.accent)
                    .frame(height: 260).clipShape(RoundedRectangle(cornerRadius: 22))
                HStack {
                    Button { favorites.toggle(anime) } label: {
                        Label(favorites.contains(anime) ? "أزل من المفضلة" : "أضف للمفضلة", systemImage: favorites.contains(anime) ? "bookmark.fill" : "bookmark")
                    }
                    .buttonStyle(.bordered)
                    .tint(.cyan)
                    Spacer()
                    Label(String(format: "%.1f", anime.rating), systemImage: "star.fill").foregroundStyle(.yellow)
                }
                Text(anime.title).font(.title.bold())
                Text(anime.description).foregroundStyle(.secondary).multilineTextAlignment(.trailing)
                HStack {
                    Label("\(anime.year)", systemImage: "calendar")
                    Label("\(anime.episodes) حلقة", systemImage: "play.rectangle")
                    Text(anime.status)
                }
                .font(.caption).foregroundStyle(.secondary)
                SectionTitle(title: "الحلقات", action: nil)
                ForEach(1...max(anime.episodes, 1), id: \.self) { episode in
                    HStack {
                        Image(systemName: "play.circle.fill").font(.title2).foregroundStyle(.cyan)
                        VStack(alignment: .trailing) {
                            Text("الحلقة \(episode)").font(.headline)
                            Text(anime.duration).font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.left").foregroundStyle(.secondary)
                    }
                    .padding().background(Color.animeSurface).clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding(18)
        }
        .background(Color.animeBackground)
        .navigationTitle(anime.romanizedTitle)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Reusable interface components

struct Stat: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 5) {
            Text(value).font(.headline.bold()).foregroundStyle(.cyan)
            Text(label).font(.system(size: 10)).foregroundStyle(.secondary).multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }
}

struct SectionTitle: View {
    let title: String
    let action: String?

    var body: some View {
        HStack {
            if let action {
                Text(action).font(.caption).foregroundStyle(.cyan)
            }
            Spacer()
            Text(title).font(.title3.bold()).foregroundStyle(.white)
        }
    }
}

struct HorizontalCards: View {
    let anime: [Anime]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 14) {
                ForEach(anime) { item in AnimeCard(anime: item).frame(width: 155) }
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}

struct ContinueCard: View {
    let anime: Anime

    var body: some View {
        VStack(alignment: .trailing, spacing: 10) {
            SectionTitle(title: "أكمل المشاهدة", action: "متابعة")
            NavigationLink(destination: WatchView(anime: anime)) {
                HStack(spacing: 12) {
                    Image(systemName: "play.fill").foregroundStyle(.black).padding(14).background(.cyan).clipShape(Circle())
                    VStack(alignment: .trailing, spacing: 7) {
                        Text(anime.title).font(.headline).foregroundStyle(.white)
                        Text("الحلقة 8 · تابع من حيث توقفت").font(.caption).foregroundStyle(.secondary)
                        ProgressView(value: anime.progress ?? 0.0).tint(.cyan)
                    }
                    Spacer(minLength: 0)
                    CoverImage(name: anime.cover, accent: anime.accent).frame(width: 66, height: 78).clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .padding().background(Color.animeSurface).clipShape(RoundedRectangle(cornerRadius: 18))
            }
            .buttonStyle(.plain)
        }
    }
}

struct CoverImage: View {
    let name: String
    var accent: Color = .cyan

    var body: some View {
        ZStack {
            LinearGradient(colors: [accent.opacity(0.75), Color.animeSurface, .black], startPoint: .topLeading, endPoint: .bottomTrailing)
            Image(name)
                .resizable()
                .scaledToFill()
                .accessibilityHidden(true)
            VStack {
                Image(systemName: "sparkles")
                    .font(.system(size: 34, weight: .light))
                    .foregroundStyle(.white.opacity(0.55))
                Text("ANIMEWAVE")
                    .font(.system(size: 10, weight: .black, design: .rounded))
                    .tracking(3)
                    .foregroundStyle(.white.opacity(0.45))
            }
        }
        .clipped()
    }
}

struct Header: View {
    let eyebrow: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .trailing, spacing: 7) {
            Text(eyebrow).font(.caption.bold()).foregroundStyle(.cyan)
            Text(title).font(.system(size: 26, weight: .black)).foregroundStyle(.white)
            Text(subtitle).font(.subheadline).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
        .padding(.vertical, 8)
    }
}

struct FilterChip: View {
    let title: String
    let active: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title).font(.caption.bold()).foregroundStyle(active ? .black : .white)
                .padding(.horizontal, 15).padding(.vertical, 10)
                .background(active ? Color.cyan : Color.animeSurface)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

struct DiscoveryCard: View {
    var body: some View {
        HStack {
            VStack(alignment: .trailing, spacing: 7) {
                Text("اكتشف حكاية جديدة").font(.headline.bold())
                Text("عالم واسع من المغامرات ينتظرك").font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "sparkles.rectangle.stack.fill").font(.system(size: 30)).foregroundStyle(.cyan)
        }
        .padding(18).background(LinearGradient(colors: [Color.cyan.opacity(0.2), Color.animeSurface], startPoint: .topLeading, endPoint: .bottomTrailing))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

struct AnimeCard: View {
    let anime: Anime
    @EnvironmentObject private var favorites: FavoritesStore

    var body: some View {
        VStack(alignment: .trailing, spacing: 8) {
            ZStack(alignment: .topLeading) {
                NavigationLink(destination: WatchView(anime: anime)) {
                    CoverImage(name: anime.cover, accent: anime.accent)
                        .frame(height: 190)
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                }
                .buttonStyle(.plain)
                Button { favorites.toggle(anime) } label: {
                    Image(systemName: favorites.contains(anime) ? "bookmark.fill" : "bookmark")
                        .font(.caption.bold()).foregroundStyle(favorites.contains(anime) ? .cyan : .white)
                        .padding(9).background(.black.opacity(0.55)).clipShape(Circle())
                }
                .buttonStyle(.plain)
                .padding(8)
            }
            Text(anime.title).font(.subheadline.bold()).foregroundStyle(.white).lineLimit(1)
            HStack {
                Text("\(anime.year)")
                Spacer()
                Label(String(format: "%.1f", anime.rating), systemImage: "star.fill").foregroundStyle(.yellow)
            }
            .font(.caption2).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
}

extension Color {
    static let animeBackground = Color(red: 0.035, green: 0.045, blue: 0.075)
    static let animeSurface = Color(red: 0.085, green: 0.105, blue: 0.15)
}
