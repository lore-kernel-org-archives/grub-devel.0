Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIHNb-00040Q-CU
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 16:53:32 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50164)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nIHNX-0003vg-1j
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:53:28 -0500
Received: from [2607:f8b0:4864:20::82f] (port=43631
 helo=mail-qt1-x82f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nIHNT-0008JR-0Z
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:53:26 -0500
Received: by mail-qt1-x82f.google.com with SMTP id x5so6923135qtw.10
 for <grub-devel@gnu.org>; Thu, 10 Feb 2022 13:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=uaTEqg0TurWGgmRTib63tX6QiFdfx34/Emurw/53fvk=;
 b=59o3cifWZK3ru93k4Gz6COhxJAfZVypQdoEEhNS3wCMHqIRqVntb6E29/WVpKvY/To
 /C/mZXdDFK2WMzOGuAbG7VfMHAu4s4y2d7jSMYqHVJUBHD3B+S492Nle5HQarLRNHO4m
 ZVT+v1D4w2oMZRa4krbQ8mXoyj9iNBkilvcV1DtLYY2mWahwcvrCw3icdw0xdaQ/6skC
 toARrGBoCJZztu3IRA72u5fzjbKPM9VQhq7GEuCqbqo++8Wq+7O4gjUp3PnQkvquodCz
 KkOPMhzWZU/NGDtLnrbSZIQ+zMCtlxu1QjUSLnlJxQ0F3nKWeHCagjJoB5phKNJpDdZ1
 z1+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=uaTEqg0TurWGgmRTib63tX6QiFdfx34/Emurw/53fvk=;
 b=W2UVxia0NZ3u/OWZcgyIGyhUIWH2bLLZrRtA83ytkhd2SCaJ86NnyZxXEzUSe76wWn
 +V7af42JNgXT9vSI/ChY8rn9mIymHFWpvLERvPVf9Drkxb5BE/8hHkREQuzm1mgCmLuR
 117oBgaS5Xv/YvEwRa6A9JzzzvNE8nfgAeXpogAvH7DcMeakqj/qsnKSSHEXOlsPwLDY
 QhMqo/l+tut0Dt6YI60J8ZPrA6F9yEtbwdGS8RBDYXQQwBlQ1MPopLzTbbEizXOhrcVf
 rTs0O9ZWBkXpR6nf4HT5NjtjWo28i6o34Qyi5dOjkfDZmq66fN0Af6jagqpnpRelgwaL
 Tg4w==
X-Gm-Message-State: AOAM531TCanc/o5GEYsWzLotoee8NdStBqx8tgf9C6YU+7+RhH895qce
 UEhagR1PgsM0uDurW3+bU9pZHA==
X-Google-Smtp-Source: ABdhPJwaW5Ps+RZ0bkGLzwx4jFH8ebFzHjYblpafqNfL9cuk5kfmq/5ssSCYgRwxqTfZ5cxBwVbJfQ==
X-Received: by 2002:ac8:7e89:: with SMTP id w9mr6349195qtj.574.1644530002235; 
 Thu, 10 Feb 2022 13:53:22 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id j15sm11740363qta.83.2022.02.10.13.53.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Feb 2022 13:53:21 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 10/15] grub-shell: Add $GRUB_QEMU_OPTS to run.sh to easily
 see unofficial QEMU arguments
Date: Thu, 10 Feb 2022 15:51:27 -0600
Message-Id: <74539e4a7f573ae0d36b998676488e823b9397d0.1644528774.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644528774.git.development@efficientek.com>
References: <cover.1644528774.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82f
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82f.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 10 Feb 2022 21:53:28 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 48c7fde48..fdabc6171 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -74,7 +74,7 @@ exec_show_error () {
 work_directory=${WORKDIR:-`mktemp -d "${TMPDIR:-/tmp}/grub-shell.XXXXXXXXXX"`} || exit 1
 
 . "${builddir}/grub-core/modinfo.sh"
-qemuopts="${GRUB_QEMU_OPTS}"
+qemuopts=
 serial_port=com0
 serial_null=
 halt_cmd=halt
@@ -513,7 +513,8 @@ if [ x$boot = xnet ]; then
     [ -z "$files" ] || copy_extra_files "$netdir" $files
     cat >"$work_directory/run.sh" <<EOF
 #! @BUILD_SHEBANG@
-exec "${qemu}" ${qemuopts} ${serial_null} -serial file:/dev/stdout -boot n -net "user,tftp=$netdir,bootfile=/boot/grub/${grub_modinfo_target_cpu}-${grub_modinfo_platform}/core.$netbootext"  -net nic
+GRUB_QEMU_OPTS=\${GRUB_QEMU_OPTS:-"$GRUB_QEMU_OPTS"}
+exec "${qemu}" ${qemuopts} \${GRUB_QEMU_OPTS} ${serial_null} -serial file:/dev/stdout -boot n -net "user,tftp=$netdir,bootfile=/boot/grub/${grub_modinfo_target_cpu}-${grub_modinfo_platform}/core.$netbootext"  -net nic
 EOF
 elif [ x$boot = xemu ]; then
     rootdir="$work_directory/rootdir"
@@ -541,8 +542,9 @@ else
     cat >"$work_directory/run.sh" <<EOF
 #! @BUILD_SHEBANG@
 SDIR=\$(realpath -e \${0%/*})
+GRUB_QEMU_OPTS=\${GRUB_QEMU_OPTS:-"$GRUB_QEMU_OPTS"}
 cd "\$SDIR"
-exec "${qemu}" ${qemuopts} ${serial_null} -serial file:/dev/stdout -${device}"\${SDIR}/${isofile##*/}" ${bootdev}
+exec "${qemu}" ${qemuopts} \${GRUB_QEMU_OPTS} ${serial_null} -serial file:/dev/stdout -${device}"\${SDIR}/${isofile##*/}" ${bootdev}
 EOF
 fi
 
-- 
2.27.0


