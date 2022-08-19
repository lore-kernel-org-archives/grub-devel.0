Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPB5D-00046o-B9
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 19:07:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33520)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oPB5C-00046Y-09
 for grub-devel@gnu.org; Fri, 19 Aug 2022 19:07:18 -0400
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e]:45759)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oPB5A-0004Mq-5c
 for grub-devel@gnu.org; Fri, 19 Aug 2022 19:07:17 -0400
Received: by mail-qt1-x82e.google.com with SMTP id j17so4396727qtp.12
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 16:07:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc;
 bh=p567GJqQxZXmOMezRL4Pb82hJjPiDYJO0qyF94EkWRY=;
 b=wJhMgzyksWfHs4jELOtE+fVjvXAahAyXQ3pqf9D8K2axvJ2eAUA7Q9+6Ang7d0QLT6
 IHn77PK9H4c1laqSlgRmrSHWQbHOFXH7EzPLuJJxJsoKr2CzYkdQiWyJs+HlrOSkiKJJ
 t7moT3epVHkPkX9S8mio0rd8n54C6jrqjOSSo6zOHjgbjdImbD/jCbRkf3r49Z1nB1ul
 WW/5Ug/oG5TGNkSWmEmax5ykDH8C98Yjy1btHwRLPlJa4s2SxANExdOubKRYcLwrERGl
 Lu77qaHZyyfpb7pZlx0uLMZ54xvtFZKJlY5pc4igSWlXuvIzXCKdlZHTI0UQrH6qI27P
 T8mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc;
 bh=p567GJqQxZXmOMezRL4Pb82hJjPiDYJO0qyF94EkWRY=;
 b=ttj2F3VBsU4PT8iJKhtkMw3/GXLZC2/Vsm1ubh9qb10BapM2VRs5APtIw1PyrTLY5i
 H+MhEf1Piq7DwcAdmdNojT/sbl2br644V30ETWGZQZ5ZdAvzGPlkG/jHc0L1/WBqIulP
 0HnG2bW8spCsKZTHbWHgDzt64G7iz9VWzMjYKWw6KKvxa1GyWjnhYGcvWxejw3tbMhar
 zjPTr/R7+PpOqImFExpR0juyBr4jvSZBPwFuBQ1mP8vpLlpq62zp+JBBNY3hTcU8WbJi
 RLH5NsLRxfXUWJJcuwJrn/AaLBm6Sjw+IjsYiwt1jmqdURW1M9LxkQEZD8owGSRQfZTP
 s+Kw==
X-Gm-Message-State: ACgBeo1Z+ZyMCOrIwZ0hRjJ5UOfi5jsqPyx0jyeAavRfXisJ0uzaaHKl
 bdsKfzeRFRVSSXXJm6Vww9Bb8UZi3xE3Gw==
X-Google-Smtp-Source: AA6agR7dRPphtxg81qp+Z18aUqcfdH7gKIkGnTLUpv0dNH7y6gxso9oi81uEcpAXyxe/8A/IoKh42w==
X-Received: by 2002:ac8:5903:0:b0:342:fea1:58da with SMTP id
 3-20020ac85903000000b00342fea158damr8509457qty.592.1660950434612; 
 Fri, 19 Aug 2022 16:07:14 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 fy15-20020a05622a5a0f00b0031eb5648b86sm4017196qtb.41.2022.08.19.16.07.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Aug 2022 16:07:14 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Patrick Steinhardt <ps@pks.im>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 0/2] cryptodisk: Allows UUIDs to be compared in a
 dash-insensitive manner
Date: Fri, 19 Aug 2022 18:06:13 -0500
Message-Id: <cover.1660950080.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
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
X-List-Received-Date: Fri, 19 Aug 2022 23:07:18 -0000

Updates since v5:
 * Add better documentation of n parameter to grub_strncasecmp() at Patrick's
   suggestion.

Glenn

Glenn Washburn (2):
  misc: Add cast in grub_strncasecmp() to drop sign when calling
    grub_tolower()
  cryptodisk: Allows UUIDs to be compared in a dash-insensitive manner

 grub-core/disk/cryptodisk.c |  4 ++--
 grub-core/disk/geli.c       |  2 +-
 grub-core/disk/luks.c       | 21 ++++-----------------
 grub-core/disk/luks2.c      | 15 ++++-----------
 include/grub/misc.h         | 35 ++++++++++++++++++++++++++++++++++-
 5 files changed, 45 insertions(+), 32 deletions(-)

-- 
2.34.1


