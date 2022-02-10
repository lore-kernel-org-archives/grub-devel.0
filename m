Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIHN3-0002lh-K6
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 16:52:57 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49940)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nIHN2-0002i8-9U
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:52:56 -0500
Received: from [2607:f8b0:4864:20::f35] (port=41842
 helo=mail-qv1-xf35.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nIHN0-0008E2-5g
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:52:56 -0500
Received: by mail-qv1-xf35.google.com with SMTP id x3so791083qvd.8
 for <grub-devel@gnu.org>; Thu, 10 Feb 2022 13:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=HAMxeJBEobY8qkTjFNPGE6p6Orp0aTsagR0Ex3FGA+M=;
 b=MVagZNg0i+tNa2Xw6k2/r/shncGOD1+AJNCxNBBUcPHpH8dzLXQWVQti5pcusRuVah
 xEAFrM9KaOYDS9MGUlQQ642lWireRLI3QIf5MlzsgXDY9niDWOtcL6Kaxs3svLT/a+EB
 rD/S8z/dZkV5RY8/Qa4VYCWrM4ofxhe5JDXY4+mUlUr9Mprhs5v6KyCo9VpU+VEghGFZ
 7WqyUTzyLawdnDvhGAW86pbkkbT4zxu36flvNhsqDIDZnNJp8EdCU6nlXbw/f2sGm1td
 NlZtoMPtGxLQTdB8jEiWMolhbwZ/LgwAjVunW2jsbdona2Xp/aOzu/achazIJDrrimN0
 T/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=HAMxeJBEobY8qkTjFNPGE6p6Orp0aTsagR0Ex3FGA+M=;
 b=mV++8jwJvm6NTzJg4HwKkt3XAeLtX6f8xvcp/Ohzd/rcn6c23aQ8eqqrZPjbEpH1HV
 uKjD7MkUUzM7x9xVJMryRBNjWtSAtkkIJ/H8PoqphOK82nQoXj5snWQvA+QnwvSKfeSK
 JUxTMmKuq7F4jCU4WqoArYSRRtBpfJtgNa4ko7Ao/A73slHzx69Sdi2KUi62HYYiMAze
 FhdeAWBjzXS+Gk/iF4i8yXQzTQRPX7SnbX4aNjCOrEhN2UjYQViSF3MHxNPMkB24so//
 Chli7y14wOa/j7B4VP60nFx97O3yIPconeCHwOSZBQfTdCbRkKPE77EAKJF5pbXE90RX
 97iA==
X-Gm-Message-State: AOAM530DX7hlT++Nhn1+pQe9MAma1YlT89X+tZTu4FnlH3bmoeX537as
 qj0mUj+wThWCLDACBCiTWBz2RVxYr662Ew==
X-Google-Smtp-Source: ABdhPJyhM4/816eWKlgBmDHVXgzxxtOdrwun8vaL5dX5m5VI2gMTXPa5HGaIabbDKZ+jm8GnLNqllg==
X-Received: by 2002:a05:6214:c8f:: with SMTP id
 r15mr6560457qvr.109.1644529973264; 
 Thu, 10 Feb 2022 13:52:53 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id j15sm11740363qta.83.2022.02.10.13.52.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Feb 2022 13:52:52 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 04/15] grub-shell: Allow setting default timeout via
 GRUB_SHELL_DEFAULT_TIMEOUT envvar
Date: Thu, 10 Feb 2022 15:51:21 -0600
Message-Id: <27717b949a48cd07d6c40b282663f8335fb63a0a.1644528774.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644528774.git.development@efficientek.com>
References: <cover.1644528774.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f35
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf35.google.com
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
X-List-Received-Date: Thu, 10 Feb 2022 21:52:56 -0000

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


