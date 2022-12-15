Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5sbc-00053c-83
	for mharc-grub-devel@gnu.org; Thu, 15 Dec 2022 13:05:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p5sbL-0004zU-BB
 for grub-devel@gnu.org; Thu, 15 Dec 2022 13:05:00 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p5sbJ-0002KU-9P
 for grub-devel@gnu.org; Thu, 15 Dec 2022 13:04:58 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-417b63464c6so297227b3.8
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 10:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=YD335UfaoxrEb82dDGwMuulgKq3+MHMOXForhoYWR9I=;
 b=KrVvbcRqhq3Y7opoie+yteB2epivoBka/mLfeuYU33DFNF3mm8UuZJcjB1IWcGRCc+
 ZCc2/4Mee70LW18O+RWuEyewdPo/rgjXFXeKOx08fhqaIkiQEbP1Qq+fowsqjMCGboP+
 iOinp9ujV8uHyyrPMyiPpuiwhpE67D/RYhDaQqd/5QjqnyBoQTHHI3HMnm2XCXSZzVba
 ktdnvG/8Z1F8pnrhXDJ7JJuNUJGzX67zPn9hYdyAPD8Y7O62FqUjapS3waK9Keqxno3S
 MnRnWDfbs93AY8asJkPngSbSfdu79XIpukAKktmspCWQNrdfmNJjjXupqvPeNDOlR7iR
 zRbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=YD335UfaoxrEb82dDGwMuulgKq3+MHMOXForhoYWR9I=;
 b=Gm4eSxQp0KpsVHn+7md2ZBfPgqV3KoFqvt2b7CwJttgcws4qCSiveFCX5R/rtIZ2/+
 wLhsYYvX8bcHJD9vBGARSLD5qX8oHhTjHsSNiSmrwD8XXdKwfHXwm//MW20UUFbPICZ0
 GZO1Cz69gy4ABTYrhhWfWQoT3QLAFmJrEPiZS/gVLK2DZNvxjCrOySAENGVyro5uGFuC
 ajubH2rxDz/sopeF3bpr6L5PLMQsNj43Dm4JhIo5pkmrbqD5Kzgd+AHuelgw20rQ/5WE
 a8Z4zAX1kYdpJoGHuqDcTISVDXU8Err+FrC50GgTmZxZrphpTZdaCWXJLDhRHv6x0IjV
 5KPw==
X-Gm-Message-State: ANoB5pnJ8UuPqcfc72TRP2iTM8/HTYArcbcH5Ast/TtA1T547EKOPPKb
 JtM1l8DIO1BAJ+SINMCKPHXUz7jPg2amUeVz
X-Google-Smtp-Source: AA0mqf7oArZcnnw1PXwI2a/e6zurTGW0cORloo5KX9FZhIPqiPw64QY7X8hYUAydT6Z0yiiHJ5nt+A==
X-Received: by 2002:a05:7508:3899:b0:46:d5cc:7184 with SMTP id
 db25-20020a057508389900b00046d5cc7184mr3816981gbb.7.1671127494576; 
 Thu, 15 Dec 2022 10:04:54 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 w5-20020a05620a444500b006eed75805a2sm12929526qkp.126.2022.12.15.10.04.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Dec 2022 10:04:53 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: "grub-devel @ gnu . org" <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] docs: Remove text about cryptodisk uuids no being able to use
 dashes
Date: Thu, 15 Dec 2022 12:04:39 -0600
Message-Id: <20221215180439.108866-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=development@efficientek.com; helo=mail-yw1-x112e.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 15 Dec 2022 18:05:05 -0000

This was fixed here: 3cf2e848bc (disk/cryptodisk: Allows UUIDs to be compared
in a dash-insensitive manner).

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 4e93b17ade..ff44b1cbe9 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4592,9 +4592,6 @@ modules (@var{luks}, @var{luks2} and @var{geli}) have to be loaded manually
 before this command can be used. For LUKS2 only the PBKDF2 key derivation
 function is supported, as Argon2 is not yet supported.
 
-Also, note that, unlike filesystem UUIDs, UUIDs for encrypted devices must be
-specified without dash separators.
-
 Successfully decrypted disks are named as (cryptoX) and have increasing numeration
 suffix for each new decrypted disk. If the encrypted disk hosts some higher level
 of abstraction (like LVM2 or MDRAID) it will be created under a separate device
-- 
2.34.1


