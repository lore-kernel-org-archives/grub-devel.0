Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHcoS-0006Rq-Lo
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35814)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoM-0006OS-Jt
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:29:55 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030]:50685)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoI-0001gp-VN
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:29:52 -0500
Received: by mail-pj1-x1030.google.com with SMTP id b15so5401996pjb.0
 for <grub-devel@gnu.org>; Wed, 03 Mar 2021 17:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=SMFQqs1lgrd0rIgO85u3MkNerKYEVVo2qfwvc+S8f7k=;
 b=aiq8GO25jUxsKYSA4mZ7j26o7mR76IxBs6oSCrqWeWAt/tbONnNG2j9sTZf8lWQYyx
 656O3tDjBcYCxQMh4+kTMkUj1RdrMeRonegnlYWlyCQS6UpMy1QucZFd+XrggQyE2Ndn
 zQj/UyR+9ViouEvfpX84MMA9+01sK9VJpFcv3NwVTS1WtqAaGHAEPtloLP+KG6bll2J/
 gEtooaNR7nl8yKRtrUZDUsBytl9B6UnDbKNVDdQ/53+t5vm1kSmkHWsvrFIndySbTKYs
 YabNLjECcJU1nsDrJWIVvhAePNXV9P52NfphcoD5vU5JROwGG1S/FLdHc39TpSSqXAeO
 ttHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=SMFQqs1lgrd0rIgO85u3MkNerKYEVVo2qfwvc+S8f7k=;
 b=gzhOgOAyoigRo73PvAZfzaeVZdjldWNZcJPT1ctXAS3oPiAVRSDZ2GEPLJU9FHHOCP
 pkGjAXckkFAswtD8FE67qUSuk2sGRWEwTyAd+DxV+8k4HJdbBHRPPr14IzF2Y0wj26mr
 ISaRBUF6ZE92LaC3S4983hf+eASeeQ+CbwVoubzjBziKvD7VIc0MV3XWSWk4kY82qLhb
 A9dlwj1o6GFCDi3WfUpeOwhi15Zv+mEZFvgDSt0gg0PnZkQUM1rWSjEZ8wfo9cmFS4tY
 nMSgewG+GAugy/SVusOXaUVz18tELdCpujOtrXjvnivhnIGsCTpMd6xiKa+SD1ospqHl
 4t3w==
X-Gm-Message-State: AOAM5331hQmLKQXdk2flTIVfuV5Ait6wnJeodmPaaSVE4TIp2hBtr4av
 iynqjQgnpCyszQJnvwy/11nHhxpSeYlwwg==
X-Google-Smtp-Source: ABdhPJwfbLXCVlK7ByT/HAXaz1aI7vWf6cWUz3tvYSRP1mCKpzgoA4U9M+ygfxTaTb+m9nfIcvrNwQ==
X-Received: by 2002:a17:902:b941:b029:e3:1628:97b7 with SMTP id
 h1-20020a170902b941b02900e3162897b7mr1839076pls.60.1614821387969; 
 Wed, 03 Mar 2021 17:29:47 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:a76b:9596:1e1a:28ee])
 by smtp.gmail.com with ESMTPSA id c193sm318190pfc.180.2021.03.03.17.29.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Mar 2021 17:29:47 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 02/13] error: grub_error missing format string argument
Date: Wed,  3 Mar 2021 19:29:07 -0600
Message-Id: <63bf8353bf7b0813227f6a58d89e8a48622bbef6.1614820843.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614820843.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614820843.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1030.google.com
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
X-List-Received-Date: Thu, 04 Mar 2021 01:29:56 -0000

Its obvious from the error message that the variable named "type" was
accidentally omitted.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/parttool/msdospart.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/parttool/msdospart.c b/grub-core/parttool/msdospart.c
index dcbf74e3b..2e2e9d527 100644
--- a/grub-core/parttool/msdospart.c
+++ b/grub-core/parttool/msdospart.c
@@ -127,8 +127,8 @@ static grub_err_t grub_pcpart_type (const grub_device_t dev,
     {
       dev->disk->partition = part;
       return grub_error (GRUB_ERR_BAD_ARGUMENT,
-			 N_("the partition type 0x%x isn't "
-			    "valid"));
+			 N_("the partition type 0x%x isn't valid"),
+			    type);
     }
 
   mbr.entries[index].type = type;
-- 
2.27.0


