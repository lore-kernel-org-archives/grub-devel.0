Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n3s9t-0007ys-9e
	for mharc-grub-devel@gnu.org; Sat, 01 Jan 2022 23:07:49 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41602)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n3s9p-0007pr-6C
 for grub-devel@gnu.org; Sat, 01 Jan 2022 23:07:45 -0500
Received: from [2607:f8b0:4864:20::734] (port=44768
 helo=mail-qk1-x734.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n3s9n-0002CZ-Pb
 for grub-devel@gnu.org; Sat, 01 Jan 2022 23:07:44 -0500
Received: by mail-qk1-x734.google.com with SMTP id l11so28227310qke.11
 for <grub-devel@gnu.org>; Sat, 01 Jan 2022 20:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=HAMxeJBEobY8qkTjFNPGE6p6Orp0aTsagR0Ex3FGA+M=;
 b=qzlh0eEByfIDrFojJ8MloTBI+K8AUaDUdGs0P2cmOURWVhhdain3sBd+XwXaOtd0Qi
 5y2EFfkasEswBG2q3XVgbTmRe/8rOiH/p47SGsIX2RX1nZtunpVCj8KNnsLPThb//Z+4
 yggLNSQ5DvB27S0mnG+YhN6kLZJPuPDjggE9Pg+nKLLdP7iq8jNAsMZhP2n5Gseh1FhM
 mAbSNHq8I5i3vx2kJMkxRFbCppBgSROCAQmXRQqDtbYTiVEDmZmFU7kf4wnTOATosWtg
 pQLc0oEH9jp+4znwm85lj+1NGEV/5MgrG36rc5DIebqur8dQGtQS2rJP4VeY10O9Si6l
 xeqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=HAMxeJBEobY8qkTjFNPGE6p6Orp0aTsagR0Ex3FGA+M=;
 b=Kp1vNCw5pcOxQUztrIPYqGqGdGrwaynyq5Mg2iL5kkNAOf0Nfaj7KCT06yhOKm751D
 cQQFY630pMYxgub+27oh8W/P7gxlLJoLjYL2ZrCEs+P1lST3JHMROgEmaDwHnInykhBk
 Cn2qA3eP1nGGbtzfb8+H5QFdPNMt2cgKma7B8rG/xhY0JCVpLGk46UKoiMipm3Ybt6WQ
 dHVCVIKDEhK29lTsT+YaTrxXeP/x70yXV/ZGvfA98I5fyMzfSOnCBJhdsvvQ2jxpY5Cj
 HZkU7f+YujYJs7ptZ915MByDSEWswOKbXCXRO8kvGCbiaeuANhC7W7TJLDjxRjFDdny8
 yKig==
X-Gm-Message-State: AOAM531XnL1FaRDIZw6R0eVwzHZkPXK51Jrep4NWbmf7/xQqEj/lAM5Z
 rIFW+6diUcdWX7noD/+G/v6CPd4n+QR0Bw==
X-Google-Smtp-Source: ABdhPJy9a0ciZUPnnA+Hsdj3TwvHoWymtGjbinTfj+BOeATKG2kO1A0mIlGaVlc37JVE5d4rRMzmDg==
X-Received: by 2002:a05:620a:440a:: with SMTP id
 v10mr28212524qkp.520.1641096463074; 
 Sat, 01 Jan 2022 20:07:43 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 137sm22660725qkm.69.2022.01.01.20.07.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Jan 2022 20:07:42 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 04/12] grub-shell: Allow setting default timeout via
 GRUB_SHELL_DEFAULT_TIMEOUT envvar
Date: Sat,  1 Jan 2022 22:07:14 -0600
Message-Id: <27717b949a48cd07d6c40b282663f8335fb63a0a.1641095841.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1641095841.git.development@efficientek.com>
References: <cover.1641095841.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::734
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 02 Jan 2022 04:07:45 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 9d8c417da..e80471126 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -211,7 +211,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
 	console=console;;
 esac
 
-timeout=60
+timeout=${GRUB_SHELL_DEFAULT_TIMEOUT:-60}
 mkimage_extra_arg=
 
 # Check the arguments.
-- 
2.27.0


