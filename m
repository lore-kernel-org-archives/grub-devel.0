Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5B86C87FCB
	for <grub-devel@archiver.kernel.org>; Fri,  1 Aug 2025 14:36:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhqnq-0008AY-EY; Fri, 01 Aug 2025 10:32:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uhqmj-0004cw-AB
 for grub-devel@gnu.org; Fri, 01 Aug 2025 10:31:10 -0400
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uhqmg-0003qS-Ti
 for grub-devel@gnu.org; Fri, 01 Aug 2025 10:31:00 -0400
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-ae3cd8fdd77so212730566b.1
 for <grub-devel@gnu.org>; Fri, 01 Aug 2025 07:30:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1754058657; x=1754663457; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=wxmtblfNxx2yvvMMA1RCySh5r2oze53k1ZDC20RNa+Q=;
 b=kkcj8EvkFCnqQmuogKrsxT+t25GabLTqiUHkehAi3Z+GMy9JAmdfLMv9R+NDEvIhRa
 Onac60hywOnwd45IogWTsFfTaQISlx+KPGIy1q1mLl+/KME/JomvhFR1KzFsXH0lW7QU
 IMFhZeZdYKnSuoP7dRdrRqAFBoo7SScMyW/WThLsnYduA+30v8j++umX3tF871IX9fSm
 HikkLS/6yzZRhbrbsoSmFB+cZDAA+U1j7H7JTWionWVG+sXAVOmSqvN+us3lPcuZEOye
 o1iB+u56xx179eajDSHXtjdnvH3Z4ef8tWPfFPpC7YRjfr4mxkaQncrH+ROT7wYZbc1T
 zGcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754058657; x=1754663457;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=wxmtblfNxx2yvvMMA1RCySh5r2oze53k1ZDC20RNa+Q=;
 b=iyBdCAU3FPCiqI7CcDOxyPUxGVoOhI2i2TVpw80i26iIVCTbLBh9wCVUTObIaTmV9F
 2d8T9M1Lk6B5cf9I15Rn3NBcjN2pUW/aZuzRYlLMz2thA3UpGxU58m18eU6Z06Ji/t4x
 1X2Dt/wdp+dHVBR9u10nu8qthssvp4dcL204uy2S+s0B9mA00G5R/Fe/3UaAf1eHXf5P
 3i1h+ZGMc7YwrfAhDxjbRCnvhZTK4CncnZwp+89P52Ey7TXnLd1jTGQLYSSyK9A/6cw1
 s43kBBjQY0TOS01WXqOcouWXfvXFiGogFlT7MdrkNwoVJhWsfm8HV7jIdexXaxSGN2Se
 0EuA==
X-Gm-Message-State: AOJu0YzIbs71EWMGYLvqVmExxSCs7bizkP2qiXzlyu7/wc90EDXiEcjn
 p0M7PK6fgv6lkH/xwR6DaaAeQUnRw2fNj83iFiVXSvBQedDs2oBefvoI9j0T617ahts=
X-Gm-Gg: ASbGncujRlQeY3948gQn3TtDXC0+MnabY2/UnAoxI+CbFmgRCkY79BLeq0IXemuK7r5
 asviAfBQL8rlpwWqel1aR02pvkPW7o38DdwJfwZfv6yzRBx4zDeXmE08hItyoCvGAm8g9m/nNY/
 oa5PXspjTshYtlCllFngHIPmBcOgwb7G5PH2tW7TrhUiE8/NQJJzEUlSlYot+OhGAcpgcDDQQ9K
 /RdYTIfubsX//8rRUq7Pnk0tjha0lwUeP2T0I04vJPAI+VPEGEd/df+ifNY7Zvj6k3FWFsHffvi
 issZWx6MzD6nH6ek+MVKPJJubphdnD+zV7WJH5t6JTMZTBTjkicczCDfjSh8xYZms6QssmC5lnG
 xG3Wz/UJDlEzjziD0QdmR3VkISClE/wgktEcicC1bAT1gxqA92a8ohg==
X-Google-Smtp-Source: AGHT+IGIHhKdRdh6ZLdCEnCjn74L/OQQ48YjFO2XyfL3894KiHxrzhjRcZPo8/KQOK2ULHIMaSOVyQ==
X-Received: by 2002:a17:907:7f2a:b0:af9:3ad2:6930 with SMTP id
 a640c23a62f3a-af93ad26c5emr139718666b.24.1754058656564; 
 Fri, 01 Aug 2025 07:30:56 -0700 (PDT)
Received: from localhost (83-228-105-85.ip.btc-net.bg. [83.228.105.85])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-af91a1e82bbsm297153766b.81.2025.08.01.07.30.55
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Aug 2025 07:30:56 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH 0/2] zfs: Support datto encryption and fix endianness handling
Date: Fri,  1 Aug 2025 14:30:38 +0000
Message-ID: <20250801143052.251913-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x634.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2l0aCB0aGVzZSBwYXRjaGVzIEknbSBhYmxlIHRvIHJlYWQgbXkgWkZTIHBhcnRpdGlvbiB3aXRo
IGVuY3J5cHRlZCBkYXRhc2V0cwphbmQgYSBiaWctZW5kaWFuIHZvbHVtZSBldmVuIHdpdGggbWl4
ZWQgZW5kaWFubmVzcyBjb250ZW50cwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
