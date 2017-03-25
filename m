Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1crfvF-0003XF-1W
	for mharc-grub-devel@gnu.org; Sat, 25 Mar 2017 03:15:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57245)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1crfvB-0003Wn-MC
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:15:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1crfv8-0006c1-Ir
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:15:33 -0400
Received: from mail-lf0-x22d.google.com ([2a00:1450:4010:c07::22d]:33052)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1crfv8-0006bx-CB
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:15:30 -0400
Received: by mail-lf0-x22d.google.com with SMTP id h125so3245726lfe.0
	for <grub-devel@gnu.org>; Sat, 25 Mar 2017 00:15:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=x/tMa/GSjIO3yhlDuSN95HWDt71Nd3Lrh6zv/cTukRk=;
	b=FE+k71QUhGqXLglPmCjAgMdyKmsMAZY+eOBk53MZe2fsY/odgLDKdmy1H1PSkRbh1U
	mFfr5Xq7EnrY+hhago4B2B1TULwlvBuBzPsgB+CNJMz+N7t4ZGSg3afHBoF93OzLLzYD
	kOZ14cNeOFVo0S6Zk6iPvq7gTiGYltDsWZoTfPjJ8sq7385Qbtr4EIqUXI2DV/o6VJSI
	ep6GDSJDN07l8haV2/nfC5H4KYckHtnyYSDM4JUvo/5ZaiGhQ/GfngeWhLdcJA74wunB
	lx01la+1DWHVq8ypWxtRZ0qZ21Nkic1QDkMpy9VJfDacEJS5X8hnJl01a+f8H8IqRu3K
	cwnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=x/tMa/GSjIO3yhlDuSN95HWDt71Nd3Lrh6zv/cTukRk=;
	b=ZDgcYKQTmi/PgWknqrLZPxLgv1lIDyFd99BFqvyE9GdNYDwsY72ijYj/7wmHbkXXLn
	XTzZWw1RMYL2mpfVI7L3RVQniW+g/7EJaFWtvHc7cN3OzuoOgqtVfcxl7WL0miv0sBbl
	xKajBoKcWfyBMUYqlywi1AJGnWEueZB34MhUCnRE2ZMWQSV+5iic3Z/xwgJIEXIvbNIC
	ioCN+pgNwvPQB24rynu+6xdLWkYENBAmVvIctVxQwmy9VytoOfEfRQsgG8/9hrbOlIAC
	BrULPBK9wTJ5Wn9FXEJl8D4+gCu5Z0jlUFzPfqlhgB0u7v2w/sVxJYCVD/yY4t8G3jhC
	+tUw==
X-Gm-Message-State: AFeK/H3bdoYgF867C71Ih8IiliIrcnF4uwCBzJqYiovh8SxLnQ9ogdGTa2zY22Iv9MJ+kw==
X-Received: by 10.25.208.11 with SMTP id h11mr6495072lfg.150.1490426128499;
	Sat, 25 Mar 2017 00:15:28 -0700 (PDT)
Received: from [192.168.1.6] (ppp109-252-90-38.pppoe.spdop.ru. [109.252.90.38])
	by smtp.gmail.com with ESMTPSA id 11sm702357ljv.67.2017.03.25.00.15.27
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 25 Mar 2017 00:15:27 -0700 (PDT)
Subject: Re: cbfsdisk not found
To: grub-devel@gnu.org
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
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
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <4ba59bb8-f123-badc-f027-b6d7afe322e1@gmail.com>
Date: Sat, 25 Mar 2017 10:15:27 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <CAOifn+1a_diBz0+2Zyjd9M1oXc7Z2JWW5tybFKSShr2+0feAQw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22d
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
X-List-Received-Date: Sat, 25 Mar 2017 07:15:35 -0000

24.03.2017 21:38, Gailu Singh пишет:
> This is how it is calculated in coreboot
> 
> https://review.coreboot.org:4430/cgit/coreboot.git/tree/src/lib/cbfs.c?id=refs/heads/master#n268
> 
> ___FMAP__COREBOOT_BASE and ___FMAP__COREBOOT_SIZE are based on values
> available in fmd files (depending on 8MB/16Mb coreboot).
> 
> 
> #grep -r FMAP__COREBOOT_BASE src/lib/cbfs.c: size_t fmap_top =
> ___FMAP__COREBOOT_BASE + ___FMAP__COREBOOT_SIZE;
> build/fmap_config.h:#define ___FMAP__COREBOOT_BASE 0x300800
> 
> #grep -r FMAP__COREBOOT_SIZE
> src/soc/intel/baytrail/romstage/cache_as_ram.inc:#define CODE_CACHE_SIZE
>  _ALIGN_UP_POW2(___FMAP__COREBOOT_SIZE)
> src/lib/cbfs.c: size_t fmap_top = ___FMAP__COREBOOT_BASE +
> ___FMAP__COREBOOT_SIZE;
> build/fmap_config.h:#define ___FMAP__COREBOOT_SIZE 0xc1d800
> 
> #cat src/mainboard/intel/leafhill/leafhill.16384.fmd
> FLASH 16M {
> SI_DESC@0x0 0x1000
> IFWI@0x1000 0x2ff000
> FMAP@0x300000 0x800
> COREBOOT(CBFS)@0x300800 0xc1d800
> UNIFIED_MRC_CACHE@0xf1e000 0x21000 {
> RECOVERY_MRC_CACHE@0x0 0x10000
> RW_MRC_CACHE@0x10000 0x10000
> RW_VAR_MRC_CACHE@0x20000 0x1000
> }
> BIOS_UNUSABLE@0xf3f000 0x40000
> DEVICE_EXTENSION@0xf7f000 0x7f000
> UNUSED_HOLE@0xfff000 0x1000
> }
> 
> 

How does it help us? We have no idea which board grub currently runs on.
Do you suggest scanning the whole memory for "__FMAP__" signature?
"
> 
> 
> 
> 
> 
> On Fri, Mar 24, 2017 at 11:12 PM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
> 
>> 24.03.2017 20:32, Gailu Singh пишет:
>>>>> Could you please reference the solution for future users with the same
>>> problem?
>>> Sure. Infect I should have detailed it without asking. Sorry for that.
>>>
>>> Solution can be referenced to following thread in coreboot mailing list
>>> that provide details of memory mapping on the board answered by Adrian
>>>
>>> https://www.coreboot.org/pipermail/coreboot/2017-March/083681.html
>>>
>>
>> Enters FMAP ... I like the
>>
>> "However, you'd have to know where the FMAP is in order to parse things"
>>
>> And how should we know this location?
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


