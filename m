Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oLArY-00086c-Mf
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2022 18:04:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33630)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mfo@canonical.com>) id 1oLArX-00085l-0F
 for grub-devel@gnu.org; Mon, 08 Aug 2022 18:04:39 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123]:45160)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mfo@canonical.com>) id 1oLArU-0005aY-Op
 for grub-devel@gnu.org; Mon, 08 Aug 2022 18:04:38 -0400
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id B71C23F46B
 for <grub-devel@gnu.org>; Mon,  8 Aug 2022 22:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1659996272;
 bh=hUhj4xVWV7i7kcWOSw9PKIOewcy2KLy7hUSFmlSeALs=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version:Content-Type;
 b=C5x4gPMs3X96lT7FUZvjS33Sa1yjbEH1fnMYLTW2cnJ2rysMykiVuBE+qkZCDgNlB
 vJ0YxebT0JZZUIV7QOvO5kNcNuTqvw4W2cXeCBnI7AUvR7pGGOhdfTxZalaLDCIW2F
 3jgk6R4c5TLgk1OOQaRWoh/7n6ZYTLhIzOjH+Vrj5uAaoIogE0ymAAs8AP739Y+SF/
 2LOvFnFt7jjEnPm8m2ANNAleN6XwAAkIvDLskTIaEi3NNlibgrq7Lv46M5MdT1pIgk
 cu8fkqmgBpdTMrbB5peJMFYm9ipwHmzFB+KoPMcKjY+dLymNljATxQKxuNlrz2CcZh
 gDyr7tDtaSkpQ==
Received: by mail-ua1-f72.google.com with SMTP id
 y47-20020a9f3272000000b003874d9b010aso2062751uad.6
 for <grub-devel@gnu.org>; Mon, 08 Aug 2022 15:04:32 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc;
 bh=hUhj4xVWV7i7kcWOSw9PKIOewcy2KLy7hUSFmlSeALs=;
 b=DPu8q9csVGd4D95najjV2BYImj4mNcuJ6IE3gyx8Oa0/MTLrwRAALth27QXugqF5sK
 Gt+lABBSmtSsHx+kwRawz6WEa44u1mV4Z7qKinkTgMHXcRoOgBrBDMZhh3n1oPyIa9rS
 XLTPYRW15CWxkhTTdAOGV32n1GpKBeN3Gx8aBXhVMt3MgPU21L1GEPqNn14EsuKBeqrR
 Y+5vsld+iB73ajmLPB19+vjlZRycPXqTc/sINBGaoEV7gP8Au5sgS70oOGT3FqFpi5up
 HjB6Coa+Uzm6Kd+wjo9eX/X0TOCkQWy+qupxDlm5cL5vW3XxiNDEz2/f2Ymm9CVhai2h
 ImXg==
X-Gm-Message-State: ACgBeo2Za/yz0trfKl4Ai+oNPOMz9bmApCMX94Epslz7tZg0asFecW16
 +cP24sZ0ImNoBpO1nXC3roEX61T8H6KESRXnR/nMuE8Cu2kPIoFEDT9TauMrpNW5NkYiPg1IyQt
 us1rZ9OXQ9t5WhGtX2OeQjGcHLt2S
X-Received: by 2002:a05:6102:3661:b0:374:a55:c5bb with SMTP id
 bg1-20020a056102366100b003740a55c5bbmr8744775vsb.20.1659996271234; 
 Mon, 08 Aug 2022 15:04:31 -0700 (PDT)
X-Google-Smtp-Source: AA6agR4RcixGU9a913K12ePM76qZ/XJttASSquSga6ChMRmePl3j6B7Rw+4czfIZANCDXGv0WsD25A==
X-Received: by 2002:a05:6102:3661:b0:374:a55:c5bb with SMTP id
 bg1-20020a056102366100b003740a55c5bbmr8744763vsb.20.1659996270995; 
 Mon, 08 Aug 2022 15:04:30 -0700 (PDT)
Received: from mfo-t470.. ([2804:14c:4e1:83a2:57f5:8be0:d968:5770])
 by smtp.gmail.com with ESMTPSA id
 a11-20020a1f980b000000b00377ada9f9f2sm9843448vke.1.2022.08.08.15.04.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 08 Aug 2022 15:04:30 -0700 (PDT)
From: Mauricio Faria de Oliveira <mfo@canonical.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Peter=20Gro=C3=9Fe?= <pegro@friiks.de>,
 Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH 1/2] templates/linux_xen: Properly load multiple initrd files
