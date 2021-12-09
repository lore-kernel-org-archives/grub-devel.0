Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mvN0y-0002LV-0W
	for mharc-grub-devel@gnu.org; Thu, 09 Dec 2021 12:15:31 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44858)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mvN0v-0002HI-4z
 for grub-devel@gnu.org; Thu, 09 Dec 2021 12:15:25 -0500
Received: from [2607:f8b0:4864:20::729] (port=39879
 helo=mail-qk1-x729.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mvN0t-00058f-IC
 for grub-devel@gnu.org; Thu, 09 Dec 2021 12:15:24 -0500
Received: by mail-qk1-x729.google.com with SMTP id b67so5470652qkg.6
 for <grub-devel@gnu.org>; Thu, 09 Dec 2021 09:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=BgJANqndgzAiw+kg0ZA2m28P3rZAG7AcDuPL/gx0Tkc=;
 b=IDuj7Sj3eY4iXcZUIGpEkWnk9fUNtSuAQznc7HQbemedFX7wT3vqDXJH+1rowl5uZy
 lnPROUDnCOp6qVNJrZlUl4mT41GlK3y6LPEapzbIhTbetm9Xv/iTvOkkdSosTJwMZsr0
 bnrq24H9WynWDE83ZN6WNYSRcry4binO+tFh5rrxvmAX4ysf2gh6+wW+MAFSFtzS4RP1
 LNH9vP0I/7pGMW3SQNi2lsdeRLSOSLOTf3s04D3VgbsV+SAE/DyAE82mOjzQB2/Tu35Q
 Wi651O8Yrs4n630HOL+XWxD4oBqIXECvu7rJL1WJwV/ERXnWgwZlTODgsYm3Hobrbo7h
 Ioeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=BgJANqndgzAiw+kg0ZA2m28P3rZAG7AcDuPL/gx0Tkc=;
 b=2aEvsdxpYFVZnw4FgfLM9KAL1I/TOrGEUHWT2MJ2paCpCz2tUlopzSD3njoQ01fbd0
 l48sRleZondqsAeGua0+n5x4wgxb5vaamoYkp1+96+dO0LgjkrHaUHjbXI+h/j9DC7i0
 CPv+q8bH6jo+AByGPiOld8yxAz5S+AITASHfAC/o5VF28l8DeL7VmCJskl52FDh4HUKL
 4r5v5KAGo5F9DRuJjxqOYtNBQtnKx6cmU+L+6mrbsCaCscADmOnj/Wlh2LoE4Rn/jSaU
 1q31U9QX2bMv14MthcqBCwk9YtozZf8DaY09s83f4oiR8zfUvFheflsIdvfhdT01R/ud
 WPng==
X-Gm-Message-State: AOAM530i1I8gnhxIbsdFNQG1oXPUt6/Gjru1oVq6hstNZrdynYdhplrg
 ujvY20fown2EMENsWymiNaLaiA==
X-Google-Smtp-Source: ABdhPJwEChpF5p4k1QgBPhwYZDiEhaQ0NJLaKMYN3X7IZ8UN3M+f14BLIT72p8AxiFXxqzUj9X6VWg==
X-Received: by 2002:a05:620a:254f:: with SMTP id
 s15mr14811865qko.241.1639070122217; 
 Thu, 09 Dec 2021 09:15:22 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id m9sm151839qkn.59.2021.12.09.09.15.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Dec 2021 09:15:21 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 4/9] cryptodisk: Improve error messaging in cryptomount
 invocations
Date: Thu,  9 Dec 2021 11:14:53 -0600
Message-Id: <a0dfaeb5ad85d4dc5cf1aa67f196768894b2f143.1639069499.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1639069499.git.development@efficientek.com>
References: <cover.1639069499.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::729
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::729;
 envelope-from=development@efficientek.com; helo=mail-qk1-x729.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 09 Dec 2021 17:15:25 -0000

Update such that "cryptomount -u UUID" will not print two error messages
when an invalid passphrase is given and the most relevant error message
will be displayed.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 27491871a..f71bc62eb 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1109,7 +1109,10 @@ grub_cryptodisk_scan_device (const char *name,
   if (grub_errno == GRUB_ERR_BAD_MODULE)
     grub_error_pop ();
 
-  if (grub_errno != GRUB_ERR_NONE)
+  if (search_uuid != NULL)
+    /* Push error onto stack to save for cryptomount */
+    grub_error_push ();
+  else
     grub_print_error ();
 
  cleanup:
@@ -1146,9 +1149,19 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
       found_uuid = grub_device_iterate (&grub_cryptodisk_scan_device, NULL);
       search_uuid = NULL;
 
-      if (!found_uuid)
-	return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found");
-      return GRUB_ERR_NONE;
+      if (found_uuid)
+	return GRUB_ERR_NONE;
+      else if (grub_errno == GRUB_ERR_NONE)
+	{
+	  /*
+	   * Try to pop the next error on the stack. If there is not one, then
+	   * no device matched the given UUID.
+	   */
+	  grub_error_pop ();
+	  if (grub_errno == GRUB_ERR_NONE)
+	    return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found");
+	}
+      return grub_errno;
     }
   else if (state[1].set || (argc == 0 && state[2].set))
     {
-- 
2.27.0


