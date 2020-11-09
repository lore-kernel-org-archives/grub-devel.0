Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kc4b6-0002Xt-PD
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2020 05:40:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44192)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kc4b4-0002Xj-Kt
 for grub-devel@gnu.org; Mon, 09 Nov 2020 05:40:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([63.128.21.124]:56271)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kc4b1-0005TF-Nb
 for grub-devel@gnu.org; Mon, 09 Nov 2020 05:40:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1604918421;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=f3yCGhhJx+KAC9ffyWlIBIf4p7ltmNf/nsLSZXsmPRk=;
 b=QdqBrMllCz83YGNote0XmUeOJWQcu5nkUpT2PQZauQQ5tLKW88z+IHF+mCqF7fK8gfgYV4
 AaPqyS4mmRPOXwDoE31NoNKVSjRO6DK2WYGD2fILNj5eIfP/5FhYJJEahqiMT5E93NMxDp
 XMclfOoNtGuhslY9uVdZvsazhaU+o8E=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-518-m2v6MOF2M5iCC8RAyUxF0w-1; Mon, 09 Nov 2020 05:40:19 -0500
X-MC-Unique: m2v6MOF2M5iCC8RAyUxF0w-1
Received: by mail-wm1-f69.google.com with SMTP id k128so733413wme.7
 for <grub-devel@gnu.org>; Mon, 09 Nov 2020 02:40:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=f3yCGhhJx+KAC9ffyWlIBIf4p7ltmNf/nsLSZXsmPRk=;
 b=aGx3bah3rbmxFDhJXwhDQh3I4NXty30PucGW05Y1znSEtgGiFxr8+EBLcgeis6I94C
 fxzDjmmB25gWQov/ZgUNXqY5go4hd4xz2qHps+RJKhI1DR0mlC/v7F2LVTrRqnWMbNWs
 TBS6Xa8x58GYnXj1IEZcZG8wJpLtIyfWSsCCWgLOmCi1vtdNDnSXQAi3L+55mjbwzSdR
 ljD3ZeBsUPPvuUz3AxsmHmP1mSPqdtYSQHSyj6QWXiqgmx15USIW9gVMX/HLU7fIR7NI
 3/2JdJiLw6mG4Mq7SL0CNO7U9m+kvj5dzOL3VcphhnXMz1T98WuM3B7XtmKIXiQvCBXv
 0ZQw==
X-Gm-Message-State: AOAM532vbCmr/pWOVwbUlIHwIdXaH8shu5aQZe+5Mh4eR7M9kE3533J2
 vo4lyRFakJoq4KHdQOL+LDknzrXyHHFo10eVw5rWB23xp1ua2ZxnGcHerFHW4sLwJBA7MaMt9n8
 DKoN6/TId0mM=
X-Received: by 2002:a7b:c201:: with SMTP id x1mr13595073wmi.42.1604918418016; 
 Mon, 09 Nov 2020 02:40:18 -0800 (PST)
X-Google-Smtp-Source: ABdhPJw7ZOmWpR/jTIRkG0DFMZj/GOZ9DAT5JQWUp7BOIf05Kqye73J63Zt/FFhq/pUrf2cHF0Hb4A==
X-Received: by 2002:a7b:c201:: with SMTP id x1mr13595049wmi.42.1604918417792; 
 Mon, 09 Nov 2020 02:40:17 -0800 (PST)
Received: from minerva.redhat.com ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id i10sm4039594wrs.22.2020.11.09.02.40.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Nov 2020 02:40:16 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH] arm64: Include missing <grub/types.h> header
Date: Mon,  9 Nov 2020 11:40:14 +0100
Message-Id: <20201109104014.1938626-1-javierm@redhat.com>
X-Mailer: git-send-email 2.28.0
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=63.128.21.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/11/09 01:25:23
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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
X-List-Received-Date: Mon, 09 Nov 2020 10:40:26 -0000

This header uses types defined in <grub/types.h> but does not include it,
which leads to lead compile errors like the following:

../include/grub/cpu/linux.h:27:3: error: unknown type name ‘grub_uint32_t’
   27 |   grub_uint32_t code0;  /* Executable code */
      |   ^~~~~~~~~~~~~

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 include/grub/arm64/linux.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
index 4269adc6dae..7e22b4ab699 100644
--- a/include/grub/arm64/linux.h
+++ b/include/grub/arm64/linux.h
@@ -19,6 +19,8 @@
 #ifndef GRUB_ARM64_LINUX_HEADER
 #define GRUB_ARM64_LINUX_HEADER 1
 
+#include <grub/types.h>
+
 #define GRUB_LINUX_ARM64_MAGIC_SIGNATURE 0x644d5241 /* 'ARM\x64' */
 
 /* From linux/Documentation/arm64/booting.txt */
-- 
2.28.0


