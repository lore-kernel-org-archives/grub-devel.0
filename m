Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddIiQ-0002Ck-Sq
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45212)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1ddIiO-0002B9-Ao
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1ddIiK-000665-9m
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:12 -0400
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:36363)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1ddIiK-00061p-16
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:08 -0400
Received: by mail-wm0-x22c.google.com with SMTP id t201so19459152wmt.1
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 09:11:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=from:subject:to:message-id:date:user-agent:mime-version
	:content-language:content-transfer-encoding;
	bh=93H1E1hOh6LEPcuEwcPphcVjAkxv+VS8VDL13PhL2sI=;
	b=edYDZ8Vv06vPZ/c2xhV5g+fDw+xpLGoNOwyZMSo7QvWgxfobuCj5hNExndXp2APsSA
	819kJWjWuw5PXk+gFN1N3SGoGq/96rltDvYl/8l4BtYZPpLtfsx80n++kp5BXZmXgtLI
	8eLp3eE/TgxCfN72Cyz9W27FFs3ct/XLreKHOTXmVopx/Bva3EqEIPFY1Q+DasLo7ep6
	UoJT3ZZKCuWJLdcCPWKbC+OtdpOrZGyJcVWRXmrVdZgk8VPRSdsNYfZ3zei6YfoNrJdA
	D8qfZvJ5NNS0JMbGnhsZ4X2YhaXKLm7h8FAIVMjRJSGZhoma4yZJ+9efyxvxdJkkuYJo
	u2JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:subject:to:message-id:date:user-agent
	:mime-version:content-language:content-transfer-encoding;
	bh=93H1E1hOh6LEPcuEwcPphcVjAkxv+VS8VDL13PhL2sI=;
	b=dIMxPKDySc5kUnLNMFs2oguaSCOsgwqKTKK6D9F5tZjvdtpvt3mtQY9dIVN489GyaA
	uTLpMx2L7qrCOmcpP/zP1XcvBYCoEbu+yo/iPqw2FO8RSB7J3FX5Uhdpkw2+eWuwe/SV
	e6YrHQg07uda8PU8AQJrI42rAcw8UUUSaxhz3w4jqAviyJPfwj6xUfpnsESBZ5fsu4pb
	oy1nh4BlMiHnvPJibSNhcLzk74Xbahl8nG+JH6/k2hlofLug4PfuKS+AeRfB+LUldk/x
	wNRwrmvYnvaVG5ohSYeNY95jtXoZoDlCyPwhqJUzAsVUvOIKj15wlcmQeniSH+QexuHK
	gD6Q==
X-Gm-Message-State: AIVw110kT2CDFsP5iMKDzxcJcxoQdDn0BM16DZUjmcd7+yK5vowmHwAp
	60pFNlXCqpB80hSoDMxgRA==
X-Received: by 10.80.188.21 with SMTP id j21mr2387068edh.139.1501776664808;
	Thu, 03 Aug 2017 09:11:04 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.49.69])
	by smtp.googlemail.com with ESMTPSA id
	h64sm1072711edc.55.2017.08.03.09.11.03 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 03 Aug 2017 09:11:04 -0700 (PDT)
From: Pete Batard <pete@akeo.ie>
Subject: [PATCH 0/3] misc changes to improve toolchain compatibility
To: grub-devel@gnu.org
Message-ID: <6c0432b9-b8f2-d9b8-b35f-57477490dd0e@akeo.ie>
Date: Thu, 3 Aug 2017 17:11:03 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.2.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Aug 2017 16:11:13 -0000

Hi,

The following is a series of 3 small changes that aim at making the GRUB 
codebase more palatable to toolchains such as the EDK2. The main aim is 
to enable the use the EDK2 and the GRUB fs code to compile read-only EFI 
file system drivers (such as the ones from my efifs project [1]).

It needs to be stressed out that none of these changes have any impact 
on the code logic, as they simply boil down to redefining/renaming elements.

* PATCH 1/3 deals with removing the 'size_t' typedef from zfs_lz4.c and 
using 'grub_size_t' instead, which is what the typedef is set to in the 
first place. This is required to avoid a size_t redef error when using 
the EKD2 toolchain.

* PATCH 2/3 replaces the nonstandard use of the '\e' C escape sequence 
with its 0x1B hex equivalent. While '\e' is generally understood by 
gcc/Clang compilers, others (MSVC) will produce an error. As per 
Wikipedia [2], '\e' is not part of any C standard and therefore better 
avoided.

* PATCH 3/3 prefixes the gzio defines with 'GZ_'. This is done to avoid 
a conflict with a PACKED define in the EDK2. Note that there were 3 
possibilities here:
1. Remove the #define PACKED line altogether, since it's not used 
anywhere. We decided not to go with this so that in case PACKED is ever 
implemented as well as to help people understanding what constant 2 is 
for, in case they are ever faced with it.
2. Add a conditional #ifdef PACKED #undef PACKED, which we also decided 
against, in case the use of a toolchain's PACKED becomes warranted in 
the same code section.
3. Prefix all the constants with GZ_, which is what we decided to go 
with. The reasoning is that "#define COMPRESSED" and "#define COMMENT" 
are probably a bit too generic and may also conflict with other defines, 
so it's probably a good idea to make all the GZ specific constants 
unlikely to create conflicts.

Finally, since I've also been carrying this patch for a while in my 
repo, and I have recently had positive reports from people using the EFI 
version against a real file system, could the F2FS proposal *please* be 
integrated into GRUB at long last? I believe this proposal has been 
submitted a few times already (last one was on May 4th), and I don't 
recall seeing any objections. The reason I ask is that I have been been 
carrying the GRUB F2FS patch in efifs for some time, and I sure wouldn't 
mind if I could reduce the number of patches users need to apply, before 
they can use the GRUB submodule.

Regards,

/Pete

[1] https://github.com/pbatard/efifs
[2] 
https://en.wikipedia.org/wiki/Escape_sequences_in_C#Non-standard_escape_sequences




