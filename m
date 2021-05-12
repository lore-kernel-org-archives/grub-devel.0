Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lgr4B-0007pb-Dg
	for mharc-grub-devel@gnu.org; Wed, 12 May 2021 11:46:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52716)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lgr49-0007lU-Or
 for grub-devel@gnu.org; Wed, 12 May 2021 11:46:29 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:48115)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lgr48-00012u-2T
 for grub-devel@gnu.org; Wed, 12 May 2021 11:46:29 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1620834386;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=aqeOPrdGdrillrlBH2GByOVcV1DU+jeedWjmwCb/a2I=;
 b=E3kgvisyuKQY01RWcyP29t2ofK6DRTRRfsiqQjNmL5DfW5Yv7rnHxvKdQyaXEaMIdOTkxq
 1QVoLKQX/YytoCIK2L/OxE6LshYgM20GEjVs4mpghryK+XoMBzmGlccn6gHSyGI6Xe2eKn
 TeHnkvUNwChjM2FmV2QLpqfTtnFT47o=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-527-qL-kx5tAOoS0AQWIceo7Yw-1; Wed, 12 May 2021 11:46:23 -0400
X-MC-Unique: qL-kx5tAOoS0AQWIceo7Yw-1
Received: by mail-wm1-f70.google.com with SMTP id
 b128-20020a1c1b860000b029015b52bdb65aso804667wmb.5
 for <grub-devel@gnu.org>; Wed, 12 May 2021 08:46:23 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=aqeOPrdGdrillrlBH2GByOVcV1DU+jeedWjmwCb/a2I=;
 b=kpUpnSqLPT+49Eg3MKOmMYZzZYCqK6SHvuw4H7WVDH602tlWoZXNpduhPSs0elxxYf
 i04b+uO9nJq3mdGU8g/2JulBJtCDmJ9i5LfMaQBt7E7wUJzX4RX+yMJzGtM5DjZpdDgr
 9PhZ6yFbJzgJIm/O0QQ+I4IFte8OrmGAKa3vHwtHdLqDZSbDy0v0z8safFfe3ffK7G3o
 TTQR460QMMJxHv7CMVKTLXDiwam2fxhscNtBfLKkGo6Lq+adpLu86eAuvr3f8V9ft+YS
 5joR40SbM1EiYXnoswUlmiF1LqyBKVE1SDv6X9ZTI6SzPA4+h1ij+7LI6q1yb56OWMmJ
 wq1w==
X-Gm-Message-State: AOAM533f/fmmMuSfgRVEtZMAOJuPoxE9FbphQV0sxwBwZQcqzoidoRsw
 dqQtBt6WEOlYRgJnUIBBneajTNYZyRjOrU6FigH3hMd0GtlvPVbPP9Dvlm/zR/WKKdQf44Sw9nH
 tcPMh4TFa/Gl3t31EbGQKsu0pjQo8DS6dyIbNTF0FXMMQpgys5JX5WkXRzyZoYg==
X-Received: by 2002:adf:fa06:: with SMTP id m6mr46863557wrr.387.1620834382210; 
 Wed, 12 May 2021 08:46:22 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJyQeFi1tskukyUycVpxaHih7rrSheVoiD1xPSuXvn6NFm5+K4YUADmfgE9hRLzZ9xN4UaZ3MQ==
X-Received: by 2002:adf:fa06:: with SMTP id m6mr46863520wrr.387.1620834381966; 
 Wed, 12 May 2021 08:46:21 -0700 (PDT)
Received: from minerva.redhat.com ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id w7sm46285wru.51.2021.05.12.08.46.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 May 2021 08:46:21 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Carlos Maiolino <cmaiolino@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Eric Sandeen <esandeen@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [2.06 RELEASE PATCH v2 1/4] types: Define PRI{x, d}GRUB_INT{32,
 64}_T format specifiers
Date: Wed, 12 May 2021 17:46:13 +0200
Message-Id: <20210512154616.998242-2-javierm@redhat.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <20210512154616.998242-1-javierm@redhat.com>
References: <20210512154616.998242-1-javierm@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.7,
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
X-List-Received-Date: Wed, 12 May 2021 15:46:30 -0000

There are already constant macros defined for unsigned integers but no for
signed integers. Add macro constants for format specifiers of the latter.

Suggested-by: Daniel Kiper <daniel.kiper@oracle.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

(no changes since v1)

 include/grub/types.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/grub/types.h b/include/grub/types.h
index b36b26a79d4..f460ef18c71 100644
--- a/include/grub/types.h
+++ b/include/grub/types.h
@@ -86,10 +86,16 @@
 typedef signed char		grub_int8_t;
 typedef short			grub_int16_t;
 typedef int			grub_int32_t;
+# define PRIxGRUB_INT32_T	"x"
+# define PRIuGRUB_INT32_T	"d"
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


