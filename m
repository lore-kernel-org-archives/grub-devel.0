Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qOjai-0005RR-AB
	for mharc-grub-devel@gnu.org; Wed, 26 Jul 2023 14:50:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qOjag-0005R5-3v
 for grub-devel@gnu.org; Wed, 26 Jul 2023 14:50:30 -0400
Received: from mail-vk1-xa2b.google.com ([2607:f8b0:4864:20::a2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qOjae-00040W-Pi
 for grub-devel@gnu.org; Wed, 26 Jul 2023 14:50:29 -0400
Received: by mail-vk1-xa2b.google.com with SMTP id
 71dfb90a1353d-4865c9f9d9bso350508e0c.1
 for <grub-devel@gnu.org>; Wed, 26 Jul 2023 11:50:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1690397426;
 x=1691002226; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=mzO8njjErFnumlCeRJSlAA049sB1atEHNbflclTOBBk=;
 b=cEJuoVARjwMaBdpYsTNoLURZfbitDEywKaxyxMz+T6auBVasoizUubFmUc7p5WBXKx
 uVQll7yLUlz2xYh31IurnMjYluTIAQbXs++ukyUlYLQTMFCVx92+r/QAVT9knrd5wxKU
 uvjcY5DfL1imdqXPAaBCeOi2Lix69pibCfxfQRfYmiojcZ1tqtou1o6C6pfg2RE0Mv+n
 p04VwXX3XoaAG960F54/ZXhud+gkFntl3Svp/G4RFoht2vDXSweU35KuW4kEqAPxQtcw
 IwUwiZOBSpr80pkWddvjjYV7tcQCr3t8d53Ajb4TcNHAPX1O6pd70CozbBu2eA25KR04
 x9cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690397426; x=1691002226;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=mzO8njjErFnumlCeRJSlAA049sB1atEHNbflclTOBBk=;
 b=OXIM3RqI5xw3G4fI1KiOteofTEXpc/qhwyIkoe/LFv3uxEO3G3CCHF4t6C/P8kMMrV
 JEoTCSUWYspKfU7iDyQ/RRsmasPNQh0K88aMOyc1xERPe2hhJuJr4JbVqSSIJ0br5dzz
 L4NZu3Qe+KDFvvY7SDxJ57mAMRnIvM5iOoreWT9DFl6/84NHxhrrlgM9bCn1/VlxCzIm
 GESM+qPFYm3dTDt7bToZ0v1OyhXbq7sr7BEXM8+2P3Vutqz3kvinBRuogkfVylhBQ6Lu
 NsgP4oR8S73xvRT5mGhoYQKgntGxhivxcPZz9WDsb9MzGXo6ySQy5ygdFY0bKq92/lmI
 qGng==
X-Gm-Message-State: ABy/qLZc0nEh0Fhf+V7X0lWOq02J4bx2yhl7PjtbNMS1WeZ4+T5PfSLF
 kyP8Z+7hjdUY+YfiiH3oOd06B0wrzGCNeDRH3qg=
X-Google-Smtp-Source: APBJJlEfUgL9NXJW5gUwRBfMKNWRMp+ejYqBcFTuI4/uyQ5IVNBalS1LkC6d9A8aXEMfoO1XnLItyg==
X-Received: by 2002:a1f:bf15:0:b0:486:3f48:be7f with SMTP id
 p21-20020a1fbf15000000b004863f48be7fmr176182vkf.6.1690397426192; 
 Wed, 26 Jul 2023 11:50:26 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 m24-20020ac5c218000000b00481830391a0sm2153670vkk.34.2023.07.26.11.50.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 26 Jul 2023 11:50:25 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/2] Documentation on hexdump
Date: Wed, 26 Jul 2023 13:50:10 -0500
Message-Id: <cover.1690397321.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2b;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 Jul 2023 18:50:30 -0000

Add documentation on hexdump.

Glenn

Glenn Washburn (2):
  docs: Document hexdump command
  docs: A note to cat that hexdump should be used for binary data

 docs/grub.texi | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

-- 
2.34.1


