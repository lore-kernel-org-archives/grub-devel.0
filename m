Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nJSHi-0008Pt-UD
	for mharc-grub-devel@gnu.org; Sun, 13 Feb 2022 22:44:19 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57802)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nJSHi-0008Ob-5Y
 for grub-devel@gnu.org; Sun, 13 Feb 2022 22:44:18 -0500
Received: from [2607:f8b0:4864:20::829] (port=40499
 helo=mail-qt1-x829.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nJSHg-0005bH-AA
 for grub-devel@gnu.org; Sun, 13 Feb 2022 22:44:17 -0500
Received: by mail-qt1-x829.google.com with SMTP id l14so14424427qtp.7
 for <grub-devel@gnu.org>; Sun, 13 Feb 2022 19:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=8EKFN2BYl3H3jW8YelvLrSgdzfzY5lFqrJZczlIUOl4=;
 b=1R1UonKUuCZ+aykNY/EYlnlsrA9AhRgLTNHH9mOBIrtD+zFQsj+fm3Ir1h9FBVMO4M
 BLERdW7PXzMpTG/uu3EEm2X+U+5o+X29umyYslBK0hxK8zEyrL/FD1NQ5PH+/vnqc9rr
 k1j66mgR50pPyn3oK2C/qA3sVK7uRzSnjx8Tqb98ymMbZLLKT4LNrwGiydFZ9uKtdtRS
 zcOHJAO1msr86uDO5fQI00ts6UUtnCVqKL4UAJ/TPD6DklqggIUg4wyyRt70YJ0WbVfQ
 D6IYnc/+CVbd9npiV7UHlDbASRYfwoDbnhcaxIr0gAsD0nL294dEntY8sKGsjKtRO5Yn
 lfaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=8EKFN2BYl3H3jW8YelvLrSgdzfzY5lFqrJZczlIUOl4=;
 b=A7drWWgKQQoAr8oAxrNT0vZx7QTDvVtuk6WmATurK2eolkjJ6Ez5Qa1Zgg0hkjEKiX
 M2zuGkrg1jNidGO+DgJmVoIMmjw/vp88m4aq6umLjKVDBDZ7QCdZQtQzRoR9ZUgawy67
 PDofS5kkIepPJtl+42zQ+r8SGmfgmoJN6D4JRCDYYXEYAsTB4IECHvbQa1fAhPeTufik
 za8dioQ5naHA7iYT83QIrROC3W3ElZwnOUzWwYx2tSdwhF8sSQrqpHDwYDhirlKbvutO
 jXSOXnlfdS/G8qs731rwZWrFY2pVtoX+HwVjgLVSd00Em0di0FW43DeZY9wU9mQeZzFc
 gF/Q==
X-Gm-Message-State: AOAM5303wMu101xpY+Xc54USJ89OX15+12f1sw08xEZ1mFB0vLzsu6pM
 RqzCbSN20LjTc1ddewmC+sgxLgDlARcyXg==
X-Google-Smtp-Source: ABdhPJz2t3wR9XjMAzti5cLim3ctoHL2eGYhM4xInq8P4Skh+8xxvu3KxfTjfFRCJGGrelnSDjT5+A==
X-Received: by 2002:a05:622a:1350:: with SMTP id
 w16mr8294400qtk.320.1644810255036; 
 Sun, 13 Feb 2022 19:44:15 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id z19sm17755800qtj.77.2022.02.13.19.44.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Feb 2022 19:44:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>, Robbie Harwood <rharwood@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 8/8] gdb: Get correct mod variable value
Date: Sun, 13 Feb 2022 21:42:45 -0600
Message-Id: <5a419a5c580b723790297b944a2ef7053413500c.1644738995.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644738995.git.development@efficientek.com>
References: <cover.1644738995.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::829
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.785, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Mon, 14 Feb 2022 03:44:18 -0000

For some reason, GDB is breaking on grub_dl_add() before the function has
setup its stack frame, but GDB thinks it has. So the value of mod is bogus.
To get the correct value, create a one-time break on grub_dl_get(), which is
the first line of grub_dl_add(). When this break point hits, grub_dl_add()
will have finished setting up it stack frame. But at this point we will be
in grub_dl_get()'s stack frame. So go one frame up, which will be
grub_dl_add(), to get mod's value.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_grub.in | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
index 4c2b8bf52..a1031e58d 100644
--- a/grub-core/gdb_grub.in
+++ b/grub-core/gdb_grub.in
@@ -134,7 +134,16 @@ define runtime_load_module
 	break grub_dl_add
 	commands
 		silent
-		load_module mod
+		# GDB has stopped before the call frame is setup, so mod does
+		# not have the correct value. Create a one-time break on the
+		# next function call and then go one frame up, back to the
+		# grub_dl_add frame, to get the correct value for mod.
+		tbreak grub_dl_get
+		commands
+			fr 1
+			load_module mod
+			cont
+		end
 		cont
 	end
 end
-- 
2.27.0


