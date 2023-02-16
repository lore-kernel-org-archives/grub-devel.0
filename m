Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pSYUJ-0004Ma-AA
	for mharc-grub-devel@gnu.org; Thu, 16 Feb 2023 02:15:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pSYUG-0004Ju-2K
 for grub-devel@gnu.org; Thu, 16 Feb 2023 02:15:24 -0500
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pSYUE-0005dA-6z
 for grub-devel@gnu.org; Thu, 16 Feb 2023 02:15:23 -0500
Received: by mail-qt1-x834.google.com with SMTP id h24so1217892qta.12
 for <grub-devel@gnu.org>; Wed, 15 Feb 2023 23:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4PqQYApLl/VsSmyAM/KYZDrIWkXr249LoOhJYItfBiw=;
 b=7uF8M55fxtC/m6F31ZgPq2MkaY9gDK9xR7lwD1npwks+TujnIEPPGhX5EsFFFMErIY
 8s5WPvQmvK9JA8AYDRDOyZalwK2+azm/zZTn/Fof957lEbWsqfW6eU4p2A5yxh/ejNYv
 g6//rEPuZ2eUW6Xxze7A7k25NsQuTIQ4c/raJkOwtRyvfD079Lb0TNVt/jX2FWBh4p67
 ZoOCxj0YOpYtEM/HmggnGpKS6AAnVHaS9ZCEnCQvHacwx92ha1oJFdbZSju5MwtBKN6E
 kZW90ZJ8kgqee1mJK3A5F9y7HMPqmpEx8pdGHVn419w8ex3DB7CZoNRtCUQm8bFBO9Mc
 HRkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=4PqQYApLl/VsSmyAM/KYZDrIWkXr249LoOhJYItfBiw=;
 b=n9uyRoR6UPNAjdJfL+9K5lqVK2ggHX8qo8jTsN2WKciIfxsw4Q9qT6wFcwvtUejfGT
 L+7BJHWYzbS1hCoeI9Nm2fZFTCG3V+IAQfv5TjggjtMkJKbnWEwiO1TkDlyDfcgqSX/u
 bnRGWWCXg4hgIsVyQHQ4XwAddAHV8a7vn+CjcIG0CXVgmWbaO/QSYtFiAb4ugmo20XCk
 /MmcZjWDmMe9ZNxTj0LS06O45ESJ2kYeQAaGoMMXgjRwyPTaIy8aAI46jpLNW4s7EmCE
 9AMqxhqKWjbgpefmtIJxl1B0zOAojAgWZWIeb5wLU/IiUXQQaa2V4z40BCvrH1Nsh8B4
 G9XA==
X-Gm-Message-State: AO0yUKWGF9fIyYu/Wh4mNvqY/jClFKrsrPHXs20hff76pUFiLJ3wbvax
 YXLlP0lQINwI3ZXz3cipo9CZ4bkZg1H27NHW
X-Google-Smtp-Source: AK7set+bLKX/fbYVf2vnP5h5vgO9JOAO8v97b3QxKskzyOSL/jiYVS9j7yBhqRcaSpznaCwezoxvSw==
X-Received: by 2002:ac8:5c0e:0:b0:3bd:d8f:2d79 with SMTP id
 i14-20020ac85c0e000000b003bd0d8f2d79mr809434qti.64.1676531720812; 
 Wed, 15 Feb 2023 23:15:20 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 d15-20020ac8614f000000b003b6953fbb8fsm775971qtm.32.2023.02.15.23.15.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Feb 2023 23:15:20 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Thomas Schmitt <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/2] tests: Return hard error for functional test when
 unicode.pf2 does not exist
Date: Thu, 16 Feb 2023 01:15:00 -0600
Message-Id: <d82c021ef34af5c2fc0a31669a3bfc11edb81804.1676531227.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1676531227.git.development@efficientek.com>
References: <cover.1676531227.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::834;
 envelope-from=development@efficientek.com; helo=mail-qt1-x834.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 16 Feb 2023 07:15:24 -0000

The functional test requires unicode.pf2 to run successfully, so
explicitly have the test return ERROR when its not found.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/grub_func_test.in | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tests/grub_func_test.in b/tests/grub_func_test.in
index c67f9e4225..d43427c568 100644
--- a/tests/grub_func_test.in
+++ b/tests/grub_func_test.in
@@ -3,6 +3,11 @@ set -e
 
 . "@builddir@/grub-core/modinfo.sh"
 
+if [ ! -e "@builddir@/"unicode.pf2 ]; then
+  echo "Functional test requires grub-mkfont support"
+  exit 99
+fi
+
 case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
     # PLATFORM: Max RAM is 256M
     mips-qemu_mips | mipsel-qemu_mips)
-- 
2.34.1


