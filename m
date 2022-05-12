Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noz0W-0005ex-6t
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 22:56:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36258)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz0V-0005ce-IL
 for grub-devel@gnu.org; Wed, 11 May 2022 22:56:51 -0400
Received: from mail-vs1-xe33.google.com ([2607:f8b0:4864:20::e33]:44648)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz0U-0008Fo-2k
 for grub-devel@gnu.org; Wed, 11 May 2022 22:56:51 -0400
Received: by mail-vs1-xe33.google.com with SMTP id x8so3834875vsg.11
 for <grub-devel@gnu.org>; Wed, 11 May 2022 19:56:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=r8ATEGSziRJCnkNPYYtN4XGWmkK7wiON2UAAJm8y7bY=;
 b=pwRjFt2H0T0AazkvCKsBlWkOi4qpFr402iISsDukl5Hvh0Q73t3GeuB5SBCuBnO7D+
 Gocm905Js7tdZa/CtTF2eohZlbiiChMh4Pyarv3jHaZZu8pQkbYiQRvUhVscM4pbnyrH
 K1SzdSbJwwQZSVu8+mPHzkmpi+V+lN2KSd542fR/zYr5nXHdJ/DtG90t6IJ8obxSGONV
 B9Lnh7Cyk4MllQJvvQy08NEkrdmjE/6THh9eZXesdMxlOiktP9U/MOQ7yjmAYBdNZJuo
 8J0bnEhGa+nKzxhvucB+NDRKIyp0aNtGovMRkeLuLs82jjnwHeAZUZ+wGysA9LcPFgV6
 0nyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=r8ATEGSziRJCnkNPYYtN4XGWmkK7wiON2UAAJm8y7bY=;
 b=jC5XYHY+4KFo2tqGyImhDVi1M3alSVxMCcQRBFvkdTbtONpfVCe85SZ+3bxooYzafo
 akeODFFkCL9WC86VsIPuYhKKBgaOX2X0v0lDMet3+1Z8mqg5t+0jNvMUXRvK7S7z4ZLm
 T7RMupvcNb8QhHM01uCRD5u1ik5pGZOgtkeOfg77f+ygvDySJh0eA2WngM1hw9xSskOq
 ElhkZDjZ5CZc2BeNfUtVvi7iYsqQcjVKaDEsUzPs7oidbZPpHesw22Z/q4+BI4fhgcj5
 ugJL9MLhWOZW7lw4uFS8K7gO+yLLSil71aGWBjymMyVwX0JQLOUT2voDNuyA9xhVqtjK
 W7Ag==
X-Gm-Message-State: AOAM530HvzhMzIj0AN9KEX1e+WFvm2ukzBBg4o6xfR0GirwLqLTeBf6C
 oGpFKzPUccMQIK2dgMju1dqvg5b8TEAfEGMp
X-Google-Smtp-Source: ABdhPJyaDT+4wtlbg4cgl/SKE41qxDjyOB7VwX1s851D67ltdNQaD1GupQ1Tm+8OuRidwhHGoMpOeA==
X-Received: by 2002:a05:6102:e12:b0:32d:7291:22fd with SMTP id
 o18-20020a0561020e1200b0032d729122fdmr14891946vst.0.1652324209247; 
 Wed, 11 May 2022 19:56:49 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 m7-20020a05612210e700b0034e6f1fd05esm490769vko.40.2022.05.11.19.56.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 May 2022 19:56:48 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/7] docs: Make note of i386-pc specific usage of halt command
Date: Wed, 11 May 2022 21:56:20 -0500
Message-Id: <aae11bdc2d9cf3d59d09ed6dd87f3160c0d3bdbe.1652323528.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652323528.git.development@efficientek.com>
References: <cover.1652323528.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e33;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe33.google.com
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
X-List-Received-Date: Thu, 12 May 2022 02:56:51 -0000

The --no-apm option is only available on the i396-pc target.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index c5310fdec..e003be7ca 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4567,10 +4567,10 @@ type are omitted, then the partition will be inactive.
 @node halt
 @subsection halt
 
-@deffn Command halt @option{--no-apm}
-The command halts the computer. If the @option{--no-apm} option
-is specified, no APM BIOS call is performed. Otherwise, the computer
-is shut down using APM.
+@deffn Command halt [@option{--no-apm}[
+The command halts the computer. On the i386-pc target, the @option{--no-apm}
+option, or short @option{-n}, is specified, no APM BIOS call is performed.
+Otherwise, the computer is shut down using APM on that target.
 @end deffn
 
 
-- 
2.34.1


