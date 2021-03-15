Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lLcqa-0004Ui-17
	for mharc-grub-devel@gnu.org; Sun, 14 Mar 2021 22:20:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40394)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lLcqX-0004Qn-FJ
 for grub-devel@gnu.org; Sun, 14 Mar 2021 22:20:41 -0400
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336]:39386)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lLcqV-000457-Lj
 for grub-devel@gnu.org; Sun, 14 Mar 2021 22:20:41 -0400
Received: by mail-ot1-x336.google.com with SMTP id x28so6353715otr.6
 for <grub-devel@gnu.org>; Sun, 14 Mar 2021 19:20:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=GhKkhfj5xzdinNc0LmLGLbUc24VE/KbeI4dWAdvXAyY=;
 b=n7pd6AWzMKy3w5+aeGKd00vGSzxBLhVlYdCnBIwQJacZqcf7EOdBZQcz8eQAEoIuBP
 oTkHJ8y7rt4xj+ahbHF5FZrNI5S4sltNVel42gDo3bdUtLcHXevsa9+d3vVtNAVouhJF
 mPtPxaaoHLJf5bC1awb+Ja6piioJaRzQc/xHzoaJPA76VyQD2INeLmzowYEc0fCgb0eG
 716SAB4CGN+wOV09Z3ddXsIciGlVbFQ38runQt3hs1dwyhz5pVvy4ywdHJmU9LFNlutZ
 Gdt5/b/SuVkSBrzoulHsXD0YGM/8C2NBdJkRgzuvKIGRDVBipRsDCcOCqLfjI8L7MkIM
 2EdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=GhKkhfj5xzdinNc0LmLGLbUc24VE/KbeI4dWAdvXAyY=;
 b=NesxVsdeIzkTN+FGgZfGd/uqh8/FfIZeAzwdHpUATnQxHtURIzdtaFjYiX9GUNrXY8
 FM9uzE3S+j+V0m/lirRcQkBdz7uMeIQjOcB+snpt+kRF9oNMrkA/Rm0aCi/Gt7W5p8gi
 8vpr/1swo8qe4qsMPbp3IaV8ud9/vDTgLznd4p3aVKlE1SKCdrUjOsvFOBnVUa56WeBv
 psq58Ot+dz+mEhAZgvjDiiSNbJJP2P8YHvXPmqL18GsZ0ZFp9Thct42S567qsTAuAe6L
 1rN4LurvtqcwKdtemKwH2FsELDaOd8hPzkW1o44lO8iQlteeuM7lOHpaoyJpD0k//Til
 HvzA==
X-Gm-Message-State: AOAM533M2dIsO/j5iVduuholfyozFzL4ty0AQReLZ/8IICHWaomKHQyK
 liGg7nsjXwCJSWTJk4WoOBg+iMjXkV+3jA==
X-Google-Smtp-Source: ABdhPJy6Ar52dSAH0bgobSU58npiomuHXUKikYu0bcLOsKRRqR7G0hN25yENECCbQR/Uf5+tfjUI6w==
X-Received: by 2002:a9d:86c:: with SMTP id 99mr12076833oty.71.1615774836227;
 Sun, 14 Mar 2021 19:20:36 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:b5e5:83e3:99ae:e6e8])
 by smtp.gmail.com with ESMTPSA id t22sm6733206otl.49.2021.03.14.19.20.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 14 Mar 2021 19:20:35 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/8] tests: Fix partmap_test for arm*-efi,
 disk numbering has changed
Date: Sun, 14 Mar 2021 21:20:17 -0500
Message-Id: <fa824dab873c88d9ea67262f13d33b7fc4f0a7bc.1615773047.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1615773047.git.development@efficientek.com>
References: <cover.1615773047.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::336;
 envelope-from=development@efficientek.com; helo=mail-ot1-x336.google.com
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
X-List-Received-Date: Mon, 15 Mar 2021 02:20:41 -0000

Perhaps using a newer UEFI firmware is the reason for the created test disk
showing up as hd2 instead of hd3.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/partmap_test.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/partmap_test.in b/tests/partmap_test.in
index 6ef518b0a..7353dc70e 100644
--- a/tests/partmap_test.in
+++ b/tests/partmap_test.in
@@ -89,7 +89,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
 	disk=arc/scsi0/disk0/rdisk0
 	;;
     arm*-efi)
-	disk=hd3
+	disk=hd2
 	;;
     *)
 	disk=hd0
-- 
2.27.0


