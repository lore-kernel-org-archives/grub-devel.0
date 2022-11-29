Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p08rJ-00089T-4b
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2022 17:13:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1p08rH-000881-Dm
 for grub-devel@gnu.org; Tue, 29 Nov 2022 17:13:43 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1p08rF-0001QK-37
 for grub-devel@gnu.org; Tue, 29 Nov 2022 17:13:43 -0500
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 0BAE83F122
 for <grub-devel@gnu.org>; Tue, 29 Nov 2022 22:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1669760016;
 bh=hmcq6FgckCnQyQJqumUgxN/K52EJf3g6Rlq4Jvb27NQ=;
 h=From:To:Subject:Date:Message-Id:MIME-Version;
 b=ohj0T9pI03GW85VXBJAVfNWQlYC7G+dbs6tNBuA6u8hBDYQKCbG91kCKULbi3TKR8
 UnW6uweWx3Ys3vUlOQRDZAnHPWYJJdx0lQzHrMCatM5OUoAecyG7Fxq9gQhsw7FcvZ
 JgpDkcexvZZ3iyYkrk3NzvFvxLHfy8ke+sKsnV37IetSRl8Cc260q8IxE7hLrNZQMT
 5Qtb8lMogarbsppDAUFz8YhixHsbRuIM7PiSKFQOnKs4EAwE+y8z/fm6U1aFfV1LxQ
 Euf26Kp6I1cft1+Q/mV8vM9zyu5ONajw4P9c27cwx2bLjvet8XVTWpN6NnEaGHm6t4
 TqE+lw2jBpSvQ==
Received: by mail-wm1-f70.google.com with SMTP id
 c10-20020a7bc84a000000b003cf81c2d3efso31723wml.7
 for <grub-devel@gnu.org>; Tue, 29 Nov 2022 14:13:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=hmcq6FgckCnQyQJqumUgxN/K52EJf3g6Rlq4Jvb27NQ=;
 b=xWxrrXdrj29v4p3geshdH8xCbE5zLZgrEHZuf5CQJwIfInZI5YnjmIyFyZbpTu4rw2
 2jy1SXbh4+aAamhTD05HFmd46VRtLrZ6EBtfXFw9Trepi2VJtQOCe7DYl2l/koSgFrRd
 Xhkm2a480kpM68Wnu3uSKHLzBi4hYWTUPK+0s9lWzQ1o6uQIwalBvN885QWlpJ6WCEc9
 Yy8zzyoDiBx8HSTuDztvf1BjvUsDtREBmQL4e7Mqh9vQNNFWJnUU3B5H+yOmQiaOehhU
 /IFsvPGnVHqnUVWEvPqoUe1CWB8yANlZDs9n1yhAUVyCXfxHgcTbqohJv/LHsI+LF0Dq
 /1zQ==
X-Gm-Message-State: ANoB5pnIzqRFtd1K81EPH7GF9IUhrxX2/CX+AvZC1EgUKptCDo8HrLZR
 3dVuh24mx9NY+2/1OTU45goO+/wWPt7VK1d0uGZ8mdzN5T59yqI/PUeggGYWYqg1C+6nhsCpYcS
 2pSsBUZYtnS9VmIAkMZAYoPK98P89
X-Received: by 2002:a05:600c:1826:b0:3cf:608b:1b6a with SMTP id
 n38-20020a05600c182600b003cf608b1b6amr35945722wmp.20.1669760015463; 
 Tue, 29 Nov 2022 14:13:35 -0800 (PST)
X-Google-Smtp-Source: AA0mqf4CyvlpPRag9lZmSKM+2/j09d6+osau2N7WAH26d17Fh2ZUYODg/5YYfw648Jz20KQbvaFALw==
X-Received: by 2002:a05:600c:1826:b0:3cf:608b:1b6a with SMTP id
 n38-20020a05600c182600b003cf608b1b6amr35945704wmp.20.1669760015006; 
 Tue, 29 Nov 2022 14:13:35 -0800 (PST)
Received: from localhost ([137.220.91.195]) by smtp.gmail.com with ESMTPSA id
 j11-20020a05600c190b00b003b47e75b401sm3771066wmq.37.2022.11.29.14.13.34
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Nov 2022 14:13:34 -0800 (PST)
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
To: grub-devel@gnu.org
Subject: [PATCH] util/grub.d/30_uefi-firmware.in: Re-arrange if conditions
Date: Tue, 29 Nov 2022 22:13:27 +0000
Message-Id: <20221129221327.2588864-1-dimitri.ledkov@canonical.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 29 Nov 2022 22:13:43 -0000

Only perform call to fwsetup if one is on EFI platform. On all other
platorms fwsetup command does not exists, and thus returns 0 and a
useless uefi-firmware menuentry gets generated.

Signed-off-by: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
---
 util/grub.d/30_uefi-firmware.in | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/util/grub.d/30_uefi-firmware.in b/util/grub.d/30_uefi-firmware.in
index c1731e5bbb..1c2365ddbd 100644
--- a/util/grub.d/30_uefi-firmware.in
+++ b/util/grub.d/30_uefi-firmware.in
@@ -31,10 +31,12 @@ LABEL="UEFI Firmware Settings"
 gettext_printf "Adding boot menu entry for UEFI Firmware Settings ...\n" >&2
 
 cat << EOF
-fwsetup --is-supported
-if [ "\$grub_platform" = "efi" -a "\$?" = 0 ]; then
-	menuentry '$LABEL' \$menuentry_id_option 'uefi-firmware' {
-		fwsetup
-	}
+if [ "\$grub_platform" = "efi" ]; then
+	fwsetup --is-supported
+	if [ "\$?" = 0 ]; then
+		menuentry '$LABEL' \$menuentry_id_option 'uefi-firmware' {
+			fwsetup
+		}
+	fi
 fi
 EOF
-- 
2.34.1


