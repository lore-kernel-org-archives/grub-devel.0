Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBzZ1-0003fL-Ec
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2020 07:30:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59187)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <fmartine@redhat.com>) id 1jBzYy-0003ea-0s
 for grub-devel@gnu.org; Wed, 11 Mar 2020 07:30:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <fmartine@redhat.com>) id 1jBzYw-0006PT-7h
 for grub-devel@gnu.org; Wed, 11 Mar 2020 07:30:11 -0400
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:39435
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <fmartine@redhat.com>) id 1jBzYw-0006PI-2p
 for grub-devel@gnu.org; Wed, 11 Mar 2020 07:30:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1583926209;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=U/RLkPCAoYHNY2nRXyafA6+nzVu/ZE4NpoTXJA+bdNA=;
 b=dX8S3FPRIqiMXV/fCOG7pkBQ/vyn+4Um4Q+FzIA/VMEfAdzcxu8y2sb26FYeHHubSzf9TF
 lt9R3U7zO3cgR7RaEVEAm7EOTFsIf+O4+xGt9BFqGod6yoX/S2TolvnWBsulhoxfVCPnVo
 hhn5em2w+ssgPKuhPciuwgLBCF8RkZo=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-412-MAOV_5tJMGa92O5zf074GQ-1; Wed, 11 Mar 2020 07:30:07 -0400
X-MC-Unique: MAOV_5tJMGa92O5zf074GQ-1
Received: by mail-wm1-f72.google.com with SMTP id g26so539120wmk.6
 for <grub-devel@gnu.org>; Wed, 11 Mar 2020 04:30:07 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=U/RLkPCAoYHNY2nRXyafA6+nzVu/ZE4NpoTXJA+bdNA=;
 b=jTuXw0lwJmefVsRMVA0LTtyrylXbp4cGBnxajFERvAJs7dIXIVaNHPSJEWde88g3PY
 8IGigie+F6Knkk+90BBSROR92xrlXUdgafIzxKQdqCG8jGkPtsavW5yMaFgdU09S/9tI
 qut9SLRauBflAqukAVHUE7N8TAAiZeVrSsyh09o8SSWFA/VfueIGJM4u/r6TocIZOsPA
 vJcxqOqsKO73+rzsSPkZ2vpckrqk9zagKZ88ZSwUlnBusOqTqVjkX3sg01vbJvAKGZ7n
 a7XHc+WrRdzE9uaKFTaG4VVLibST10LeOaMMbsLL/S+HYMwyI99bOUD7wz15Rp617xrx
 Wtkw==
X-Gm-Message-State: ANhLgQ3qiYhFbcMtIrTThc+eWmoBatgvGpYO4bg9fAOx4KgO1Gkc2qBs
 AAsvhTqMk/oKZcR0YEy3hjTJQ7gVNt1W63Tr8XFUtEKNl9kpVLU80J6KK3BRCMRMhWCfBk1FSU9
 YMGy8em5Sy04=
X-Received: by 2002:a1c:a9d5:: with SMTP id s204mr3404368wme.172.1583926204313; 
 Wed, 11 Mar 2020 04:30:04 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vvOiuagPTikYTfbMTZ+0aAQmxgMGzI+k0cPB/iJkXN9dSoSOE7Znx8ZNZnd7J/Km4j+y8IziA==
X-Received: by 2002:a1c:a9d5:: with SMTP id s204mr3404346wme.172.1583926204092; 
 Wed, 11 Mar 2020 04:30:04 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id s13sm18995306wrw.29.2020.03.11.04.30.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 11 Mar 2020 04:30:03 -0700 (PDT)
Subject: Re: compile error in master, restrict is missing
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Olaf Hering <olaf@aepfle.de>, Daniel Kiper <dkiper@net-space.pl>
Cc: pjones@redhat.com
References: <20200311084433.65e9d369.olaf@aepfle.de>
 <20200311103908.comjbljgbtyfrnsf@tomti.i.net-space.pl>
 <20200311115957.6aa21344.olaf@aepfle.de>
From: Javier Martinez Canillas <fmartine@redhat.com>
Message-ID: <c55d2220-f79a-803f-8681-7e57bfc7821b@redhat.com>
Date: Wed, 11 Mar 2020 12:30:01 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200311115957.6aa21344.olaf@aepfle.de>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 205.139.110.61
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
X-List-Received-Date: Wed, 11 Mar 2020 11:30:13 -0000

Hello Olaf,

On 3/11/20 11:59 AM, Olaf Hering wrote:
> Am Wed, 11 Mar 2020 11:39:08 +0100
> schrieb Daniel Kiper <dkiper@net-space.pl>:
> 
>> Nothing suspicious pooped out. I expect that the issues you are
>> hitting are related to set of configure flags which you are using.
> 
> It turned out --disable-mm-debug does for some reason fix the build with gcc7. But building with gcc48 does still trigger the failure. 
> 

That's expected because unless specified, the default for GCC 4.8 is -std=gnu90
(C90 with GNU extensions) but the restrict type qualifier was introduced in C99.

Does the following patch solve the issue?

From 2e9879df9ddd4744f7b6c55bac9cf335e5832243 Mon Sep 17 00:00:00 2001
From: Javier Martinez Canillas <javierm@redhat.com>
Date: Wed, 11 Mar 2020 12:03:54 +0100
Subject: [PATCH] misc: Disable the restrict keyword when not building with C99

The restrict type qualifier was introduced in the C99 standard, so it will
lead to a compile error if GRUB is not built with -std=c99 or newer.

This check comes from grub-core/lib/zstd/xxhash.h file that does the same.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---
 include/grub/misc.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/grub/misc.h b/include/grub/misc.h
index cd5a8b4ae82..878ac18da7e 100644
--- a/include/grub/misc.h
+++ b/include/grub/misc.h
@@ -27,6 +27,10 @@
 #include <grub/i18n.h>
 #include <grub/compiler.h>
 
+#if !(defined(__STDC_VERSION__) && (__STDC_VERSION__ >= 199901L))   /* ! C99 */
+#  define restrict   /* disable restrict */
+#endif
+
 #define ALIGN_UP(addr, align) \
 	((addr + (typeof (addr)) align - 1) & ~((typeof (addr)) align - 1))
 #define ALIGN_UP_OVERHEAD(addr, align) ((-(addr)) & ((typeof (addr)) (align) - 1))
-- 
2.24.1


