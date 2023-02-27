Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pWkr7-0007Zn-Gr
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pWkr6-0007Xu-7r
 for grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:20 -0500
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pWkr4-0000Qr-Pf
 for grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:20 -0500
Received: by mail-qv1-xf32.google.com with SMTP id op8so5423395qvb.11
 for <grub-devel@gnu.org>; Mon, 27 Feb 2023 13:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=AzEWKtptmuR+xjGI5g1F6d50zhifTcyZCDABWaLCOnI=;
 b=1qzRFyR5n9GPNBEBfq36wUTAjBIwFa8UAfgGEjk9HCJukyHDp8Zw/+trI2T3wR4R2V
 xwYjRtnlCciZgXUJYx1NuHQNVVh3tfS0CxhNX94qmAlsZVmNcZbre6ndIC9HjuCYxSa2
 5dSKUu8L+X5J4tqpXbTUdFdh8hpOv9KeJaySpwlSiF6w1rB2W41ODmgp7fV8dtYIjPZO
 OJkPCU0Nnelr1zEaboMbBlkGlgLCIZPZpGTrPrzmPCy5Z6v2T8PVO0jUY4Xgs29Fpwlq
 h5MZA5elpqJs3KDoQpiHBSRwfOpgsKrwqKqdqF/WkvN8WmvIPPgD+SiZSdjBHRyvDi9D
 4Qxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=AzEWKtptmuR+xjGI5g1F6d50zhifTcyZCDABWaLCOnI=;
 b=2CaEBnmxH+pi7NDzH38k3hzwokD4toNOAc5uOAqwwdOqKo9Tiqt2ErQTnsn5I8qf2h
 OFgkz9MGLXx27yF+Fr2PkZVTfeQnfZ4BuaLzROKZnKkKlxd9IfpXrLrqHzE2nXN2RyJo
 1NZGzsj9csATIsz9eMokQW38OTxpin3zWNOwMzm2jIL7+auxNW8nrUXQ9BkTQNqNV5AQ
 MnZUUFBByQBBV5kztdgQuQ02KoJbHGnVoUlLSQ4zBkPnL8C1xB95lIlMTgMzxCsVn0ip
 KRtL2LBaO87v5S6fmrPPb8/uR8X811jLMsHWPTztA4Av61XfFYImoo23zwryBNcqFFkJ
 umrg==
X-Gm-Message-State: AO0yUKUKlaxMsg55MmC4yq6j+HIp6xm2n5UQpPGR034XUX+I/1HPTfnr
 SsZLOZjPv1mZZUlnIli49v/bpZYZx8lloIgO
X-Google-Smtp-Source: AK7set9UuD9Cal3YfrnX/DwLYHKZbZSxAjZLkyb/rxFSerxW0twHYlQcID8WzkSkT9wSRuMU7Sjv4g==
X-Received: by 2002:a05:6214:e8f:b0:571:f87:a66e with SMTP id
 hf15-20020a0562140e8f00b005710f87a66emr1585763qvb.34.1677532577124; 
 Mon, 27 Feb 2023 13:16:17 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 n76-20020a37404f000000b0071aacb2c76asm5475080qka.132.2023.02.27.13.16.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 27 Feb 2023 13:16:16 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 7/8] gdb: Modify gdb prompt when running gdb_grub script
Date: Mon, 27 Feb 2023 15:15:37 -0600
Message-Id: <f25f3485d336f7525216752a882ae5819cd8bf39.1677532260.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1677532260.git.development@efficientek.com>
References: <cover.1677532260.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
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
X-List-Received-Date: Mon, 27 Feb 2023 21:16:20 -0000

This will let users know that the GDB session is using the GRUB gdb scripts.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_helper.py.in | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/grub-core/gdb_helper.py.in b/grub-core/gdb_helper.py.in
index 8d5ee1d292cb..5ed9eab0f529 100644
--- a/grub-core/gdb_helper.py.in
+++ b/grub-core/gdb_helper.py.in
@@ -2,6 +2,10 @@ import os
 import re
 import subprocess
 
+def prompt_hook (current_prompt):
+  return "(grub gdb) "
+gdb.prompt_hook = prompt_hook
+
 ##### Convenience functions #####
 
 class IsGrubLoaded (gdb.Function):
-- 
2.34.1


