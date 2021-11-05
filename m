Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mj4ea-0002w7-1z
	for mharc-grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45762)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mj4eY-0002qu-4v
 for grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:30 -0400
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735]:37690)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mj4eV-0005ty-Q9
 for grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:29 -0400
Received: by mail-qk1-x735.google.com with SMTP id r8so9662958qkp.4
 for <grub-devel@gnu.org>; Fri, 05 Nov 2021 12:13:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=G4c2npTjmDDZDcvTZmOR1TzqhIgbsQfUsH5Spd+sR50=;
 b=JXxPzyQAeZSflEMzBZsVfL9vIoKyyUJAEwqyG3Tbjo20pt2FAVFEyo8M+vnSGkGjKo
 cFrThHGX4l6oIztPvPRm0CVyIpGP0+bbQLt57S48WHoWiIJGEiGFODiXXlUEvmkvI6Ma
 7I3csIb046OcYN1AXXIFiEwB8cyand6J/5/76dD3X+/SKllU7ZcYxv1s7VQRGZuBoDTs
 dd+TB7kYnuYIR+IuVgXmrIAEPdGosJKOnW1STo9QhWuxo/n2hrC6V2oueJuamL5mpkr1
 rCRvVkL+ZxxLuO6KdxVMmo16nIANsIwcbLjZlfmUL8QvRIzPVbWK41llJ/2vc4YS0G8p
 76HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=G4c2npTjmDDZDcvTZmOR1TzqhIgbsQfUsH5Spd+sR50=;
 b=ySg3/yhlXoxQIH8n4JoDgEGPKF/g/oSTNeRPiYHpRRBPNDC8Ri2jOkzXPFBpdriJ4T
 z+XUdxqpUi4rZxQNfWF21b3VOMZvxOTrwgLlFoZ69uzT61bhOzlGy4Zq2eoqjORH+rsB
 W6tFHi6Ka/0gFOoQ1x5XzBRSBA60BwUHBHVWQYtRRN835MHefaI4ivy/pm7Zv/6ZG5Rw
 tCnlhHXWqe2vtrboeao88oUftA++mjpZC5KRxrzo/iKkflT71sIOa49bFgB+R5y/2/Mb
 vaPPqWEtZtHGdw6/e6RAKATgon11PHIdklrAG6hiGsk4PLc4ZfzBDaJiUGHqBWvvmr3l
 HcoA==
X-Gm-Message-State: AOAM532zakoknetieE0m87iJYCjtcTITKeSW9KmGO/gGSdqub4Bapgz2
 cckQp7Op1TfJRwBi82WzN7Sz7Q==
X-Google-Smtp-Source: ABdhPJxBpBaQCB5V7UjBBJAERWfn8WnXKphjJjXdyT+xVkO8fsBvGhQnQGHRMhqHu2/Qshf7HyEsfA==
X-Received: by 2002:a05:620a:1981:: with SMTP id
 bm1mr7726489qkb.113.1636139606886; 
 Fri, 05 Nov 2021 12:13:26 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id x7sm6495454qkp.62.2021.11.05.12.13.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 05 Nov 2021 12:13:26 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/4] docs: Add documentation on packages for building
 documentation
Date: Fri,  5 Nov 2021 14:12:58 -0500
Message-Id: <508ebd8907773774d816243305d1559ba9c12f24.1636139441.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1636139441.git.development@efficientek.com>
References: <cover.1636139441.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::735;
 envelope-from=development@efficientek.com; helo=mail-qk1-x735.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 05 Nov 2021 19:13:30 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 INSTALL | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/INSTALL b/INSTALL
index 8a2b617f3..a64f63723 100644
--- a/INSTALL
+++ b/INSTALL
@@ -90,6 +90,10 @@ Note that `make check' will run and many tests may complete successfully
 with only a subset of these prerequisites. However, some tests may be
 skipped or fail due to missing prerequisites.
 
+To build the documentation you'll need:
+* texinfo, for the info and html documentation
+* texlive, for building the dvi and pdf documentation (optional)
+
 Configuring the GRUB
 ====================
 
@@ -146,7 +150,10 @@ The simplest way to compile this package is:
   8. Type `make install' to install the programs and any data files and
      documentation.
 
-  9. You can remove the program binaries and object files from the
+  9. Type `make html' or `make pdf' to generate the html or pdf
+     documentation.  Note, these are not built by default.
+
+ 10. You can remove the program binaries and object files from the
      source code directory by typing `make clean'.  To also remove the
      files that `configure' created (so you can compile the package for
      a different kind of computer), type `make distclean'.  There is
-- 
2.27.0


