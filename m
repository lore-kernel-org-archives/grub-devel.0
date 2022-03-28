Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nYimX-0005jZ-SY
	for mharc-grub-devel@gnu.org; Mon, 28 Mar 2022 02:23:13 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50234)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nYimT-0005cD-1w
 for grub-devel@gnu.org; Mon, 28 Mar 2022 02:23:10 -0400
Received: from [2607:f8b0:4864:20::636] (port=34771
 helo=mail-pl1-x636.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nYimR-0005Ge-K5
 for grub-devel@gnu.org; Mon, 28 Mar 2022 02:23:08 -0400
Received: by mail-pl1-x636.google.com with SMTP id i11so13973677plr.1
 for <grub-devel@gnu.org>; Sun, 27 Mar 2022 23:23:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=5uw+xay793Ky3seX9g2vuxknXlsffp/4HLGVpzf+24U=;
 b=Amc9BvkQMTdaE/cdCLeC16QC12y7nKeZn+m0zVrgQmuB9LnrsMfwmtEuuHJwtpvC78
 VZLkffTcCNynQMf6VsvhOrO8nHWMsRA1QZXO+jzbvYCsAv4GXQH/Ppj3YnlqjaMaruj/
 PuktTvi3mPGUcg2bgeWgIl0ICrIgh5xBulOFY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=5uw+xay793Ky3seX9g2vuxknXlsffp/4HLGVpzf+24U=;
 b=zOI12r1HxPKI0csyNMMy52dMWmxdp5uWvps05hC/wyljdV26PzQxCqqYBfCJstxvPb
 +gkSqlVd50MUZ0kLDEyZ1VeGDmBVwbjiMeUn2U8Kqq35z6L7siNCIZZjoQMTmH44qyic
 qj8hZG2CABiMA3CCY+MzKgGPNyfPS/bKdtIb8F+LSycuHaIk9EFDRX/P/hHwLhUFrqaQ
 XdpbEpC25ajUPhdcv9P/k5/HxklRcexAPRzV2ROsl4x3Eneiy1B3LmqCufo/qK6TZpbM
 smv2p48K51S6Cwa3XIEy4lIq5NN6SEOvBXCGnnEFJCs2njeGa1e4Voq5f4qXZu1sM4PX
 J4sg==
X-Gm-Message-State: AOAM533smGRhdGY75hlPZPTG8OB8ZWnIcOOHpFhuJ0gOcBRMwNwsNi0p
 F8pKQEgf0dQQddxalgwGSccUO4YGZ+PGpA==
X-Google-Smtp-Source: ABdhPJy1RTYvtNV3jCB9PIIi6nzBt/Ybu41SJw4JiNAasuRbULobAYpFkWfBIF2y9ibPt9qf857/Ng==
X-Received: by 2002:a17:90b:250c:b0:1c9:8dbf:e730 with SMTP id
 ns12-20020a17090b250c00b001c98dbfe730mr8719998pjb.104.1648448585392; 
 Sun, 27 Mar 2022 23:23:05 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:743e:bc3e:ec72:bf20])
 by smtp.gmail.com with ESMTPSA id
 k137-20020a633d8f000000b0039800918b00sm8127200pga.77.2022.03.27.23.23.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Mar 2022 23:23:05 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v2 05/15] mm: Drop unused unloading of modules on OOM
Date: Mon, 28 Mar 2022 17:22:30 +1100
Message-Id: <20220328062240.878781-6-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20220328062240.878781-1-dja@axtens.net>
References: <20220328062240.878781-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::636
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=dja@axtens.net; helo=mail-pl1-x636.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 28 Mar 2022 06:23:10 -0000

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
index f36499865632..90fa78a06735 100644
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


