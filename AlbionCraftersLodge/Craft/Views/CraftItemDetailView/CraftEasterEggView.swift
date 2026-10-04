//
//  EasterEggView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 3.10.2026.
//

import SwiftUI

struct CraftEasterEggView: View {

    let type: CraftEasterEggType

    var body: some View {
        ZStack {
            Image("parchment_empty")
                .resizable()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 240)

                // MARK: - Title

                ZStack {
                    VStack(spacing: 6) {
                        Text(title)
                            .font(
                                .system(
                                    size: 22,
                                    weight: .bold,
                                    design: .serif
                                )
                            )
                            .foregroundStyle(AppColors.textColor)
                            .multilineTextAlignment(.center)

                        Text("— \(subtitle) —")
                            .font(
                                .system(
                                    size: 16,
                                    weight: .semibold,
                                    design: .serif
                                )
                            )
                            .foregroundStyle(AppColors.selectedBrown)
                    }

                    HStack {

                    }
                    .padding(.horizontal, 32)
                }
                .frame(maxWidth: .infinity)

                ParchmentDivider()
                    .padding(.horizontal, 40)
                    .padding(.top, 12)
                    .padding(.bottom, 4)

                // MARK: - Story

                ScrollView {
                    Text(story)
                        .font(
                            .system(
                                size: 14,
                                design: .serif
                            )
                        )
                        .foregroundStyle(AppColors.textColor)
                        .multilineTextAlignment(.leading)
                        .lineSpacing(5)
                        .padding(.horizontal, 44)
                        .padding(.vertical, 10)
                }
                .scrollIndicators(.hidden)
                .frame(maxHeight: .infinity)

                ParchmentDivider()
                    .padding(.horizontal, 40)
                    .padding(.top, 4)

                // MARK: - Quote

                ZStack {
                    VStack(spacing: 12) {
                        Text("“\(motto)”")
                            .font(
                                .system(
                                    size: 15,
                                    weight: .semibold,
                                    design: .serif
                                )
                            )
                            .italic()
                            .foregroundStyle(AppColors.textColor)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 48)

                        Text("\(source)")
                        .font(
                            .system(
                                size: 10,
                                design: .serif
                            )
                        )
                        .foregroundStyle(
                            AppColors.secondaryTextColor
                        )
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 72)
                    }

                    HStack {
                        Image("left_ornament")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 70)

                        Spacer()

