Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mj4eX-0002py-Sc
	for mharc-grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45738)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mj4eW-0002nW-Ux
 for grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:28 -0400
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731]:37686)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mj4eV-0005td-7o
 for grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:28 -0400
Received: by mail-qk1-x731.google.com with SMTP id r8so9662882qkp.4
 for <grub-devel@gnu.org>; Fri, 05 Nov 2021 12:13:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=+Ggn66xftzoGriGKl4V6PCXBWndiIHEOUZPpV/zf+yU=;
 b=UyKLlOqrfGdFOVZcKmKG+nDpisL9ezfQ87tolvIDxeamsJzL0Ki2xlqHMxw4ux5Z43
 S//Sn+14GMONz72dVZiBfC21k0LXCdMWjcnf+6Ts+W1f8s3rE9ycT+mIC4KRbwUGIXNS
 DIxOMR3GaRP4o43xovj9IIBAn946ytA8cUtkewQkWIxYhK1ie8zv6o6ZoCKy0rr5N66x
 LI1k6dvlmcYhz1Y0qK1DfC2pqdLl1IWiCPxufB7GxPiikLzeZK6WLNv5MS6lJAr6t4GQ
 6bvNtEyl4+t1hmP/eYO1k8w3n8VMx33MT7FEkhZrK27UUzrCU/QqjPJJ4V924xQ7JrXl
 oqVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=+Ggn66xftzoGriGKl4V6PCXBWndiIHEOUZPpV/zf+yU=;
 b=Uoo8EknyYixzxO0TYdvwLBd5Zxi5qc5ghATEOYMmb/CEwWFiawwkEFM8iHNYUYoHQj
 xkGPoIUABw3x0zMLkrrwVg5U0As9NwHVGxcEdEdJ/7B8EkuLnL95oRoeIcABoS6WHncr
 Vqk4JR9CqPnvmxfK2awG6btGzVUkREmEe0+fc1zzIvaLUYLN0J8mLeZUuAQmeBSmUYlq
 B5EIfuTo96mkJUnVxlIkGuParSNTZmX8NR2+sJcFbq7iVeNMNfzLY5C2+d2GlHW0Hw62
 9Jk3Mzd9G2k4JGCnfWa5ZWYk47dONQklCZo4QO7j/HH7NU9o+3MKwI00yLp7Az8O5VDE
 xVBQ==
X-Gm-Message-State: AOAM531t6lLMTMtmTRcszynwHG/Rh5u+a5pqrkHJPzbrwtiBARtrqOQt
 rgkVVaelc20RjmU4bdvu2EtD5A==
X-Google-Smtp-Source: ABdhPJxOmjn07Pnb0uknL1pM3IIl3VuKNP46rFMx1myvcc+l73wWlq+rktLReb2p/6nM5lyA/HWSuQ==
X-Received: by 2002:a05:620a:4512:: with SMTP id
 t18mr29989432qkp.401.1636139605188; 
 Fri, 05 Nov 2021 12:13:25 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id x7sm6495454qkp.62.2021.11.05.12.13.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 05 Nov 2021 12:13:24 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/4] docs: Fix broken links in development docs
Date: Fri,  5 Nov 2021 14:12:57 -0500
Message-Id: <00784114c1dbdf0d53da5282913ca376e08ace5e.1636139441.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1636139441.git.development@efficientek.com>
References: <cover.1636139441.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
X-Spam_score_int: -8
X-Spam_score: -0.9
X-Spam_bar: /
X-Spam_report: (-0.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, TVD_APPROVED=1 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 05 Nov 2021 19:13:29 -0000

Use the Git Book as a reference for documentation on Git as no other link
was provided. Other links were broken because they used @url instead of
@uref and needed a comma separator between link and link text.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub-dev.texi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
index 1beff25a7..3e05def1f 100644
--- a/docs/grub-dev.texi
+++ b/docs/grub-dev.texi
@@ -96,8 +96,8 @@ This edition documents version @value{VERSION}.
 @node Getting the source code
 @chapter Getting the source code
 
-GRUB is maintained using the @uref{GIT revision
-control system}.  To fetch:
+GRUB is maintained using the @uref{https://git-scm.com/book/en/v2,
+GIT revision control system}.  To fetch:
 
 @example
 git clone git://git.sv.gnu.org/grub.git
@@ -346,8 +346,8 @@ manual and try GRUB 2 out to see what you think is missing from there.
 
 Here are additional pointers:
 @itemize
-@item @url{https://savannah.gnu.org/task/?group=grub GRUB's Task Tracker}
-@item @url{https://savannah.gnu.org/bugs/?group=grub GRUB's Bug Tracker}
+@item @uref{https://savannah.gnu.org/task/?group=grub, GRUB's Task Tracker}
+@item @uref{https://savannah.gnu.org/bugs/?group=grub, GRUB's Bug Tracker}
 @end itemize
 
 If you intended to make changes to GRUB Legacy (<=0.97) those are not accepted
@@ -461,7 +461,7 @@ and the FSF clerks have dealt with your copyright assignment.
 @section When you are approved for write access to project's files
 
 As you might know, GRUB is hosted on
-@url{https://savannah.gnu.org/projects/grub Savannah}, thus the membership
+@uref{https://savannah.gnu.org/projects/grub, Savannah}, thus the membership
 is managed by Savannah. This means that, if you want to be a member of this
 project:
 
-- 
2.27.0


