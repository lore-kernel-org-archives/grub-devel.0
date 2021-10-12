Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maCG1-0007bw-Bf
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 03:31:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42722)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1maCFv-0007P3-9C
 for grub-devel@gnu.org; Tue, 12 Oct 2021 03:31:25 -0400
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030]:46959)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1maCFt-0006w9-Mj
 for grub-devel@gnu.org; Tue, 12 Oct 2021 03:31:23 -0400
Received: by mail-pj1-x1030.google.com with SMTP id
 pi19-20020a17090b1e5300b0019fdd3557d3so1861265pjb.5
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 00:31:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=og9Rv4WQ7dBpzkFnghlP48TOFidtZyFeBelo1PlPcjo=;
 b=pPoUXb6JZ1VPnyXBfI1eL6nYkmMrsx5bpa6R9Z/JVCE7v6T5b52ZxGjJv6L8ijyPWo
 18iJqC3PxpSviTG+8FV9AYPAr/2VB78qPCoFM04hmy/JxGdluTmASkbBKFyr572C3JbN
 XRBsPBAzzjF2LDu3Q8vq1i2wiH5kOkYolQp9U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=og9Rv4WQ7dBpzkFnghlP48TOFidtZyFeBelo1PlPcjo=;
 b=izKuD0BCyCI/+yll7NlsZIFhT1O7AjHppMigVvUU65FTPjv7WzWQDeRqGAez9UjdKf
 XqJftWoQpUVcUFtucLQylfZh0P2EE4IIp5xGmQAo9nKDf4kniTU61tGh50qkt55NvXQD
 cjcH+BYjyHqt8y8EFOHVSSpk+UfjdI7zZ6HQHFPln6QzYt0Er/qXfynxBJ+uOYv1y9My
 v/X9GGHCMNnb4UbvBm0nOga30AnGrsRY4w5YfzFFsuu/jW2i624Cfxm5iQDihxSYFM9K
 LaqVcGR+YVKa59cFV5VI8ZzBCQb6StN9nJX0v+TGylHedfHb9CK769x/5YVuGdezxkx2
 11RA==
X-Gm-Message-State: AOAM5329aiJmKKpJfhC+DtAd0oY0a17qlqfPQAELPE/ku63rQ7Vg34+c
 LiKPGBmsnau2OUzXEtqTpMAYaAOKNcWYFA==
X-Google-Smtp-Source: ABdhPJxOTFuc7Gv8Usjt1PFHluag/VrvBVequFG42hEY7UwKFZe1S6UQZiOS5Z9gv1F1Nksz85LCEA==
X-Received: by 2002:a17:90b:1c8f:: with SMTP id
 oo15mr4104894pjb.169.1634023880316; 
 Tue, 12 Oct 2021 00:31:20 -0700 (PDT)
Received: from localhost ([2001:4479:e300:600:41fe:d15:934f:4029])
 by smtp.gmail.com with ESMTPSA id f11sm4315439pgv.76.2021.10.12.00.31.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 00:31:19 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>
Subject: [PATCH 17/19] [not for merge] print more debug info in mm
Date: Tue, 12 Oct 2021 18:30:06 +1100
Message-Id: <20211012073008.4059133-18-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20211012073008.4059133-1-dja@axtens.net>
References: <20211012073008.4059133-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=dja@axtens.net; helo=mail-pj1-x1030.google.com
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
X-List-Received-Date: Tue, 12 Oct 2021 07:31:25 -0000

This is handy for debugging - I'm including it in case anyone else hacking
on this area finds it helpful.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/kern/mm.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
index 58d5b89e8860..811df1ab5ebb 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -135,6 +135,9 @@ grub_mm_init_region (void *addr, grub_size_t size)
   for (p = &grub_mm_base, q = *p; q; p = &(q->next), q = *p)
     {
       /* Does this region come _before_ an existing region? */
+      grub_printf ("Extending w/ before %p + %" PRIxGRUB_SIZE " + %" PRIxGRUB_SIZE " = %p ? %s\n",
+		 (grub_uint8_t *)addr, size, q->pre_size, (grub_uint8_t *)q,
+		 (grub_uint8_t *)addr + size + q->pre_size == (grub_uint8_t *) q ? "yes" : "no");
       if ((grub_uint8_t *) addr + size + q->pre_size == (grub_uint8_t *) q)
 	{
 	  r = (grub_mm_region_t) ALIGN_UP ((grub_addr_t) addr, GRUB_MM_ALIGN);
@@ -143,6 +146,7 @@ grub_mm_init_region (void *addr, grub_size_t size)
 
 	  if (r->pre_size >> GRUB_MM_ALIGN_LOG2)
 	    {
+	      grub_printf ("extending a region\n");
 	      h = (grub_mm_header_t) (r + 1);
 	      h->size = (r->pre_size >> GRUB_MM_ALIGN_LOG2);
 	      h->magic = GRUB_MM_ALLOC_MAGIC;
@@ -156,9 +160,13 @@ grub_mm_init_region (void *addr, grub_size_t size)
 	}
 
       /* Does this region come _after_ an existing region? */
+      grub_printf ("Extending w/ after %p + %" PRIxGRUB_SIZE " + %" PRIxGRUB_SIZE " + %" PRIxGRUB_SIZE " = %p ? %s\n",
+		 (grub_uint8_t *)q, sizeof(*q), q->size, q->post_size, (grub_uint8_t *)addr,
+		 (grub_uint8_t *)q + sizeof(*q) + q->size + q->post_size == (grub_uint8_t *) addr ? "yes" : "no");
       if ((grub_uint8_t *)q + sizeof(*q) + q->size + q->post_size ==
 	  (grub_uint8_t *) addr)
 	{
+	  grub_printf ("extending a region\n");
 	  h = (grub_mm_header_t) ((grub_uint8_t *)addr - q->post_size);
 	  h->size = (size + q->post_size) >> GRUB_MM_ALIGN_LOG2;
 	  h->magic = GRUB_MM_ALLOC_MAGIC;
-- 
2.30.2