Date: Mon,  8 Aug 2022 19:04:24 -0300
Message-Id: <20220808220425.2544313-2-mfo@canonical.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20220808220425.2544313-1-mfo@canonical.com>
References: <20220808220425.2544313-1-mfo@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.123; envelope-from=mfo@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 08 Aug 2022 22:04:39 -0000

The linux_xen template can put multiple initrd files in the
same multiboot[2] module[2] command, which is against specs.

This causes ONLY the _first_ initrd file to be loaded; other
files just have filenames in a "cmdline" string of the first
initrd file and are NOT loaded.

Fix this by inserting a module[2] command per initrd file.

Before:

    # touch /boot/xen /boot/microcode.cpio
    # grub-mkconfig 2>/dev/null | grep -P '^\t(multiboot|module)'
            multiboot       /boot/xen ...
            module  /boot/vmlinuz-5.4.0-122-generic ...
            module  --nounzip   /boot/microcode.cpio /boot/initrd.img-5.4.0-122-generic

After:

    # touch /boot/xen /boot/microcode.cpio
    # grub-mkconfig 2>/dev/null | grep -P '^\t(multiboot|module)'
            multiboot      /boot/xen ...
            module  /boot/vmlinuz-5.4.0-122-generic ...
            module  --nounzip   /boot/microcode.cpio
            module  --nounzip   /boot/initrd.img-5.4.0-122-generic

Cause:

The code was copied from the linux template, which is *apparently*
equivalent.. but its initrd command grub_cmd_initrd() *supports*
multiple files (see grub_initrd_init()), while module/module2 in
grub_cmd_module() *does not* (see grub_multiboot[2]_add_module()).

See commit e86f6aafb8de ("grub-mkconfig/20_linux_xen: Support multiple early initrd images"):
    'This is basically a copy of a698240d "grub-mkconfig/10_linux:
     Support multiple early initrd images" ...'

Specs:

Both multiboot and multiboot2 specifications mention support for
'multiple boot modules' (struct/tag used for kernel/initrd files):

    "Boot loaders don’t have to support multiple boot modules,
     but they are strongly encouraged to" [1,2]

However, there is a 1:1 relationship between boot modules and files,
more or less clearly; note the usage of singular/plural "module(s)".
(Multiboot2, clearly: "One tag appears per module".)

  Multiboot [1]:

    "the ‘mods’ fields indicate ... what boot modules
     were loaded ..., and where they can be found.
     ‘mods_count’ contains the number of modules loaded"

    "The first two fields contain the start and end addresses
     of the boot module itself."

  Multiboot2 [2]:

    "This tag indicates ... what boot module was loaded ...,
     and where it can be found."

    "The ‘mod_start’ and ‘mod_end’ contain the start and end
     physical addresses of the boot module itself."

    "One tag appears per module.
     This tag type may appear multiple times."

And both clearly mention the 'string' field of a boot module,
which is to be used by the operating system, not boot loader:

     "The ‘string’ field provides an arbitrary string to be
      associated with that particular boot module ...
      its exact use is specific to the operating system."

Links:

[1] https://www.gnu.org/software/grub/manual/multiboot/multiboot.html
    3.3 Boot information format

[2] https://www.gnu.org/software/grub/manual/multiboot2/multiboot.html
    3.6.6 Modules

Fixes: e86f6aafb8de ("grub-mkconfig/20_linux_xen: Support multiple early initrd images")

Signed-off-by: Mauricio Faria de Oliveira <mfo@canonical.com>
---
 util/grub.d/20_linux_xen.in | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
index 4382303c17f0..50c62562b730 100644
--- a/util/grub.d/20_linux_xen.in
+++ b/util/grub.d/20_linux_xen.in
@@ -162,12 +162,12 @@ EOF
     message="$(gettext_printf "Loading initial ramdisk ...")"
     initrd_path=
     for i in ${initrd}; do
-       initrd_path="${initrd_path} ${rel_dirname}/${i}"
-    done
-    sed "s/^/$submenu_indentation/" << EOF
+       initrd_path="${rel_dirname}/${i}"
+       sed "s/^/$submenu_indentation/" << EOF
 	echo	'$(echo "$message" | grub_quote)'
 	${module_loader}	--nounzip   $(echo $initrd_path)
 EOF
+    done
   fi
   if test -n "${xenpolicy}" ; then
     message="$(gettext_printf "Loading XSM policy ...")"
-- 
2.34.1


