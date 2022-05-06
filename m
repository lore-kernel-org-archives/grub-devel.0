Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmtbq-0005Ev-Jq
	for mharc-grub-devel@gnu.org; Fri, 06 May 2022 04:46:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59358)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmtbp-0005Ag-3N
 for grub-devel@gnu.org; Fri, 06 May 2022 04:46:45 -0400
Received: from mail-vs1-xe31.google.com ([2607:f8b0:4864:20::e31]:38843)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmtbn-0003xZ-Im
 for grub-devel@gnu.org; Fri, 06 May 2022 04:46:44 -0400
Received: by mail-vs1-xe31.google.com with SMTP id q2so6530111vsr.5
 for <grub-devel@gnu.org>; Fri, 06 May 2022 01:46:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=cI2KON7QGaNlw1GSb7D/u1d0CAKWIiKnsuyIp5LRIZ8=;
 b=oN22AzCvYhBm+dt59tPboYt+NmkXEVBFT3KvoVHHEjUtZGgvYUcrmHVVWBvG/T+wXy
 sFb4gHdldI14cSRjhTKColuAEsIdk4c5W84w9BoFG8B/zWNAf01zrGuR3w0Plz51HWOb
 KSgPb1OZlAdANzpZb/TvOKxZr6uTao80rDXu5UfNnd9W1bSuE9WM0LVGbMZtwqcbkwEq
 ETYJQLB+uISq2Ry50jr9RVgC4mHfA7ghRTq6vSrf3QQS74OheFiQCYrGbjGmJFmxjkKm
 nlcWgbDNY7bsOsswuBDDWVB1kzXb7YabBtCPgZ2PSdKXOwzZB1doZPIhbQRs5r3nZliV
 7g8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=cI2KON7QGaNlw1GSb7D/u1d0CAKWIiKnsuyIp5LRIZ8=;
 b=LYt50fOMXoWqE8a5/WJSiR3SR4XBl3eeP2UR0zHhha0HMhWujid4Ki+/f3Fcxc8aJW
 DkCWW0bFJMvc2Ky3hVApa1Zk5JzeT6sz93r30zrQooidImm9zDoMm/UuahUSJIWA1wfB
 hZqOTNrsMabInkTUUbsZqYH9XRdP5AwRr8fpGrhdhRk0i+1WGS/QgXYxdOCWZcH2GE57
 qFlHVjX1tiUVOLfEe5BIFhmWwQz95+Y3ZtcYxN8Ea8FlgwKnqsWbI1prQjzYRBYtEuMY
 rGVo3jCfxvYo6h4rp6IdNklNzbyKdlZ/KcEHytzQzoWY2E9fJDxHRlmaLjNFCSDUJEuh
 ZrtA==
X-Gm-Message-State: AOAM532HkFxzyUEIgSTtuTqbMEk6Gk8xpqIu9nRVlsT/CgWEhTUXNQma
 AUiq40n58uFDR4l5d2fcMTwRw+7A73S/7E82
X-Google-Smtp-Source: ABdhPJwcf1cuVLoz7nkhWWi5opcZZW/1QpdQzikoFkbhupP1MKJ8qyrg0ky0sbw/yLwTBOPk23ehJA==
X-Received: by 2002:a67:6bc4:0:b0:32c:c06a:16a1 with SMTP id
 g187-20020a676bc4000000b0032cc06a16a1mr649260vsc.86.1651826802484; 
 Fri, 06 May 2022 01:46:42 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 t19-20020ab06993000000b00362c5d5a021sm657136uaq.32.2022.05.06.01.46.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 May 2022 01:46:42 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/4] docs: Add documentation on keyfile option to cryptomount
Date: Fri,  6 May 2022 03:46:00 -0500
Message-Id: <e1cbeb872c0147a760bd88375d77a46c51e839e2.1651825861.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1651825861.git.development@efficientek.com>
References: <cover.1651825861.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e31;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe31.google.com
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
X-List-Received-Date: Fri, 06 May 2022 08:46:45 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 5de94d062..3f01871f7 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4356,11 +4356,15 @@ Alias for @code{hashsum --hash crc32 arg @dots{}}. See command @command{hashsum}
 @node cryptomount
 @subsection cryptomount
 
-@deffn Command cryptomount [@option{-p} password] device|@option{-u} uuid|@option{-a}|@option{-b}
-Setup access to encrypted device. If @option{-p} is not given, a passphrase
-is requested interactively. Otherwise, the given @var{password} will be used and
-no passphrase will be requested interactively.
-Option @var{device} configures specific grub device
+@deffn Command cryptomount [ [@option{-p} password] | [@option{-k} keyfile [@option{-O} keyoffset] [@option{-S} keysize] ] ] device|@option{-u} uuid|@option{-a}|@option{-b}
+Setup access to encrypted device. A passphrase will be requested interactively,
+if neither the @option{-p} nor @option{-k} options are given. The option
+@option{-p} can be used to supply a passphrase (useful for scripts).
+Alternatively the @option{-k} option can be used to supply a keyfile with
+options @option{-O} and @option{-S} optionally supplying the offset and size,
+respectively, of the key data in the given key file.
+
+Argument @var{device} configures specific grub device
 (@pxref{Naming convention}); option @option{-u} @var{uuid} configures device
 with specified @var{uuid}; option @option{-a} configures all detected encrypted
 devices; option @option{-b} configures all geli containers that have boot flag set.
-- 
2.34.1


