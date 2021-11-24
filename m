Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mpu7K-0005hi-Fx
	for mharc-grub-devel@gnu.org; Wed, 24 Nov 2021 10:23:26 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53556)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mpu7B-0005eP-64
 for grub-devel@gnu.org; Wed, 24 Nov 2021 10:23:17 -0500
Received: from [2607:f8b0:4864:20::633] (port=38727
 helo=mail-pl1-x633.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mpu73-0000cp-00
 for grub-devel@gnu.org; Wed, 24 Nov 2021 10:23:16 -0500
Received: by mail-pl1-x633.google.com with SMTP id o14so2134988plg.5
 for <grub-devel@gnu.org>; Wed, 24 Nov 2021 07:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=sFgp+MHQXXQRcveiouolCaaHCHlYS3yTFt3SKTrjgg0=;
 b=emDGIkGNQHswDclU+IFncyby9eBFzc2TF31oHBy64L/v9zXUxW3CwI85OGtDkpieA/
 Paf7I4Fez0F77j/aakgVR0q2bdr2gHWKx0IWE2WC0zbYwm+j/ntvRcBewfP1IJczal5r
 vtmzFCpd2S2krYohkBX3CEUiKar+f6NRd8L0A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=sFgp+MHQXXQRcveiouolCaaHCHlYS3yTFt3SKTrjgg0=;
 b=elwbxJV/49oq48g6nC/I71JyvECIT7CP8J4ZExvX04j2bVDR+aDxV9dQiXOpN29NER
 uO82PjRXlvdLMEyrf36zJ1wuxQeZNV5K/q3yjQ4vVQLCmi3vsXhcrFCOoOnxRN+f+GY8
 PGjW7ZhsUT6sSUe+hWd/BwIwPUJtsFcPHMkNI/8U0kfyxV3MgmtgPaMh3rEBtArMyBSS
 HuOYOIgFXDC1/wrA33aLcAWuxZgsrMzrFkOuWTLWjTqjj1rwGL4NFQewjU8UGRFRXqS0
 p0AkWQfDSi2jyFLGCK0QyazbG7/2LZNdC4/Nnw33W2Mu17fesh29sOJ+tUs2ek9apT81
 zLXg==
X-Gm-Message-State: AOAM533Pn49SnlpIDGEiHAYbxJKnenJI2QdnYoALk41LuTx7Y8aX3pxK
 2bMcLFR9bmQ6i4iuMKTcjzASepAoJEloXA==
X-Google-Smtp-Source: ABdhPJyn8A+ThrI8+XXTYQltTYDA74TLakQlz1ZLVDpZSCb4rovnOhRlw0RFsvW8gVAtITILfM+PKA==
X-Received: by 2002:a17:902:b7c8:b0:141:9ddb:33e7 with SMTP id
 v8-20020a170902b7c800b001419ddb33e7mr19961394plz.60.1637767387631; 
 Wed, 24 Nov 2021 07:23:07 -0800 (PST)
Received: from localhost ([2001:4479:e000:e400:9826:f987:bef5:b0c4])
 by smtp.gmail.com with ESMTPSA id p124sm74909pfg.110.2021.11.24.07.23.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 24 Nov 2021 07:23:07 -0800 (PST)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: development@efficientek.com, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>
Subject: [PATCH 4/6] mm: document grub_free
Date: Thu, 25 Nov 2021 02:22:48 +1100
Message-Id: <20211124152250.1040794-5-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20211124152250.1040794-1-dja@axtens.net>
References: <20211124152250.1040794-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::633
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=dja@axtens.net; helo=mail-pl1-x633.google.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 24 Nov 2021 15:23:18 -0000

grub_free () posesses a surprising number of quirks, and also
uses single-letter variable names confusingly to iterate through
the free list.

Document what's going on.

Use prev and cur to iterate over the free list.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/kern/mm.c | 63 +++++++++++++++++++++++++++++----------------
 1 file changed, 41 insertions(+), 22 deletions(-)

diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
index ac41cf4aab15..bec960c18e2b 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -446,54 +446,73 @@ grub_free (void *ptr)
     }
   else
     {
-      grub_mm_header_t q, s;
+      grub_mm_header_t cur, prev;
 
 #if 0
-      q = r->first;
+      cur = r->first;
       do
 	{
 	  grub_printf ("%s:%d: q=%p, q->size=0x%x, q->magic=0x%x\n",
-		       GRUB_FILE, __LINE__, q, q->size, q->magic);
-	  q = q->next;
+		       GRUB_FILE, __LINE__, cur, cur->size, cur->magic);
+	  cur = cur->next;
 	}
-      while (q != r->first);
+      while (cur != r->first);
 #endif
-
-      for (s = r->first, q = s->next; q <= p || q->next >= p; s = q, q = s->next)
+      /* Iterate over all blocks in the free ring.
+       *
+       * The free ring is arranged from high addresses to low
+       * addresses, modulo wraparound.
+       *
+       * We are looking for a block with a higher address than p or
+       * whose next address is lower than p.
+       */
+      for (prev = r->first, cur = prev->next; cur <= p || cur->next >= p;
+	   prev = cur, cur = prev->next)
 	{
-	  if (q->magic != GRUB_MM_FREE_MAGIC)
-	    grub_fatal ("free magic is broken at %p: 0x%x", q, q->magic);
+	  if (cur->magic != GRUB_MM_FREE_MAGIC)
+	    grub_fatal ("free magic is broken at %p: 0x%x", cur, cur->magic);
 
-	  if (q <= q->next && (q > p || q->next < p))
+	  /* Deal with wrap-around */
+	  if (cur <= cur->next && (cur > p || cur->next < p))
 	    break;
 	}
 
+      /* mark p as free and insert it between cur and cur->next */
       p->magic = GRUB_MM_FREE_MAGIC;
-      p->next = q->next;
-      q->next = p;
+      p->next = cur->next;
+      cur->next = p;
 
+      /*
+       * If the block we are freeing can be merged with the next
+       * free block, do that.
+       */
       if (p->next + p->next->size == p)
 	{
 	  p->magic = 0;
 
 	  p->next->size += p->size;
-	  q->next = p->next;
+	  cur->next = p->next;
 	  p = p->next;
 	}
 
-      r->first = q;
+      r->first = cur;
 
-      if (q == p + p->size)
+      /* Likewise if can be merged with the preceeding free block */
+      if (cur == p + p->size)
 	{
-	  q->magic = 0;
-	  p->size += q->size;
-	  if (q == s)
-	    s = p;
-	  s->next = p;
-	  q = s;
+	  cur->magic = 0;
+	  p->size += cur->size;
+	  if (cur == prev)
+	    prev = p;
+	  prev->next = p;
+	  cur = prev;
 	}
 
-      r->first = q;
+      /*
+       * Set r->first such that the just free()d block is tried first.
+       * (An allocation is tried from *first->next, and cur->next == p.)
+       */
+      r->first = cur;
     }
 }
 
-- 
2.32.0


