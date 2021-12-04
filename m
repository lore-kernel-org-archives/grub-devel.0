Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mtPHo-0003oy-K6
	for mharc-grub-devel@gnu.org; Sat, 04 Dec 2021 02:16:44 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48438)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mtPHl-0003nd-Js
 for grub-devel@gnu.org; Sat, 04 Dec 2021 02:16:43 -0500
Received: from [2607:f8b0:4864:20::734] (port=36423
 helo=mail-qk1-x734.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mtPHj-0004T4-Pp
 for grub-devel@gnu.org; Sat, 04 Dec 2021 02:16:41 -0500
Received: by mail-qk1-x734.google.com with SMTP id i9so5933193qki.3
 for <grub-devel@gnu.org>; Fri, 03 Dec 2021 23:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=V26TeKgP2K17qef8KPQ3OP2+yASBeP/11gv2W7lc44I=;
 b=zR5OVKQ64JvaquRN9dNfA1UlfE5T3Dh6yGQXVqAIq/hK53quTbo6sG3BWC/krpNXbu
 vNoqJM02uw1ob0H67Wb6p2ooTLUl3eVtLJNUuASA+v1nxGRNJB+CCOuBlsPnhWGRe89w
 AlHaiX+0VZvR0tZjq/JxmVyy2AyFwaBpFkNZePgraiwTZeD5LRhEVIgX7YFsfmcsLfAh
 Tiky0kvZ0YVp/NVDQYBLQSHFrxlryPGmbgsxeK5/EeJnYB7xY5gAoCF+2OGC3fxSRygl
 VrwWL7hZX5eO9FbwR2dfG3+k76cIzeOxz/pY7E82zV+LsxPKIG6p3jDkaCONHO26IeRF
 FVPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=V26TeKgP2K17qef8KPQ3OP2+yASBeP/11gv2W7lc44I=;
 b=SceMMk0QKdiXmh71vakuVquZUuMhFRTYDOvJbHpz66zxroOZrJxPSWRg0iTnfD34vW
 6MCEzTm8VBvTBlUEBoOIYIhCtO6fwiq96RHscCls8PwS4O/gDWl7bDEpBFFoiS65s8bO
 RNHmfHsNX/bO6DzXTzgUmhdE2iGJj2/CBc/Jh4Sxq0jbwiC832UAmURfGxdKdNAwE5oh
 pURrxn5+bt+bohrBMt3aMsn0/9FXdMAnwqV8GbqQPlYd1PQqokzyA1SkcXZjgQqWlx4h
 J+HdaA4Hx3se7vFoUb6n6eYIEvvP8Bw5fK6lpp1eSZA7JT6cfPbFrXjCf+UMSEcvMfKE
 9o1w==
X-Gm-Message-State: AOAM530Jl2eneM8TbIZLI82TeqRSY7r+TaYaf2aFTdAcrTRW4hgcVqcB
 qwxCM4KRKpZAv/E6bPO1YBuRdA==
X-Google-Smtp-Source: ABdhPJyRkFu2w0+db53bcHLzwtxkjmrgyW/MY00enBzkXzP2D378J3C0Qoyzjx5dx1toZtoIBLFQXQ==
X-Received: by 2002:a05:620a:d87:: with SMTP id
 q7mr21886122qkl.377.1638602198977; 
 Fri, 03 Dec 2021 23:16:38 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id bs16sm3765382qkb.45.2021.12.03.23.16.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 03 Dec 2021 23:16:38 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 3/7] cryptodisk: Improve error messaging in cryptomount
 invocations
Date: Sat,  4 Dec 2021 01:15:46 -0600
Message-Id: <675aaf68ca80060b9f644ca8f638431d1eb63756.1638601099.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1638601099.git.development@efficientek.com>
References: <cover.1638601099.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::734
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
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
X-List-Received-Date: Sat, 04 Dec 2021 07:16:43 -0000

Update such that "cryptomount -u UUID" will not print two error messages
when an invalid passphrase is given and the most relevant error message
will be displayed.

Improve error message which is displayed when a UUID is specified, but no
cryptodisk backends find a disk with that UUID.

Also, make cryptomount return failure when no cryptodisk modules are loaded,
which allows an error to be displayed notifying the user that they'll want
to load a backend module to make cryptomount useful.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 9224105ac..aa086837d 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1100,11 +1100,15 @@ grub_cryptodisk_scan_device (const char *name,
 
   grub_disk_close (source);
 
-  /*
-   * Do not print error when err is GRUB_ERR_BAD_MODULE to avoid many unhelpful
-   * error messages.
-   */
-  if (err != GRUB_ERR_NONE && err != GRUB_ERR_EXISTS && err != GRUB_ERR_BAD_MODULE)
+  if (err == GRUB_ERR_NONE || err == GRUB_ERR_EXISTS)
+    ; /* Success, skip the error handling */
+  else if (err == GRUB_ERR_BAD_MODULE)
+    /* Do nothing to avoid printing unhelpful error messages */
+    grub_errno = GRUB_ERR_NONE;
+  else if (cargs->search_uuid != NULL)
+    /* Push error onto stack to save for cryptomount */
+    grub_error_push();
+  else
     grub_print_error ();
   return (err == GRUB_ERR_NONE && search_uuid != NULL);
 }
@@ -1117,6 +1121,9 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
   if (argc < 1 && !state[1].set && !state[2].set)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
 
+  if (grub_cryptodisk_list == NULL)
+    return grub_error (GRUB_ERR_BAD_MODULE, "no cryptodisk modules loaded");
+
   if (state[0].set)
     {
       int found_uuid;
@@ -1135,9 +1142,19 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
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
+	  grub_error_pop();
+	  if (grub_errno == GRUB_ERR_NONE)
+	    return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found, perhaps a needed disk or cryptodisk module is not loaded");
+	}
+      return grub_errno;
     }
   else if (state[1].set || (argc == 0 && state[2].set))
     {
-- 
2.27.0


