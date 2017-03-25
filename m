Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1crgIj-0006fu-VQ
	for mharc-grub-devel@gnu.org; Sat, 25 Mar 2017 03:39:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59922)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1crgIi-0006fk-5N
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:39:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1crgIf-0003ZQ-43
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:39:52 -0400
Received: from mail-lf0-x22b.google.com ([2a00:1450:4010:c07::22b]:35873)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1crgIe-0003Z5-T0
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:39:49 -0400
Received: by mail-lf0-x22b.google.com with SMTP id x137so3315560lff.3
	for <grub-devel@gnu.org>; Sat, 25 Mar 2017 00:39:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=DZvWgeH7bdK7ufgTC8LwGG9GUWKT3gWBWIcSiN1rFOM=;
	b=QGQ3WBIHTnmYFyQ9XZXW7bdUbfGGKDFLuLkPS1BWg3l8ctkpbO2ESFyc6Qwk3DFkLK
	19gLiaF421QWzAsA8mAz7gZy9BtoQqUs/BLuafMQpKdL9HThHVhG7lod7PtOwvYjEqI3
	zf5GkiZR3/t3j8tMxL14NCc3tIDjdllEoDD2CDMghTNPpzAWHKJQ9UIK+vYq193zh3SB
	WvSBZ5ZgrIsIPEbPLqV+pM6gef6e+5OQqZv5OgkFbBJTr/dcDhVJBdxOpo5BthSJdwcI
	jjXPygKko8V/MOYCV8BJ+tWTFClk5zZunWuDb4XWe+qAprFRaf9byd0RY7768dz+LJ1I
	aCcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=DZvWgeH7bdK7ufgTC8LwGG9GUWKT3gWBWIcSiN1rFOM=;
	b=loY/y7+kpQ3lvPiIm8b70uVnaRCu8I+t0EUPvdDk0aDOX6m4aaa2qF265qFwC7M88z
	/GA/GDJf76DjzNOnWP+EvHdqHo8zjHPB6uy9W3zVue0uxjLTZDeoyH/o+YJ5xQAcs0QU
	ffuK7JK9t/zJ7I48fWIQXiPPGeOJcOMbXw46VZ/RKkug3Sf1FG/RU+4uEhyMQFXvVxTm
	82/qSExKrmRdqF7+fY3+MrMzZ1vJZug9v+czlbZS/on11kXvCbMF/IuUceVW5jry80iq
	gcgIcPZm0805E5HKP7NJeItkZo7nod6ZfkIoOvChTPuVyXlfQQmHVFbLLy/rLlFUatbm
	uw0g==
X-Gm-Message-State: AFeK/H2KOtnu+KpOnW3PBU2xvsUjX2tiFvyMX5tSQJX/VYpVqOp2EYdwkMJu8M3zVmOh1w==
X-Received: by 10.25.196.203 with SMTP id u194mr5537578lff.37.1490427587265;
	Sat, 25 Mar 2017 00:39:47 -0700 (PDT)
