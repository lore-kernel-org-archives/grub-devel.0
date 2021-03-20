Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNRxT-0007od-Jb
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2021 23:07:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35916)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNRxR-0007na-Mb
 for grub-devel@gnu.org; Fri, 19 Mar 2021 23:07:21 -0400
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f]:40953)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNRxJ-0002Kn-Rz
 for grub-devel@gnu.org; Fri, 19 Mar 2021 23:07:21 -0400
Received: by mail-pf1-x42f.google.com with SMTP id l3so7175868pfc.7
 for <grub-devel@gnu.org>; Fri, 19 Mar 2021 20:07:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=JanWoGhPbSDUXEMKy5JQ0bmnolgmF+7WSKz8fp1as84=;
 b=LpaMBbK16l073fC8s0IFZqlWsC1vlN3UDpey3YNLO+14A3355onSWNl/t9p7Q8aRUI
 GCJOFoDe3U4Jy+cH7jyEdr2IfUGwrlUFaL5pmLfSWgcn8TQonTEB5xBQ0blka9ZB/qyL
 3AvH8BijaEwBG13kdYLHzj7N666o3oxg2YawdHvLtLh+J36SHZUNQGriOcGrT3jU5PdU
 QPyDjYIyROneKN9gw/uE7frLSEJredRP3brLkiSPmA49yXD1mWUyra4V8J2hFsCGvENG
 Sz+yRgT04F8jrjYpoiAP0q1IkYYsf/vXJQfkQq95MciKeMJeuhcTo6RBK/+HrkpSrlBD
 yi4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=JanWoGhPbSDUXEMKy5JQ0bmnolgmF+7WSKz8fp1as84=;
 b=QfG/5MRFWtEfcsntCQJDrTQKp6qxWxShbYqAbTv0X86vWuzue89IVcSeHgYT8fs5RT
 bx1xEMzlUCTyDMk9KpwopLt4C1jFVGLATg2XQujjqXAVQNlSqa5NNvs7AcJwEwFVaDXY
 VQk1TpwMOvLEFE9t+aCzcTsVnLG56uQVF0P7HO8ieuDYWiu4QmNHnkNdc0o5IMZT6myk
 I2U4CumCfKctKtK4IhqHUXcpnlzfdBqAvtLkx5nKSGrxzv3icaW6qLS97iYAs1vTD5tn
 WegQYUASZx2T7O8TNZZNm6rei02mcGRKVaqmdmUq+hL5U03/OFrqQgUsDerxLvgOLdp9
 1OLg==
X-Gm-Message-State: AOAM531m3ksS0BThlL6SfbBsnW80vT7mVmucfmMRaTb6GFAfBXTpLtyk
 pEc4tSnA/IVs1YG5hs0bV/uIp/rpIbiCJQ==
X-Google-Smtp-Source: ABdhPJwgr9lme8Eir5jPkSJn4L2LkcKxvvJBrAnyVIklbd7PH2cwA/21L6qKcj7UZabW/pRPkqepLg==
X-Received: by 2002:a63:62c4:: with SMTP id w187mr171014pgb.173.1616209632243; 
 Fri, 19 Mar 2021 20:07:12 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:2328:d973:f35b:5c6b])
 by smtp.gmail.com with ESMTPSA id a20sm7096092pfl.97.2021.03.19.20.07.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Mar 2021 20:07:11 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/4] error: Add grub_errno to printed error message
Date: Fri, 19 Mar 2021 22:06:46 -0500
Message-Id: <b86d4a4214a38999fa15ea812a58aa1aafb0354b.1616208843.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1616208843.git.development@efficientek.com>
References: <cover.1616208843.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=development@efficientek.com; helo=mail-pf1-x42f.google.com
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
X-List-Received-Date: Sat, 20 Mar 2021 03:07:21 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/kern/err.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/kern/err.c b/grub-core/kern/err.c
index 53c734de7..a12fda48b 100644
--- a/grub-core/kern/err.c
+++ b/grub-core/kern/err.c
@@ -107,7 +107,7 @@ grub_print_error (void)
     {
       if (grub_errno != GRUB_ERR_NONE)
 	{
-	  grub_err_printf (_("error: %s.\n"), grub_errmsg);
+	  grub_err_printf (_("error: [%d] %s.\n"), grub_errno, grub_errmsg);
 	  grub_err_printed_errors++;
 	}
     }
-- 
2.27.0


