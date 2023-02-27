Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pWkr6-0007YE-OC
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pWkr4-0007XV-Pn
 for grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:18 -0500
Received: from mail-qv1-xf36.google.com ([2607:f8b0:4864:20::f36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pWkr2-0000PJ-U9
 for grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:18 -0500
Received: by mail-qv1-xf36.google.com with SMTP id bo10so5431612qvb.12
 for <grub-devel@gnu.org>; Mon, 27 Feb 2023 13:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zrw1tcX2SwRlndZnYHTxmZXimqdV9tA/L7st6vyBB+k=;
 b=kdJ9EyvbLWzUgXsS1n4BZvKiWNWm0IDq7vtnwa5SEqz3J6qQDPucTnCLoeDRvm/Z7P
 Fq7PuHvdcxt3rpeChDgaIvC+UpKSPg58ZFvjR4v79z0ubk9MZkhqLM6m/8ZNIBGudF20
 g0Q3cN/Qp9TTEpn0CFn7vQEJ0xz84fQFpwuPotLqvNX92g2frU9QEgjuQtQhmkVzmf9R
 j+X5Osg1B8OLtwDwk/A+DzLZdT6yWfaA95ldXgKIaX5sY6hPFtcOM0dXDaqFYHNu2zdd
 yl4PRyLXJSB88BjhjSn05F+sCeWT6Wjej/Vsnl9jzGrSHmFT8/MDuE++vmiHSav1wfxH
 JqcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zrw1tcX2SwRlndZnYHTxmZXimqdV9tA/L7st6vyBB+k=;
 b=QEsW88Yjno9Pptgsdnt7z4+5o0/0Tu/EYt5GjJ2mGiadsuwgDJ7rGMJaTM4daOVHol
 vbJKzwJrWm7wEr0fK/YjQNXB2t3YGE3qPFwLjACU1cGreOZVqJJjAAfKkbGqx0/DEJDr
 fEl34kOB4XYfMp5/Oekj2fxdEYebyq1r+Ys5RyBud5LGSqZb6q534i8OUgUkPaMUO3kI
 Z3gwONju6cmDoWWRudeSiUhM+b3SWU6mrGLtiBQPTBarbQx7I4yw3/nDtiYiKLKKMh9o
 f+05Vp4KnKzpwE/nW0DIM6l8de34ovvYkMAGrxaxPZw/7ZAVrhi6QtdASriR07aeO+tP
 dI7Q==
X-Gm-Message-State: AO0yUKXnvvI0wbvQyjTOv8Qf9OjUd7ZOYMvKKugxx62t6btrpgkcDJHE
 LzAZQWirO1NFmIjQjYlO6Uc16j/Xvay7G47h
X-Google-Smtp-Source: AK7set/9Bg44CbJTDTW0k2grJrCRfEm4ED3lsBKibsyp8DFxVC3DiXRWeQL1HVn4T0fNsg1D91SAiQ==
X-Received: by 2002:a05:6214:1244:b0:56f:87f:d92c with SMTP id
 r4-20020a056214124400b0056f087fd92cmr2064906qvv.0.1677532574914; 
 Mon, 27 Feb 2023 13:16:14 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 n76-20020a37404f000000b0071aacb2c76asm5475080qka.132.2023.02.27.13.16.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 27 Feb 2023 13:16:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 6/8] gdb: Allow running user-defined commands at GRUB start
Date: Mon, 27 Feb 2023 15:15:36 -0600
Message-Id: <119de2e245158d76d28da732ea3b1d447315ecd8.1677532260.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1677532260.git.development@efficientek.com>
References: <cover.1677532260.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f36;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf36.google.com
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
X-List-Received-Date: Mon, 27 Feb 2023 21:16:19 -0000

A new command, run_on_start, for things to do before GRUB starts executing.
Currently, this is setting up the loading of module symbols as they are
loaded and allowing user-defined script to be run if a command named
"onstart" exists.

On some platforms, notably x86, software breakpoints set in GDB before
the GRUB image is loaded will be cleared when the image is loaded. This
is because the breakpoints work by overwriting the memory of the break-
point location with a special instruction which when hit will cause the
debugger to stop execution. Just before execution is resumed by the
debugger, the original instruction bytes are put back. When a breakpoint
is set before the GRUB image is loaded, the special debugger instruction
will be written to memory and when the GRUB image is loaded by the
firmware, which has no knowledge of the debugger, the debugger instruction
is overwritten. To the GDB user, GDB will show the breakpoint as set, but
it will never be hit. Furthermore, GDB now becomes confused, such that
even deleting and re-setting the breakpoint after the GRUB image is loaded
will not allow for a working breakpoint.

To work around this, in run_on_start, first a watchpoint is set on _start,
which will be triggered when the firmware starts loading the GRUB image.
When the _start watchpoint is hit, the current breakpoints are saved to a
file and then deleted by GDB before they can be overwritten by the firmware
and confuse GDB. Then a temporary software breakpoint is set on _start,
which will get triggered when the firmware hands off to GRUB to execute. In
that breakpoint load the previously saved and deleted breakpoints now that
there is no worry of them getting overwritten by the firmware. This is
needed for runtime_load_module to work when it is run before the GRUB image
is loaded.

Note that watchpoints are generally types of hardware breakpoints on x86, so
its deleted as soon as it gets triggered so that a minimal set of hardware
breakpoints are used, allowing more for the user.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_grub.in | 51 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
index 18ce6b0eb2d4..8e89bbf3683b 100644
--- a/grub-core/gdb_grub.in
+++ b/grub-core/gdb_grub.in
@@ -15,6 +15,8 @@ source gdb_helper.py
 define dynamic_load_symbols
 	dynamic_load_kernel_exec_symbols $arg0
 
+	run_on_start
+
 	# We may have been very late to loading the kernel.exec symbols and
 	# and modules may already be loaded. So load symbols for any already
 	# loaded.
@@ -54,6 +56,54 @@ document runtime_load_module
 	Load module symbols at runtime as they are loaded.
 end
 
+define run_on_start
+	# TODO: Add check to see if _start symbol is defined, if not, then
+	# the symbols have not yet been loaded and this command will not work.
+	watch *_start
+	set $break_efi_start_bpnum = $bpnum
+	commands
+		silent
+		delete $break_efi_start_bpnum
+
+		# Save the breakpoints here before the GRUB image is loaded
+		# into memory, then delete them. Later they will be reloaded
+		# once the GRUB image has been loaded. This avoids the issue
+		# where the loading of the GRUB image overwrites the software
+		# breakpoints, thus confusing GDB and effectively clearing
+		# those breakpoints.
+		save breakpoints .early-breakpoints.gdb
+		delete breakpoints
+
+		tbreak _start
+		commands
+			silent
+
+			# Reload the breakpoints now that the GRUB image has
+			# finished being loaded into memory.
+			source .early-breakpoints.gdb
+
+			runtime_load_module
+
+			if $is_user_command("onstart")
+				onstart
+			end
+			continue
+		end
+		continue
+	end
+end
+document run_on_start
+	On some targets, such as x86_64-efi, even if you know where the
+	firmware will load the GRUB image, you can not simply set a break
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
@@ -71,6 +121,7 @@ if ! $runonce
 		exec-file kernel.exec
 	else
 		file kernel.exec
+		run_on_start
 		runtime_load_module
 	end
 
-- 
2.34.1


