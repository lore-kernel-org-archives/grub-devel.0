Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nd1DC-0003hl-NZ
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2022 22:52:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42280)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nd1DB-0003hQ-PX
 for grub-devel@gnu.org; Fri, 08 Apr 2022 22:52:29 -0400
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833]:39934)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nd1DA-0002bU-9d
 for grub-devel@gnu.org; Fri, 08 Apr 2022 22:52:29 -0400
Received: by mail-qt1-x833.google.com with SMTP id s7so12120013qtk.6
 for <grub-devel@gnu.org>; Fri, 08 Apr 2022 19:52:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=zrhgFXk4fNySi1VQDZxov9RleWuML67jHWjnU8ityMU=;
 b=oM32F55lMCbYzhRjL2bH4naqhG+rpXAXjQM5hqep/fLDr4TnQHX2j6+wG7Ief7DJUG
 UB4+taj+G9MqqxtayIojHRzydxEQXb9Wjfo/GIYp0Ep2QdRu53UksCFhHjrdLeakAZPl
 5nDR/vjl1IKhVSXQyFPVU1S1QTiFrZqWu5WG993DGL03CogzKuheUuRJ8mNTIUMnrBl9
 owj64je43ou3yPeRuYysxWQWSa6PSLL9KElfiOwE3IroW8W8Z7sPjmH+JoAS7y4b2ELQ
 9yNx6qDGUdGlCyW5G80smeI2aUsBOy2d8lBTZNDNj+cB0ZpUN6j4plYN8BDtCIRm3fEj
 n4+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=zrhgFXk4fNySi1VQDZxov9RleWuML67jHWjnU8ityMU=;
 b=HsCd0FN1OXGZTUJUibvWXMnnDs0MLzOLO4He2g8WneLzouWvSzXySfgDWa+76N6fqg
 fOlwJ4FH/Au/iUTyrbvKPRuvemdXRQ+xJKsxM5Zvgk7/+nb7KAdyJNBjS9UcWS4HQ1Ft
 9i0BM03/YMjFGBRvhPZvFtpSgfyvJQx47n7Hb+RVPIyQ8f1I1QDDrjqdq2uw2zpONb4N
 bYnZgms1z2jPRQ3ajMMB+UfYi+2KN0HSnU/rsPU0CvzuytrlN8uXs9n6DzsZua35Knk2
 V8q3KY2VGPo5tCriV28nLjieRj5vT+xwIzddnSJJE8c6zzTc5puQnOGHyQil0zm9Vrs9
 6hRg==
X-Gm-Message-State: AOAM532K2/z9y3R2VlZAiiF2YDIo1todJF86S2KOOxkFf+Hy+K/PfVFc
 PlUM7MySxCKuwbkFVd4Frt7RXw==
X-Google-Smtp-Source: ABdhPJyl895z3GtxFSIb0ZcEl5lo5n/ZLVyhYWdSLnr0EnTcRwIx1fDlSWQCAbr92nSp/XPRLvyanQ==
X-Received: by 2002:ac8:7316:0:b0:2ed:c77:caad with SMTP id
 x22-20020ac87316000000b002ed0c77caadmr3689445qto.144.1649472747344; 
 Fri, 08 Apr 2022 19:52:27 -0700 (PDT)
Received: from localhost.localdomain ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 x20-20020ac85f14000000b002e1ee1c56c3sm20123479qta.76.2022.04.08.19.52.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Apr 2022 19:52:27 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/2] tests: Disable blkid cache usage
Date: Sat,  9 Apr 2022 02:44:46 +0000
Message-Id: <3a61b54810a884438f4f1abe73b04d7e48b83c63.1649472090.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1649472090.git.development@efficientek.com>
References: <cover.1649472090.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=development@efficientek.com; helo=mail-qt1-x833.google.com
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
X-List-Received-Date: Sat, 09 Apr 2022 02:52:30 -0000

Using the blkid cache can cause issues when running many file system tests
in parallel. We do not need it, as its only there to improve performance,
and using the cache does not provide significant performance improvements.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-fs-tester.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
index 65633c7f81..868199109f 100644
--- a/tests/util/grub-fs-tester.in
+++ b/tests/util/grub-fs-tester.in
@@ -1,6 +1,7 @@
 #!@BUILD_SHEBANG@
 
 set -e
+export BLKID_FILE=/dev/null
 
 fs="$1"
 
-- 
2.25.1


