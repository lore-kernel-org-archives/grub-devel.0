Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1Tka-0007Xk-37
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 08:03:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45436)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkX-0007Rj-D5
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:57 -0400
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631]:41259)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkV-0005Y9-Jz
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:57 -0400
Received: by mail-pl1-x631.google.com with SMTP id d1so17176509plr.8
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 05:02:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=vxes5c3GVekuKe7yEfYPdt662W2E812XnXjNC5dBr64=;
 b=eJtmAj3WBOWfler+fUUuwzxp89smgK/pEgVF/ohzV0tMDkJyqsFwvYH4RvpDBk6CL+
 nBFFK4fS6v4mYvfpswFnQas+YNLJSH33fsMSQ/dtojgpmXyDUZsQqR/PhVxV2lweG3l/
 df3GCpsdkLMFuemhDmFoG1bGYF+d9JO2B8e/usjAZBjn6jbHZjepm5dVOK6ccBkFaBFL
 kdNZR6kgUYebKLNiGb19m+DASBOhZSCZdaI01XITx5eywPyPAafkPFeGLAtU7ASQafMD
 /5kSCc6AnIh5EpwT6ZBa+6xHB1VL4jDQnsMGOdiBRnsJGto0oL+NZUXocCQwO6ntFjT1
 /apw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=vxes5c3GVekuKe7yEfYPdt662W2E812XnXjNC5dBr64=;
 b=EXeVkos2YexePI+7BpyOIZhqsYq/YnO27dY4y3tIrrk1qFdVwLjaA3DCssgb9hsEnk
 J0LtBq84Y755YFC1Az/fri/PSSjqliqxCpgr6dPlpp+KxD1qMk/P8rgsJSCyiFdTVlwS
 ow11+jG73acENWmQuzfdL0HSHRo+O+fZEUhUkCBP+ZsG7tq8DRV/XJxWx2ydP8u1xZAD
 a262FJzbgT3vhv1L7zdlHZLwTX7OAq+Tk0Q1/mCsU3X4EmVdOJfhVA/pAoDscyCpYb27
 DTFN2yOCMevnCYmyw7e7fp4R306InS1+aQpJkrTao90krBCi+t4wAlDDM691igb/Ack8
 9fgA==
X-Gm-Message-State: AOAM532N1EfKXQet+dCtcjs8r7WP2okrjNVRgGx7Vohui6ms6RLCW0+C
 8zgU5lnjKHIC2+Mwl2bb3ZHFwZhxqho=
X-Google-Smtp-Source: ABdhPJxQGNfD7E7bD1TargOyP87t34OdlyySProTu/vyafFX8NRw9knUaA/dpvVTfAC7OAkOxTPFTw==
X-Received: by 2002:a17:902:6b0c:: with SMTP id
 o12mr3450365plk.321.1596196974085; 
 Fri, 31 Jul 2020 05:02:54 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o4sm9781590pfd.25.2020.07.31.05.02.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 05:02:53 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [CRYPTO-LUKS v1 16/19] cryptodisk: Add a couple comments noting the
 usage of a couple fields in grub_cryptodisk_t as is done for grub_disk_t.
Date: Fri, 31 Jul 2020 07:01:57 -0500
Message-Id: <c57d13ac808a88a3a192d6ff813d2ba97a2a8a44.1596196383.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596196383.git.development@efficientek.com>
References: <cover.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=development@efficientek.com; helo=mail-pl1-x631.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Fri, 31 Jul 2020 12:02:57 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 include/grub/cryptodisk.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
index f9e42796e..8d3284aad 100644
--- a/include/grub/cryptodisk.h
+++ b/include/grub/cryptodisk.h
@@ -66,9 +66,15 @@ struct grub_cryptodisk
   struct grub_cryptodisk **prev;
 
   char *source;
+
+  /* The offset number of sectors of the encrypt data on the underlying disk
+   * where sectors are the size of this cryptodisk.
+   */
   grub_disk_addr_t offset;
+  /* Total number of encrypted sectors of size (1<<log_sector_size) */
   grub_disk_addr_t total_sectors;
   grub_disk_t source_disk;
+
   int ref;
   grub_crypto_cipher_handle_t cipher;
   grub_crypto_cipher_handle_t secondary_cipher;
-- 
2.25.1


