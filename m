Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNONs-00013W-Fm
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52770)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNONr-000113-3y
 for grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:23 -0400
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e]:35360)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNONp-0003dD-Al
 for grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:22 -0400
Received: by mail-pg1-x52e.google.com with SMTP id v3so4707430pgq.2
 for <grub-devel@gnu.org>; Fri, 19 Mar 2021 16:18:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=8Vi0b7Q93PjnYP56NjrgwFVn9uts7yQ/rKdK3uSBZfY=;
 b=jSTc1AjvIVoPJ0eDcbWwuEmLdFmfTJHsM3w6UIwD3R3SrWURaVYAz5VkJOvoB+agbo
 3wPQFawkevKtY0N1aFTjAP335ltt051qH2CoBzlx01XpRGi5EjvZHsXvUtEmmtyichBB
 IZpuCJ0ZRvID+cdsDmEwcQlAqY8hBQS9McFLFlkIph+lwA182Ix/9TWEzdljKuuftyKv
 YOHLFw4byCL7+HanGkcshUuXgpL3+bX58XOQUVT6Bg8OtwLlNlwwMxa7m2Nt8nkIpgfS
 jQAt6Qzib8tCqPFByqQlQ3/Z60bElFna8lEmEC8KnA5fvMu65/Bxpf/4xXzLMNGcoSFZ
 IfMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=8Vi0b7Q93PjnYP56NjrgwFVn9uts7yQ/rKdK3uSBZfY=;
 b=LKUFZpIMooWmtf7g3CdjUnGZDbpjX7A1DHnDKwaCEwoKMIBvCvjFejMhzGLivcnLbj
 2a/Yb7kj00N8z9SwCNhpOZHA1ZX0Ibe9ZeBysi6lGmz3vRvBpKZBpdEAipUjsoLdxHgH
 ImC+pyfp4ofuQJNkQf93fy5OzSt/fJzPhuDi0Jr3vjY7DzBmDKd3Gv5geYag43BRN7fd
 Yl6aAX6sACm+0O8k14bHuboZJ1ezNpNKiPvn7DsQFez7msBd0D63QiBha1vOYxJtBi9p
 UheShS/aj6Phy+3rbyKEJJ1eEFRky/qco+RiggCoeGV8nspWh/JuNIZjkn3XGyd8MErS
 MrTA==
X-Gm-Message-State: AOAM531kqwf3k380I/qYcH8LbB/9I1CbopevoiiAXGiYqK/B5LrZHmQ1
 1gtUTG9xunoW/rfPHgxf1/hay+78V7QKbQ==
X-Google-Smtp-Source: ABdhPJzhh7y9yr9/XFs8vTc6kgK1ofbpyH2Xgojj+ke2MHLWIrPOk3PJDT7p6/7xmUh/8quyzy93sw==
X-Received: by 2002:a63:374e:: with SMTP id g14mr13282172pgn.56.1616195899580; 
 Fri, 19 Mar 2021 16:18:19 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:2328:d973:f35b:5c6b])
 by smtp.gmail.com with ESMTPSA id f27sm6477690pgm.81.2021.03.19.16.18.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Mar 2021 16:18:19 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PROCFS 3/5] cryptodisk: Add crypto disk name and source device names
 to (proc)/luks_script
Date: Fri, 19 Mar 2021 18:17:44 -0500
Message-Id: <c539292a85d1ca2962279aa63c6351e3370b6d6c.1616194850.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1616194850.git.development@efficientek.com>
References: <cover.1616194850.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=development@efficientek.com; helo=mail-pg1-x52e.google.com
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
X-List-Received-Date: Fri, 19 Mar 2021 23:18:23 -0000

It can be difficult to determine what device backs a particular (cryptoN)
device because they are automatically generated. This allows users to see
in the grub shell which devices back which crypto devices.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index bb9e1a946..be97dfab9 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1211,25 +1211,36 @@ hex (grub_uint8_t val)
 }
 
 /* Open a file named NAME and initialize FILE.  */
+#define STR(s) #s
+#define MAX_ID_PRINT 10000
 static char *
 luks_script_get (grub_size_t *sz)
 {
   grub_cryptodisk_t i;
   grub_size_t size = 0;
   char *ptr, *ret;
+  static char errmsg[] = N_("Can not list more than " STR(MAX_ID_PRINT)
+			    " crypto devices.\n");
 
   *sz = 0;
 
   for (i = cryptodisk_list; i != NULL; i = i->next)
-    if (grub_strcmp (i->modname, "luks") == 0 ||
-	grub_strcmp (i->modname, "luks2") == 0)
+    if (i->id >= MAX_ID_PRINT)
+      {
+	*sz = sizeof (errmsg);
+	return errmsg;
+      }
+    else if (grub_strcmp (i->modname, "luks") == 0 ||
+	     grub_strcmp (i->modname, "luks2") == 0)
       {
 	size += grub_strlen (i->modname);
 	size += sizeof ("_mount");
+	size += sizeof ("crypto");
+	size += grub_strlen (i->source);
 	size += grub_strlen (i->uuid);
 	size += grub_strlen (i->cipher->cipher->name);
-	/* mode + mode_iv + spaces + offset + sector size + ??? + '\n' */
-	size += 5 + 8 + 5 + 20 + 4 + 16 + 1;
+	/* spaces + maxidlen + mode + mode_iv + offset + sector size + ??? + '\n' */
+	size += 7 + sizeof (STR(MAX_ID_PRINT)) + 5 + 8 + 20 + 4 + 16 + 1;
 	if (i->essiv_hash)
 	  size += grub_strlen (i->essiv_hash->name);
 	size += i->keysize * 2;
@@ -1249,6 +1260,9 @@ luks_script_get (grub_size_t *sz)
 	const char *iptr;
 	ptr = grub_stpcpy (ptr, i->modname);
 	ptr = grub_stpcpy (ptr, "_mount ");
+	ptr += grub_snprintf (ptr, 8 + sizeof (STR(MAX_ID_PRINT)), "crypto%lu ", i->id);
+	ptr = grub_stpcpy (ptr, i->source);
+	*ptr++ = ' ';
 	ptr = grub_stpcpy (ptr, i->uuid);
 	*ptr++ = ' ';
 	ptr += grub_snprintf (ptr, 21, "%" PRIuGRUB_UINT64_T " ",
-- 
2.27.0


