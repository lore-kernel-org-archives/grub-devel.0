Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qJ3dY-0001ev-Od
	for mharc-grub-devel@gnu.org; Mon, 10 Jul 2023 23:02:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qJ3dV-0001dO-83
 for grub-devel@gnu.org; Mon, 10 Jul 2023 23:01:57 -0400
Received: from mail-vs1-xe33.google.com ([2607:f8b0:4864:20::e33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qJ3dT-0006S3-QC
 for grub-devel@gnu.org; Mon, 10 Jul 2023 23:01:56 -0400
Received: by mail-vs1-xe33.google.com with SMTP id
 ada2fe7eead31-440c14d6a5eso1609270137.0
 for <grub-devel@gnu.org>; Mon, 10 Jul 2023 20:01:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1689044514;
 x=1691636514; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KL+nvP/ynx3i35DMzH6piW9KhaJLYw9GjvJyQ5WfiIA=;
 b=Ab1Gnt9XyVRvNB17SeWRPX7G+Fu1M+qLXLgkecKqiERSg+HrPNrIU2cpZ0PSBloKec
 zCZiDPCh7zAyXsje/4S2Ia9fSyIUiXLukcneT1lMh5eMLrLc2AGNQhbSW9yAuaTTknIC
 DumyDRgZfQnVfsRemlYg/zwyS30Sz7fLuuRjT4sw1Ou2s3sPtEUdY0Sn9iHd2FP7ZnCM
 US2Qb5hObmtrq3mjycrEKr6O64zaqtWqs57eRnhhk2P5VxLkPEBpbX5LRjhfttLr36aE
 Vuhwh6swugSHyR/7zmzTUagA+rTUz9aNblLoSOBryhTAupaH+2xOSSTLaol+m3JnfByD
 tyZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689044514; x=1691636514;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=KL+nvP/ynx3i35DMzH6piW9KhaJLYw9GjvJyQ5WfiIA=;
 b=LpbkCIIjw+nCrda8BX90A8wUbHCl6zcMmgtHlNGtuQ9CVZL4naAuDC5j4YxCV2o3JO
 7/VyhnGfkcT6Ab2jmei4zhGJd0zCkS7lr/1I71IWfWFHid3QZXpjAZPXMym9Y0b9YQlu
 hiDyh9aSeyJyPylB98iT7GiD5YbebymHSxtjNbeZTDlTW0tIJbzu13uDpapN7N8bjchP
 nyqBj25bD+98idtxfNs8s6jC4yf7DjPgUCeNY2k30BB/cWbEZsCkke1AlWpX0uJ5xwW7
 or3RCtPJAn3EXZwrnySYACeDkc+mWOpaqImhKcY1tO6gnCPfFE2m1TudQzS0IH3fBCpc
 CnFA==
X-Gm-Message-State: ABy/qLZYakVp398VKQkp3rHTxGpjxlrR6+wFMSXVRB0PbNyZBCPBz9Yg
 041Nd0XssIeWhAVKv7miW80ebJrIWu13PAvfTE8=
X-Google-Smtp-Source: APBJJlHud35x+CxUzhaLF+9u9kNXiQaYwl5hDhiw+dtiPcYJb2X8XkJ3FVOjFrnVrpGQXK4HcXRX3Q==
X-Received: by 2002:a67:eed3:0:b0:443:8ca0:87a1 with SMTP id
 o19-20020a67eed3000000b004438ca087a1mr6802198vsp.6.1689044514430; 
 Mon, 10 Jul 2023 20:01:54 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 w21-20020ab055d5000000b00789a6c15851sm114480uaa.13.2023.07.10.20.01.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Jul 2023 20:01:53 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/4] grub-shell: Allow setting default timeout via
 GRUB_SHELL_DEFAULT_TIMEOUT envvar
Date: Mon, 10 Jul 2023 22:01:17 -0500
Message-Id: <b753a3ba0fbb979e210c1393a5aeadd9785a16da.1689044372.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1689044372.git.development@efficientek.com>
References: <cover.1689044372.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e33;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe33.google.com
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
X-List-Received-Date: Tue, 11 Jul 2023 03:01:57 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 5cbe79447e99..9669b7227c10 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -225,7 +225,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
 	console=console;;
 esac
 
-timeout=60
+timeout=${GRUB_SHELL_DEFAULT_TIMEOUT:-60}
 mkimage_extra_arg=
 debug=${GRUB_SHELL_DEFAULT_DEBUG:-$GRUB_TEST_DEFAULT_DEBUG}
 
-- 
2.34.1


