Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pscop-00036d-GA
	for mharc-grub-devel@gnu.org; Sat, 29 Apr 2023 01:08:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pscok-00036M-7u
 for grub-devel@gnu.org; Sat, 29 Apr 2023 01:08:18 -0400
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pscoi-0002Nv-Bp
 for grub-devel@gnu.org; Sat, 29 Apr 2023 01:08:18 -0400
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-6187beb05c0so460526d6.3
 for <grub-devel@gnu.org>; Fri, 28 Apr 2023 22:08:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1682744895;
 x=1685336895; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Ci9fhp1PRHG/jhBUHSa0+o+nWfNKOcH9dkL/vD+2pmo=;
 b=O0TvG5SQOCglRhFhXvm0AAW2SUH7pfSsKmNE55Z1UUEgx4N48Ba1tV/ctI6e6YJmMS
 qdUUFRyo2dZj7pD6HqifNPQ7615DJzHpET1FnjQgYYrWmBMyd/USn0zbo+AdV2HBa4qr
 wki5TDNzi91bKjg3U6AbPo1L439ipTJbC5iHPTvuDzD08KyjfIp61E5YzSDjcqd5hrx0
 s6qonEpB+xcOks4Xb+CDS358FdQ1jxsyhNAzauZ9KqdjrMA4i/1bBqY+dt0cdUFnng5y
 o2E7n5dYz1tP30hoMEBOLvVPLXjFdSjgCe9ExtAMsb9lYOFd0H9WNsQRwmhu/EZviwDo
 jRnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1682744895; x=1685336895;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Ci9fhp1PRHG/jhBUHSa0+o+nWfNKOcH9dkL/vD+2pmo=;
 b=QV+l9qiCMCAP1cnCgr7un5DDUK08M+/Gr3zoTWdIOHTAERFkmgkylG5WkAIu/DcAOs
 WH9Zk4cRdpktVlYVa1B4OPvZESsRDV5G6M6mSOGpFslso3C1KWmr2xps0sc+c3FSyLZI
 Q4Gxx5mO8umOa4Dslwrn2CR0BzX4MTegck29YKFkkI8TM4bz2zJSTb2DfBpx4qWSl8xe
 A7f4hFsSGWlzgcVxY1uP4yP0qwVoIY8LfOn0OYsnKaO8YQMZfqnTs72JpLfg1gHgNTVv
 akgy8DmGaBsWdtopL4FEWxSwLJTEyl7wMcMJqaxuTFXqfTaP/sfvPN7SxNronIWvYVhr
 R4wQ==
X-Gm-Message-State: AC+VfDz/LnqbU7NG6+NVh3GamIoCypn+ecRM3w8gTNyZ3WAZdn72L4Kq
 1W4QqPmIT+cy/0F6cG9ph9srqLIZ8aI599E/TwQ=
X-Google-Smtp-Source: ACHHUZ4Mnodx59KnpxoXrq/bh+8/LdZH6MTbmE6Nf+3ZyamUqqqZqU5wdgtLdbq2357Y3rFkIsRoAg==
X-Received: by 2002:a05:6214:27ec:b0:5f1:5f73:aed7 with SMTP id
 jt12-20020a05621427ec00b005f15f73aed7mr11404062qvb.27.1682744894864; 
 Fri, 28 Apr 2023 22:08:14 -0700 (PDT)
Received: from localhost.localdomain ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 n8-20020a0ce548000000b005ef5f7c1ae1sm6902946qvm.105.2023.04.28.22.08.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Apr 2023 22:08:14 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] INSTALL: Document that building grub-mkfont requires
 xfonts-unifont
Date: Sat, 29 Apr 2023 00:08:03 -0500
Message-Id: <20230429050803.96269-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2a.google.com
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
X-List-Received-Date: Sat, 29 Apr 2023 05:08:19 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
Daniel you asked for this a couple months ago and I just remembered to send
it.

Glenn
---
 INSTALL | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/INSTALL b/INSTALL
index 1c54bd8dc99c..87947df15386 100644
--- a/INSTALL
+++ b/INSTALL
@@ -42,6 +42,9 @@ To build GRUB's graphical terminal (gfxterm), you need:
 * FreeType 2.1.5 or later
 * GNU Unifont
 
+To build grub-mkfont the unicode fonts are required (xfonts-unifont package
+on Debian).
+
 If you use a development snapshot or want to hack on GRUB you may
 need the following.
 
-- 
2.34.1


