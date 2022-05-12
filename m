Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noz0V-0005dM-Np
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 22:56:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36244)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz0T-0005YG-W2
 for grub-devel@gnu.org; Wed, 11 May 2022 22:56:50 -0400
Received: from mail-ua1-x92a.google.com ([2607:f8b0:4864:20::92a]:46677)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz0S-0008G4-Eq
 for grub-devel@gnu.org; Wed, 11 May 2022 22:56:49 -0400
Received: by mail-ua1-x92a.google.com with SMTP id x21so1500770uan.13
 for <grub-devel@gnu.org>; Wed, 11 May 2022 19:56:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=O3W0a0U8RCFy2cMT44sLOnfi2WDzEZIF3vpN417T8Bo=;
 b=72K7LAO2L0T2eiQ8dfm8MHAsy8Mc8yMWn1NUS2ysz5dOHkUHHWLCHS6e7k0c6Tvj25
 jfqoCfvMTxdFTzcAsUvsBs/IbH8I1a+3WvzEqUyd5sn9adt2pTxiMYHWnGJEcQ5p8wYa
 ZoOnZ9JZUetT0z0iaaBu0RMGRxh1A2ES2tkN8jffHRa+r7sfEYLM5CwIae0RHyKXFI75
 wouv3Cj2ZNqJrKTNZmJEwgO53uLRE2RK2g+Hnq/Cuag2MI0Mgu4xKvcX+IfSmj+Z5qgl
 62hrL6qk5vfaLkyy3V37vJqnFf8nnLP3SRrfHUJTjC/VEPE3V0aRJ23gInnFBz2BXMK/
 bmzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=O3W0a0U8RCFy2cMT44sLOnfi2WDzEZIF3vpN417T8Bo=;
 b=y/kvj//yFEjCumdL1DiMp2Yql0r/FgBBFKVUkhly4w4CWBWg1dCW0y/92H56kq1Vke
 eV5j1VbXeuurZ73bUI2cWFrlRk1VM9n0d9EkCjMAshJLK5eES1n/oXtBuxjqJM2tbGBq
 TWLzZo0q5E0MarBzwHZRSJdDENIT/y6y1xSzgVXjGT0jraIWO9w4KGCARG4YBMtFZS/c
 EVe6fDx4WArmPoTaU+nx4DAnHlArURaZCv/4Gix0lDwbaZWuVj/6LVeCmyqQogR7w5hg
 qsYwGKDZq+oGOQ5pKY0fTjnrKeP970EZ0+dvpX4Xho7gKQMnYGTsBimB9V5372rF3/Ra
 EB3A==
X-Gm-Message-State: AOAM531bO1/oMLFjrCU1MmQDHD8RXfzqbwPb376Hmqa8t8Zs4sw2Oool
 s2vlsV9/NEtw1rsthm0TiEiq8rfsTlsq0i8T
X-Google-Smtp-Source: ABdhPJwwbQH8UlscZoFrBZEY2rB4btc1SsXZ+ZvBq9wwZ1WkxjiVafVG0guYBF19ANtmDKdJ9iuxiQ==
X-Received: by 2002:ab0:5945:0:b0:365:7d38:d80a with SMTP id
 o5-20020ab05945000000b003657d38d80amr14580804uad.89.1652324207337; 
 Wed, 11 May 2022 19:56:47 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 m7-20020a05612210e700b0034e6f1fd05esm490769vko.40.2022.05.11.19.56.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 May 2022 19:56:46 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/7] docs: Make note that sendkey is only available on i386-pc
Date: Wed, 11 May 2022 21:56:19 -0500
Message-Id: <a5a0dbbcc183efd055baa8e26c3b8bfbb31e3c54.1652323528.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652323528.git.development@efficientek.com>
References: <cover.1652323528.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::92a;
 envelope-from=development@efficientek.com; helo=mail-ua1-x92a.google.com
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
X-List-Received-Date: Thu, 12 May 2022 02:56:50 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 11c66160e..c5310fdec 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5103,7 +5103,9 @@ Insert keystrokes into the keyboard buffer when booting.  Sometimes an
 operating system or chainloaded boot loader requires particular keys to be
 pressed: for example, one might need to press a particular key to enter
 "safe mode", or when chainloading another boot loader one might send
-keystrokes to it to navigate its menu.  
+keystrokes to it to navigate its menu.
+
+Note: This command is currently only available on the i386-pc target.
 
 You may provide up to 16 keystrokes (the length of the BIOS keyboard
 buffer).  Keystroke names may be upper-case or lower-case letters, digits,
-- 
2.34.1


