return {
    { id="job_offer", title="새로운 직장의 제안", symbol="직장", minAge=20, maxAge=65,
      description="더 높은 연봉의 회사에서 이직 제안을 받았다. 업무 강도가 높아질 수 있다.",
      choices={
        {text="이직한다", effects={money=15, health=-5, mental=-10, relationship=-5}, result="새로운 도전은 시련이었지만 재정은 단단해졌다."},
        {text="현재 직장에 남는다", effects={money=0, health=5, mental=5, relationship=0}, result="안정적인 일상을 지키며 여유를 되찾았다."}
      }},
    { id="love", title="뜻밖의 사랑", symbol="사랑", minAge=20, maxAge=55,
      description="한 사람과 깊은 관계로 발전할 기회가 찾아왔다.",
      choices={
        {text="마음을 표현한다", effects={mental=12, relationship=15, money=-3}, result="서로의 시간을 나누는 따뜻한 관계가 시작됐다."},
        {text="지금은 피한다", effects={mental=-5, relationship=-5, money=3}, result="겸손한 결단이었지만 마음 한구석은 쓸쓸했다."}
      }},
    { id="family", title="부모님의 부탁", symbol="가족", minAge=25, maxAge=70,
      description="가족이 예상치 못한 비용 문제로 도움을 요청했다.",
      choices={
        {text="도움을 보낸다", effects={money=-12, relationship=15, mental=5}, result="한동안 재정은 빠듯했지만 가족의 신뢰를 얻었다."},
        {text="사정을 설명한다", effects={money=5, relationship=-10, mental=-5}, result="스스로를 지켰지만 서로의 마음은 멀어졌다."}
      }},
    { id="health", title="건강검진의 이상", symbol="건강", minAge=30, maxAge=80,
      description="건강검진에서 생활 습관을 바꿔야 한다는 권고를 받았다.",
      choices={
        {text="운동과 식단을 바꾼다", effects={money=-5, health=15, mental=5}, result="시간과 비용은 들었지만 건강이 다시 살아났다."},
        {text="일단 미룬다", effects={money=3, health=-12, mental=-3}, result="당장은 편했지만 몸은 경고를 계속했다."}
      }},
    { id="friend_business", title="친구의 사업 제안", symbol="친구", minAge=22, maxAge=65,
      description="오랜 친구가 함께 사업을 시작하자고 제안했다.",
      choices={
        {text="함께 도전한다", effects={money=-8, mental=8, relationship=12, health=-3}, result="성공과 실패를 함께 겪으며 우정이 깊어졌다."},
        {text="응원만 한다", effects={money=3, relationship=-3, mental=0}, result="재정은 지켰지만 친구의 여정에는 동참하지 않았다."}
      }},
    { id="study", title="새로운 공부", symbol="공부", minAge=20, maxAge=60,
      description="낯선 분야를 배우고 자격증에 도전할 수 있는 기회가 있다.",
      choices={
        {text="밤공부를 시작한다", effects={money=-5, health=-5, mental=8, relationship=-3}, result="바쁜 시간이었지만 세상을 보는 시야가 넓어졌다."},
        {text="지금은 쉬기로 한다", effects={money=2, health=3, mental=-2, relationship=3}, result="잠시 쉬며 주변 사람들과 시간을 보냈다."}
      }},
    { id="trip", title="떠나는 제안", symbol="여행", minAge=20, maxAge=75,
      description="낯선 곳에서 몇 달 살 수 있는 여행 제안이 들어왔다.",
      choices={
        {text="배낭을 챙긴다", effects={money=-12, health=3, mental=15, relationship=-5}, result="낯선 풍경은 잊지 못할 추억이 되었다."},
        {text="현실을 지킨다", effects={money=8, mental=-3, relationship=5}, result="안정적인 선택을 했지만 길을 떠났던 상상은 남았다."}
      }},
    { id="windfall", title="예상치 못한 행운", symbol="행운", minAge=20, maxAge=80,
      description="작은 투자나 우연한 기회가 뜻밖의 수익을 가져왔다.",
      choices={
        {text="미래를 위해 저축한다", effects={money=15, mental=5}, result="여유 자금이 생겨 더 긴 시야로 선택할 수 있게 됐다."},
        {text="소중한 사람들과 나눈다", effects={money=-5, mental=12, relationship=12}, result="기쁨을 나누자 행운은 관계로 남았다."}
      }},
    { id="crisis", title="갑작스러운 위기", symbol="위기", minAge=20, maxAge=80,
      description="돈과 건강을 동시에 흔드는 긴급한 문제가 발생했다.",
      choices={
        {text="모든 자원을 써서 해결한다", effects={money=-15, health=10, mental=-5}, result="재정은 흔들렸지만 위험은 피했다."},
        {text="최소한의 비용으로 버틴다", effects={money=-3, health=-10, mental=-8, relationship=-3}, result="일단 버텼지만 몸과 마음에 상처가 남았다."}
      }},
    { id="promotion", title="승진의 갈림길", symbol="직장", minAge=30, maxAge=60,
      description="책임은 커지지만 월급도 오르는 승진 자리가 제안됐다.",
      choices={
        {text="책임을 받아들인다", effects={money=12, health=-8, mental=-5, relationship=-5}, result="조직에서 인정받았지만 개인 시간은 줄었다."},
        {text="커리어를 조정한다", effects={money=-3, health=8, mental=8, relationship=5}, result="속도를 낮추고 삶의 균형을 되찾았다."}
      }},
    { id="money", title="큰 지출의 선택", symbol="돈", minAge=20, maxAge=80,
      description="집, 장비, 투자 중 하나를 선택해야 하는 상황이다.",
      choices={
        {text="안전한 자산에 투자한다", effects={money=10, mental=-2}, result="당장은 소박했지만 자산은 조금씩 자랐다."},
        {text="아끼고 현재를 즐긴다", effects={money=-3, mental=8, relationship=3}, result="재정보다 지금의 행복을 택했다."}
      }},
    { id="ordinary", title="평범한 하루", symbol="일반", minAge=20, maxAge=80,
      description="특별한 일은 없었다. 그래서 삶은 조용히 흘렀다.",
      choices={
        {text="관계를 돌본다", effects={relationship=8, mental=5, money=-2}, result="대화 한 번이 평범한 하루를 따뜻하게 만들었다."},
        {text="자기 관리에 집중한다", effects={health=7, mental=5, relationship=-2}, result="컨디션을 회복하며 다음 해를 준비했다."}
      }}
}
