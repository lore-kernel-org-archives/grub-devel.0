Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npeTF-0006h3-O4
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 19:13:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56068)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npeTE-0006dM-Da
 for grub-devel@gnu.org; Fri, 13 May 2022 19:13:16 -0400
Received: from mail-ua1-x92d.google.com ([2607:f8b0:4864:20::92d]:44635)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npeTC-0007Pb-IF
 for grub-devel@gnu.org; Fri, 13 May 2022 19:13:16 -0400
Received: by mail-ua1-x92d.google.com with SMTP id f13so3721732uax.11
 for <grub-devel@gnu.org>; Fri, 13 May 2022 16:13:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Wx+is7iGglqEJvc213RrnMsxLBYO9LpTwRLAgxpIuH4=;
 b=k+9KT0ddsGFUxjZnJJM7oP7gzRoG9f/ZMIBVBtj8ndkUcmZJeVsX/IVw5I8yv/+uhy
 9pdEcEwgeZPDF/u7vK4TbdXVB5ZWpvn1zeW1xWv3VeQTLMquR2e1Bd6Q3Ak2UXWcQ5WM
 2F5QOpwyJF3D0zkzUhIEk/aomi8fWZsHINJ9F7VcnfH1IxUfVq+d30roeJ42h1i9dmhT
 EvEBul4bynhyrJIjm7f6+hQ+Cox7FR1PkQEwRVkTtpGvrpCNyZkDCa9AEPVWT7xNO21N
 by4OaFkcKg2a4UeeWx3Ms9t84r9XzUqm/TbDRwRaqn76QHjK3Md8hkOUNcm5DYS2rw8X
 Yl8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Wx+is7iGglqEJvc213RrnMsxLBYO9LpTwRLAgxpIuH4=;
 b=4UXK03cwQ6ATcM8AzaFmoY7MhYHyvuw5soC3ovoT7NBSiYNergAb4sNSUd3/jlozHK
 RkPQvgCxcSDXP8KSbhovE8q2F0DUTVKEONMZH6cYbS8YtvfSIsXWUEJi9SC26Fe4AjGP
 j9nj7WG+FiL67Btk3hyKtS8gyO+d/Is1RSeY0UCacHJI0z/oezwZDXh5r8dRyJ0dYilb
 KF5hYobJ+f7Bad/XqsXSva8mSgh5v1mIHJrSuANBH8OUUc9Cpzh6cAE8aeByibsPuxKP
 xB+YEEvxPmnGpGe3g7Vo36XuDkNVKnoY94BOdqqGs9nYgG8yyv4XNDGpPLMfzh5IXDJT
 YXwA==
X-Gm-Message-State: AOAM53031Ha5PdAYY03BcLkH7YpTiKICCyWS4mBARIPDTvCQRsnM2OCd
 gAG9N/WHtPtH+B9nz/pLsvd3V+wfJMQrOH2m
X-Google-Smtp-Source: ABdhPJzSvQ+JSWrr8Uf7E+wqp8+YyaSNxbMcZoHjsRYGwNnsTi3ArB2FVrVlVBGoxnx8Vt6Ce5apbQ==
X-Received: by 2002:ab0:6f8f:0:b0:35d:5045:46c4 with SMTP id
 f15-20020ab06f8f000000b0035d504546c4mr3075514uav.116.1652483593039; 
 Fri, 13 May 2022 16:13:13 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 129-20020a1f1387000000b0034e6f1fd067sm423865vkt.49.2022.05.13.16.13.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 May 2022 16:13:12 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Jones <pjones@redhat.com>, Robbie Harwood <rharwood@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 03/15] gdb: If no modules have been loaded,
 do not try to load module symbols
Date: Fri, 13 May 2022 18:12:36 -0500
Message-Id: <65d35d5c4df01295712bb9845c2086ca6c6118c6.1652482822.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652482822.git.development@efficientek.com>
References: <cover.1652482822.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::92d;
 envelope-from=development@efficientek.com; helo=mail-ua1-x92d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 13 May 2022 23:13:16 -0000

This prevents load_all_modules from failing when called before any
modules have been loaded. Failures in GDB user-defined functions cause
any function which called them to also fail.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_grub.in | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
index 083731408..77491816f 100644
--- a/grub-core/gdb_grub.in
+++ b/grub-core/gdb_grub.in
@@ -62,7 +62,9 @@ define load_all_modules
 		dump_module_sections $this
 		set $this = $this->next
 	end
-	match_and_load_symbols
+	if (grub_dl_head != 0)
+		match_and_load_symbols
+	end
 end
 document load_all_modules
 	Load debugging information for all loaded modules.
-- 
2.34.1


