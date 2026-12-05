return {
    window = { width = 1280, height = 720, title = "Life Roulette - 인생 룰렛" },
    stats = {
        money = { name = "돈", initial = 50, min = 0, max = 100 },
        health = { name = "건강", initial = 50, min = 0, max = 100 },
        mental = { name = "심리", initial = 50, min = 0, max = 100 },
        relationship = { name = "관계", initial = 50, min = 0, max = 100 }
    },
    life = { startAge = 20, endAge = 80 },
    slots = {
        symbols = { "돈", "직장", "건강", "사랑", "가족", "친구", "공부", "여행", "행운", "위기" },
        spinDuration = 1.15,
        spinInterval = 0.07
    }
}
