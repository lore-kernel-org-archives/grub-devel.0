Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1llEYy-00008D-BW
	for mharc-grub-devel@gnu.org; Mon, 24 May 2021 13:40:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57166)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1llEYw-0008Ut-Qo
 for grub-devel@gnu.org; Mon, 24 May 2021 13:40:22 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:57186)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1llEYu-0004YC-SF
 for grub-devel@gnu.org; Mon, 24 May 2021 13:40:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1621878019;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=mwwJF72SJu8BZESjjUpN5hKQVKnekwI8c37vzav6tls=;
 b=ZxIQNrZbKbLYTmrt40eV0Q213RXV4QJ3eWwv1X76qyNHzxxOeuSTpskW2HNWkQEv8SxrDR
 Kie1urCvtgRsxdUx5QGLoI8whBhsNvHoN9jf17VWxU3WFaMeyIkTe+Y0tQUgh+BwUE6JLE
 0rwjuvS9Ip2mA45kFSgVZk/RSKH0WcI=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-497-bVzCOOJbMR2_GuFRRV6neA-1; Mon, 24 May 2021 13:40:18 -0400
X-MC-Unique: bVzCOOJbMR2_GuFRRV6neA-1
Received: by mail-wr1-f72.google.com with SMTP id
 2-20020adf94020000b0290110481f75ddso13417482wrq.21
 for <grub-devel@gnu.org>; Mon, 24 May 2021 10:40:18 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=mwwJF72SJu8BZESjjUpN5hKQVKnekwI8c37vzav6tls=;
 b=jBKh/O2XW9Ey1pO+yivtvreESya4cfGx/ZIrFbEjeuqDsN3q6ZhCchokiyOoIGpmVI
 rDIYzBQazPhttq3QTi/vWrmpdtxzzzTPDIvbkPvBfOVWWlOTYw2+aie5mlHoVl2QMnLF
 RVha6Oks4n2Isdwsykz5aa9xwlgkP50aBOPdVxHqllFLi5yLJGTJ3jVDAY4owpNkITHX
 Y3biHgciolatOsZdYPKemXsON79ksiML9Wb3vB84OFFZ3Vja/vdgEWSXjZPtRQM11dLh
 E46recpyisaF3hE0iLQWvpQVjaQ9iHuNx/kYRjjUdzeO9meHlD+5ATTAwJgfOqLvk6+N
 WQlg==
X-Gm-Message-State: AOAM530x5URet7oMsTjQ2jrGOxZD3xDFD+2OHU1HrIa3K9iDTMB+Yus2
 vX7I1+k7Ypk0XEPp1blP30FuXBJFulvLzSLbSw5gWv4zKCWJFQ7CI3Osu+V40hFUcx38ZcCDl16
 gmyIdY+ZAk04wMSrWJ4J+IWwJD/743faFux+xP7hoodye9nOMQgzf8WIZGa+gxg==
X-Received: by 2002:a7b:c20b:: with SMTP id x11mr20812947wmi.150.1621878016898; 
 Mon, 24 May 2021 10:40:16 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJx7LX+vlSYL0YHG1qrk9k0Dw5K2U7QUquML9Z9DcHvlxpBIz9gI4dsjyE7s7eR9e0V/Y3axzw==
X-Received: by 2002:a7b:c20b:: with SMTP id x11mr20812930wmi.150.1621878016630; 
 Mon, 24 May 2021 10:40:16 -0700 (PDT)
Received: from minerva.home ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id d3sm13004717wrs.41.2021.05.24.10.40.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 May 2021 10:40:16 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Carlos Maiolino <cmaiolino@redhat.com>, Eric Sandeen <esandeen@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [2.06 RELEASE PATCH v3 1/4] types: Define PRI{x, d}GRUB_INT{32,
 64}_T format specifiers
Date: Mon, 24 May 2021 19:40:04 +0200
Message-Id: <20210524174007.3201036-2-javierm@redhat.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <20210524174007.3201036-1-javierm@redhat.com>
References: <20210524174007.3201036-1-javierm@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.371,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Mon, 24 May 2021 17:40:23 -0000

There are already constant macros defined for unsigned integers but no for
signed integers. Add macro constants for format specifiers of the latter.

Suggested-by: Daniel Kiper <daniel.kiper@oracle.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---

Changes in v3:
- Add dkiper Reviewed-by tag.
- Fix PRIuGRUB_INT32_T typo.

 include/grub/types.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/grub/types.h b/include/grub/types.h
index b36b26a79d4..0a3ff159136 100644
--- a/include/grub/types.h
+++ b/include/grub/types.h
@@ -86,10 +86,16 @@
 typedef signed char		grub_int8_t;
 typedef short			grub_int16_t;
 typedef int			grub_int32_t;
+# define PRIxGRUB_INT32_T	"x"
+# define PRIdGRUB_INT32_T	"d"
 #if GRUB_CPU_SIZEOF_LONG == 8
 typedef long			grub_int64_t;
+# define PRIxGRUB_INT64_T	"lx"
+# define PRIdGRUB_INT64_T	"ld"
 #else
 typedef long long		grub_int64_t;
+# define PRIxGRUB_INT64_T	"llx"
+# define PRIdGRUB_INT64_T	"lld"
 #endif
 
 typedef unsigned char		grub_uint8_t;
-- 
2.31.1


