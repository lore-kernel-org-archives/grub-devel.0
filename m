Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npeTa-0007jJ-O3
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 19:13:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56242)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npeTZ-0007fE-75
 for grub-devel@gnu.org; Fri, 13 May 2022 19:13:37 -0400
Received: from mail-vk1-xa32.google.com ([2607:f8b0:4864:20::a32]:44635)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npeTX-0007Tt-LS
 for grub-devel@gnu.org; Fri, 13 May 2022 19:13:36 -0400
Received: by mail-vk1-xa32.google.com with SMTP id o132so4890646vko.11
 for <grub-devel@gnu.org>; Fri, 13 May 2022 16:13:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Y708y4+f1X80Mf36alZPdJLz5V1SBgK3x0YfXNhf800=;
 b=sDqxPJahS5bOxJrshl+64XwiTKKFF5KXtUX9Pi8l9RBiFkdnryp+7j7PSHNhLKxfNr
 m7/NSToInVZSBkRBIsMNzLgi5Su828n4oxU5YQfFJJFTjsLSZi87IsMF+QY2dzW0gJDY
 zTx4BjtBuoUR+RjlgXF56zGRNIObApZSp3sRdqQ/z9TD861vE8kpkrUVHsz4rYXhJJ6a
 LOqqs8ZFENVXD9YZAn1IgcvRG4uMDwJSU2vopmJo2Rzpy9XTnyeBkbpsZz4GC/nQmSn8
 o2zNYqAn9xPZluteVpPBUTxWNkoZQmBEAF5E3673eKaKIi4eoOeLtMMSo75ptko3NKPO
 JRNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Y708y4+f1X80Mf36alZPdJLz5V1SBgK3x0YfXNhf800=;
 b=BRl/3TlnFafki/HyHOASvgocXw31i48Nrci5jqoDVvUM67T9grwutSjg4WM9XjwFz7
 EdzE63aZP3NR1VOdFHJXkAovTc2Yx58ZF3bPnjXaR5aM3NxW+A2fzEYYICvhk4kgqy7R
 wk8br33qLCekdh9XcggonkxYrBwL93Xo5oRfgJL/YH02vG7MUoxKc0vrOwdMN0DRbuyu
 C6Ec5GwDbb443dHkNeWtEIRmuPZ0u51omykno3GLW0kXnhpZujdodoHBZAVdVPmBi56k
 OpSigTtLw1qbaeShs5MvXD4IYStFHhYlGfvPMZvVyY05Exyoa19Yc0zH8FtqAVuud04B
 HlOA==
X-Gm-Message-State: AOAM533tnmPbeHE2g0OAVoEEtGTXQc0Gk2VTbiLTYRbRilaT0/Q/4k/k
 ObmgvPvQAcErgSg0WpIearZNFnLkFbVSyRtq
X-Google-Smtp-Source: ABdhPJwAjvBes65DtPtcVmdRMNQ2KIRG+UltlZ1+IYRwNS0dW/cp5O+HDin+OQJSkW8+reZa02Vc7g==
X-Received: by 2002:a05:6122:c56:b0:34e:5891:906d with SMTP id
 i22-20020a0561220c5600b0034e5891906dmr3135648vkr.7.1652483614559; 
 Fri, 13 May 2022 16:13:34 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 129-20020a1f1387000000b0034e6f1fd067sm423865vkt.49.2022.05.13.16.13.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 May 2022 16:13:34 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Jones <pjones@redhat.com>, Robbie Harwood <rharwood@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 13/15] gdb: Allow running user-defined commands at GRUB
 start
Date: Fri, 13 May 2022 18:12:46 -0500
Message-Id: <64797129bb3d852551ed8d9395e0e57ac2e3a98a.1652482822.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652482822.git.development@efficientek.com>
References: <cover.1652482822.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a32;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa32.google.com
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
X-List-Received-Date: Fri, 13 May 2022 23:13:37 -0000

A new command, run_on_start, is created which handles some complexities
of the EFI platform when breaking on GRUB start. If GRUB start is hooked,
run "onstart" command if it is defned.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_grub.in | 44 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
index 57152b718..03122bc7f 100644
--- a/grub-core/gdb_grub.in
+++ b/grub-core/gdb_grub.in
@@ -36,6 +36,8 @@ end
 define dynamic_load_symbols
 	dynamic_load_kernel_exec_symbols $arg0
 
+	run_on_start
+
 	# We may have been very late to loading the kernel.exec symbols and
 	# and modules may already be loaded. So load symbols for any already
 	# loaded.
@@ -170,6 +172,41 @@ document num_modules
 	Given a module name print its address or NULL if not loaded.
 end
 
+define run_on_start
+	# TODO: Add check to see if _start symbol is defined, if not, then
+	# the symbols have not yet been loaded and this command will not work.
+	watch *_start
+	set $break_efi_start_bpnum = $bpnum
+	commands
+		silent
+		delete $break_efi_start_bpnum
+		break _start
+		commands
+			silent
+			delete $break_efi_start_bpnum
+			set $onstart_name = "onstart"
+			is_user_command $onstart_name
+			if $ret
+				onstart
+			end
+			continue
+		end
+		set $break_efi_start_bpnum = $bpnum
+		continue
+	end
+end
+document run_on_start
+	On some targets, such as x86_64-efi, even if you know where the
+	firmware will load the grub image, you can not simply set a break
+	point before the image is loaded because loading the image
+	overwrites the break point in memory. So setup a hardware watch
+	point, which does not have that problem, and if that gets triggered,
+	then reset the break point. If a user-defined command named
+	"onstart" exists it will be run after the start is hit.
+	NOTE: This assumes symbols have already been correctly loaded for
+	the EFI application.
+end
+
 ###
 
 set confirm off
@@ -180,13 +217,20 @@ set confirm off
 # fail.
 
 set $platform_efi = $_streq("@platform@", "efi")
+set $target = "@target-cpu@-@platform@"
 
 if ! $runonce
 	if $platform_efi
 		# Only load the executable file, not the symbols
 		exec-file kernel.exec
 	else
+		if $_streq($target, "i386-pc")
+			add-symbol-file boot.image
+			add-symbol-file diskboot.image
+			add-symbol-file lzma_decompress.image
+		end
 		file kernel.exec
+		run_on_start
 		runtime_load_module
 	end
 
-- 
2.34.1


