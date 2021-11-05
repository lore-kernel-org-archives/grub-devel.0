Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mj4eW-0002mG-HB
	for mharc-grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45688)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mj4eV-0002kY-LU
 for grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:27 -0400
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830]:37482)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mj4eQ-0005t5-Q4
 for grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:25 -0400
Received: by mail-qt1-x830.google.com with SMTP id o12so8087260qtv.4
 for <grub-devel@gnu.org>; Fri, 05 Nov 2021 12:13:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Fla4QtYIF7QpkldPfQdftJUMxC5RHsxra+ryOkg/uuw=;
 b=jIRlWcgtngUuQaO13ACGDXVXCLzBy6ANTjgvwajCIKgyt5f99RJmJnCWzQLUFCXV6L
 wPXNDITMiVzxVlLveLquGW+/BU735Hu4LRnlJoXptCMYoOoH7IhPikfYY+mf8MmldKQD
 BvzYxAfXLuwA/fhDxSwZyBW9v3Vu/FS52BRjZZ/owXzP/fExFPctIMsHu7JDLTxpkvZW
 HHzMNVuwXpF31pEbMN8RicEUwANQNY+oL0PIpK0NrDsc9Jmye7hX6WBZh6MhPAf1XMXL
 T7+tXWb2xIXbWN0kxCFe7LL1DgQ/Hf3NU8zKJvQKzE7X4JvekngEcT3qBQgRZBc7p6SX
 lNug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Fla4QtYIF7QpkldPfQdftJUMxC5RHsxra+ryOkg/uuw=;
 b=GsCypUI4xdTlLKE7DyDmXM+SHWZgHJVyAkBFK6AmQtCjCmeXJMGJV6BQ1kNjYsd+RU
 bhmwszim6Dqm/2S+8Bpni2XErxce0a6oagcgArAFfFbhmVWvLeFaeJI1H9dqWNDPukFg
 lIx7/hWGa/WPO6GwuZBn54QJV4s53TH/HVYm7YLrxIJ40lS/4sgbrAl7MQkVpdR/diUI
 AqOcomjSWK2xc8lPqJuTJPXc/p9OjfaLQM1HJKdSyXlUoK9ZbguSVkZW/nbBgFyji5LE
 JpGB6V1gUqnSTH6akjDcYUWNTvpUoRFv5xlmAa6sjsFwHbKYosrThjao5PkRi6HMBJ4Y
 0nUQ==
X-Gm-Message-State: AOAM532BCLY5oazPsVWjuH/0Lp4BC33x3yeVBKx5JFQNrFNDCSanayhO
 vSjnmk25wnBvsgoxHdaaqZPHBg==
X-Google-Smtp-Source: ABdhPJxK3ajBkME02ETj4/GGt9m/kC3vfYaQjB5KW++sFNRlurrOYr015FMW3fnKGAxnYyhK6Y6raA==
X-Received: by 2002:a05:622a:1788:: with SMTP id
 s8mr35753486qtk.388.1636139601494; 
 Fri, 05 Nov 2021 12:13:21 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id x7sm6495454qkp.62.2021.11.05.12.13.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 05 Nov 2021 12:13:20 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/4] docs: Add sentence on where Debian packages can be
 searched for online
Date: Fri,  5 Nov 2021 14:12:55 -0500
Message-Id: <3b19d302ab22f4a9a62344bfe41a40759da85452.1636139441.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1636139441.git.development@efficientek.com>
References: <cover.1636139441.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=development@efficientek.com; helo=mail-qt1-x830.google.com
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
X-List-Received-Date: Fri, 05 Nov 2021 19:13:27 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 INSTALL | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/INSTALL b/INSTALL
index 38d8d5a4d..8a2b617f3 100644
--- a/INSTALL
+++ b/INSTALL
@@ -5,7 +5,8 @@ This is the GRUB.  Welcome.
 This file contains instructions for compiling and installing the GRUB.
 
 Where this document refers to packages names, they are named according to the
-Debian 11 package repositories.
+Debian 11 package repositories. These packages can be found by searching
+https://packages.debian.org/.
 
 The Requirements
 ================
-- 
2.27.0


