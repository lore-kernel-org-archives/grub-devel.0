Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noz0e-00061n-8e
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 22:57:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36312)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz0b-0005sK-HD
 for grub-devel@gnu.org; Wed, 11 May 2022 22:56:57 -0400
Received: from mail-vs1-xe34.google.com ([2607:f8b0:4864:20::e34]:43966)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz0Z-0008I2-RL
 for grub-devel@gnu.org; Wed, 11 May 2022 22:56:57 -0400
Received: by mail-vs1-xe34.google.com with SMTP id c62so3842680vsc.10
 for <grub-devel@gnu.org>; Wed, 11 May 2022 19:56:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=z1op3FvsUrlppkUuZM8LOg5DiinKw6qdiWsorIneG2M=;
 b=JvzTNTuL1srnSZBFSV75uEix0u6YksHSSfWd7NnZ5REOB/7RP/J4hDo0qnxrr00H+4
 PQcoOhrpx1ADknGSOX5n7orgYSLqQOvNxOBwDMlJ8H1CfgXauF/Ie4vbTg0pr79LFUp8
 D97ykBu+P1+x4I/sGIouV+JS6Xpo+8cqiunzqgEJqPAKFpnOnhdDbbR3Nvc3XJEpy6hu
 j3ChXBvE+nb8MFloehWkojsf374XS75Y3p083xXXu0e6kMAMZP9koYoLJdP5Z5hk+YUf
 mOMG/XYc3FcqiJFCtNNJP22dOtOnQzMbRxLSAQSn+OhG0BwKiOFz3VR+TaPCu/7qg4uu
 er6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=z1op3FvsUrlppkUuZM8LOg5DiinKw6qdiWsorIneG2M=;
 b=6jpJpTMRsIDwn4chJul6mP7hfOvvb7sL+x2hXs91BPT0iS65kIPHvh/zKnqhZwN5On
 Pfzkh8oib4K2JC+m7PBn1rfcvMH+iPjwP5+XpbMapmN3u1LfEYYU7xcL677f6gNOAJJM
 GlJa4kXvU+22OpLBXvJUgWR5qJjrY44EWojUjURsLJH30FZ/SSMOD5AJx0qTkr4dJbkb
 uG84eeYlTLYYhAGFl2e+DbYauRZsbEoOK0q/iTq6/Yd+QnM7mDFO7E6/BwY6+2o6cLlb
 r05Vx9PjEsnFjruUfIpVs2xAYG823LYZZOC3cD5wQJNh3oaGSB8I3EGn/k3kUxosQegi
 o/uA==
X-Gm-Message-State: AOAM530UoXPoeeoP7uc41dJlZqJ+akE4CHOh3Mrzllzirdfj/kLu9jM0
 raNpQMrLyA9eqV3b2e6EiY3zgHdJUd2d9qkb
X-Google-Smtp-Source: ABdhPJzba5Qk+igWdBAscYS4h48o5ho4ocp9Pl83ae565Wpb/FVk3IMREiBPhngPrFWyPbajzxjZfQ==
X-Received: by 2002:a67:de09:0:b0:32c:ec2b:5cad with SMTP id
 q9-20020a67de09000000b0032cec2b5cadmr15147661vsk.64.1652324214677; 
 Wed, 11 May 2022 19:56:54 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 m7-20020a05612210e700b0034e6f1fd05esm490769vko.40.2022.05.11.19.56.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 May 2022 19:56:54 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 6/7] docs: Add under documented loader commands to beginning
 of loader section
Date: Wed, 11 May 2022 21:56:23 -0500
Message-Id: <13a7f35729e7af4a5812ff0fd4cd0ec18ecba86a.1652323528.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652323528.git.development@efficientek.com>
References: <cover.1652323528.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e34;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe34.google.com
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
X-List-Received-Date: Thu, 12 May 2022 02:56:57 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/docs/grub.texi b/docs/grub.texi
index eea575e0c..91512e317 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -3922,6 +3922,42 @@ All options are the same as in the @command{menuentry} command
 @section The list of various loader commands
 
 These commands are used to load necessary components to boot desired OS.
+Many of the loader commands are not sufficiently documented. The following is
+a list of commands that could use more documentation:
+
+@itemize @bullet
+@item @command{appleloader} -  Boot BIOS-based system.
+@item @command{freedos} - Load FreeDOS kernel.sys.
+@item @command{kfreebsd_loadenv} - Load FreeBSD env.
+@item @command{kfreebsd_module_elf} - Load FreeBSD kernel module (ELF).
+@item @command{kfreebsd_module} - Load FreeBSD kernel module.
+@item @command{kfreebsd} - Load kernel of FreeBSD.
+@item @command{knetbsd_module_elf} - Load NetBSD kernel module (ELF).
+@item @command{knetbsd_module} - Load NetBSD kernel module.
+@item @command{knetbsd} - Load kernel of NetBSD.
+@item @command{kopenbsd} - Load kernel of OpenBSD.
+@item @command{kopenbsd_ramdisk} -  Load kOpenBSD ramdisk.
+@item @command{legacy_initrd_nounzip} - Simulate grub-legacy `modulenounzip' command
+@item @command{legacy_initrd} - Simulate grub-legacy `initrd' command
+@item @command{legacy_kernel} - Simulate grub-legacy `kernel' command
+@item @command{module2} - Load a multiboot 2 module.
+@item @command{module} - Load a multiboot module.
+@item @command{multiboot2} - Load a multiboot 2 kernel.
+@item @command{multiboot} - Load a multiboot kernel.
+@item @command{ntldr} - Load NTLDR or BootMGR.
+@item @command{plan9} - Load Plan9 kernel.
+@item @command{pxechainloader} - Load a PXE image.
+@item @command{truecrypt} - Load Truecrypt ISO.
+@item @command{xnu_kernel64} - Load 64-bit XNU image.
+@item @command{xnu_kernel} - Load XNU image.
+@item @command{xnu_kextdir} -  Load XNU extension directory.
+@item @command{xnu_kext} - Load XNU extension.
+@item @command{xnu_mkext} - Load XNU extension package.
+@item @command{xnu_ramdisk} -  Load XNU ramdisk. It will be available in OS as md0.
+@item @command{xnu_resume} - Load an image of hibernated XNU.
+@item @command{xnu_splash} - Load a splash image for XNU.
+@end itemize
+
 
 @menu
 * chainloader::                 Chain-load another boot loader
-- 
2.34.1


