Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mupdM-0007ki-2L
	for mharc-grub-devel@gnu.org; Wed, 08 Dec 2021 00:36:52 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49818)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mupdK-0007kZ-LA
 for grub-devel@gnu.org; Wed, 08 Dec 2021 00:36:50 -0500
Received: from [2607:f8b0:4864:20::72e] (port=42514
 helo=mail-qk1-x72e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mupdF-00080d-9x
 for grub-devel@gnu.org; Wed, 08 Dec 2021 00:36:50 -0500
Received: by mail-qk1-x72e.google.com with SMTP id g28so1060573qkk.9
 for <grub-devel@gnu.org>; Tue, 07 Dec 2021 21:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=OmEFUOMR2rXes2GXs90E4fT/3VAJo+KZAMHAc1Dh8UY=;
 b=GdNx1nq/HK2YEi7zmq6rVikBjEliAr/5yHzsueu8ojyPA87eoD9qgfZhM5hJJ6v4j9
 ufiM7uIbFWdwizJkwFVsjPlHTzABEJec7vb/CuKnSUeZ6yWfE8DbxOkX6kThhFMYs/a1
 vCFX08dLHDOkCaYKmfdZGS4YtGI0LCZaLi8aKiMWqecqR+zAshflcEqNjuacOggr3LHI
 yFPJBzwsFUs9Z+d9Ae7ntusaWLDZjTDHS2hPM11GJmH/JiZNsqfP7lZ2ooh1d9xMsSKb
 LGCRmJqt+eXT69Y/i2tiPw/tkqXGwXn5kfqkFxGIUExtMJboIFm6VcnuKoSBVIr1XI4n
 y1rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=OmEFUOMR2rXes2GXs90E4fT/3VAJo+KZAMHAc1Dh8UY=;
 b=CqYsTvxnwiHokoEDaZ1Lq9Fss9y6/OBRPFWz0r7FG68jY/x2/uZhUIeJyHiiK6JgAc
 V77p24FBT7Cp9equWaXtHfOthw7WlxTptRHjRXIwOSsfw3f21yVmQ/SB7EBHDI88v0mG
 6yDNJnkLC8k8o6d08jWvOJuH6iSMTX6KKc3zoz6RM90lRYYr5KIi6LBdE9wJGoiBoRAr
 DX/XfEYziHRdYOqaXwmXu9J4nyu4lMfSf2bnvLH2MdeYvQao9hrmjLW/Dsvt5wd6Nvhl
 tiEObPG7a6+2ZrIPr4rN2UUk9kGBeeCaFupec2DhJ7Vdn92fy8il3eiyg6t3cEg9WtU+
 X/ew==
X-Gm-Message-State: AOAM531ulEMgL3XbJ0pbZsTfo8vGgT+X+VpZD8fPvO5TaND5VZa5B8Qu
 QfsV2zcyaLl34IZ8zjF75TDzJQ==
X-Google-Smtp-Source: ABdhPJwbPQ+3gEZw7GP0adeNE4ufP7rw/9r4PRfqFshNJabbBI76xf1v1CsfchAYJB8HstaU8/NnTg==
X-Received: by 2002:ae9:e641:: with SMTP id x1mr4240581qkl.59.1638941803990;
 Tue, 07 Dec 2021 21:36:43 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id y10sm975403qkp.128.2021.12.07.21.36.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 07 Dec 2021 21:36:43 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] configure: Fix misspelled variable BUILD_LDFAGS ->
 BUILD_LDFLAGS
Date: Tue,  7 Dec 2021 23:36:31 -0600
Message-Id: <20211208053631.977218-1-development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 08 Dec 2021 05:36:50 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
I've been wondering why my build has been strangely failing for the last
couple months and finally found the culprit. Quite an annoyance. I guess no
one else actually uses BUILD_LDFLAGS.

Glenn
---
 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 8d1c81a73..4f649edaf 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1649,7 +1649,7 @@ CC="$BUILD_CC"
 CPP="$BUILD_CPP"
 CFLAGS="$BUILD_CFLAGS"
 CPPFLAGS="$BUILD_CPPFLAGS"
-LDFLAGS="$BUILD_LDFAGS"
+LDFLAGS="$BUILD_LDFLAGS"
 
 unset ac_cv_c_bigendian
 unset ac_cv_header_ft2build_h
-- 
2.27.0