                        Image("right_ornament")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 70)
                    }
                    .padding(.horizontal, 24)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)

                ParchmentDivider()
                    .padding(.horizontal, 40)
                    .padding(.bottom, 4)
            }
        }
        .navigationBarTitle("???")
        .navigationBarTitleDisplayMode(.inline)
    }


    private var imageName: String {
        switch type {
        case .sectumsempra:
            return "sectumsempra"

        case .rocknyusuf:
            return "rocknyusuf"

        case .apoforeal:
            return "apoforeal"
            
        case .cambazz:
            return "cambazz"
        }
    }

    private var title: String {
        switch type {
        case .sectumsempra:
            return "SectumSempra"

        case .rocknyusuf:
            return "RockNYusuf"

        case .apoforeal:
            return "Apoforeal"
            
        case .cambazz:
            return "Cambazz"
        }
    }
    
    private var subtitle: String {
        switch type {

        case .sectumsempra:
            return "The Pyrogod"

        case .rocknyusuf:
            return "The Cold Hand"

        case .apoforeal:
            return "The Unchained"

        case .cambazz:
            return "The Chosen of Nature"
        }
    }
    
    private var motto: String {
        switch type {
            
        case .sectumsempra:
            return "Sectum burada mı?"
            
        case .rocknyusuf:
            return "RockNYusuf'a loot emanet etmem. Ama fight emanet ederim."
            
        case .apoforeal:
            return "Özgürlük zincirin kırılmasıyla başlamaz."
            
        case .cambazz:
            return "Doğa seçimini yaptı."
        }
    }
    
    private var source: String {
        switch type {
            
        case .sectumsempra:
            return "— Bridgewatch ve Lymhurst arasındaki eski ticaret yollarında dolaşan anlatılardan derlenmiş bir kayıt."
            
        case .rocknyusuf:
            return "— Inis Mon’da savaşmış maceracıların ve Bridgewatch’ta dolaşan eski anlatıların derlemesi."
            
        case .apoforeal:
            return "— Bridgewatch kayıtları ve eski guild savaşçılarının anlatılarından derlenmiştir."
            
        case .cambazz:
            return "— Bridgewatch ormanlarında ve eski druid anlatılarında geçen kayıtlardan."
        }
    }
    
    private var story: String {
        switch type {
        case .sectumsempra:
            return """
            SectumSempra’nın adı büyük savaş kroniklerinde pek geçmez.

            Onun adına dikilmiş heykeller yoktur. Hakkında şarkılar söylenmez. Bridgewatch dışında çoğu insan adını hayatında hiç duymamıştır.

            Fakat eski tüccarlar, uzun yıllardır Fire Staff kullanan savaşçılar ve Bridgewatch’ın arka sokaklarında çok fazla vakit geçirmiş olanlar arasında SectumSempra adı zaman zaman fısıldanır.

            Onu tanıyanların anlattığına göre SectumSempra’nın Dawnsong kullanmadaki ustalığı kadar ticaretteki başarısı da dikkat çekicidir.

            Bridgewatch’ta birkaç deposunun olduğu, farklı şehirlerde sakladığı eşyaların değerinin küçük bir loncanın hazinesiyle yarışabileceği ve yıllar boyunca yaptığı ticaretlerden büyük miktarda silver biriktirdiği söylenir.

            Sectum bu söylentileri hiçbir zaman doğrulamamıştır.

            Fakat ticaret yollarını iyi bildiği, şehirler arasındaki pazarları yakından takip ettiği ve zaman içinde önemli bir servet oluşturduğu konusunda anlatılan hikâyeler oldukça fazladır.

            Onun hakkında anlatılan en meşhur hikâye ise yıllar önce Bridgewatch ile Lymhurst arasındaki eski ticaret yollarından birinde yaşandığı söylenen Kızıl Geçit Hadisesi’dir.

            Rivayete göre Sectum, Bridgewatch’tan ayrılan küçük bir ticaret kafilesine eşlik ediyordu.

            Kafile kumaş, işlenmiş metal ve yüksek miktarda işlenmiş deri taşıyordu.

            Sectum’un neden onlarla birlikte olduğu konusunda farklı anlatılar vardır.

            Bazıları para karşılığında koruma sağladığını söyler.
            Bazıları ise kafiledeki tüccarlardan birinin ona uzun süredir borcu olduğunu.

            Sectum’a yıllar sonra bu yolculuk sorulduğunda verdiği tek cevabın:

            “Yolum oraya düşüyordu.”

            olduğu anlatılır.

            Yolculuğun üçüncü gecesinde kafile, Lymhurst sınırına yakın dar bir geçitte sayıca çok üstün bir grup tarafından kuşatıldı.

            Muhafızların bir kısmı silahlarını bırakmayı tartışmaya başlamıştı.

            Tüccarlar yüklerini terk edip kaçmayı düşünüyordu.

            Sectum ise tek kelime etmeden kafilenin önüne yürüdü.

            O gece orada olduğunu iddia eden yaşlı bir tüccar, yıllar sonra şu sözleri söylemiştir:

            “Önce hiçbir şey olmadı. Sonra gökyüzü kızardı.”

            Bir an sonra alevlerin içinden dev bir anka kuşu geçidin üzerinde belirdi.

            Kanatlarını açtığında kayaların üzerinde turuncu ışıkların dans ettiği, gölgesinin bütün vadiyi kapladığı anlatılır.

            Sonrasında ne olduğu konusunda hikâyeler birbirinden ayrılır.

            Bazıları anka kuşunun geçidin tamamını alevle kapattığını söyler.

            Bazıları saldırganların Sectum’un ilk cast’ından sonra kaçmaya başladığını.

            Daha abartılı anlatılarda ise vadideki taşların üç gün boyunca sıcak kaldığı, yere bırakılan metal silahların kuma gömülecek kadar ısındığı iddia edilir.

            Fakat bütün anlatıların ortak olduğu iki ayrıntı vardır.

            Kafile ertesi sabah yoluna devam etmiştir.

            Ve SectumSempra’nın cübbesinde tek bir yanık izi bile yoktur.

            Lymhurst tarafında ise olay biraz farklı kaydedilmiştir.

            O gece sınır bölgesinde büyük bir yangın çıktığı, birkaç gözetleme noktasının kullanılamaz hâle geldiği ve günler boyunca ormandan duman yükseldiği söylenir.

            Bridgewatchlı tüccarlar bunun tamamen talihsiz bir tesadüf olduğunu savunmuştur.

            Lymhurst aynı fikirde değildir.

            Kafile Bridgewatch’a döndüğünde tüccarların Sectum’a büyük bir ödül vermek istediği anlatılır.

            Sonrasında ne olduğu konusunda anlatılar değişir.

            Kimileri ödülü kabul ettiğini, kimileri ise hiçbir şey almadan oradan ayrıldığını söyler.

            Kızıl Geçit Hadisesi’nden sonra Sectum’un adı kısa bir süre için tüccarlar ve savaşçılar arasında yayılmıştır.

            Fakat olayın ardından bölgede başka bir hikâye daha doğmuştur.

            Yıllar içerisinde Kızıl Geçit çevresinde kendilerine Kızıl Şahitler diyen küçük bir topluluğun oluştuğu anlatılır.

            Kızıl Şahitler, o gece geçidin üzerinde görülen anka kuşunun sıradan bir büyü olmadığına inanıyordu.

            SectumSempra’yı hiç görmemiş olmalarına rağmen hikâyelerde anlatılan adamı zamanla başka bir isimle anmaya başladılar:

            “Pyrogod.”

            Yıllar geçtikçe Pyrogod adı gerçek SectumSempra’dan bağımsız bir efsaneye dönüştü.

            Sectum ise hiçbir zaman gerçek anlamda şöhret peşinde koşmadı.

            Zaman içerisinde yeniden gözden kayboldu ve geriye yalnızca zaman zaman savaş alanlarında görüldüğüne dair söylentiler kaldı.

            Bazı eski Fire Staff kullanıcıları, büyük bir savaşta Dawnsong’un anka kuşu tam olması gereken anda gökyüzünden geçtiğinde hâlâ birbirlerine aynı soruyu sorar:

            “Sectum burada mı?”

            Yukarıdaki çizimin SectumSempra’ya ait olduğu düşünülen bilinen tek görüntü olduğu söylenir.

            Çizimin kim tarafından yapıldığı hiçbir zaman ortaya çıkmamıştır.

            Bir zamanlar Lymhurst makamlarının, Sectum’un bulunduğu yere dair güvenilir bilgi sağlayan kişilere paha biçilemez ödüller vereceği yönünde söylentiler de yayılmıştır.

            Sectum’un bunu duyduğunda verdiği tepki hakkında ise tek bir rivayet vardır:

            “Paha biçilemez derken ne kadar?”

            Kızıl Şahitler zamanla ortadan kayboldu.

            Fakat Kızıl Geçit çevresinde anlatılan bazı eski hikâyelerde SectumSempra’nın adı artık hiç geçmez.

            Yalnızca tek bir isim kalmıştır:

            “Pyrogod.”
            """

        case .rocknyusuf:
            return """
            Rocknyusuf hakkında anlatılan hikâyelerin yarısı yalandır.
            Diğer yarısının ise Rocknyusuf tarafından uydurulduğu düşünülür.
            
             Bridgewatch pazarlarında onu tanıyan tüccarlar, kendisinin yıllar boyunca “nadir eşya simsarı”, “keşif uzmanı”, “antik harita yorumcusu” ve en az bir kez “kraliyet danışmanı” olduğunu iddia ettiğini söyler.
            
            Bu unvanların hiçbirinin doğrulandığı görülmemiştir.
            
            Bir dönem, sıradan bir buz kristalini “Avalon’dan düşmüş kadim bir parça” diye sattığı; başka bir sefer aynı atı iki farklı kişiye aynı gün sattığı; hatta bir grup maceracıya Inis Mon’a giden gizli bir geçit sattıktan sonra haritada gösterdiği yolun doğrudan bir uçuruma çıktığı anlatılır.
            
            Kendisinden alışveriş yapanların büyük kısmı bir daha onunla alışveriş yapmamıştır.
            
            Fakat RockNYusuf’un adı ne zaman bir savaş hikâyesinde geçse anlatının tonu değişir.
            
            Çünkü RockNYusuf’un üçkağıtçılığı kadar iyi bilinen başka bir özelliği daha vardır:
            Permafrost Prism kullanmayı gerçekten bilir.
            
            Onun hakkındaki en meşhur hikâye, Inis Mon’da Big Mama’ya karşı yapılan bir av sırasında yaşanmıştır.
            
            RockNYusuf’un o gruba nasıl katıldığı bugün bile tartışmalıdır. Bazıları davet edildiğini söyler.
            
            Bazıları kendisini “world boss uzmanı” olarak tanıtıp gruba girdiğini.
            
            Bazıları ise boss loot’undan pay alabilmek için son anda kafileye karıştığını iddia eder.
            
            RockNYusuf bu soruya hiçbir zaman net cevap vermemiştir.
            
            Savaş başladığında grubun çoğu onun fazla işe yaramayacağını düşünüyordu. İlk birkaç dakikada gerçekten de pek bir şey yapmadı.
            
            Bir tüccarın anlattığına göre RockNYusuf, fight’ın ortasında bile bir takım arkadaşına indirimli potion satmaya çalışıyordu.
            
            Sonra Big Mama saldırdı.
            Ön hat dağıldı.
            Bir healer düştü.
            İki savaşçı pozisyonunu kaybetti.
            Ve birkaç saniye içinde bütün grup wipe’ın eşiğine geldi.
            O anda Rocknyusuf’un gülmeyi bıraktığı söylenir.
            
            Permafrost Prism’i kaldırdı.
            
            İlk buz patlaması alanı kapattı.
            
            İkincisi, dağılan takımın yeniden pozisyon alması için zaman kazandırdı.
            
            Üçüncüsünde Big Mama’nın çevresindeki yaratıklar neredeyse tamamen hareket edemez hâle geldi.
            
            O ana kadar kimsenin ciddiye almadığı adam, bir anda bütün fight’ın ritmini kontrol etmeye başlamıştı.
            
            O gün orada bulunan bir oyuncunun yıllar sonra şu sözü söylediği anlatılır:
            
            “RockNYusuf’a gümüş emanet etmem. Ama fight emanet ederim.”
            
            Takım toparlandı.
            Healer yeniden ayağa kalktı.
            Tank geri döndü.
            
            Ve RockNYusuf, birkaç dakika boyunca Permafrost’un etkisini neredeyse kusursuz bir zamanlamayla kullanarak grubun tekrar savaş düzenine girmesini sağladı.
            
            Big Mama sonunda düştüğünde takımın çoğu bitkin hâlde yere oturmuştu.
            
            Rocknyusuf ise loot’un yanında durmuş, savaş boyunca hiçbir şey olmamış gibi davranıyordu.
            
            Birinin ona nasıl bu kadar iyi Permafrost kullandığını sorduğu söylenir.
            
            RockNYusuf’un verdiği cevap yalnızca şudur:
            
            “Bazı şeyleri parayla öğrenemezsin.”
            
            Ardından loot paylaşımı sırasında fazladan iki item aldığı iddia edilir.
            Bu iddia hiçbir zaman kanıtlanamamıştır.
            
            RockNYusuf’un Inis Mon’dan sonra nereye gittiği kesin değildir.
            
            Bazıları Bridgewatch’a geri döndüğünü söyler.
            Bazıları Martlock’ta sahte expedition mapleri satarken görüldüğünü.
            
            Bir başka söylentiye göre ise Caerleon’da “garantili Black Market yatırımı” adı altında oldukça şüpheli bir işe girişmiştir.
            
            Fakat bir Permafrost Prism taşıyan, gereğinden fazla özgüvenli ve size “çok iyi bir fırsat” anlatmaya çalışan bir adamla karşılaşırsanız dikkatli olun.
            
            Size sattığı şey büyük ihtimalle düşündüğünüz şey değildir.
            
            Ama savaş çıkarsa...
            yanında kalmanız tavsiye edilir.
            """

        case .apoforeal:
            return """
            Apoforeal’ın nerede doğduğu bilinmez.

            Çocukluğuna dair anlatılan hiçbir hikâye yoktur.

            Onun hakkında bilinen en eski şey, boynunda demir bir tasma taşıdığıdır.

            Apo gençliğinin büyük bölümünü varlıklı bir toprak sahibinin yanında köle olarak geçirmişti.

            Günlerini yük taşıyarak, taş kırarak ve sahibinin arazilerinde çalışarak geçirirdi.

            İri yapısı ve olağanüstü fiziksel gücü nedeniyle diğer kölelerden daha ağır işlerde çalıştırıldığı söylenir.

            Boynundaki tasma yalnızca kaçmasını engellemek için değildi.

            Kime ait olduğunu hatırlatmak için oradaydı.

            Apo yıllarca buna karşı gelmedi.

            Ta ki bir geceye kadar.

            O gece ne yaşandığı konusunda anlatılar birbirinden ayrılır.

            Bazıları sahibinin başka bir köleyi öldürdüğünü söyler.

            Bazıları Apo’nun kendisinin ağır şekilde dövüldüğünü.

            Bazıları ise yıllardır içinde tuttuğu öfkenin hiçbir özel sebep olmadan sonunda taştığını anlatır.

            Bilinen tek şey, ertesi sabah sahibinin ölü bulunduğudur.

            Apo ise ortadan kaybolmuştur.

            Boynundaki tasmanın kırılmış zinciri avlunun dışında bulunmuştur.

            Apo günler boyunca açık dünyada kaçtı.

            Yanında yiyecek yoktu.

            Suyu tükenmişti.

            Nereye gittiğini bilmiyordu.

            Tek bildiği, arkasına dönmemesi gerektiğiydi.

            Günler sonra gücü tamamen tükendi.

            Issız bir yolun kenarında yere yığıldı.

            Gözlerini tekrar açtığında taş duvarlarla çevrili, duman ve içki kokusunun birbirine karıştığı bir odadaydı.

            Kaçakçıların sığınağına getirilmişti.

            Onu bulanların neden yardım ettiği hiçbir zaman açıklanmadı.

            Belki işe yarayacak kadar güçlü görünüyordu.

            Belki de boynundaki kırık tasma onlara yeterince şey anlatmıştı.

            Apo bir süre onların yanında kaldı.

            Başlangıçta yalnızca yük taşıdı.

            Sonra kapıda nöbet tuttu.

            Daha sonra kavgalara karışmaya başladı.

            Kaçakçılar ona sokakta dövüşmeyi, silah kullanmayı ve gerektiğinde bir adamı tek bakışla geri adım attırmayı öğrettiler.

            Apo kısa sürede öğrendi.

            Çünkü gücü zaten vardı.

            Eksik olan yalnızca onu nasıl kullanacağını bilmekti.

            Yıllar içerisinde sığınağın sıradan adamlarından biri olmaktan çıktı.

            Kervanlara eşlik etti.

            Borç topladı.

            Kaçak ticaret yollarını korudu.

            Rakip çetelerle yapılan çatışmalarda ön safta yer aldı.

            Adı çevrede duyulmaya başladığında artık yalnızca Apo değildi.

            İnsanlar ona ApofoReal diyordu.

            Kaçakçılar arasında sözü dinlenen adamlardan biri hâline geldi.

            Parası vardı.

            Adamları vardı.

            Korkulan bir ismi vardı.

            Ve hayatında ilk kez kimse ona ne yapması gerektiğini söylemiyordu.

            Uzun süre bunun özgürlük olduğunu düşündü.

            Sonra bir gece her şey değişti.

            Apo geç saatlerde sığınağa döndüğünde içeride alışık olmadığı bir sessizlik vardı.

            O gece ne gördüğü hiçbir zaman anlatılmadı.

            Yanındaki adamlara da bundan söz etmediği söylenir.

            Fakat o geceden sonra Apo’nun eskisi gibi olmadığı konusunda bütün anlatılar aynıdır.

            Günler boyunca kimseyle konuşmadı.

            Sığınağın içinde dolaşırken duvarlara, silahlara ve yıllardır birlikte yaşadığı insanlara sanki ilk kez görüyormuş gibi bakıyordu.

            Bir noktada gözünün sığınağın girişinde asılı duran eski bir zincire takıldığı söylenir.

            Boynunda yıllarca taşıdığı tasmanın zincirine benzediği anlatılır.

            Apo o gece ilk kez kendisine şu soruyu sormuştu:

            Gerçekten özgür müydü?

            Bir zamanlar başka bir adamın emirlerini yerine getiriyordu.

            Şimdi ise korkunun, şiddetin ve kendi yarattığı ismin emirlerini yerine getiriyordu.

            Boynunda artık tasma yoktu.

            Ama Apo ilk kez bunun yeterli olmadığını fark etmişti.

            Birkaç hafta sonra sığınaktan ayrıldı.

            Yanına yıllar boyunca kaçakçılıktan kazandığı servetin büyük bölümünü aldı ve Bridgewatch’a gitti.

            Orada geçmişte işlediği suçları kabul ettiği söylenir.

            Kaçakçılıktan elde ettiği servetin önemli bir bölümünü şehre teslim etti.

            Yıllar önce öldürdüğü sahibinin ailesine de tazminat ödedi.

            Bu paranın yapılanları geri alamayacağını biliyordu.

            Zaten amacı da bu değildi.

            Apo ilk kez hayatında geçmişinden kaçmak yerine ona geri dönmüştü.

            Uzun süren görüşmelerin ardından hakkında açılmış dosyalar kapatıldı.

            Borçları ödendi.

            Ve ApofoReal resmen özgür bir adam olarak Bridgewatch’tan çıktı.

            Fakat onu tanıyanların söylediğine göre asıl değişiklik kâğıt üzerinde değildi.

            Apo o gün ilk kez kendisini gerçekten özgür hissetmişti.

            Kaçakçılıktan kalan parasının büyük kısmını bırakmıştı.

            İtibarını bırakmıştı.

            Adamlarını bırakmıştı.

            Geriye yalnızca kendi emeği kalmıştı.

            Bridgewatch’taki küçük bir demirci atölyesinde çalışmaya başladı.

            Sabahları ocağı yakıyor, gün boyunca kızgın demiri dövüyor ve akşam olduğunda kazandığı birkaç silverı cebine koyup evine dönüyordu.

            Eskiden bir gecede kazandığı parayı artık haftalar içinde kazanıyordu.

            Fakat hayatında ilk kez elindeki silverın nereden geldiğini tam olarak biliyordu.

            Bir gün atölyeye büyük bir guildin liderlerinden biri geldi.

            Yeni ekipman yaptırmak için oradaydı.

            Apo’nun kızgın demiri tek eliyle çevirdiğini ve başka iki adamın birlikte taşıdığı örsü yerinden kaldırdığını görünce bir süre onu izledi.

            Sonunda Apo’ya daha önce savaş eğitimi alıp almadığını sordu.

            Apo kısa bir cevap verdi:

            “Biraz.”

            Guild liderinin buna pek inanmadığı söylenir.

            Ertesi gün Apo’yu denemek için guildin eğitim alanına çağırdı.

            Önüne ağır bir mace ve zırh bırakıldı.

            Apo’dan yalnızca birkaç saldırıya dayanması bekleniyordu.

            Deneme beklenenden çok daha uzun sürdü.

            Apo yalnızca darbeleri karşılamıyordu.

            Karşısındaki savaşçıların hareketlerini okuyup yollarını kesiyor, saldırıları üzerine çekiyor ve arkasındakilere yaklaşmalarına izin vermiyordu.

            Guild lideri testin sonunda ona tek bir teklif yaptı.

            Ön safta savaşmak.

            Apo kabul etti.

            Yıllar boyunca onu güçlü yapan şey aynı kalmıştı.

            Fakat artık bu gücü başka bir amaç için kullanıyordu.

            ApofoReal kısa sürede guildin en güvenilir tanklarından biri hâline geldi.

            Katıldığı savaşlarda ön hattı tuttu.

            Geri çekilen gruplara zaman kazandırdı.

            Dar geçitleri savundu.

            Kendisinden çok daha kalabalık birliklerin ilerlemesini durdurduğu çatışmalar anlatılmaya başladı.

            Onunla birlikte savaşanlar Apo’nun en büyük yeteneğinin dayanıklılığı olmadığını söylerdi.

            Apo ne zaman geri çekilmemesi gerektiğini biliyordu.

            Bir süre sonra savaş alanında onun arkasında durmak guild içerisinde güvenliğin kendisiyle eş anlamlı hâle geldi.

            Apoforeal’ın son savaşı da böyle başladı.

            Büyük bir ZvZ sırasında guildin ön hattı çökmeye başlamıştı.

            Düşman birlikleri boşluğu fark edip içeri girdi.

            Geri çekilme emri verildi.

            Apo da diğerleriyle birlikte çekiliyordu.

            O sırada geride kalan arkadaşlarından birinin düşman grubunun ortasında kaldığını gördü.

            Apo durdu.

            Arkasından kendisine geri çekilmesi için bağırıldığı söylenir.

            Dinlemedi.

            Mace’ini kaldırdı ve geri döndü.

            Düşmanların önüne tek başına girdi.

            Arkadaşının kaçabilmesi için ön hattı üzerine çekti.

            Onu son görenlerin anlattığına göre etrafı tamamen sarılmıştı.

            Sonrasında savaş alanı karıştı.

            Guild birlikleri geri çekildi.

            Apoforeal ise onlarla birlikte dönmedi.

            Cesedi hiçbir zaman bulunamadı.

            Esir alındığını söyleyenler oldu.

            Son anda kuşatmayı yarıp kaçtığını iddia edenler de.

            Bazıları ise Apo’nun o gün öldüğüne inanır.

            Bugün hangisinin doğru olduğunu kimse bilmiyor.

            Fakat guildin eski savaşçıları arasında ApofoReal hakkında hâlâ anlatılan bir söz vardır.

            Bir zamanlar boynunda başkasına ait olduğunu gösteren bir tasma taşıyordu.

            Hayatının sonunda ise hiçbir zincir onu hiçbir yerde tutamıyordu.

            Ve onu son görenler, Apoforeal’ın kaçmak için değil...

            bir başkasının kaçabilmesi için düşmanın üzerine yürüdüğünü söyler.
            """
            
        case .cambazz:
            return """
            Cambazz’ın savaş alanlarında nasıl anılmaya başladığını anlatan hikâyelerin çoğu birbirini tutmaz.

            Fakat hepsinin ortak olduğu bir nokta vardır:

            Cambazz hiçbir zaman Nature Staff kullanmayı planlamamıştı.

            Aslında kariyerine bir tank olarak başlamıştı.

            İlk ekipmanını topladıktan kısa süre sonra birkaç maceracıyla birlikte ilk statik zindanına girdiği anlatılır.

            Zindana girerken üzerinde yeni sayılabilecek ağır bir zırh, büyük bir kalkan ve kendisine göre oldukça güven veren bir ekipman seti vardı.

            Zindandan çıktığında ise bunların hiçbiri aynı durumda değildi.

            İlk odada miğferi çatladı.

            İkinci odada botları parçalandı.

            Bir sonraki koridorda kalkanının kenarı koptu.

            Son boss’a geldiklerinde ise göğüslüğünün bir tarafını eliyle tutarak savaşmaya çalıştığı söylenir.

            Zindandan döndükten sonra uzun süre sessizce parçalanmış ekipmanlarına bakmış ve tanklık kariyerinin orada sona erdiğine karar vermiştir.

            Bir süre ne yapacağını düşündükten sonra healer olmayı denedi.

            Holy Staff kullanmayı öğrendi, küçük gruplarda birkaç savaşa katıldı ve sonunda Bridgewatch’ta faaliyet gösteren bir guildin healer ilanına başvurdu.

            Görüşme oldukça kısa sürdü.

            Guild yetkilisi Cambazz’a şöyle bir baktıktan sonra yalnızca bayan healer aradıklarını söylemiştir.

            Cambazz’ın kendisini tanıtmasına bile fırsat verilmeden görüşme sona ermiştir.

            Kapının kendisinden önce kapandığı anlatılır.

            Cambazz Holy Staff’ını çantasına koydu ve bir daha o guilde uğramadı.

            Bir sonraki denemesi dagger oldu.

            Bu kez hızlı olacağını düşünüyordu.

            Gölgelerin arasından çıkacak, rakibini birkaç saniye içinde indirecek ve kimse ne olduğunu anlamadan ortadan kaybolacaktı.

            Fikir güzeldi.

            Cambazz’ın vücudu buna pek uygun değildi.

            Yıllarca ağır zırh taşımanın ve yakın dövüş antrenmanlarının ardından oldukça iri ve kaslı bir hâle gelmişti.

            Diğer dagger kullanıcıları düşmanların etrafında sessizce dolaşırken Cambazz’ın attığı her adımın onu biraz daha belli ettiği söylenir.

            Bir antrenman sırasında eğitmeni onu uzun süre izledikten sonra yalnızca:

            “Sen gizlenince de görünüyorsun.”

            demiştir.

            Cambazz kısa süre sonra daggerı da bıraktı.

            Tanklık olmamıştı.

            Holy Staff olmamıştı.

            Dagger ise hiçbir zaman olmayacaktı.

            Bir süre sonra ne oynaması gerektiğini düşünmeyi tamamen bıraktı.

            Silahlarını bankaya bıraktı ve Bridgewatch’ın dışındaki ormanlara doğru yürümeye başladı.

            Nereye gittiğini kendisi de bilmiyordu.

            Saatlerce yürüdükten sonra büyük, yaşlı bir ağacın gölgesine oturdu.

            Biraz dinlenmek istedi. Bazı anlatılara göre ise ağacın altında 31 çekerken uyuyakalmıştı.

            Gözlerini tekrar açtığında artık ağacın altında değildi.

            Etrafında daha önce hiç görmediği insanlar vardı.

            Yapraklardan, derilerden ve eski kumaşlardan yapılmış giysiler taşıyan bir grup druid Cambazz’ı ormanın derinliklerine götürmüştü.

            Cambazz’ın neden kaçırıldığı hiçbir zaman tam olarak açıklanmamıştır.

            Bazıları druidlerin onu seçtiğini söyler.

            Bazıları yanlış kişiyi kaçırdıklarını.

            Bazıları ise Cambazz’ın uyurken devrilmiş bir ağaca o kadar benzediğini, druidlerin onu kutsal bir işaret sandığını iddia eder.

            Gerçek ne olursa olsun Cambazz uzun süre onların yanında kaldı.

            Druidler ona ormanın yollarını, yaşayan şeylerin birbirine nasıl bağlandığını ve doğanın yalnızca iyileştiren değil, gerektiğinde çürüten bir güç olduğunu öğrettiler.

            Fakat Cambazz’ın gerçek yolunun başladığı anın bundan sonra geldiği anlatılır.

            Bir gece druidlerden biri onun önüne eski bir Blight Staff bıraktı.

            Staff yaşlı bir ağacın kurumuş dalından yapılmış gibiydi. Ahşabı çatlamış, üzerindeki sarmaşıklar çoktan solmuştu.

            Cambazz elini uzatıp staffı tuttuğunda kuru dalların arasından küçük yeşil filizlerin çıktığı söylenir.

            Druidler uzun süre sessiz kaldı.

            Sonunda içlerinden biri yalnızca:

            “Doğa seçimini yaptı.”

            demiştir.

            Cambazz’ın Blight Staff’ı eline aldığı günden sonra gelişimi druidlerin bile dikkatini çekmeye başladı.

            Başkalarının uzun süre çalışarak öğrendiği hareketleri birkaç denemeden sonra yapabiliyor, staffın gücünü ne zaman yayması gerektiğini sanki önceden biliyormuş gibi hissediyordu.

            Druidler ona teknikleri gösteriyordu.

            Fakat bir süre sonra Cambazz’ın yaptıklarının tamamını kendilerinden öğrenmediğini fark ettiler.

            Savaş sırasında toprağın nerede canlanacağını, Blight’ın ne zaman yayılması gerektiğini ve çevresindeki savaşçıların ne zaman yardıma ihtiyaç duyacağını çoğu zaman kimse söylemeden hissedebiliyordu.

            Staff da buna karşılık veriyor gibiydi.

            Cambazz’ın elindeyken kuru dallarında yeniden filizler beliriyor, yeşil sis diğer druidlerin kullandığından daha uzun süre onun çevresinde kalıyordu.

            Druidler bunu yalnızca yetenek olarak görmedi.

            Onlara göre o gece olan şey bir tesadüf değildi.

            Doğa Cambazz’ı gerçekten seçmişti.

            Yıllar geçtikçe Blight Staff üzerindeki ustalığı ormanın dışına da yayıldı.

            Büyük savaşlarda Cambazz’ın adı özellikle uzun süren çatışmalarda anılmaya başladı.

            Yanında savaşanların anlattığına göre, en ağır baskı altında bile staffını bırakmaz; Blight’ın gücünü savaş alanının üzerine yayarak düşmek üzere olan grupları yeniden ayağa kaldırırdı.

            Birçok çatışmada geri çekilmek üzere olan savaşçıların Cambazz’ın yeşil sisinin altında yeniden toparlandığı anlatılır.

            Zamanla onu tanıyanlar için Cambazz artık başarısız olmuş bir tank, kabul edilmemiş bir healer veya fazla iri bir dagger kullanıcısı değildi.

            O yalnızca Cambazz’dı.

            Ve elinde bir Blight Staff vardı.

            Druidler ise onun hakkında hâlâ aynı şeyi söylerdi.

            Cambazz hayatı boyunca kendisine uygun olan yolu aramıştı.

            Doğa ise çok daha önce kararını vermişti.

            Yalnızca Cambazz’ın bunu fark etmesini bekliyordu.

            Sonunda beklemekten vazgeçip gidip onu kendisi aldı.
            """
        }
    }
}

#Preview {
    NavigationStack {
        CraftEasterEggView(
            type: .sectumsempra
        )
    }
}
