Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p29fb-00023s-J6
	for mharc-grub-devel@gnu.org; Mon, 05 Dec 2022 06:29:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p29fa-00023k-BF
 for grub-devel@gnu.org; Mon, 05 Dec 2022 06:29:58 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p29fY-00058W-R4
 for grub-devel@gnu.org; Mon, 05 Dec 2022 06:29:58 -0500
Received: by mail-pg1-x535.google.com with SMTP id h193so10220096pgc.10
 for <grub-devel@gnu.org>; Mon, 05 Dec 2022 03:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=RQsNR/eikWTOd3p+FjlQ7+NB/EYR3cF2IAURhdGeqIs=;
 b=EnEONa25QmM1PoHBnh5yz4Q1Z94xxOyblS0D6y22Ua0QXGrKELsC2YVnNVq71iJHVb
 K/VnsI25DoHSBDg8cG15wo9ibZabdxym2mf89ne+ujZJUlQHxMhg4w+g0yD8XmgLMmJj
 YExwsqz1QlImhRdWUkWVxHn7QCsmiKyL4oyBqSuvhKuEvOGwsy/XL4gpFKVh8mqyaUkg
 gJpboyyV1701+gslZmCFrV7EieNfHMWRIOkjBlh0Wx+cAOMdCOytqh1G7XEv09ZRDmj7
 pw+PXH0aYLbYt/cHychGz2Szpmm6u/+yP4YG65eeJguY3ekcnQofJ8KXOPg7a5G0be2P
 E1Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=RQsNR/eikWTOd3p+FjlQ7+NB/EYR3cF2IAURhdGeqIs=;
 b=AoD+X61U+/NCnjbIyhrko5tQEyovcnbmEI/QU4FTUJSZFZhnX3FBY+k1plZeRGUn1y
 odlmE2LSMPDYSqi13mJWk0yIRHa+P4RABdsDWVVUdKJtU3VtvKdux/UbJQgssw7bJRBo
 ufpAE0Oo9Zv3Y8Z067GrLXtZ9YE6xDFeFsPYrTdosNznrYEXzUSsvEnpTs077NPB6tP+
 LrvYLwVL0x3fL0bJJQLD7EmUBO69m3NOJv3dUEqi7baNN+n5+U2eipRm8QBKjbhUxsMs
 vk0ZlKHjLggZkLn4FxjKDID6FolDq7+hCPOIXXln/Uob+ACMCF217yHOGYsdEbrtpp+i
 Eayw==
X-Gm-Message-State: ANoB5pkWE2iyUUVShXmAlPObkCyneaLXXt4p5bYD9PceCi+XnrFqjobN
 jHjHk+T/aNPoft+6voAlB7dPW94qaeU=
X-Google-Smtp-Source: AA0mqf67LiQ4qER/M3fGLgDklddFF72/S65KJNfNn7BpP3dL5MV83GlgpDLqbGG3lXl5yOPn64N9NQ==
X-Received: by 2002:aa7:80c4:0:b0:574:8c08:595f with SMTP id
 a4-20020aa780c4000000b005748c08595fmr52505075pfn.38.1670239794726; 
 Mon, 05 Dec 2022 03:29:54 -0800 (PST)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 b7-20020a170902650700b0018869119e37sm10381729plk.142.2022.12.05.03.29.53
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 05 Dec 2022 03:29:54 -0800 (PST)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH 0/5] Font fixes and preliminary HiDPI support
Date: Mon,  5 Dec 2022 19:29:35 +0800
Message-Id: <20221205112940.246486-1-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pg1-x535.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 05 Dec 2022 11:29:58 -0000

Hi,

PATCH 1-3 are additional fixes to font code.

PATCH 4-5 are the refactored and rebased version of HiDPI patches. They
add preliminary HiDPI support for gfxterm. There is no HiDPI support for
gfxmenu yet.

Best Regards,
Zhang Boyang



