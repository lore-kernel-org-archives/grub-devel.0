Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kagkk-0001GG-6N
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2020 10:00:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51208)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kagkg-0001Er-8S
 for grub-devel@gnu.org; Thu, 05 Nov 2020 10:00:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:27774)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kagke-0007Wh-FU
 for grub-devel@gnu.org; Thu, 05 Nov 2020 10:00:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1604588428;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=BO6lQFMiB2Fj8oYfA8dhKXjcItqvQarhndxiMLEvCsE=;
 b=esMrKGVcA3GJO4D13smCbvs5pnqRcwsoqYpbb66cv2LsojxYqpaPe+TDMv6QX03BiQLQqo
 Y3o1zt7mFqI8VwdZdz2Fd2x0K/KenNWehGzlysXHrokRYCKuuygt8Eu6SVNTtqPDCtpai2
 4ycBTwRPun+D82L8gPkoSkku0Bw7/kk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-84-e0mIH2CZMCanGPdZf_75fg-1; Thu, 05 Nov 2020 09:59:11 -0500
X-MC-Unique: e0mIH2CZMCanGPdZf_75fg-1
Received: by mail-wr1-f70.google.com with SMTP id r16so799408wrw.22
 for <grub-devel@gnu.org>; Thu, 05 Nov 2020 06:59:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=BO6lQFMiB2Fj8oYfA8dhKXjcItqvQarhndxiMLEvCsE=;
 b=U1CXsaao8e93VqGgXRtBMivxVZpEH57A1fQCvZhCvtYIF37yfK+HPuwd7qoBoAdvTe
 mWjyq8IZLUWSm+VZGAwptpz79pxRruS1iumg2ki02AxXBnStHTDIHQCir2hANxghk/0a
 nE1Fr6FCz1y2IYSDUvMAxK2sKQq2J95YIR/MEPN1lAYMvi8OSlabnhSBuEVkWKcQpkKg
 BwXAbGX56tBM3Agxc8bJRs2DswZjazle/s8vSuxdYWTvQfeE9a7N9D9s3RS8YBbVRin7
 /Bx8XvIVHSEuHNv3b4FXBysVMDxY1hDhHrL5Ge2dTwcjyXNPYBAfZNNaanQ/En84Gu8N
 SYXQ==
X-Gm-Message-State: AOAM530t+sukezh/GbVp2btCqr9PqkZh+RargsgTDYIc7r6vx5ag8hu9
 UWpR/FDEUPSaOET2TceGlf1zp6ZuvTt8dMNF/R8v3ycvrzyCeRPIVRKZ7F8P3pg6Rnqh07KDqXI
 XRW1i5gOF/2Y=
X-Received: by 2002:a1c:96ca:: with SMTP id y193mr3155706wmd.22.1604588349581; 
 Thu, 05 Nov 2020 06:59:09 -0800 (PST)
X-Google-Smtp-Source: ABdhPJyCUHdQN1IKct9KxCJXlxNnT3Oa9YhwgXy32GedFU3E0meeendOOBlPq3KxQPT0E6UkHzGBZg==
X-Received: by 2002:a1c:96ca:: with SMTP id y193mr3155692wmd.22.1604588349354; 
 Thu, 05 Nov 2020 06:59:09 -0800 (PST)
Received: from minerva.redhat.com ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id e5sm2671597wrw.93.2020.11.05.06.59.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 05 Nov 2020 06:59:08 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 1/2] loader/i386/linux: Include missing <grub/types.h> header
Date: Thu,  5 Nov 2020 15:58:56 +0100
Message-Id: <20201105145857.1136767-1-javierm@redhat.com>
X-Mailer: git-send-email 2.28.0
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
X-List-Received-Date: Thu, 05 Nov 2020 15:00:40 -0000

This header uses types defined in <grub/types.h> but does not include it,
which leads to lead compile errors like the following:

In file included from ../include/grub/cpu/linux.h:19,
                 from kern/efi/sb.c:21:
../include/grub/i386/linux.h:80:3: error: unknown type name ‘grub_uint64_t’
   80 |   grub_uint64_t addr;

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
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


