Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n3s9x-00083Z-Hd
	for mharc-grub-devel@gnu.org; Sat, 01 Jan 2022 23:07:53 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41652)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n3s9u-0007zM-4t
 for grub-devel@gnu.org; Sat, 01 Jan 2022 23:07:50 -0500
Received: from [2607:f8b0:4864:20::f31] (port=42769
 helo=mail-qv1-xf31.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n3s9s-0002D5-FW
 for grub-devel@gnu.org; Sat, 01 Jan 2022 23:07:49 -0500
Received: by mail-qv1-xf31.google.com with SMTP id q4so28018655qvh.9
 for <grub-devel@gnu.org>; Sat, 01 Jan 2022 20:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=LFjGO34XLZ+QovHDdgoTOt2gb8cJSIa7t75RLek4YfU=;
 b=E0xXWDC7kRbTwpTdbyeKNP8hDKa13YRhT9cc3if9ri/CJ2tLU+oG/X0RV6CAIH1+A8
 JosAIkVb3YklSbVnn0dxBPNn6okHObXAx1w5ROgGGNmwteajQ9gT81ar+hcNztOliolc
 tScE2vp8pPBbwhFzN4vo65EpAxwZN6wv5OJ3Ht5JLXDYCJf3IDRHdbC6gL0S0WfYPLqs
 Aiqt/T+eW8X5hiN95+cJLUV38eE2/EFOyJkTRIBGyT3rDdevWCcmypnKiDZYy664p6zA
 /CojEAqC73hM/CpGS7ZVmOdIRCZCdOVIpwOwqXz1zpb2I95nDku/csngt8uZ9Vd2MD4g
 xQcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=LFjGO34XLZ+QovHDdgoTOt2gb8cJSIa7t75RLek4YfU=;
 b=Ag41CRtQpoVgXu74HuF8DhEH771dmgy/Iu3OozRPXVsM51Ks/ZKRC4kI4iI/Wal1XP
 sRRJeV+mhbaZD/ZZpsy/nhCmqoOMAoQn1+FqLPe7wC5UFF3pjnZIDC8nuKvrn1F29Wh3
 qvh99LzKMsVwboMzCqq22sEY84UdC/cEsuPRcMKUXjJYsHR4a+zlPbUq4q1cO9/OeH3q
 gskqbS8iL8LGa5ddtzeam4EzrSkop5gIj6h6T/dtM7umb+FbqIXVoeCdpJvND7CPRvbO
 vSX/I/NGJnHKiBF1c1KoGyhUZ8SsQmu1pJ2SFX2TXcXt7q02GAfRga0CUdsvCfwaXNVW
 BPJw==
X-Gm-Message-State: AOAM533lr/3jHzBw1ZxWqkTk90miypPhw6sSbtO1pUI7+uth6EECshVc
 Ap2/DZaPlDKBpu44BRNkdepo8OBz14A7Jw==
X-Google-Smtp-Source: ABdhPJzHQVCTJU6Xv4gQC83lV6f+v/4vkkhjb8p+1ErPW/U341+L5AddWqZ+apJtqo2R+vKPM8KjRA==
X-Received: by 2002:a05:6214:767:: with SMTP id
 f7mr36208386qvz.28.1641096467545; 
 Sat, 01 Jan 2022 20:07:47 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 137sm22660725qkm.69.2022.01.01.20.07.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Jan 2022 20:07:47 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 07/12] grub-shell: Set exit status to qemu exit status
Date: Sat,  1 Jan 2022 22:07:17 -0600
Message-Id: <cdd28473c9f317b964ee0d68e0f5277134d55f16.1641095841.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1641095841.git.development@efficientek.com>
References: <cover.1641095841.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f31
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf31.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sun, 02 Jan 2022 04:07:51 -0000

This allows us to test if unexpected output in test scripts is because of a
bug in grub, because there was an error in qemu, or qemu was killed due to a
timeout.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index c6d7860e9..f4b733858 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -498,6 +498,12 @@ copy_extra_files() {
     done
 }
 
+setup_qemu_logger() {
+    cat < "$work_directory/qemu-pipe" | tr -d "\r" | tee "${goutfile}" | do_trim &
+}
+
+ret=0
+mkfifo "$work_directory/qemu-pipe"
 if [ x$boot = xnet ]; then
     netdir="$work_directory/netdir"
     mkdir -p "$netdir"
@@ -505,7 +511,8 @@ if [ x$boot = xnet ]; then
     cp "${cfgfile}" "$netdir/boot/grub/grub.cfg"
     cp "${source}" "$netdir/boot/grub/testcase.cfg"
     [ -z "$files" ] || copy_extra_files "$netdir" $files
-    timeout -s KILL $timeout "${qemu}" ${qemuopts} ${serial_null} -serial file:/dev/stdout -boot n -net "user,tftp=$netdir,bootfile=/boot/grub/${grub_modinfo_target_cpu}-${grub_modinfo_platform}/core.$netbootext"  -net nic  | cat | tr -d "\r" | tee "${goutfile}" | do_trim
+    setup_qemu_logger
+    timeout -s KILL $timeout "${qemu}" ${qemuopts} ${serial_null} -serial file:/dev/stdout -boot n -net "user,tftp=$netdir,bootfile=/boot/grub/${grub_modinfo_target_cpu}-${grub_modinfo_platform}/core.$netbootext"  -net nic > "$work_directory/qemu-pipe" || ret=$?
 elif [ x$boot = xemu ]; then
     rootdir="$work_directory/rootdir"
     grubdir="$rootdir/boot/grub"
@@ -524,11 +531,13 @@ elif [ x$boot = xemu ]; then
     [ -z "$files" ] || copy_extra_files "$rootdir" $files
     roottar="$work_directory/root.tar"
     (cd "$rootdir"; tar cf "$roottar" .)
-    @builddir@/grub-core/grub-emu -m "$device_map" --memdisk "$roottar" -r memdisk -d "/boot/grub" | tr -d "\r" | tee "${goutfile}" | do_trim
+    setup_qemu_logger
+    @builddir@/grub-core/grub-emu -m "$device_map" --memdisk "$roottar" -r memdisk -d "/boot/grub" > "$work_directory/qemu-pipe" || ret=$?
     test -n "$debug" || rm -rf "$rootdir"
     test -n "$debug" || rm -f "$roottar"
 else
-    timeout -s KILL $timeout "${qemu}" ${qemuopts} ${serial_null} -serial file:/dev/stdout -${device}"${isofile}" ${bootdev} | cat | tr -d "\r" | tee "${goutfile}" | do_trim
+    setup_qemu_logger
+    timeout -s KILL $timeout "${qemu}" ${qemuopts} ${serial_null} -serial file:/dev/stdout -${device}"${isofile}" ${bootdev} > "$work_directory/qemu-pipe" || ret=$?
 fi
 if [ x$boot = xcoreboot ]; then
     test -n "$debug" || rm -f "${imgfile}"
@@ -536,6 +545,8 @@ fi
 test -n "$debug" || rm -f "${isofile}"
 test -n "$debug" || rm -rf "${rom_directory}"
 test -n "$debug" || rm -f "${tmpfile}" "${cfgfile}"
-exit 0
+rm -f "$work_directory/qemu-pipe"
+wait
+exit $ret
 
 
-- 
2.27.0


