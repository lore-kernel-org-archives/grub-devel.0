Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nRHtp-0008Ha-Sa
	for mharc-grub-devel@gnu.org; Mon, 07 Mar 2022 13:16:01 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55098)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nRHtl-0008HH-NZ
 for grub-devel@gnu.org; Mon, 07 Mar 2022 13:15:58 -0500
Received: from [2607:f8b0:4864:20::72e] (port=44560
 helo=mail-qk1-x72e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nRHtj-000598-MH
 for grub-devel@gnu.org; Mon, 07 Mar 2022 13:15:57 -0500
Received: by mail-qk1-x72e.google.com with SMTP id q4so12648282qki.11
 for <grub-devel@gnu.org>; Mon, 07 Mar 2022 10:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=a7h4yumh0wshxR/gtFjQKgYt9sXKHzgDMeiQQslU2HM=;
 b=faQxjUDHoXx6+gncw8dQvsSt5DLsDTfclXCuvnRhQctWy+Xr+mewD95e8RaYmRF7PA
 o8b0VIAIv2CQ5juKqu97vG3lwrs9dJiL9dyn9LYxa5PXi4Y7xc3bqbXw/ZPj+axIuRGo
 DVaWavXeV4+hsw0RHRFhkyz7vN9jEjeOLNCIn6aJVz1PT/9+2CeHjPsiAnqjI9ZAIqWi
 TN3I/v5BE0b+CximIs6VxTAy9momCnBuqPMiGKlHbCuodmoxwsqEWR085kg529+MdZKh
 iP2DxQgwv/W/KYPSgPw/4OaOl35L57NiYVWoLj69egV6I/aKDiIFmon5n6rObTYAI7yY
 rUJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=a7h4yumh0wshxR/gtFjQKgYt9sXKHzgDMeiQQslU2HM=;
 b=aQMLHb2DB0WUfDWrihQ2EZJfQpr0gHu/BfpThHmxkSqW+TzM+jLFpjjEj9+lHC5j3G
 Dcx51szINfRVGVl63b1hdTYl12ZvrY5PeYxlzqAkLhVnEZ9r9DC6apvDNCsb6At/KhbN
 nsndGnT0mHL7XSjQ67PGYR6kCRJCUoBt3RCKVa+PcEAB3id/JVzc38WHQvf98w/w+Ejd
 TMn70HyvA9EB96P5EuS3LE1z9db8jYYtE756M/dGrioqVbcpZu6rLUH3vs1V8CSj0KL3
 6HCzOUlyr+4YO5Z5XW9ssfIBs72ajSbpgcdD6WakcoW70ADHNIrGCNsU+ff9BX6i14OU
 iZZQ==
X-Gm-Message-State: AOAM533jABQxjQiildGaiQiHEEfzZEFTTgDttYXqo9ETQTdy69MMuZ2/
 r091opbNwkeN9wXC25meXTfM5w==
X-Google-Smtp-Source: ABdhPJxyCkdOGtLPjesZ2Diu2JK1EFOlDQ5ZPVc4fb1Cc5kXQXeI/luJEKfp6vd2p8lpKOGhOZ/yDQ==
X-Received: by 2002:a05:620a:4142:b0:67b:21fe:918b with SMTP id
 k2-20020a05620a414200b0067b21fe918bmr4276447qko.708.1646676954528; 
 Mon, 07 Mar 2022 10:15:54 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 ay35-20020a05620a17a300b00648cc8356e2sm6545747qkb.9.2022.03.07.10.15.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Mar 2022 10:15:54 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] po: Un-transliterate the %zu format code
Date: Mon,  7 Mar 2022 12:15:36 -0600
Message-Id: <20220307181536.3671774-1-development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Mon, 07 Mar 2022 18:15:59 -0000

