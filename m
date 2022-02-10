Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIHNn-0004D1-ON
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 16:53:44 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50220)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nIHNi-0004AH-JQ
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:53:38 -0500
Received: from [2607:f8b0:4864:20::f2c] (port=41839
 helo=mail-qv1-xf2c.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nIHNg-0008Ke-ME
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:53:38 -0500
Received: by mail-qv1-xf2c.google.com with SMTP id x3so793021qvd.8
 for <grub-devel@gnu.org>; Thu, 10 Feb 2022 13:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=GK7G928CE0+NxEzGBX5O3DLXmQLLHfkaOQ5X/5/hYDY=;
 b=nUaukAoRi3MgPK52BuEoGc7HfqpsktQEbUqMOEFUiwk6YA5NCnT+Bbv/WLE3SVqi+V
 GIppB8/43/EZo8jsP3yURr0jgNoZKueM0erC+iqXsw9GNMDu79volkt94AHNMlU+OfEz
 fub0dv2OUkawi/1inTS6CLuU1lygVOKr0CMScWsbrXdR2AZC0o+bsf88iAgAWBu9HsIV
 0sdFNae6zQuecVv5iOwoIUXQzirSbLYOJ8RmpHgn9bSjFf4Itqh5WfUESH0FpLQDruui
 wFhEzvRwgTN8iBLTy2yAVA0TOS6Xz/OvqNhMX8bc2vXnRVpCEb+PIny0+CXpMmRuEwGG
 h5sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=GK7G928CE0+NxEzGBX5O3DLXmQLLHfkaOQ5X/5/hYDY=;
 b=b6XGd4xwn/I/NPysC1Asig85lYbO47Z9XGMCzOtPESPr2iav5VWbIjNAFfdlVGGjnu
 j6jyY3CrlnSSEsodQYFbLHY6MzMc/Q8x9BH1HiAzGheNObUvO5DmwM2XSFZ5JBsoxPnm
 IusY7KflJsa2rInL564FVh19TkVjVmYLPPxGTHvgDnktxYB9Ab8aedD7JWCNFF5Be5HL
 hHiUpZE96B/vJrCUekYwSX4Aey72Q/nYu4IO51yrF/CSIOKL0xTjGsFb3go7dJdlf0Fy
 cpnaT4lEe6aqZelLffL8FpDwWg8pYRrNl0zeU8wizn0R/rkCePdHbo80xxpZ7Wmnymxi
 Avvg==
X-Gm-Message-State: AOAM53010tF3FjzxTD+Qa8koOLI4E07m0L8G44YGKVFRTqqTKDxd392B
 GKmoqKETB4qaS8iKS1s0wz3HZw==
X-Google-Smtp-Source: ABdhPJzg3Fy3KVhf91idYa4dEeB68ukJ8t92gbyCK4JxAVNmI9HROfXq/Omj0YAVzWQResWe5ny0Rw==
X-Received: by 2002:ad4:5dc5:: with SMTP id m5mr6512581qvh.68.1644530015768;
 Thu, 10 Feb 2022 13:53:35 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id j15sm11740363qta.83.2022.02.10.13.53.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Feb 2022 13:53:35 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 12/15] grub-shell: Add --verbose to mkrescue when $debug is
 greater than 2
Date: Thu, 10 Feb 2022 15:51:29 -0600
Message-Id: <34a61113c9d254acd8d1d3426c27740ceb908c3f.1644528774.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644528774.git.development@efficientek.com>
References: <cover.1644528774.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f2c
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2c.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 10 Feb 2022 21:53:38 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index a1c7b9265..fe1cf768d 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -404,7 +404,9 @@ fi
 
 if [ x$boot != xnet ] && [ x$boot != xemu ]; then
     pkgdatadir="@builddir@" \
-    exec_show_error "@builddir@/grub-mkrescue" "--output=${isofile}" \
+    exec_show_error "@builddir@/grub-mkrescue" \
+	${debug:+$([ "$debug" -gt 2 ] && echo -n "--verbose")} \
+	"--output=${isofile}" \
 	"--override-directory=${builddir}/grub-core" \
 	--rom-directory="${rom_directory}" \
 	--locale-directory="@srcdir@/po" \
-- 
2.27.0


