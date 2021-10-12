Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maCFK-00071E-IX
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 03:30:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42522)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1maCFB-0006rS-89
 for grub-devel@gnu.org; Tue, 12 Oct 2021 03:30:41 -0400
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d]:39565)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1maCF4-0006ID-JV
 for grub-devel@gnu.org; Tue, 12 Oct 2021 03:30:36 -0400
Received: by mail-pg1-x52d.google.com with SMTP id g184so13094209pgc.6
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 00:30:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=ftGLjGCXJWAVa05p1/FrwDjVHJUj6VWjegDDXYECYNA=;
 b=SAQQiLuoavTd6gwh0VG/U5NPdudT5g5KbciPznn7V35FiNDX0XXEM8dTK2kBjs0nlm
 2AhDFTaiz6i5x+346y/pvuOnrTKubw5LQ8XleePKaPOEEZP6if+4tu+QiItTSLO3rT1W
 dlDqZlKEV7i6+WS64XRKLjMEa+BfnY3IevxA0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=ftGLjGCXJWAVa05p1/FrwDjVHJUj6VWjegDDXYECYNA=;
 b=fdN+YCDgPwuotgN3+7obrmp/O5i2NVVWUJqB0SZSfvX714C5VyP4lImCwglX2ArRvi
 67hk+6n7HuJJ42+Z/m6pxRv0JOBeoSSKLbGcg5rG2m/Gd63VgvElCfpdfuPkVkwdxxeN
 /G+bbvHxE7Y1cJ9d8Ab3d+zxRtutpNQ0XUGzL1lTVlWwjRRXcYpGkmvvfdQxRf5M53ln
 I4bptYK+tQTUrbHdehG3yU5ZjkThmRma4GX+xtmatr1rhb/wOTG5RrXOPp1rNKJMIvu6
 +WCL7r6EsVz+UwTMxBAHH256/uxJcrRIvF5smc/nNAH2vaAcA1aliH+mteT7qIK38Uym
 pkmQ==
X-Gm-Message-State: AOAM5322SCo/PlLbzooPEEd4HzMRc/vJXvSAGAqWowvKtkv0TDTH/K7O
 Di/hciT1dutZfZELJnE1hTjqsc0bDe9+yQ==
X-Google-Smtp-Source: ABdhPJypEt2oW8Rho+wrVqmbYcO/0KL8gDcGOXxxKceHwuoj+ehg5g+O65lV4PNKulinONefeXubqg==
X-Received: by 2002:a62:ea04:0:b0:44c:7370:e6d8 with SMTP id
 t4-20020a62ea04000000b0044c7370e6d8mr29895162pfh.18.1634023827886; 
 Tue, 12 Oct 2021 00:30:27 -0700 (PDT)
Received: from localhost ([2001:4479:e300:600:41fe:d15:934f:4029])
 by smtp.gmail.com with ESMTPSA id k14sm10530385pga.65.2021.10.12.00.30.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 00:30:27 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>
Subject: [PATCH 02/19] grub-shell: pseries: don't pass fw_opt to qemu
Date: Tue, 12 Oct 2021 18:29:51 +1100
Message-Id: <20211012073008.4059133-3-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20211012073008.4059133-1-dja@axtens.net>
References: <20211012073008.4059133-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 12 Oct 2021 07:30:42 -0000

At some point this started to break the test - qemu just rejects the
command line. Just don't pass it in, it's seabios specific.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 tests/util/grub-shell.in | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 33590baeb13c..92c0b6f320c3 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -376,7 +376,11 @@ if test -z "$debug"; then
   # workaround unfortunately causes qemu to issue a warning 'externally
   # provided fw_cfg item names should be prefixed with "opt/"', but there
   # doesn't seem to be a better option.
-  qemuopts="${qemuopts} -fw_cfg name=etc/sercon-port,string=0"
+  #
+  # Don't do this on pseries, it breaks recent qemus.
+  if [ $pseries == n ]; then
+    qemuopts="${qemuopts} -fw_cfg name=etc/sercon-port,string=0"
+  fi
 fi
 
 if [ x$boot != xnet ] && [ x$boot != xemu ]; then
-- 
2.30.2


