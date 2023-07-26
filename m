Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qOlcN-0000ay-Qn
	for mharc-grub-devel@gnu.org; Wed, 26 Jul 2023 17:00:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qOlcM-0000aq-Bi
 for grub-devel@gnu.org; Wed, 26 Jul 2023 17:00:22 -0400
Received: from mail-ua1-x929.google.com ([2607:f8b0:4864:20::929])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qOlcK-00041W-OS
 for grub-devel@gnu.org; Wed, 26 Jul 2023 17:00:22 -0400
Received: by mail-ua1-x929.google.com with SMTP id
 a1e0cc1a2514c-794cddcab71so156013241.1
 for <grub-devel@gnu.org>; Wed, 26 Jul 2023 14:00:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1690405219;
 x=1691010019; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=rVzhkj+d+p0gPjft74hQN8KbaIL2THZAkyJ/r9HwlgQ=;
 b=l/43GoEKsElFm6CECE4FmnKmiDN0JBEqsxeTNBsMJ97s7PUFaHvObcFm73tKBXvDDN
 YfOxEL96lAFeIOjk26Pj4Mq+px3651VvgSn/5sN5Kq15PWXqVahjlkcJsh5+YFNgc/oM
 +EhM58hbpRuIE5rK0GxSwJTo3zq8wHKBalBNLJOzHYZ3qfPsOHew8/Czf3oIJceEjbaP
 MWuwxA9ulSPTTGUL5RFyyJTx1bc4MjprGpRITYT/WZmxZ+5iIBrC7DSGLp87PVL5Vhz5
 CJSna3WU36THoYakcviZPTD307iqns4/gPce20ToCRKMWJ5YxvQaZ3AkHRYydhKhyvr9
 cnhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690405219; x=1691010019;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=rVzhkj+d+p0gPjft74hQN8KbaIL2THZAkyJ/r9HwlgQ=;
 b=ea1GlTHry7Xj88TptgVC0cqYf3m4o/JXDFtCNXUD3XGAuThivC9Vk90gW6ji0oxIHV
 evz7ezD4pVUkID2dhe3GlekI6HPOp7TqzNCsgi17Zwd8AJCtm7F+WZ4N3116KZQLDMQP
 lM+HY0ySPXT3Qx1KXbNhtiqVDR7gApyci+v37iwMGd3n7iEJ+hT9izvCxOJpVZxPszdS
 EUB9JqywRyEH/QR3vZVfvHdgqE17GnO//Pm27VEdryPh7o05lsT8OIUIXY1DuW0PcG/i
 nrNT2BMY7gZMsEkpICzaPRtpiuoSftvLTqZ/+tyWzPFB+1jazB6AVDGYNIDQ9iH4Xmx6
 TyJQ==
X-Gm-Message-State: ABy/qLaDP02NBjJDu1dnbhhMQa3wmbV7dfy9BuaExC/qCvad74MSW3sG
 +MyYE3uZDjcrFMh+P63dJz4k3zYfb0yeW1PY/BE=
X-Google-Smtp-Source: APBJJlE2H2GSxa1GXaL47Zlpf7h+WhnYHK4Tw+OVaJKChskHiq5/tQXZf4ogggXm6rj3K7hMWgGyWw==
X-Received: by 2002:a05:6102:3167:b0:447:4316:415a with SMTP id
 l7-20020a056102316700b004474316415amr267978vsm.31.1690405219322; 
 Wed, 26 Jul 2023 14:00:19 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 k16-20020a9f30d0000000b00786e3afb765sm14506uab.0.2023.07.26.14.00.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 26 Jul 2023 14:00:18 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Jones <pjones@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/4] efi: Print GDB command for loading symbols if variable
 exists
Date: Wed, 26 Jul 2023 16:00:02 -0500
Message-Id: <b65e7a8bac40f375fdf63acb4b0ccff9639f88cd.1690405064.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1690405064.git.development@efficientek.com>
References: <cover.1690405064.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::929;
 envelope-from=development@efficientek.com; helo=mail-ua1-x929.google.com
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
X-List-Received-Date: Wed, 26 Jul 2023 21:00:22 -0000

If the variable "enable_earlyinit_gdbinfo" exists, print the GDB command
needed to properly load symbols in an attached GDB session. This variable
must come from the environment block stored in the GRUB_ENV EFI variable,
which allows this to get printed as early as possible.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/kern/efi/init.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
index 18329b1eacd7..3dce0308cce8 100644
--- a/grub-core/kern/efi/init.c
+++ b/grub-core/kern/efi/init.c
@@ -142,6 +142,8 @@ grub_efi_env_init (void)
 void
 grub_efi_init (void)
 {
+  const char *value;
+
   grub_modbase = grub_efi_section_addr ("mods");
   /* First of all, initialize the console so that GRUB can display
      messages.  */
@@ -155,6 +157,10 @@ grub_efi_init (void)
   /* Populate environment with variables from EFI envblk, if it exists.  */
   grub_efi_env_init ();
 
+  value = grub_env_get ("enable_earlyinit_gdbinfo");
+  if (value != NULL && !grub_strcmp (value, "1"))
+    grub_efi_print_gdb_info ();
+
   /*
    * Lockdown the GRUB and register the shim_lock verifier
    * if the UEFI Secure Boot is enabled.
-- 
2.34.1


