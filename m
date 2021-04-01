Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRkwy-0007hM-2w
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2021 20:12:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33628)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRkww-0007gz-3D
 for grub-devel@gnu.org; Wed, 31 Mar 2021 20:12:38 -0400
Received: from mail-oi1-x22e.google.com ([2607:f8b0:4864:20::22e]:43681)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRkwu-0001LF-6t
 for grub-devel@gnu.org; Wed, 31 Mar 2021 20:12:37 -0400
Received: by mail-oi1-x22e.google.com with SMTP id n8so26289oie.10
 for <grub-devel@gnu.org>; Wed, 31 Mar 2021 17:12:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=oF9C8DorexAzqhQxqpweRcv+OsZPFtgxq3WliBShgLc=;
 b=EIe8zK073rWDDAscbhA2XpFnQ3IMieweZNbcV03dtBYbFyihdUrqbQiNdTB5g2XKRd
 sbWMurtIlD+R2wN6V7HzMG9iC9oa6On7BBP+DAf8gSdz49D+a5Tn5uymqCyci0dZbd85
 qPySGfKyLGv/11iL7Wowbia+O4klanqnEEa/oxd6TxB+J6sVQd6g9mV5edSPMnwOEkTR
 OOGzxguLEW30SDCPGCXa1c1nueUrhBi9LlZs3SK8ntg+0U2ulJOeEtCw+HIik8LjUebk
 2y6n9ea3S2OzkcNf2x6ezNf7ju+X42zktTchBjJeQTAuCOLtSv0kMkcwqSoA6LRxsiyL
 tQkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=oF9C8DorexAzqhQxqpweRcv+OsZPFtgxq3WliBShgLc=;
 b=F7YorE5m/ZP6Jfn8u0S5NaakpL4nSjH5b08O5d15QPzltIMnsyq6ycOjHEU8sQwxLt
 qJX5aNznqLUsfLwsavmwvESJ419Tpknt9scOszEcoN3IeoY5zfokggNrLYCVbgNM7SsI
 eqRJVci6TieWGXsB9211y3jwyOJ9AcyMsDRTDuKS4BEQD0bCyT3GB2ocJnv9cKbShyO7
 L1nBP//WuGlWTSJ3If/7PCnlgn7bfL8mKZ6XJRMYhFQgCsK4QqZcm8no5m35ggaaddhy
 JtKjaxi9OjWgsrVAZ7AYrfawSC1nE2UwPvE0P9Q9ujB/1OKrDNqv7B7JxMuccargUavO
 kdtg==
X-Gm-Message-State: AOAM530rfQru6MPDj6cWfnkxfB3YVKcegeB/RYmcJbPPL1GdRhEZfdHV
 2m8pvSqVB/44gx/HpOdGY6fxMuya5UaLug==
X-Google-Smtp-Source: ABdhPJxmIHoyEhHrjl9AuchTzvzBqtzbMW+sG3k8vvpske/rQ2/5kgjqiKcMQGqPvEN5PT5tAzFeXw==
X-Received: by 2002:aca:a8cd:: with SMTP id r196mr4156744oie.108.1617235953622; 
 Wed, 31 Mar 2021 17:12:33 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:1cb0:2038:b70a:65b5])
 by smtp.gmail.com with ESMTPSA id h18sm746900oov.43.2021.03.31.17.12.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 31 Mar 2021 17:12:32 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/2] Misc doc changes
Date: Wed, 31 Mar 2021 19:11:51 -0500
Message-Id: <cover.1617235760.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::22e;
 envelope-from=development@efficientek.com; helo=mail-oi1-x22e.google.com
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
X-List-Received-Date: Thu, 01 Apr 2021 00:12:38 -0000

The first patch adds a long overdue note to the cryptomount command that UUIDs
should be specified without dash, differently than how fs uuids are specified.

The second patch makes the indentation of command description text for cutmem
and badmem conform with the indentation of the rest of the commands.

Glenn

Glenn Washburn (2):
  docs: Add note to cryptomount that UUIDs should be specified without
    dashes
  docs: Conform badmem and cutmem description indentations with other
    commands

 docs/grub.texi | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

-- 
2.27.0


