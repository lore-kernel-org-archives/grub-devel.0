Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kagjS-00005b-GF
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2020 09:59:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kagjR-00005G-V9
 for grub-devel@gnu.org; Thu, 05 Nov 2020 09:59:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:50940)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kagjN-00074g-Va
 for grub-devel@gnu.org; Thu, 05 Nov 2020 09:59:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1604588354;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=D1pTn5GWw248VVEX07QoyHKqxYSwuVZyOvMTH2nHIvk=;
 b=Vi8gWHOqcUo0sLuAIlzIFlGBXEMhIYV4/fNeCnOjAkUmhxn/XSsomOvSLYEoSUGeQN+ofX
 hoLPoMnOwCyjvtfcgNvYUZBTqA8pP2N+VKTBVwiPVqgFm5wmyt8z4zT1arozaawIAYnKvM
 /4GCJt5wQYOX1fXiXirk4t3lDrxLHi8=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-585-mk2qhUbLPnyw2MUkl6G5_Q-1; Thu, 05 Nov 2020 09:59:13 -0500
X-MC-Unique: mk2qhUbLPnyw2MUkl6G5_Q-1
Received: by mail-wr1-f70.google.com with SMTP id t11so822159wrv.10
 for <grub-devel@gnu.org>; Thu, 05 Nov 2020 06:59:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=D1pTn5GWw248VVEX07QoyHKqxYSwuVZyOvMTH2nHIvk=;
 b=IagQBeZdydhWqlVewN+V9xlMRRQrnhxoulS6bWyxQt38l+tbAkKs0NFMQLrS9dzbWR
 d38XSdU1X2uT2uMhZecvFlkeXglKJHNjXiNSIdzHap8aqvTMku8k3UJYn+2CgF7LleWF
 T8Xjs/Yd2ktqlIV5u7WzqPEMW3MmazRCvu/yDbTKRTsssRk/ei4eQ6iRY4P4bOroSmoF
 uAm1AdFqYafdVQ7pmU03w6/BxfzJAo/oUhTDkZnHFS+/BNsG4mxE8yqtS/0Wb14BuehU
 PUuS5qBDhOz3hSbcZetrUCQgT0uie2wGbY84QtT1wDKRgqBORfkl5ouKGjJjpKNA6qlX
 89Dw==
X-Gm-Message-State: AOAM53216bvc7OkXemoqM8vDuCYfO03N5+A2VN9Z8ryUvmhLGjzFBfsr
 /4ymFME+Cd4DFF2hrbLC4AItV/AWEmTInIzhYXNwp5PVnbh5GpcOjuB4EPRN4U31BENaKH47xzk
 gsG7Dr9h7xr4=
X-Received: by 2002:a5d:54c1:: with SMTP id x1mr3694134wrv.172.1604588351634; 
 Thu, 05 Nov 2020 06:59:11 -0800 (PST)
X-Google-Smtp-Source: ABdhPJwpx1StceMjDJ8pqBXiWie7Z2eBfCLKKZ8ROV/Rw9cHcmZmbYox0+Ad9Q3BppKfLOwZvihOUQ==
X-Received: by 2002:a5d:54c1:: with SMTP id x1mr3694121wrv.172.1604588351478; 
 Thu, 05 Nov 2020 06:59:11 -0800 (PST)
Received: from minerva.redhat.com ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id e5sm2671597wrw.93.2020.11.05.06.59.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 05 Nov 2020 06:59:10 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 2/2] arm: Include missing <grub/symbol.h> header
Date: Thu,  5 Nov 2020 15:58:57 +0100
Message-Id: <20201105145857.1136767-2-javierm@redhat.com>
X-Mailer: git-send-email 2.28.0
In-Reply-To: <20201105145857.1136767-1-javierm@redhat.com>
References: <20201105145857.1136767-1-javierm@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/11/05 01:14:53
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 05 Nov 2020 14:59:22 -0000

The header uses the EXPORT_FUNC() macro defined in <grub/types.h> but
doens't include it, which leads to the following compile error on arm:

../include/grub/cpu/system.h:12:13: error: ‘EXPORT_FUNC’ declared as function returning a function
   12 | extern void EXPORT_FUNC(grub_arm_disable_caches_mmu) (void);
      |             ^~~~~~~~~~~
../include/grub/cpu/system.h:12:1: warning: parameter names (without types) in function declaration
   12 | extern void EXPORT_FUNC(grub_arm_disable_caches_mmu) (void);
      | ^~~~~~
make[3]: *** [Makefile:36581: kern/efi/kernel_exec-sb.o] Error 1

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 include/grub/arm/system.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/grub/arm/system.h b/include/grub/arm/system.h
index f62c18c13a8..f15ce9751a5 100644
--- a/include/grub/arm/system.h
+++ b/include/grub/arm/system.h
@@ -1,6 +1,7 @@
 #ifndef GRUB_SYSTEM_CPU_HEADER
 #define GRUB_SYSTEM_CPU_HEADER
 
+#include <grub/symbol.h>
 #include <grub/types.h>
 
 enum
-- 
2.28.0


