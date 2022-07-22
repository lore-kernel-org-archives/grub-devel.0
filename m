Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oEnK1-0001ao-4R
	for mharc-grub-devel@gnu.org; Fri, 22 Jul 2022 03:43:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54846)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oEnJs-0001Y5-T3
 for grub-devel@gnu.org; Fri, 22 Jul 2022 03:43:34 -0400
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c]:34806)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oEnJr-0006WF-0i
 for grub-devel@gnu.org; Fri, 22 Jul 2022 03:43:32 -0400
Received: by mail-qk1-x72c.google.com with SMTP id c3so3086608qko.1
 for <grub-devel@gnu.org>; Fri, 22 Jul 2022 00:43:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=owv0GFy2XjyQSCKpAnMrum2YG2UI7m+yZw2K1tpqiWo=;
 b=IRD0oH2ME9E6mnoUhgyGTzpPY7B9v8AGdiquA7P3OOifhWV58Hfnd4y5zNVt5W1y4f
 nTow70nIt4XuDfjZXO5Q0Qi7qT2++EQ3f46ccNArcQbYK27WvQ/DzZPFqgGoI2YBtE3y
 ukoiSi/l6TfaliPS0NWE0IikTuqsVaDjsfy9f/uehDnipOS/KgeI1NrktnYdmjpnTAlL
 apa1rOUKktEm7+yaQpQyv6UAPNLT1EgNHiHI0za140LR+DlLCrpzXcZKWZm0Axuwzh/t
 BhgkviJP2a9zAJK/jBXSwwu4wkjdjFVPDhwouEmhJq0kT7UQ6LeefpagiljXLazh1R5O
 yzgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=owv0GFy2XjyQSCKpAnMrum2YG2UI7m+yZw2K1tpqiWo=;
 b=liEJdttjI5rxUw8AnVt5gZWWXZ7sTrBT43VP1H6UDN2SMQT9F5IUOSrG0wolr0BDrU
 xKU6uFrKCb7qqoJkQ8eQowhVm3vExqt77OJOmceeEuuzm/tchO7ia5ulcoN2SDFsdlSd
 wuNGqsbbbtb2riAZ5jSZGLfmD/1IkppBBRn+BSLdayx6Mlr9I6w33vxeRZHBxtaQ7qyM
 nrH5HaCWb/BrQGejd+IFLtimJkt2XRahu3kvHlWvnZZNV1+YDdV9tdDd1iSrla+NCs10
 IAN/2SGstx5rNYU50z3YRW75POqaLO8UKNWv8i6kAAWunFOslwxlzarq257bNN4Iufxk
 JlBA==
X-Gm-Message-State: AJIora98B5ZGsVypwEe/eIOY+p5SFxNTBM4t0Hrg7gPe3Vh6L2O6qfZW
 UJOB2HYaFak1fQiJR8Px7MpWByBsjjkI2A==
X-Google-Smtp-Source: AGRyM1vCk42AMVYr2koWvEKJEi36mSqmoE+leSXsQYQxOm8RPldZy+ODZMrULu73EU35piU+tCAAiQ==
X-Received: by 2002:a05:620a:1907:b0:6a6:2fac:462f with SMTP id
 bj7-20020a05620a190700b006a62fac462fmr1523944qkb.213.1658475809025; 
 Fri, 22 Jul 2022 00:43:29 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 x2-20020a05620a448200b006a8b6848556sm2955254qkp.7.2022.07.22.00.43.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 22 Jul 2022 00:43:28 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Patrick Steinhardt <ps@pks.im>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 0/2] cryptodisk: Allows UUIDs to be compared in a
 dash-insensitive manner
Date: Fri, 22 Jul 2022 02:43:12 -0500
Message-Id: <cover.1658475502.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72c.google.com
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
X-List-Received-Date: Fri, 22 Jul 2022 07:43:36 -0000

Updates since v3:
 * Rebase onto latest master
 * Whitespace fixes

Glenn

Glenn Washburn (2):
  luks, luks2: Force header.uuid to be NULL terminated
  cryptodisk: Allows UUIDs to be compared in a dash-insensitive manner

 grub-core/disk/cryptodisk.c |  4 ++--
 grub-core/disk/geli.c       |  2 +-
 grub-core/disk/luks.c       | 24 +++++++-----------------
 grub-core/disk/luks2.c      | 18 +++++++-----------
 include/grub/misc.h         | 27 +++++++++++++++++++++++++++
 5 files changed, 44 insertions(+), 31 deletions(-)

-- 
2.34.1


