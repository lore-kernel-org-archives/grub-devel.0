Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNRxX-0007wD-To
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2021 23:07:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35982)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNRxV-0007sK-K4
 for grub-devel@gnu.org; Fri, 19 Mar 2021 23:07:25 -0400
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032]:46986)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNRxT-0002PL-P4
 for grub-devel@gnu.org; Fri, 19 Mar 2021 23:07:25 -0400
Received: by mail-pj1-x1032.google.com with SMTP id
 q6-20020a17090a4306b02900c42a012202so5728960pjg.5
 for <grub-devel@gnu.org>; Fri, 19 Mar 2021 20:07:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=HjSxLMi4FqS/qzo0lVYtjWE9yG9xs7gBOC1lsslwOro=;
 b=OidxOPRDXBMuPAVpxRhWWoNA8hVn/DpkvCsf/PXnRUZhNvohwtFcGpoS7pF/2llIsx
 Rn0sMgJlP9t/OoYTDhlCBrgYTBjb5K1S+irYoi6Nfe8iqG3UPyhKJtX8hh2jdS60kyoe
 acNbu6hYKB6KN0Yjkjk9zqRSfddWAHgGRkB6vDYzaUqtgXHcQyk2fjG09Ye/dzWKCh4Q
 FpoLKglOzygfnok4DtcokaTguNzqavZ45g45sNojUPZ+lcdWCwam0hcXnZZ5DJaRkVPL
 UB6dpLt5HJLq1nNjvlUiU3LMzoqRWbz+KYqsdvdKyTAxMw48F4Em2bo4MEJRDyFACbc7
 nMYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=HjSxLMi4FqS/qzo0lVYtjWE9yG9xs7gBOC1lsslwOro=;
 b=BgfNTuTKQGAEhaj4CuL8X89k33B6WfzQ8TJKblmGfap5q6mFSVJyCkgm/bzHS7AZ2x
 jfgC1HBY0LkvZoTh7WvJp8BMrNrEsAZiOToFNZI+UD3hyC32F7nmoBdUDcrYuOAgNhQf
 A23AdhuVALLudVdTvKdetR8KuozOxTLNxSi/tUIlqIEIpkDloTj8bupnrG/MRYiTcVlv
 EH3F7spiSUF8xevPcrkHVf+yCtxtsA8DsOxxq84z2ZP3mqPUJXGgdTm/dapHD2U/1VPQ
 eZEmQeiOb/EvHKDp3GxtgEvtGKp4WBO9UZFayzbyzhfLnplFRdPaV2OzQ3iZ2p+SsEJg
 KfQg==
X-Gm-Message-State: AOAM530fpx5iSNHJgvmFTmESOBFevEmNZXRWp0RLhtX37a8+mDkJ6tzh
 018kr2vYen+sRKpIH/59yHGfW6dMpi5ZJg==
X-Google-Smtp-Source: ABdhPJw/ZZ0RmuRXLQtBtyVFMPs4poOUncpx18DC9gI+CDnUxrqORzVcbkuFrR4RjigBhvwndDJovQ==
X-Received: by 2002:a17:902:d893:b029:e6:7a98:6919 with SMTP id
 b19-20020a170902d893b02900e67a986919mr17026620plz.58.1616209642194; 
 Fri, 19 Mar 2021 20:07:22 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:2328:d973:f35b:5c6b])
 by smtp.gmail.com with ESMTPSA id a20sm7096092pfl.97.2021.03.19.20.07.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Mar 2021 20:07:21 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/4] misc: Change grub_strword to return a string like
 grub_strstr
Date: Fri, 19 Mar 2021 22:06:49 -0500
Message-Id: <19653f6ac4a0d9bc87554096b0ceb12ac00eeb9f.1616208843.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1616208843.git.development@efficientek.com>
References: <cover.1616208843.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1032.google.com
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
X-List-Received-Date: Sat, 20 Mar 2021 03:07:25 -0000

This makes grub_strword more versatile. All code as of this change using
grub_strword uses it in a conditional or boolean operator context where its
return value would be silently converted to a 1 or 0, so this does not
affect current usage. A few lines in loader/xnu.c have been changed to
enhance clarity there.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/kern/misc.c  | 6 +++---
 grub-core/loader/xnu.c | 7 ++++---
 include/grub/misc.h    | 2 +-
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index 73563b59b..31f169291 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -320,7 +320,7 @@ grub_strrchr (const char *s, int c)
   return p;
 }
 
-int
+char *
 grub_strword (const char *haystack, const char *needle)
 {
   const char *n_pos = needle;
@@ -343,7 +343,7 @@ grub_strword (const char *haystack, const char *needle)
       next word (or the end of string) and "reset" the needle.  */
       if ( (!*haystack || grub_iswordseparator (*haystack))
          && (!*n_pos || grub_iswordseparator (*n_pos)))
-        return 1;
+        return (char *)(haystack - (n_pos - needle));
       else
         {
           n_pos = needle;
@@ -354,7 +354,7 @@ grub_strword (const char *haystack, const char *needle)
         }
     }
 
-  return 0;
+  return NULL;
 }
 
 int
diff --git a/grub-core/loader/xnu.c b/grub-core/loader/xnu.c
index 1c0cf6a43..ce35600d9 100644
--- a/grub-core/loader/xnu.c
+++ b/grub-core/loader/xnu.c
@@ -975,7 +975,8 @@ grub_xnu_check_os_bundle_required (char *plistname,
 
   /* Set the return value for the case when no OSBundleRequired tag is found. */
   if (osbundlereq)
-    ret = grub_strword (osbundlereq, "all") || grub_strword (osbundlereq, "-");
+    ret = grub_strword (osbundlereq, "all") != 0
+      || grub_strword (osbundlereq, "-") != 0;
   else
     ret = 1;
 
@@ -996,8 +997,8 @@ grub_xnu_check_os_bundle_required (char *plistname,
 	  {
 	    for (ptr2 = stringptr; *ptr2; ptr2++)
 	      *ptr2 = grub_tolower (*ptr2);
-	    ret = grub_strword (osbundlereq, stringptr)
-	      || grub_strword (osbundlereq, "all");
+	    ret = grub_strword (osbundlereq, stringptr) != 0
+	      || grub_strword (osbundlereq, "all") != 0;
 	  }
 	if (stringptr && binnamekeyfound && binname && depth == 4)
 	  {
diff --git a/include/grub/misc.h b/include/grub/misc.h
index 7d2b55196..c2cbc8f5d 100644
--- a/include/grub/misc.h
+++ b/include/grub/misc.h
@@ -85,7 +85,7 @@ int EXPORT_FUNC(grub_strncmp) (const char *s1, const char *s2, grub_size_t n);
 
 char *EXPORT_FUNC(grub_strchr) (const char *s, int c);
 char *EXPORT_FUNC(grub_strrchr) (const char *s, int c);
-int EXPORT_FUNC(grub_strword) (const char *s, const char *w);
+char *EXPORT_FUNC(grub_strword) (const char *s, const char *w);
 
 /* Copied from gnulib.
    Written by Bruno Haible <bruno@clisp.org>, 2005. */
-- 
2.27.0