Received: from [192.168.1.6] (ppp109-252-90-38.pppoe.spdop.ru. [109.252.90.38])
	by smtp.gmail.com with ESMTPSA id l2sm746711lfe.69.2017.03.25.00.39.46
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 25 Mar 2017 00:39:46 -0700 (PDT)
Subject: Re: cbfsdisk not found
To: grub-devel@gnu.org
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JMus+jtMZmpc1zwjt-EeTOfQpdkyFXwR4bM0_YWRzk6nA@mail.gmail.com>
	<CAOifn+0nZHmqv1J03kw_SV6iBuYEj=vKMuwW8WbT6x1XADPnFA@mail.gmail.com>
	<CAEaD8JNh9KX53NsWixVYbQD-2DXbmEB6dnjBf34585NpF_nSGg@mail.gmail.com>
	<CAOifn+3VAAcYjRK-H7MrEMaG7Vnuas=JzR7CCaCYTBZpN9usYA@mail.gmail.com>
	<CAA91j0UpL5386K=PxxLvL5n9QLfjKLtdTa1YiiaT0-QSHxdRhQ@mail.gmail.com>
	<CAOifn+1Gty=StO881XV+aFXTuzWTr=NXo+AqVJpCsj5bafPyjg@mail.gmail.com>
	<CAOifn+3QQ_ZXsSbfS9XB3Y8GBqTX-dzpHHjvkWjmu2jj0e3ZFQ@mail.gmail.com>
	<CAEaD8JO3_nhinE4cfLYM8vJRSZ141t9syTFKkQn7ZCYtPfLcLg@mail.gmail.com>
	<CAOifn+2XVFQ7G-WurXf-K3oyTZbipUkOVLFfrMmKgjeK9AQRrA@mail.gmail.com>
	<3ea263ba-ca33-8548-15d3-878e4bd523bc@gmail.com>
	<CAOifn+1a_diBz0+2Zyjd9M1oXc7Z2JWW5tybFKSShr2+0feAQw@mail.gmail.com>
	<4ba59bb8-f123-badc-f027-b6d7afe322e1@gmail.com>
	<CAEaD8JOWBKmq2_6oauWwvy_TcmyZDACx2ciP=+pSsNEnueL4JA@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <2409fcc3-bfe7-1372-d1dd-fd1203e0a344@gmail.com>
Date: Sat, 25 Mar 2017 10:39:45 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOWBKmq2_6oauWwvy_TcmyZDACx2ciP=+pSsNEnueL4JA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22b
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
X-List-Received-Date: Sat, 25 Mar 2017 07:39:53 -0000

25.03.2017 10:22, Vladimir 'phcoder' Serbinenko пишет:
> On Sat, Mar 25, 2017, 00:16 Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> 
>> 24.03.2017 21:38, Gailu Singh пишет:
>>> This is how it is calculated in coreboot
>>>
>>>
>> https://review.coreboot.org:4430/cgit/coreboot.git/tree/src/lib/cbfs.c?id=refs/heads/master#n268
>>>
>>> ___FMAP__COREBOOT_BASE and ___FMAP__COREBOOT_SIZE are based on values
>>> available in fmd files (depending on 8MB/16Mb coreboot).
>>>
>>>
>>> #grep -r FMAP__COREBOOT_BASE src/lib/cbfs.c: size_t fmap_top =
>>> ___FMAP__COREBOOT_BASE + ___FMAP__COREBOOT_SIZE;
>>> build/fmap_config.h:#define ___FMAP__COREBOOT_BASE 0x300800
>>>
>>> #grep -r FMAP__COREBOOT_SIZE
>>> src/soc/intel/baytrail/romstage/cache_as_ram.inc:#define CODE_CACHE_SIZE
>>>  _ALIGN_UP_POW2(___FMAP__COREBOOT_SIZE)
>>> src/lib/cbfs.c: size_t fmap_top = ___FMAP__COREBOOT_BASE +
>>> ___FMAP__COREBOOT_SIZE;
>>> build/fmap_config.h:#define ___FMAP__COREBOOT_SIZE 0xc1d800
>>>
>>> #cat src/mainboard/intel/leafhill/leafhill.16384.fmd
>>> FLASH 16M {
>>> SI_DESC@0x0 0x1000
>>> IFWI@0x1000 0x2ff000
>>> FMAP@0x300000 0x800
>>> COREBOOT(CBFS)@0x300800 0xc1d800
>>> UNIFIED_MRC_CACHE@0xf1e000 0x21000 {
>>> RECOVERY_MRC_CACHE@0x0 0x10000
>>> RW_MRC_CACHE@0x10000 0x10000
>>> RW_VAR_MRC_CACHE@0x20000 0x1000
>>> }
>>> BIOS_UNUSABLE@0xf3f000 0x40000
>>> DEVICE_EXTENSION@0xf7f000 0x7f000
>>> UNUSED_HOLE@0xfff000 0x1000
>>> }
>>>
>>>
>>
>> How does it help us? We have no idea which board grub currently runs on.
>> Do you suggest scanning the whole memory for "__FMAP__" signature?
>>
> I think it ends up at constant offset from the end of ROM
> 

But we do not know the end of ROM in general case, that is the problem.

