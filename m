Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mpu7N-0005ma-ID
	for mharc-grub-devel@gnu.org; Wed, 24 Nov 2021 10:23:29 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53588)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mpu7F-0005f6-1i
 for grub-devel@gnu.org; Wed, 24 Nov 2021 10:23:24 -0500
Received: from [2607:f8b0:4864:20::62b] (port=41489
 helo=mail-pl1-x62b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mpu6x-0000al-DP
 for grub-devel@gnu.org; Wed, 24 Nov 2021 10:23:20 -0500
Received: by mail-pl1-x62b.google.com with SMTP id k4so2115124plx.8
 for <grub-devel@gnu.org>; Wed, 24 Nov 2021 07:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=rk6/7lBArYdjrbzxHnIvwPoPfHnVpEcqZDSnoGLG7qU=;
 b=cla1oxXgjqUaWFyDLeK+wTm7egOIrKwIjcHL4t3mWQhEYLiawRm1LRX0XBR5WeSc8Q
 njbXmNQD6jUb6W6tWWWe4DF+zeWgonhcshvg+mJzEbmuIcl/EtCP6kbBbMYBxA0QXttE
 HMSoPUYocrXYz+Z490u9jF1ScOdIeMw7BXaUc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=rk6/7lBArYdjrbzxHnIvwPoPfHnVpEcqZDSnoGLG7qU=;
 b=q9ORUijDyoVb1vOv1vik/UXnEKKufoORqZ148SOXS7hxIo7UFecXA8nnuDev3bZNvO
 zvVkqZwiHy+e9uDRjnsD1t8PAuCMFJ50Xmp8jEOmcI+1XteRJjUOr49HW+ww8dzgL18o
 KXS/rfQFmiSU9gQmhGCqizQ1VtZfrIVmiJ08maLjQA/3kQzZpbWynzHy+PF6lshIPytI
 SXo5RQXTUaLhCDNOAYD6d7Fi5HJeQ7Rer/7A60ZD+JnEluVqFGdSmudZv+ZxjomBvzgJ
 7eY1MKr8xdnJjoz+VM6ccbzACohY/jFc2HgEeJsncwknrlAV9/rPFcLhKYaHveCo1zMr
 Zhxw==
X-Gm-Message-State: AOAM531mcCgIqIEqRdvaue5beXunnRQKQ2BDfU+UfyhfmNJdrHPfGdC5
 mPgbgbkolETjNCzrr7M7deOQg8/z0Hj3MA==
X-Google-Smtp-Source: ABdhPJyRC84XFXekz+L5yiEAH8kpmHdPyw9sGSNaYgGKoeB7WJoX9bUYwWM3zslGZXEr90VUCv96gw==
X-Received: by 2002:a17:90b:4c89:: with SMTP id
 my9mr16309388pjb.229.1637767374500; 
 Wed, 24 Nov 2021 07:22:54 -0800 (PST)
Received: from localhost ([2001:4479:e000:e400:9826:f987:bef5:b0c4])
 by smtp.gmail.com with ESMTPSA id f2sm76671pfe.132.2021.11.24.07.22.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 24 Nov 2021 07:22:54 -0800 (PST)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: development@efficientek.com, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>
Subject: [PATCH 0/6] Document mm
Date: Thu, 25 Nov 2021 02:22:44 +1100
Message-Id: <20211124152250.1040794-1-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::62b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=dja@axtens.net; helo=mail-pl1-x62b.google.com
X-Spam_score_int: 1
X-Spam_score: 0.1
X-Spam_bar: /
X-Spam_report: (0.1 / 5.0 requ) BAYES_05=-0.5, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, PDS_HP_HELO_NORDNS=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 24 Nov 2021 15:23:24 -0000

Daniel K asked me to document some of the grub mm code as part of my
work on grub mm arising from my work on secure boot. Hopefully this
suffices.

I'd appreciate checks for technical correctness! I have found a number
of mistakes during the writing process arising from my own
misunderstandings, and it's likely there are others.

[I haven't been able to make much progress on the guts of the mm work
so far due to busyness. I know I need to fix some issues around
Stefan's TPM support work and address the review comments. But I
thought if I get these docs out, some of them might be mergable as-is
and if not I'll keep revising them and keep them at the start of any
future series. And having the stuff worked out should make it easier
to do work the substantive work in mm.]


