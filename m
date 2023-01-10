Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFLtd-00034F-8w
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 16:11:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLtb-000335-To
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:10:59 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLta-0003F3-Dl
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:10:59 -0500
Received: by mail-pl1-x631.google.com with SMTP id d3so14529052plr.10
 for <grub-devel@gnu.org>; Tue, 10 Jan 2023 13:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=stZRdfJF7E/5Hx/wRrp+sAAU2EBDNJ3ipZQz9vHDXe0=;
 b=sUSD52hjzaIzb1cNicyQOOJH36Hn/nCR8Ux+e4HaLPiPPOgncdr+SbdXXLcUBx2gIh
 7EemdaF4m/RAU0sSISIQ/FtgzGiRoDInNk0TCiOJeT39zLOx3gMX0udidLq/ejBahdTL
 Kwt0LKUzlykIRiOpFecKukogHga9WZd4lxafiAVA1O/+wiyBWPYQ/T8p7pU8fmHl1sGS
 3QUZdaQ41TUcj2w051VwMIUqRfG/z4HnWv4HvD5WDpp2iASpCpeL0MTEtgXZJ9uBdHez
 ApOLdXEbSYcao/dxMOgTQzjum/YScoAOWP/F6810QMOZRBtGN4/X5HKhzvG3AcJgXWrs
 fqQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=stZRdfJF7E/5Hx/wRrp+sAAU2EBDNJ3ipZQz9vHDXe0=;
 b=2pCXFGCjvjwGZZW+tr+b7fiPkVeGNEtxhIRwWmTJFkXHIcjLA5v9mTQhc2LiyhIAcb
 kef2aDx+4/VbIw3Q+HNSmqUzJOiQ7vFfpZ656MKjpMUiETgRmNqsRD3QaDmIuv+QiSLR
 TKY9U5PHXFYdcFaaacyp0i5/g4VraT34ckDHzhqeXbC3msn9LhIMrjKybpwU6l9HSeYz
 ZKSzky4dzhNJTO3RwIZ0g53D5WijCX4cftoatvZNL2o0HPgUcnb8eUjzccr8DqGb3y1S
 sTVQq1bo2awqLAYp4Lci08iDU5/VwPJAc30o28BuHSxH+EIe0KCagWLZu5FQ8qUdj0y5
 77nA==
X-Gm-Message-State: AFqh2krdTbQm69lNEDBrRtIQ5ejhldRQ49Px58zsbIjJobHZaoFgXquQ
 nWUs3vALNPgiUYRsveZa7eRZQWJqbPbZrSe8
X-Google-Smtp-Source: AMrXdXsmmWs8akv+DhKV4BMOeOlxC0T+J3OCVyNoEk+DLNhiwxXoQUo9n/OmQFMTxknzOQ2TqlQkgQ==
X-Received: by 2002:a17:90a:de04:b0:226:c0ff:20f6 with SMTP id
 m4-20020a17090ade0400b00226c0ff20f6mr21689357pjv.16.1673385056074; 
 Tue, 10 Jan 2023 13:10:56 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 ms19-20020a17090b235300b002132f3e71c6sm7731925pjb.52.2023.01.10.13.10.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jan 2023 13:10:55 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] gzio: Remove confusing, out-dated comment
Date: Tue, 10 Jan 2023 15:10:34 -0600
Message-Id: <20230110211034.1246198-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=development@efficientek.com; helo=mail-pl1-x631.google.com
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
X-List-Received-Date: Tue, 10 Jan 2023 21:11:00 -0000

The "transparent" parameter to grub_gzio_open was removed in 2010, fc2ef1172c
(* grub-core/io/gzio.c (grub_gzio_open): Removed "transparent" parameter.)

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/io/gzio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/grub-core/io/gzio.c b/grub-core/io/gzio.c
index 4fa31ff218..ca93557513 100644
--- a/grub-core/io/gzio.c
+++ b/grub-core/io/gzio.c
@@ -1188,9 +1188,10 @@ initialize_tables (grub_gzio_t gzio)
 }
 
 
-/* Open a new decompressing object on the top of IO. If TRANSPARENT is true,
-   even if IO does not contain data compressed by gzip, return a valid file
-   object. Note that this function won't close IO, even if an error occurs.  */
+/*
+ * Open a new decompressing object on the top of IO.
+ * Note that this function won't close IO, even if an error occurs.
+ */
 static grub_file_t
 grub_gzio_open (grub_file_t io, enum grub_file_type type)
 {
-- 
2.34.1