Commit 45bffae13 uses the %zu format specifier which has not been used in
any translated strings yet. So the sed scripts used for tranliterating
certain languages need to be updated otherwise creation of the message
indexes will fail on an unknown format code. This is essentially the same
issue fixed for the %m format code in commit 2e246b6f.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 po/arabic.sed   | 3 ++-
 po/cyrillic.sed | 3 ++-
 po/greek.sed    | 3 ++-
 po/hebrew.sed   | 3 ++-
 4 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/po/arabic.sed b/po/arabic.sed
index 21dc8b6db2..3fbee72480 100644
--- a/po/arabic.sed
+++ b/po/arabic.sed
@@ -74,9 +74,10 @@ s,%\([0-9]*\)للد,%\1lld,g
 
 s,%\([0-9\.\*]*\)س,%\1s,g
 s,%\([0-9\.\*]*\)م,%\1m,g
-s,%\([0-9]*\)لو,%\1lu,g
 s,%\([0-9]*\)و,%\1u,g
+s,%\([0-9]*\)لو,%\1lu,g
 s,%\([0-9]*\)للو,%\1llu,g
+s,%\([0-9]*\)زو,%\1zu,g
 s,%\([0-9]*\)كس,%\1x,g
 s,%\([0-9]*\)لكس,%\1lx,g
 s,%\([0-9]*\)للكس,%\1llx,g
diff --git a/po/cyrillic.sed b/po/cyrillic.sed
index 2e3e6655d6..472f095295 100644
--- a/po/cyrillic.sed
+++ b/po/cyrillic.sed
@@ -97,9 +97,10 @@ s,%\([0-9]*\)ллд,%\1lld,g
 
 s,%\([0-9\.\*]*\)с,%\1s,g
 s,%\([0-9\.\*]*\)м,%\1m,g
-s,%\([0-9]*\)лу,%\1lu,g
 s,%\([0-9]*\)у,%\1u,g
+s,%\([0-9]*\)лу,%\1lu,g
 s,%\([0-9]*\)ллу,%\1llu,g
+s,%\([0-9]*\)зу,%\1zu,g
 s,%\([0-9]*\)ѯ,%\1x,g
 s,%\([0-9]*\)лѯ,%\1lx,g
 s,%\([0-9]*\)ллѯ,%\1llx,g
diff --git a/po/greek.sed b/po/greek.sed
index 3543f6aac3..0e81625fbb 100644
--- a/po/greek.sed
+++ b/po/greek.sed
@@ -99,9 +99,10 @@ s,%\([0-9]*\)λλδ,%\1lld,g
 
 s,%\([0-9\.\*]*\)σ,%\1s,g
 s,%\([0-9\.\*]*\)μ,%\1m,g
-s,%\([0-9]*\)λυ,%\1lu,g
 s,%\([0-9]*\)υ,%\1u,g
+s,%\([0-9]*\)λυ,%\1lu,g
 s,%\([0-9]*\)λλυ,%\1llu,g
+s,%\([0-9]*\)ζυ,%\1zu,g
 s,%\([0-9]*\)ξ,%\1x,g
 s,%\([0-9]*\)λξ,%\1lx,g
 s,%\([0-9]*\)λλξ,%\1llx,g
diff --git a/po/hebrew.sed b/po/hebrew.sed
index 9210014bc3..33174bbdcc 100644
--- a/po/hebrew.sed
+++ b/po/hebrew.sed
@@ -82,9 +82,10 @@ s,%\([0-9]*\)ללד,%\1lld,g
 
 s,%\([0-9\.\*]*\)ש,%\1s,g
 s,%\([0-9\.\*]*\)מ,%\1m,g
-s,%\([0-9]*\)לוּ,%\1lu,g
 s,%\([0-9]*\)וּ,%\1u,g
+s,%\([0-9]*\)לוּ,%\1lu,g
 s,%\([0-9]*\)ללוּ,%\1llu,g
+s,%\([0-9]*\)זוּ,%\1zu,g
 s,%\([0-9]*\)כּס,%\1x,g
 s,%\([0-9]*\)לכּס,%\1lx,g
 s,%\([0-9]*\)ללכּס,%\1llx,g
-- 
2.27.0


