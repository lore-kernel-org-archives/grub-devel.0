Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRmbK-0006rU-Bw
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2021 21:58:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51162)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRmbG-0006jg-F0
 for grub-devel@gnu.org; Wed, 31 Mar 2021 21:58:22 -0400
Received: from mail-oi1-x22f.google.com ([2607:f8b0:4864:20::22f]:34373)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRmb7-0007L3-8w
 for grub-devel@gnu.org; Wed, 31 Mar 2021 21:58:21 -0400
Received: by mail-oi1-x22f.google.com with SMTP id x207so295952oif.1
 for <grub-devel@gnu.org>; Wed, 31 Mar 2021 18:58:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=4kCy230G4+SVfNw41ZZmuzp0H+ld83P7SeM76amg9YA=;
 b=Y52pUttcRGWB1pV3XlrfW3w2XdTuW3CsS0Dvq9HcjU8u5ueqAj0Jism9kiQw8JJORP
 lIAyppH1vPafVfDHtRbIWbt1pA8SY4Vgbq6zZ5LgSsZFIdkNfLW89EDU5cbKObS1tJc8
 iaRCUacv2acrsZRyso/LI17CJgeZ6NGUAPJb6/gB+w0zIVCwspER2+yF356lfcgxuXjt
 Vv4MKa8uxw7gfkXPJW3XqDuuUrSu4/ZggtpICqcMpAzM1y7ZfEU0CZ8SL/RcKpCXEck1
 8ewE1J5JONcrEzdYLFR5wmp49A983es8GGeKmzKJ56yky87NpIqfe0tqN2Q/7rGrzSZX
 sM0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=4kCy230G4+SVfNw41ZZmuzp0H+ld83P7SeM76amg9YA=;
 b=qj2uXhJ8RnNd5gGZhQLvNs7yJsIcJLSDhjmi/U7+Rci2GynjfrqGf7vXEAnN0O0oa1
 QUSPLtJasZe3K/u/tlzsCog+Vdh3Tm+EkCluOe/TQDVrJBUKbRmLp7I0epjqJkur6z0S
 G+bhyPAJS2y2+H0HWduFEHW1KJEHtU4ae5k6tV1jRkCGOVI0W4tPLE7DJrj+nQ5O2FTT
 fXXuhpUjZKUz962D+QPkmxTw8xmMLPw0qWPUthHyVKq2tOdos39qBmbkmsb+mSj83gKn
 FbMFx90+8msg+dZkVImhPSw8Cl9XqNXrRMHH4CIppPJMIVoRwZYdYgLoI+DU/OfZCuAT
 go4A==
X-Gm-Message-State: AOAM531fJvDQVmYUeYwmAywoWAthluKu/+dU03mHwwiobUjVwmxpAPNH
 6KHdnX34zxngPX1OAs2ahm4ggg3gzry4Lw==
X-Google-Smtp-Source: ABdhPJyd9MKmkgjmrDlJLLQGDG5tmGl3RZMKnQlaqA6NoEXybDQI2pSJmlgYgPSwCRYSjRjhjVhqcw==
X-Received: by 2002:aca:4853:: with SMTP id v80mr4024512oia.171.1617242291390; 
 Wed, 31 Mar 2021 18:58:11 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:1cb0:2038:b70a:65b5])
 by smtp.gmail.com with ESMTPSA id z25sm902960otj.68.2021.03.31.18.58.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 31 Mar 2021 18:58:11 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 11/12] grub-shell: Use malta qemu-mips machine type instead
 off non-existant indy
Date: Wed, 31 Mar 2021 20:57:50 -0500
Message-Id: <5ec903f1a729eaedf3bea81e731a666fe5835422.1617240986.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1617240986.git.development@efficientek.com>
References: <cover.1617240986.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::22f;
 envelope-from=development@efficientek.com; helo=mail-oi1-x22f.google.com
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
X-List-Received-Date: Thu, 01 Apr 2021 01:58:23 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index fbc809a8c..c69fbd080 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -119,7 +119,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
     mips-arc)
 	boot=cd
 	qemu=qemu-system-mips64
-	qemuopts="-M indy $qemuopts"
+	qemuopts="-M malta $qemuopts"
 	serial_port=arc/serial0/line0
 	console=
 	trim=1
-- 
2.27.0


