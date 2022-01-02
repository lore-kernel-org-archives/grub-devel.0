Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n3sAB-0008Ka-9u
	for mharc-grub-devel@gnu.org; Sat, 01 Jan 2022 23:08:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41714)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n3sA0-000884-LC
 for grub-devel@gnu.org; Sat, 01 Jan 2022 23:07:57 -0500
Received: from [2607:f8b0:4864:20::829] (port=38604
 helo=mail-qt1-x829.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n3s9y-0002EL-Oc
 for grub-devel@gnu.org; Sat, 01 Jan 2022 23:07:55 -0500
Received: by mail-qt1-x829.google.com with SMTP id 8so27394105qtx.5
 for <grub-devel@gnu.org>; Sat, 01 Jan 2022 20:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=7NuvqtfGFWMharMirxRR9DqnHBpKFXVprLxx/Oc77Dw=;
 b=2qM2U/vxK2nXl8HLXsqESmwlY2QdQFj2QZMkgyxMFFnnpD8vqXr0rlp6BhxkdhcjEo
 QVGOnzUnC7qT1J1t3hDlZmrrvYJw1VlvbeLMDfo2qvj+SGWuTRsNNw1Yxr5kt/s/+JcU
 WxzyPAIQ8mHz8Dbs/23/dKowWt9nPUh7qs4Wl5cAknkDwPThoY30jXSq9qh3NKCXxBSA
 AmYHeIuoS8GA5e2SqNTvxLh+YCYjT8kvFwzVG/yTHDeQXAjvogRC1xT3n1bqhwT1YFHt
 g2j6z4WXxNONv2zj1nBuQGl5tulrYYTTENED0On1hDzVyWYu9bSKx5wShjdKy/kS7Bk9
 AN4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=7NuvqtfGFWMharMirxRR9DqnHBpKFXVprLxx/Oc77Dw=;
 b=p814o7xVe1VuEqNwPoe78Q52o4Db/dGi0RLEDXAMUbcWToecwCbgIcQ4DxMZ7yKRoa
 QeA4ZxQW+gNAunfw16Q9uIAZYota10oxZswJ8MPkehPbDl89NG9cAuXVfvRB8ihPvhR2
 vbb/DShcCO2kMAF1BF5cij8X5pTzhHcBPbBDK2GZijztH5LUJO2BAUmNOsZXve9A9O4L
 zIiDZNRU+/0S6d10kExWgwYDuYdhSn8OhPlOXejI4A5EW0HWNHxtODT01UI5PON++nIc
 r82Cqwof7rRuQRXws6moYv1wLebwaFrfC8RRZBd4MCy9i4KHgL40gU+ShCVt0YGoqh+n
 dIDw==
X-Gm-Message-State: AOAM531cpOs9O35CGwdc5znqrzRevzGZ10ZB/+DPgIoEPbdh41xtEGJp
 pQv0fDEkkbyNGEWy0YFYQMhncQ==
X-Google-Smtp-Source: ABdhPJxvgq4Ds/y8T8B4s5XNkQ4FoEg9BQrbv4AgqHjw7Ra5JjXlbIEf6RzRvwqDSswGxYzgepy/cQ==
X-Received: by 2002:ac8:7fc2:: with SMTP id b2mr35503766qtk.114.1641096473996; 
 Sat, 01 Jan 2022 20:07:53 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 137sm22660725qkm.69.2022.01.01.20.07.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Jan 2022 20:07:53 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 11/12] grub-shell: Use malta qemu-mips machine type instead
 off non-existant indy
Date: Sat,  1 Jan 2022 22:07:21 -0600
Message-Id: <10c55d9f3e49093f5bbb4fd95934ceb7a062da79.1641095841.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1641095841.git.development@efficientek.com>
References: <cover.1641095841.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::829
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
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
X-List-Received-Date: Sun, 02 Jan 2022 04:07:58 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 180917c52..e56506444 100644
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


