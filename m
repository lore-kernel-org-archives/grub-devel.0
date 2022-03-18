Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nV6JL-0006KN-Pi
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2022 02:42:07 -0400
Received: from eggs.gnu.org ([209.51.188.92]:60250)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nV6JK-0006HZ-Dz
 for grub-devel@gnu.org; Fri, 18 Mar 2022 02:42:06 -0400
Received: from [2607:f8b0:4864:20::732] (port=41608
 helo=mail-qk1-x732.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nV6JF-0004mc-Ml
 for grub-devel@gnu.org; Fri, 18 Mar 2022 02:42:05 -0400
Received: by mail-qk1-x732.google.com with SMTP id v15so6131295qkg.8
 for <grub-devel@gnu.org>; Thu, 17 Mar 2022 23:42:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=jYlu7t2vYNXjcB4DX/2RtlPFaLvx8utFJhAaxlM9TZs=;
 b=jyfmRnEOIRsvLlxZgGEpztMlQAQe+FKhkRWNLrkU1CeHlI71YZESUXw3USQCE7GbHt
 aI8zmwJbhfc0XwYUGujVJUVR+Fhylzb1p3rqBUz69+nV1yND7U4SRSYsako9FTVjdw+C
 V/TbvqkugpAzh1nW4qPvboV3qmzojNaDJ8KSQ4zG4s1Tnyj558meuqE2apK0K2UgsZsc
 08zj+mSs3a0rb0ZOIxv6tKpDBGCsz+K0gGAsaLZ0SgqEi15xQMAtcs4R+CeEhaFkfmox
 BIxoVbafmufaHrgi9tau661LNRaRUSzdVRpiIzFtqDCA2L7IkE1I62PZDwR1NQ5WUGIP
 ezKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=jYlu7t2vYNXjcB4DX/2RtlPFaLvx8utFJhAaxlM9TZs=;
 b=dInwZSuBgHbsXO1JUtxwGBRrrN77Mmw2PwLbxYjD9Q0mCZYe6IhbFSkYhgDAR2BrcR
 v4XrA9jE05KwDYwpr1XBBpIlqRq9swTxkQXJBMa1RGlwg3POzzlQAlG0O7LILC2mqhHq
 v1qL/a62bik2msMbZ/edJniTuv9ZzutqmwLc4tMwAaJV8y5trmr6/fUYnkatxx6adhii
 LSmmOJ+DKdYgcpQ4e8azXlcfRYXQ3RFmNV2NazYEBF4IBsoFppszSWgvQu0JCPGRkqSb
 zWGWFNCdj/mLX12O1rIrKODJP/pMsaaaUXNjjA2kOVznlnOcjLFMzKoDH2d+RU7xJfRV
 vCog==
X-Gm-Message-State: AOAM531RLEGHZ5rv6o/Qlaa4ApZPde6cnmPk0QVOV47wBWrhfFWNBK/T
 I8gzKHOHvfNWtCp1PZPFw1Ar+PE5OCrrbg==
X-Google-Smtp-Source: ABdhPJy3y2moWMHRQzJz2n6x7/+nQCWT3LyutLEwTy8/lDONECFPX/0ARzFXBtE5TJqK14mp6NGMGw==
X-Received: by 2002:a37:45d3:0:b0:47a:645e:137f with SMTP id
 s202-20020a3745d3000000b0047a645e137fmr4989784qka.535.1647585720509; 
 Thu, 17 Mar 2022 23:42:00 -0700 (PDT)
Received: from localhost.localdomain (51-15-0-88.rev.poneytelecom.eu.
 [51.15.0.88]) by smtp.gmail.com with ESMTPSA id
 y12-20020a05622a164c00b002e1e277885esm5054063qtj.8.2022.03.17.23.41.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Mar 2022 23:42:00 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/5] Configure cleanups and a fix
Date: Fri, 18 Mar 2022 01:41:34 -0500
Message-Id: <cover.1647585376.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::732
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 18 Mar 2022 06:42:06 -0000

The first patch is a fix to bring configure inline with the INSTALL
documentation which says that HOST_* variables supercede their unprefixed
counterparts. In fact, prior to this change the HOST_CC variable was
ignored and set unconditionally as $CC.

The following 4 patches are changes to cleanup configure.

Glenn

Glenn Washburn (5):
  configure: Allow HOST_CC to override CC
  configure: Sort AM_CONDITIONALs alphabetically
  configure: Remove dead code
  configure: Remove unused CFLAGS definitions
  configure: Whitespace changes to improve readability

 configure.ac | 151 ++++++++++++++++++++++-----------------------------
 1 file changed, 66 insertions(+), 85 deletions(-)

-- 
2.27.0


