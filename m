Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkq7r-0004Oj-Ir
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2020 10:02:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45858)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kkq7m-0004No-Tj
 for grub-devel@gnu.org; Thu, 03 Dec 2020 10:02:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([63.128.21.124]:29501)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kkq7j-0001zQ-Ad
 for grub-devel@gnu.org; Thu, 03 Dec 2020 10:02:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1607007741;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=mYvFfA6iLnnpB5gkjKe6kymqXzHCHuukyXocJo1fxn4=;
 b=Wwk4QYse5szp4oyS0lIlao8qni4YTdxcCl57n5CxxTaNYAYd6gEWu2ZIPVrw7mpzdouNug
 ws+p2+PiFAFxJwbP0sYYOeUtmlPe2AKowyIDa2faz5ovR+h8BPZj6v6du1nz1kBQA8Qefq
 iRyWRdnJwCl0h7gKPI1ywrU8xJ35f5E=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-494-IYrfqimwNTOXiF51LhBtww-1; Thu, 03 Dec 2020 10:02:20 -0500
X-MC-Unique: IYrfqimwNTOXiF51LhBtww-1
Received: by mail-wr1-f71.google.com with SMTP id p18so1323535wro.9
 for <grub-devel@gnu.org>; Thu, 03 Dec 2020 07:02:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=mYvFfA6iLnnpB5gkjKe6kymqXzHCHuukyXocJo1fxn4=;
 b=H7nLI+yu3GXDwPddt4nx1JW/fzBRH906ESpZ2f2MUS+h+8VIi/DyPSRFxI+/XsFp7f
 ilUAPdqHbhkQHkgQqR2V6Y30d3RmxWNAPrbuNriOQ1pMAY2qeMOtilXNYGRlRK4UOVlr
 Cy7XZc9d0J7u4f/lqvS9hUqqEJMPDIbSwg86qwyWzYke/wJSd2g2qeovfaJdZkMjP4VD
 1Xa/Y5taj/7KqaF5TTurOc3O/5YcruIfoUgb5oDiEeVKtGgli61aP5c7NMBwVO15OKet
 D5LzvGf/i33aW+vBmOo3H02cW+Tg60375EDTVFM55DQq0wVEpywljbNgBUrq2sfGdA+k
 NXrA==
X-Gm-Message-State: AOAM530T6IMllTxM2c86x6Q4Qv6kozBccDRc+rP4Ku8XJkQmfg0aYvJd
 HlxNfyEGl+HwW8SFk1PDgjaU05ZQIJSb74eh/E/swkG0H0ZLkkJH+O4M2BRMHKf4klE1UbaS7xh
 dqoZiEAGIA9yJKjO8Ns4OwwOHaGIpG0w0sORDkHnkcPzD93V1LOgG8CyfUOdWxg==
X-Received: by 2002:adf:fc01:: with SMTP id i1mr4370616wrr.250.1607007738610; 
 Thu, 03 Dec 2020 07:02:18 -0800 (PST)
X-Google-Smtp-Source: ABdhPJwwlTzkih5AXZso5jSJolgSj/vacnb8P1jeJYKadnwnfaqmJvw2MIXz8qGKuHLaAf+aR5Vr5Q==
X-Received: by 2002:adf:fc01:: with SMTP id i1mr4370580wrr.250.1607007738405; 
 Thu, 03 Dec 2020 07:02:18 -0800 (PST)
Received: from minerva.redhat.com ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id n128sm1896759wmb.46.2020.12.03.07.02.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2020 07:02:17 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Ignat Korchagin <ignat@cloudflare.com>, Michael Chang <mchang@suse.com>,
 Peter Jones <pjones@redhat.com>, Marco A Benatto <mbenatto@redhat.com>,
 Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 2/9] include/grub/i386/linux.h: Include missing <grub/types.h>
 header
Date: Thu,  3 Dec 2020 16:01:43 +0100
Message-Id: <20201203150151.848077-3-javierm@redhat.com>
X-Mailer: git-send-email 2.28.0
In-Reply-To: <20201203150151.848077-1-javierm@redhat.com>
References: <20201203150151.848077-1-javierm@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=63.128.21.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.495,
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
X-List-Received-Date: Thu, 03 Dec 2020 15:02:27 -0000

This header uses types defined in <grub/types.h> but does not include it,
which leads to compile errors like the following:

In file included from ../include/grub/cpu/linux.h:19,
                 from kern/efi/sb.c:21:
../include/grub/i386/linux.h:80:3: error: unknown type name ‘grub_uint64_t’
   80 |   grub_uint64_t addr;

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 include/grub/i386/linux.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/grub/i386/linux.h b/include/grub/i386/linux.h
index ce30e7fb01b..6da5f030fd1 100644
--- a/include/grub/i386/linux.h
+++ b/include/grub/i386/linux.h
@@ -19,6 +19,8 @@
 #ifndef GRUB_I386_LINUX_HEADER
 #define GRUB_I386_LINUX_HEADER	1
 
+#include <grub/types.h>
+
 #define GRUB_LINUX_I386_MAGIC_SIGNATURE	0x53726448      /* "HdrS" */
 #define GRUB_LINUX_DEFAULT_SETUP_SECTS	4
 #define GRUB_LINUX_INITRD_MAX_ADDRESS	0x37FFFFFF
-- 
2.28.0


