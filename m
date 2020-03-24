Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jGmz3-0002cr-PQ
	for mharc-grub-devel@gnu.org; Tue, 24 Mar 2020 13:04:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53617)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pgnet.dev@gmail.com>) id 1jGmz0-0002Ym-I3
 for grub-devel@gnu.org; Tue, 24 Mar 2020 13:04:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pgnet.dev@gmail.com>) id 1jGmyz-0007XC-DM
 for grub-devel@gnu.org; Tue, 24 Mar 2020 13:04:54 -0400
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629]:46838)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pgnet.dev@gmail.com>) id 1jGmyz-0007Vv-4m
 for grub-devel@gnu.org; Tue, 24 Mar 2020 13:04:53 -0400
Received: by mail-pl1-x629.google.com with SMTP id s23so577068plq.13
 for <grub-devel@gnu.org>; Tue, 24 Mar 2020 10:04:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=reply-to:subject:from:to:cc:references:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=7sTauK2wBTb2PEdA23fvMSdNd6644uexP4uBtSGY96s=;
 b=ZS2MqhZ9mTwLMXk785jlkO/dBOLLzN9um3hRlHaIe7eTZAX93WJcJOjaxd6XCoDYpI
 /oEuhck5+9n1RruXPFZqaCwD9VgSvyoGnrIYmERKnKX+o885SEPKhf2EN5C1fopWHRNy
 QWkmi8tMRkiHW12blbddtlwd2A/GPw5R+DG+N5NJlths6D4eRK8yMGclkuOOfiDFbrEy
 Qu2ehDN+OSyxXCA+0NUMQSF1U+GWnOzHBe9egYRUZoXSXuzttWR7qOaDfKe+I5KSlIHy
 nniGD8Q1ytiJpgFL399w5NAxoVcb1MplVkasOe++XT8WELoWt0vmSJPYT7bearJ1yvFs
 LWWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:reply-to:subject:from:to:cc:references
 :message-id:date:user-agent:mime-version:in-reply-to
 :content-language:content-transfer-encoding;
 bh=7sTauK2wBTb2PEdA23fvMSdNd6644uexP4uBtSGY96s=;
 b=eVlmDZpilUkv18KP1zrKHFjXTp5qLV/HNcW1v4+W+merNRS7erj+aiIUQGzhplivSH
 N8hhHR7GbGrJpATjHDCtwM6monkKVyGnrcZCwK0tX6aH8QgqGSR2QexyxXIp79LKUxat
 od2YznE3EiDoJp+Aue3+2eU3q9rdHTH6zr/PtkDjZplzMO/CspdhW53W4YOFxaD0sITh
 FQWexUDsoSLgrUzQVPfUSEyDiL3SCUX7kH8CgG2V1WVWyetmTtToiQRJgwTQMUwkqxK7
 gQQ9xizrBY0bi5c3r3wuKyCM61oNH/mFCy7QJ+s1UK/4MP7yvXbt2gChtTvkKmf69Lq/
 Dshw==
X-Gm-Message-State: ANhLgQ24BR4nDcWKvwKEPG1ibIMhzY4qJRENOi721E/ffMKFhO4tSmqH
 Lsq6Mq8b4gDY7dVpN9MRDzY=
X-Google-Smtp-Source: ADFU+vt6DL7jK0f2Zslzy3d1zTSFsy2QoG7MkqXnPzyL0WWfALrKrXi0pXdvMyiCo7gtrUIkjYDSYQ==
X-Received: by 2002:a17:902:bc89:: with SMTP id
 bb9mr25121570plb.56.1585069491889; 
 Tue, 24 Mar 2020 10:04:51 -0700 (PDT)
Received: from mua.localhost (99-7-172-215.lightspeed.snmtca.sbcglobal.net.
 [99.7.172.215])
 by smtp.gmail.com with ESMTPSA id s98sm2741319pjb.46.2020.03.24.10.04.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 24 Mar 2020 10:04:51 -0700 (PDT)
Reply-To: pgnet.dev@gmail.com
Subject: Re: grub/head build with pre-release GCC10 ; fail @
 "grub-core/disk/mdraid1x_linux.c:181:15: error: ..."
From: PGNet Dev <pgnet.dev@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>, scdbackup@gmx.net
References: <8eb2f510-0ec6-bb91-4833-1ecce54d7701@gmail.com>
 <cab14b20-17bb-fbb0-1cd7-aef9c101155f@molgen.mpg.de>
 <c9220057-3f5d-ae09-6c86-7d5c17356e86@gmail.com>
Message-ID: <76f07e4b-cf9a-a152-68e0-0dadcc7a17e6@gmail.com>
Date: Tue, 24 Mar 2020 10:04:50 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <c9220057-3f5d-ae09-6c86-7d5c17356e86@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::629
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
X-List-Received-Date: Tue, 24 Mar 2020 17:04:55 -0000

my bad re: patch. pebkac (looking UP might help :-/ )

with

	diff -ur grub.ORIG/grub-core/disk/mdraid1x_linux.c grub/grub-core/disk/mdraid1x_linux.c
	--- grub.ORIG/grub-core/disk/mdraid1x_linux.c	2020-03-24 09:24:08.656640265 -0700
	+++ grub/grub-core/disk/mdraid1x_linux.c	2020-03-24 09:58:27.638619782 -0700
	@@ -179,7 +179,8 @@
	 
	       if (grub_disk_read (disk, sector, 
				  (char *) &sb.dev_roles[grub_le_to_cpu32 (sb.dev_number)]
	-			  - (char *) &sb,
	+			  ((char *) &sb.dev_roles - (char *) sb)
	+			  + grub_le_to_cpu32 (sb.dev_number) * sizeof(grub_uint16_t),
				  sizeof (role), &role))
		return NULL;

gcc10 build returns,

	...
	make
		...
		grub-core/disk/mdraid1x_linux.c: In function ‘grub_mdraid_detect’:
		grub-core/disk/mdraid1x_linux.c:182:6: error: cannot convert to a pointer type
		  182 |      ((char *) &sb.dev_roles - (char *) sb)
		      |      ^
		grub-core/disk/mdraid1x_linux.c:181:16: error: called object is not a function or function pointer
		  181 |      (char *) &sb.dev_roles[grub_le_to_cpu32 (sb.dev_number)]
		      |                ^~
		make[2]: *** [Makefile:7059: grub-core/disk/libgrubmods_a-mdraid1x_linux.o] Error 1
		make[2]: Leaving directory '/usr/local/src/grub'
		make[1]: *** [Makefile:11920: all-recursive] Error 1
		make[1]: Leaving directory '/usr/local/src/grub'
		make: *** [Makefile:3772: all] Error 2


