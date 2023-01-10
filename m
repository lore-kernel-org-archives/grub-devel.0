Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFMWy-0004rr-HF
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 16:51:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFMWx-0004ol-1r
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:51:39 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFMWv-0002VT-IQ
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:51:38 -0500
Received: by mail-pj1-x102e.google.com with SMTP id bj3so10623976pjb.0
 for <grub-devel@gnu.org>; Tue, 10 Jan 2023 13:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dXqMPYBolaO6zRL5coBoxqUwti1fIii8dDrvxrw03DA=;
 b=rZpRjL0s+Sen4iVpiYBNfAf8ErAWDYk9KsI7w9C95uNsf0fbAunwLXrFXWoM1B2GOR
 0qET6TSTaK/W0SjbUBLiLsi1juJKktmhO8LQMv6Ck4cRU7kDHQubyjv4oYQAIO5J/vn1
 njAlvKtlzHJ9JFtPS0VRvE3VhEcMFteFvLrJk9e7nnbiLjNEpI9dSiNBVD+Rie/JTCgm
 2vCkzpeb2srL9p90EtfkZJvypO+r4owN50Vf97RvaSXrnBQ4Jz5hcybOx2xNu08vAn4o
 vP6aSoZs85w0sehfhJtIA4TOafy4qEZfhdxF2678PgLpHgY1RNfHBoR6KqjieJPhgqIR
 EOcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=dXqMPYBolaO6zRL5coBoxqUwti1fIii8dDrvxrw03DA=;
 b=wzFYXdiiyPHbX28yDtkzhvn59XmkbRb+c82Ant6EvP9BdXIhFTY5e2grU7WyDrVwfB
 nkeQ4iHK18AcK6tHsIPLAP6BMQhJpZTBNoqubS+TD5z3MRAODmATBEx0yLRQ+XMKCEwx
 4OK5O6D+L38Cel5OkChfznLfg5dIJTszGnT9p+faXhkBTA1pp2VMtvLVoLmdOvXOJG8U
 wiCR7FNT3iax5uaP2n1nfpWKq3gfn0PGd3ICmxZ/Aa96EgvQVOKj4X8qOqPSt1aXmOTZ
 /Rb3JKTv71laVrGGa2qtCcY8pW11ihCw93iVz2gJgUjK+M7FcWEmipgxoPPdn86LoMfn
 kpuw==
X-Gm-Message-State: AFqh2kpgSMF/BaoBeEtnO60B65iTn14NwQ82lWV5mNVF3F8DzAGHEqxe
 hHxPTeRaRTMG5Lzv9R7KtNhuP+6N5Cq5u4Ty
X-Google-Smtp-Source: AMrXdXscKiFLZcljVhMlEWkZfhILcWHQPtCr+Dt10e7GFlIoLpPsjwC2/vyFJvaTaIKK4XLZDoWZ2w==
X-Received: by 2002:a05:6a20:4660:b0:ad:79bb:a417 with SMTP id
 eb32-20020a056a20466000b000ad79bba417mr72899385pzb.9.1673387495629; 
 Tue, 10 Jan 2023 13:51:35 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 u15-20020a1709026e0f00b00186c3af9644sm7760798plk.273.2023.01.10.13.51.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jan 2023 13:51:34 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Robbie Harwood <rharwood@redhat.com>, Peter Jones <pjones@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 13/14] gdb: Modify gdb prompt when running gdb_grub script
Date: Tue, 10 Jan 2023 15:50:40 -0600
Message-Id: <20230110215041.1247699-14-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230110215041.1247699-1-development@efficientek.com>
References: <20230110215041.1247699-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102e.google.com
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
X-List-Received-Date: Tue, 10 Jan 2023 21:51:39 -0000

This will let users know that the GDB session is using the GRUB gdb scripts.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_helper.py.in | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/grub-core/gdb_helper.py.in b/grub-core/gdb_helper.py.in
index 8d5ee1d292..5ed9eab0f5 100644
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


