Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1W6x-00081J-V4
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 10:34:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54420)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1W6v-0007wI-N8
 for grub-devel@gnu.org; Fri, 31 Jul 2020 10:34:13 -0400
Received: from mail-qv1-xf43.google.com ([2607:f8b0:4864:20::f43]:39801)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1W6t-0007aZ-RC
 for grub-devel@gnu.org; Fri, 31 Jul 2020 10:34:13 -0400
Received: by mail-qv1-xf43.google.com with SMTP id o2so14172221qvk.6
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 07:34:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=eFesNFAtlxoAQEBqp5cbB3b7Zflf05nqfqtgRpLTdsg=;
 b=vo1vEzsZCLUF8yXLQNQYfGgg3fx4ixB9PO9I78FDwpLuJpkzFNND/5ImEZqf7lprji
 1c6M3X6POXQXPDwzkAYkIVswlmgg51AFIEYXEsU475Wnk6JSKOLp5hdh2ZkPKSVGPUf5
 Hu+8Ooa5igMJG9fSXNk/56fUctlEzxX0HUoWmf1Ua9rd2c9lzwIhfS9K36YtWcmvIDCm
 QFn1lQ8cTOumgMMk7B3DrRCaN4cTJqZMrN96LwtknbCDwRHMEt/r5m46Q2pj/F3DGjEC
 HH3z8MrtGJH74DHYfO5Q8fNDyT75T8twlsYzOwx8AYVnqWOEf3mw84xaCZUPxLXIegaC
 nYqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=eFesNFAtlxoAQEBqp5cbB3b7Zflf05nqfqtgRpLTdsg=;
 b=XXTgqkAveH5X6YN0m2bdDrTz2gVsRQV7bTBMwh7W0C1u4jxWln5A/MqKn2/1VzH8Nj
 Q5qfPDJK0pBrz1+zsPUyGja72MSnFpPp3tkTpfzoSMtkdPWrc4HcTTcErXilkfZnqeuI
 gYB/ZAzqnMz4OrO7nlrgG472vDW8tyEjDLTJcN3mueN9/5+GtlPzjLGwaYyDA2fzW8f6
 l/+wCbMvP+tYzGyjTSDT0kOXe7U+92KLoiJtRys3OZR2UnATrCCMPSGdkbeE4uV7kJUz
 l/PeuG64C/Z60c2E0JsS4GEqnGWJne4uppDrf+8/dbxBLKghvAOqjZTw0hvV6OJe8c1/
 YhkQ==
X-Gm-Message-State: AOAM533uf077cb5PP3Y+hfBcxeE4VR3mgP1ceq8uLtRfX4TUpmXS2rFJ
 CiaTcdZB8VC3WL0wfNAgEmNefCtNO5E=
X-Google-Smtp-Source: ABdhPJwyiYGf5LRZI1OK7c8W57WRL0m0GRNDO4v5RaJlUOSaevsgGQqtEVlSAei5EEPCbj8jGjLETA==
X-Received: by 2002:a62:3385:: with SMTP id z127mr3989864pfz.31.1596206049934; 
 Fri, 31 Jul 2020 07:34:09 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id x136sm9856240pfc.28.2020.07.31.07.34.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 07:34:09 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] docs/grub: Support for loading and concatenating multiple
 initrds.
Date: Fri, 31 Jul 2020 09:33:21 -0500
Message-Id: <20200731143323.1650165-4-development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20200731143323.1650165-1-development@efficientek.com>
References: <20200731143323.1650165-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f43;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf43.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 31 Jul 2020 14:34:14 -0000

This has been available since January of 2012, but has not been documented.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 1ce9993a5..935aa1bf3 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4498,22 +4498,22 @@ about each of the commands whose names begin with those @var{patterns}.
 @node initrd
 @subsection initrd
 
-@deffn Command initrd file
-Load an initial ramdisk for a Linux kernel image, and set the appropriate
-parameters in the Linux setup area in memory.  This may only be used after
-the @command{linux} command (@pxref{linux}) has been run.  See also
-@ref{GNU/Linux}.
+@deffn Command initrd file [file @dots{}]
+Load, in order, all initial ramdisks for a Linux kernel image, and set
+the appropriate parameters in the Linux setup area in memory.  This may only
+be used after the @command{linux} command (@pxref{linux}) has been run.  See
+also @ref{GNU/Linux}.
 @end deffn
 
 
 @node initrd16
 @subsection initrd16
 
-@deffn Command initrd16 file
-Load an initial ramdisk for a Linux kernel image to be booted in 16-bit
-mode, and set the appropriate parameters in the Linux setup area in memory.
-This may only be used after the @command{linux16} command (@pxref{linux16})
-has been run.  See also @ref{GNU/Linux}.
+@deffn Command initrd16 file [file @dots{}]
+Load, in order, all initial ramdisks for a Linux kernel image to be booted in
+16-bit mode, and set the appropriate parameters in the Linux setup area in
+memory.  This may only be used after the @command{linux16} command
+(@pxref{linux16}) has been run.  See also @ref{GNU/Linux}.
 
 This command is only available on x86 systems.
 @end deffn
-- 
2.25.1


