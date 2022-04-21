Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhPJK-0004xd-5k
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42668)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhPJI-0004rq-Dh
 for grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:56 -0400
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d]:39741)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhPJG-0005eL-5V
 for grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:55 -0400
Received: by mail-pg1-x52d.google.com with SMTP id q19so3723735pgm.6
 for <grub-devel@gnu.org>; Wed, 20 Apr 2022 22:24:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=BtJ9Nl9M9nWPPiJ/NWfQkIlDvYDjiHckVChqrjyM3Lw=;
 b=QgUfhkJPdAGGBm1CdhJRWul5gHUhMRAE9EaE+rQXf8vwtTP4aEeKhNFT8LSQwuRq7j
 WcgJ2Mx/7QOnUABM55y+Bj6D5BnKnvB3T5BqmeG6M/TzIBCC5Z2yJReexaFxblf9E2hb
 /D1PyngwfBXLs6sg7hH5wr0AslKRhWavAY3A0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=BtJ9Nl9M9nWPPiJ/NWfQkIlDvYDjiHckVChqrjyM3Lw=;
 b=cY2oAYc/IFkNY86Ino6CR3ECwgEBULTMgJmxOSK4hNF2/rbJe6Owl2K6eKztHyTqnt
 1VgBYRH1vqIUxUcgUPfm1VYBnZlBRqJ2n4V4gt6r0e7QQgfdl5yQYW+YCNpuW5otL4XU
 67nSVm3I09VzyvqZKKzEv5/0MVUFhFwkd9X+DN44AzwUxInplcOvic/0jF9b2gTTRdK0
 Psu318dPgjLijyK4kDt+HWhQfySUAsxsho8BJzm1H4DNTCXA/7yd4vGFfQ9A2zPHDV0a
 sKNuyRW8FO/QrXs4qSRqEAoxyeioZtxtzv2rv6My53XEt4rxs7PSoBD9US9HSxBjxj/a
 72gQ==
X-Gm-Message-State: AOAM530MXvxXrOnw93//D7j6P+YMkPc/7eB+UUZBRLUOHsLjRIfsHBXt
 BYT7IqDVi7lK2LLpatXE3sKX2G6qdAV4ag==
X-Google-Smtp-Source: ABdhPJzf1RAbetXgJ15/tE/HFNH90iusXh0h4t62Joh9u8V24ucYUjUBy7AwNgZf7i3J45ZOjxz/LA==
X-Received: by 2002:a63:350:0:b0:3aa:62d8:60db with SMTP id
 77-20020a630350000000b003aa62d860dbmr7221090pgd.153.1650518692660; 
 Wed, 20 Apr 2022 22:24:52 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:4260:be14:52a8:8c94])
 by smtp.gmail.com with ESMTPSA id
 n19-20020a62e513000000b005048eef5827sm22870976pff.142.2022.04.20.22.24.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 20 Apr 2022 22:24:52 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 05/15] mm: Drop unused unloading of modules on OOM
Date: Thu, 21 Apr 2022 15:24:17 +1000
Message-Id: <20220421052427.1389987-6-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20220421052427.1389987-1-dja@axtens.net>
References: <20220421052427.1389987-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 21 Apr 2022 05:24:56 -0000

From: Patrick Steinhardt <ps@pks.im>

In `grub_memalign ()`, there's a commented section which would allow for
unloading of unneeded modules in case where there is not enough free
memory available to satisfy a request. Given that this code is never
compiled in, let's remove it together with `grub_dl_unload_unneeded()`

Signed-off-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/dl.c | 20 --------------------
 grub-core/kern/mm.c |  8 --------
 include/grub/dl.h   |  1 -
 3 files changed, 29 deletions(-)

diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c
index b1d3a103ec98..e447fd0fab4e 100644
--- a/grub-core/kern/dl.c
+++ b/grub-core/kern/dl.c
@@ -811,23 +811,3 @@ grub_dl_unload (grub_dl_t mod)
   grub_free (mod);
   return 1;
 }
-
-/* Unload unneeded modules.  */
-void
-grub_dl_unload_unneeded (void)
-{
-  /* Because grub_dl_remove modifies the list of modules, this
-     implementation is tricky.  */
-  grub_dl_t p = grub_dl_head;
-
-  while (p)
-    {
-      if (grub_dl_unload (p))
-	{
-	  p = grub_dl_head;
-	  continue;
-	}
-
-      p = p->next;
-    }
-}
diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
index a1f47c0616a2..41e5ea07dc5a 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -437,14 +437,6 @@ grub_memalign (grub_size_t align, grub_size_t size)
       count++;
       goto again;
 
-#if 0
-    case 1:
-      /* Unload unneeded modules.  */
-      grub_dl_unload_unneeded ();
-      count++;
-      goto again;
-#endif
-
     default:
       break;
     }
diff --git a/include/grub/dl.h b/include/grub/dl.h
index d0f4115fe736..acb4d42327d7 100644
--- a/include/grub/dl.h
+++ b/include/grub/dl.h
@@ -203,7 +203,6 @@ grub_dl_t EXPORT_FUNC(grub_dl_load) (const char *name);
 grub_dl_t grub_dl_load_core (void *addr, grub_size_t size);
 grub_dl_t EXPORT_FUNC(grub_dl_load_core_noinit) (void *addr, grub_size_t size);
 int EXPORT_FUNC(grub_dl_unload) (grub_dl_t mod);
-extern void grub_dl_unload_unneeded (void);
 extern int EXPORT_FUNC(grub_dl_ref) (grub_dl_t mod);
 extern int EXPORT_FUNC(grub_dl_unref) (grub_dl_t mod);
 extern int EXPORT_FUNC(grub_dl_ref_count) (grub_dl_t mod);
-- 
2.32.0


