class QuizData {
  static final List<Map<String, dynamic>> categories = [
    {
      'name': 'Khoa học & Tự nhiên',
      'iconCode': 'f0c3', // flask
      'subcategories': [
        {
          'name': 'Thiên văn học',
          'questions': [
            ['Hành tinh nào gần Mặt Trời nhất?', '["Sao Kim", "Sao Thủy", "Sao Hỏa", "Trái Đất"]', 1],
            ['Hành tinh nào lớn nhất trong Hệ Mặt Trời?', '["Sao Thổ", "Sao Mộc", "Sao Thiên Vương", "Sao Hải Vương"]', 1],
            ['Mặt Trời là gì?', '["Hành tinh", "Vệ tinh", "Ngôi sao", "Thiên thạch"]', 2],
            ['Vệ tinh tự nhiên duy nhất của Trái Đất là gì?', '["Mặt Trăng", "Titan", "Ganymede", "Phobos"]', 0],
            ['Thiên hà của chúng ta tên là gì?', '["Tiên Nữ", "Dải Ngân Hà", "Triangulum", "Whirlpool"]', 1],
          ]
        },
        {
          'name': 'Động vật học',
          'questions': [
            ['Loài động vật nào chạy nhanh nhất trên cạn?', '["Sư tử", "Báo Cheetah", "Ngựa", "Linh dương"]', 1],
            ['Cá heo hô hấp bằng gì?', '["Mang", "Phổi", "Da", "Miệng"]', 1],
            ['Con vật nào được coi là chúa sơn lâm?', '["Hổ", "Sư tử", "Voi", "Gấu"]', 0],
            ['Loài chim nào không biết bay?', '["Đà điểu", "Chim ưng", "Hải âu", "Chim sẻ"]', 0],
            ['Động vật có vú duy nhất biết bay là gì?', '["Sóc bay", "Dơi", "Chim cánh cụt", "Đà điểu"]', 1],
          ]
        },
        {
          'name': 'Thực vật học',
          'questions': [
            ['Quá trình cây xanh tạo ra thức ăn gọi là gì?', '["Hô hấp", "Quang hợp", "Trao đổi chất", "Tiêu hóa"]', 1],
            ['Cây xương rồng thường sống ở đâu?', '["Rừng mưa", "Sa mạc", "Đầm lầy", "Núi cao"]', 1],
            ['Bộ phận nào của cây làm nhiệm vụ hút nước?', '["Lá", "Thân", "Rễ", "Hoa"]', 2],
            ['Hoa hướng dương luôn hướng về đâu?', '["Mặt Trăng", "Mặt Trời", "Sao Bắc Đẩu", "Không hướng về đâu"]', 1],
            ['Cây lúa thuộc nhóm cây gì?', '["Cây ăn quả", "Cây lương thực", "Cây công nghiệp", "Cây thuốc"]', 1],
          ]
        },
        {
          'name': 'Cơ thể người',
          'questions': [
            ['Cơ quan nào bơm máu đi khắp cơ thể?', '["Phổi", "Gan", "Tim", "Thận"]', 2],
            ['Xương nào dài nhất trong cơ thể người?', '["Xương đùi", "Xương cánh tay", "Xương sườn", "Xương sống"]', 0],
            ['Cơ thể người có bao nhiêu giác quan chính?', '["4", "5", "6", "7"]', 1],
            ['Bộ não điều khiển hoạt động của cơ thể qua hệ nào?', '["Hệ tiêu hóa", "Hệ thần kinh", "Hệ hô hấp", "Hệ tuần hoàn"]', 1],
            ['Hàm lượng nước trong cơ thể người chiếm khoảng bao nhiêu?', '["30%", "50%", "70%", "90%"]', 2],
          ]
        },
        {
          'name': 'Vật lý vui',
          'questions': [
            ['Lực nào giữ chúng ta đứng trên mặt đất?', '["Lực ma sát", "Trọng lực", "Lực đẩy Archimedes", "Lực đàn hồi"]', 1],
            ['Nước sôi ở bao nhiêu độ C (áp suất tiêu chuẩn)?', '["90", "100", "110", "120"]', 1],
            ['Ai là người tìm ra định luật vạn vật hấp dẫn?', '["Einstein", "Newton", "Galileo", "Tesla"]', 1],
            ['Âm thanh truyền nhanh nhất trong môi trường nào?', '["Chân không", "Khí", "Lỏng", "Rắn"]', 3],
            ['Cầu vồng có bao nhiêu màu chính?', '["5", "6", "7", "8"]', 2],
          ]
        },
      ]
    },
    {
      'name': 'Lịch sử & Văn hóa',
      'iconCode': 'f1da', // history
      'subcategories': [
        {
          'name': 'Lịch sử Việt Nam',
          'questions': [
            ['Vị vua nào dời đô về Thăng Long?', '["Đinh Tiên Hoàng", "Lê Đại Hành", "Lý Thái Tổ", "Trần Hưng Đạo"]', 2],
            ['Chiến thắng Điện Biên Phủ vào năm nào?', '["1945", "1954", "1968", "1975"]', 1],
            ['Ai là người lãnh đạo cuộc khởi nghĩa Lam Sơn?', '["Nguyễn Trãi", "Lê Lợi", "Nguyễn Huệ", "Trần Hưng Đạo"]', 1],
            ['Tên nước ta thời vua Hùng là gì?', '["Đại Cồ Việt", "Văn Lang", "Âu Lạc", "Đại Việt"]', 1],
            ['Nữ tướng nào cưỡi voi ra trận?', '["Bà Triệu", "Hai Bà Trưng", "Bùi Thị Xuân", "Nguyễn Thị Định"]', 0],
          ]
        },
        {
          'name': 'Lịch sử Thế giới',
          'questions': [
            ['Kim Tự Tháp là công trình của nền văn minh nào?', '["La Mã", "Ai Cập cổ đại", "Hy Lạp", "Trung Quốc"]', 1],
            ['Thế chiến thứ hai kết thúc năm nào?', '["1939", "1941", "1945", "1950"]', 2],
            ['Ai là hoàng đế đầu tiên của Trung Quốc?', '["Tần Thủy Hoàng", "Hán Vũ Đế", "Đường Thái Tông", "Khang Hy"]', 0],
            ['Cách mạng Pháp nổ ra vào thế kỷ nào?', '["17", "18", "19", "20"]', 1],
            ['Christopher Columbus đã tìm ra châu lục nào?', '["Châu Á", "Châu Mỹ", "Châu Úc", "Châu Phi"]', 1],
          ]
        },
        {
          'name': 'Di sản văn hóa',
          'questions': [
            ['Vịnh Hạ Long được UNESCO công nhận là gì?', '["Di sản văn hóa", "Di sản thiên nhiên", "Di sản tư liệu", "Di sản hỗn hợp"]', 1],
            ['Cố đô Huế nằm ở miền nào của Việt Nam?', '["Miền Bắc", "Miền Trung", "Miền Nam", "Tây Nguyên"]', 1],
            ['Lễ hội Đền Hùng được tổ chức vào ngày nào (AL)?', '["10/3", "2/9", "30/4", "1/1"]', 0],
            ['Nhã nhạc cung đình là di sản của vùng nào?', '["Hà Nội", "Huế", "Hội An", "Mỹ Sơn"]', 1],
            ['Thánh địa Mỹ Sơn thuộc tỉnh nào?', '["Quảng Nam", "Đà Nẵng", "Huế", "Quảng Ngãi"]', 0],
          ]
        },
        {
          'name': 'Phong tục tập quán',
          'questions': [
            ['Bánh chưng, bánh giầy thường có trong dịp nào?', '["Tết Nguyên Đán", "Tết Trung Thu", "Tết Đoan Ngọ", "Lễ Vu Lan"]', 0],
            ['Trầu cau là biểu tượng của tình cảm gì?', '["Vợ chồng", "Bạn bè", "Thầy trò", "Cha con"]', 0],
            ['Áo dài là trang phục truyền thống của nước nào?', '["Trung Quốc", "Nhật Bản", "Việt Nam", "Hàn Quốc"]', 2],
            ['Tục "lì xì" thường diễn ra vào dịp nào?', '["Đám cưới", "Tết", "Sinh nhật", "Mừng thọ"]', 1],
            ['Múa Lân thường xuất hiện trong dịp nào?', '["Giáng sinh", "Trung Thu & Tết", "Lễ tình nhân", "Ngày quốc khánh"]', 1],
          ]
        },
        {
          'name': 'Thần thoại',
          'questions': [
            ['Vị thần sấm sét trong thần thoại Hy Lạp là ai?', '["Zeus", "Poseidon", "Hades", "Apollo"]', 0],
            ['Sơn Tinh là vị thần cai quản vùng nào?', '["Biển", "Núi", "Trời", "Địa ngục"]', 1],
            ['Thor trong thần thoại Bắc Âu sử dụng vũ khí gì?', '["Kiếm", "Cung", "Búa", "Giáo"]', 2],
            ['Thánh Gióng dùng gì để đánh giặc?', '["Tre ngà", "Súng thần công", "Nỏ thần", "Gươm thần"]', 0],
            ['Nhân vật nào được sinh ra từ bọc trăm trứng?', '["Lạc Long Quân", "Hùng Vương", "Các con của Âu Cơ", "Thánh Gióng"]', 2],
          ]
        },
      ]
    },
    {
      'name': 'Địa lý & Du lịch',
      'iconCode': 'f57d', // globe-americas
      'subcategories': [
        {
          'name': 'Địa danh Việt Nam',
          'questions': [
            ['Thủ đô của Việt Nam là gì?', '["Hồ Chí Minh", "Đà Nẵng", "Hà Nội", "Hải Phòng"]', 2],
            ['Đỉnh núi cao nhất Việt Nam?', '["Fansipan", "Pu Si Lung", "Bạch Mộc Lương Tử", "Tây Côn Lĩnh"]', 0],
            ['Hang động lớn nhất thế giới nằm ở đâu?', '["Quảng Bình", "Quảng Ninh", "Lào Cai", "Ninh Bình"]', 0],
            ['Đà Lạt thuộc tỉnh nào?', '["Đắk Lắk", "Lâm Đồng", "Gia Lai", "Kon Tum"]', 1],
            ['Đảo Phú Quốc thuộc tỉnh nào?', '["Kiên Giang", "Cà Mau", "Bà Rịa - Vũng Tàu", "Khánh Hòa"]', 0],
          ]
        },
        {
          'name': 'Các quốc gia thế giới',
          'questions': [
            ['Paris là thủ đô của nước nào?', '["Anh", "Đức", "Pháp", "Ý"]', 2],
            ['Đất nước nào có diện tích lớn nhất thế giới?', '["Mỹ", "Trung Quốc", "Nga", "Canada"]', 2],
            ['Thủ đô của Nhật Bản là gì?', '["Seoul", "Bắc Kinh", "Tokyo", "Bangkok"]', 2],
            ['Quốc kỳ Mỹ có bao nhiêu ngôi sao?', '["48", "49", "50", "51"]', 2],
            ['Kanguru là biểu tượng của nước nào?', '["Áo", "Úc", "New Zealand", "Nam Phi"]', 1],
          ]
        },
        {
          'name': 'Kỳ quan thiên nhiên',
          'questions': [
            ['Đỉnh Everest nằm ở dãy núi nào?', '["Andes", "Hy Mã Lạp Sơn", "Rocky", "Alps"]', 1],
            ['Sông Amazon nằm ở châu lục nào?', '["Châu Phi", "Châu Mỹ", "Châu Á", "Châu Âu"]', 1],
            ['Thác Niagara nằm ở biên giới hai nước nào?', '["Mỹ - Mexico", "Mỹ - Canada", "Brazil - Argentina", "Pháp - Đức"]', 1],
            ['Vạn Lý Trường Thành nằm ở đâu?', '["Việt Nam", "Hàn Quốc", "Trung Quốc", "Mông Cổ"]', 2],
            ['Kim tự tháp Giza nằm ở nước nào?', '["Ai Cập", "Sudan", "Libya", "Tunisia"]', 0],
          ]
        },
        {
          'name': 'Khám phá châu lục',
          'questions': [
            ['Châu lục nào lạnh nhất thế giới?', '["Châu Á", "Châu Âu", "Nam Cực", "Bắc Cực"]', 2],
            ['Châu nào đông dân nhất?', '["Châu Phi", "Châu Á", "Châu Mỹ", "Châu Âu"]', 1],
            ['Sa mạc Sahara nằm ở châu nào?', '["Châu Á", "Châu Phi", "Châu Mỹ", "Châu Úc"]', 1],
            ['Châu Âu được ngăn cách với Châu Á bởi dãy núi nào?', '["Dãy Ural", "Dãy Alps", "Dãy Andes", "Dãy Rocky"]', 0],
            ['Sông Nin chảy qua châu lục nào?', '["Châu Á", "Châu Phi", "Châu Mỹ", "Châu Âu"]', 1],
          ]
        },
        {
          'name': 'Bản đồ & Khí hậu',
          'questions': [
            ['Việt Nam nằm ở múi giờ số mấy?', '["GMT+6", "GMT+7", "GMT+8", "GMT+9"]', 1],
            ['Đường Xích đạo chia Trái Đất thành mấy nửa?', '["2", "3", "4", "5"]', 0],
            ['Khí hậu Việt Nam mang tính chất gì?', '["Ôn đới", "Nhiệt đới gió mùa", "Hàn đới", "Hoang mạc"]', 1],
            ['Dụng cụ nào dùng để xác định phương hướng?', '["Đồng hồ", "La bàn", "Thước kẻ", "Nhiệt kế"]', 1],
            ['Trên bản đồ, hướng Bắc thường nằm ở đâu?', '["Trên", "Dưới", "Trái", "Phải"]', 0],
          ]
        },
      ]
    },
    {
      'name': 'Công nghệ & Kỹ thuật',
      'iconCode': 'f108', // laptop, replaced desktop
      'subcategories': [
        {
          'name': 'Lập trình',
          'questions': [
            ['Ngôn ngữ nào dùng để phát triển Flutter?', '["Java", "Python", "Dart", "C++"]', 2],
            ['HTML dùng để làm gì?', '["Tạo cấu trúc web", "Lập trình logic", "Quản lý dữ liệu", "Thiết kế đồ họa"]', 0],
            ['Python nổi tiếng trong lĩnh vực nào?', '["Web frontend", "AI & Data Science", "Game mobile", "Hệ điều hành"]', 1],
            ['Vòng lặp nào không có trong Python?', '["for", "while", "do-while", "Tất cả đều có"]', 2],
            ['"Bug" trong lạp trình nghĩa là gì?', '["Tính năng", "Lỗi", "Vi rút", "Mã độc"]', 1],
          ]
        },
        {
          'name': 'Trí tuệ nhân tạo (AI)',
          'questions': [
            ['ChatGPT do công ty nào phát triển?', '["Google", "Microsoft", "OpenAI", "Meta"]', 2],
            ['AI viết tắt của từ gì?', '["Artificial Intelligence", "Auto Internet", "Apple Inc", "Advanced Interface"]', 0],
            ['Robot Sophia nổi tiếng vì điều gì?', '["Chạy nhanh nhất", "Giống người và có quyền công dân", "Bay vào vũ trụ", "Nấu ăn ngon"]', 1],
            ['Deep Learning là tập con của?', '["Machine Learning", "Blockchain", "IoT", "Cloud Computing"]', 0],
            ['Tương lai AI có thể thay thế con người hoàn toàn không?', '["Chắc chắn", "Không thể", "Chưa biết", "Tùy lĩnh vực"]', 3],
          ]
        },
        {
          'name': 'Mạng internet',
          'questions': [
            ['WWW viết tắt của gì?', '["World Wide Web", "World Web Wide", "Web World Wide", "Wide World Web"]', 0],
            ['Giao thức nào dùng để duyệt web an toàn?', '["HTTP", "HTTPS", "FTP", "SSH"]', 1],
            ['Facebook được thành lập bởi ai?', '["Steve Jobs", "Bill Gates", "Mark Zuckerberg", "Elon Musk"]', 2],
            ['Wifi dùng sóng gì để truyền tải dữ liệu?', '["Sóng âm", "Sóng vô tuyến", "Sóng ánh sáng", "Sóng biển"]', 1],
            ['Google Search là gì?', '["Mạng xã hội", "Công cụ tìm kiếm", "Trình duyệt web", "Hệ điều hành"]', 1],
          ]
        },
        {
          'name': 'Thiết bị điện tử',
          'questions': [
            ['CPU được ví như bộ phận nào của máy tính?', '["Tim", "Mắt", "Não", "Tay"]', 2],
            ['iPhone là sản phẩm của hãng nào?', '["Samsung", "Apple", "Xiaomi", "Sony"]', 1],
            ['RAM có chức năng gì?', '["Lưu trữ lâu dài", "Lưu trữ tạm thời", "Xử lý đồ họa", "Cung cấp điện"]', 1],
            ['Thiết bị nào dùng để nhập dữ liệu vào máy tính?', '["Màn hình", "Bàn phím", "Loa", "Máy in"]', 1],
            ['Hệ điều hành phổ biến nhất trên máy tính cá nhân?', '["macOS", "Linux", "Windows", "Android"]', 2],
          ]
        },
        {
          'name': 'Vũ trụ công nghệ',
          'questions': [
            ['Ai là người sáng lập Microsoft?', '["Steve Jobs", "Bill Gates", "Jeff Bezos", "Larry Page"]', 1],
            ['Công ty nào có vốn hóa lớn nhất thế giới (thường xuyên)?', '["Apple", "Nokia", "Yahoo", "BlackBerry"]', 0],
            ['Elon Musk là CEO của công ty xe điện nào?', '["Ford", "Toyota", "Tesla", "VinFast"]', 2],
            ['Hệ điều hành Android do ai phát triển?', '["Apple", "Microsoft", "Google", "Samsung"]', 2],
            ['Mạng xã hội chia sẻ video ngắn phổ biến?', '["Facebook", "YouTube", "TikTok", "Zalo"]', 2],
          ]
        },
      ]
    },
    {
      'name': 'Giải trí & Nghệ thuật',
      'iconCode': 'f1fc', // paint-brush
      'subcategories': [
        {
          'name': 'Âm nhạc',
          'questions': [
            ['Đàn tranh có bao nhiêu dây (cơ bản)?', '["16", "6", "4", "12"]', 0],
            ['Ai được mệnh danh là "Ông hoàng nhạc Pop"?', '["Elvis Presley", "Michael Jackson", "Justin Bieber", "Bruno Mars"]', 1],
            ['Nhạc cụ nào có phím đen và trắng?', '["Guitar", "Violin", "Piano", "Trống"]', 2],
            ['Bài hát "Quốc ca" Việt Nam do ai sáng tác?', '["Phạm, Tuyên", "Trịnh Công Sơn", "Văn Cao", "Hoàng Việt"]', 2],
            ['Bolero là dòng nhạc gì?', '["Nhạc Rock", "Nhạc trữ tình", "Nhạc Rap", "Nhạc điện tử"]', 1],
          ]
        },
        {
          'name': 'Điện ảnh',
          'questions': [
            ['Giải thưởng danh giá nhất của điện ảnh Mỹ?', '["Oscar", "Cannes", "Baeksang", "Cánh Diều Vàng"]', 0],
            ['Phim nào có doanh thu cao nhất mọi thời đại (tính đến 2023)?', '["Titanic", "Avatar", "Avengers: Endgame", "Star Wars"]', 1],
            ['Đạo diễn phim "King Kong" quay tại Việt Nam?', '["Jordan Vogt-Roberts", "James Cameron", "Steven Spielberg", "Christopher Nolan"]', 0],
            ['Hãng phim hoạt hình nổi tiếng với chuột Mickey?', '["Pixar", "DreamWorks", "Disney", "Ghibli"]', 2],
            ['Diễn viên đóng vai Iron Man là ai?', '["Chris Evans", "Robert Downey Jr.", "Chris Hemsworth", "Tom Holland"]', 1],
          ]
        },
        {
          'name': 'Hội họa & Kiến trúc',
          'questions': [
            ['Bức tranh Mona Lisa đang được trưng bày ở đâu?', '["Bảo tàng Louvre", "Bảo tàng Anh", "Bảo tàng Vatican", "Bảo tàng Mỹ thuật"]', 0],
            ['Leonardo da Vinci là người nước nào?', '["Pháp", "Ý", "Đức", "Anh"]', 1],
            ['Tháp Eiffel nằm ở thành phố nào?', '["London", "Berlin", "Paris", "Rome"]', 2],
            ['Họa sĩ nào tự cắt tai mình?', '["Picasso", "Van Gogh", "Monet", "Dali"]', 1],
            ['Chùa Một Cột có kiến trúc giống hình gì?', '["Bông sen", "Lá cọ", "Cái quạt", "Ngọn đuốc"]', 0],
          ]
        },
        {
          'name': 'Văn học',
          'questions': [
            ['Tác phẩm "Truyện Kiều" của ai?', '["Nguyễn Trãi", "Nguyễn Du", "Hồ Xuân Hương", "Nguyễn Khuyến"]', 1],
            ['Nhà văn nào viết bộ truyện Harry Potter?', '["J.K. Rowling", "Tolkien", "Stephen King", "Dan Brown"]', 0],
            ['Chí Phèo là nhân vật của nhà văn nào?', '["Ngô Tất Tố", "Vũ Trọng Phụng", "Nam Cao", "Thạch Lam"]', 2],
            ['Tác phẩm "Dế Mèn phiêu lưu ký" dành cho lứa tuổi nào?', '["Người lớn", "Thiếu nhi", "Người già", "Phụ nữ"]', 1],
            ['Ai là tác giả của "Nhật ký trong tù"?', '["Tố Hữu", "Hồ Chí Minh", "Phan Bội Châu", "Phan Chu Trinh"]', 1],
          ]
        },
        {
          'name': 'Thể thao',
          'questions': [
            ['Môn thể thao nào được gọi là "môn thể thao vua"?', '["Bóng rổ", "Bóng đá", "Bóng chuyền", "Bơi lội"]', 1],
            ['World Cup được tổ chức mấy năm một lần?', '["2", "3", "4", "5"]', 2],
            ['Kỷ lục chạy 100m thế giới thuộc về ai?', '["Usain Bolt", "Tyson Gay", "Asafa Powell", "Carl Lewis"]', 0],
            ['Trong bóng đá, đội hình chính thức có bao nhiêu người?', '["10", "11", "12", "9"]', 1],
            ['Việt Nam vô địch AFF Cup lần đầu năm nào?', '["1998", "2008", "2018", "2020"]', 1],
          ]
        },
      ]
    },
  ];
}
