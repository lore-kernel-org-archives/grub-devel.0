Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbTU4-0006Wj-EC
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 12:21:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39329)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbTU2-0006WU-3g
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:21:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbTU1-0006bP-6W
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:21:22 -0400
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:35124)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fbTU0-0006ao-WC
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:21:21 -0400
Received: by mail-wm0-x242.google.com with SMTP id v3-v6so11396199wmh.0
	for <grub-devel@gnu.org>; Fri, 06 Jul 2018 09:21:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=I4MugSMsHNfe15ont1s/U8tEKNhfDTbXIF84b5W1K7k=;
	b=UgzAUuR9wD5HmQ7N8eh1qfVibCwmWuvU7bJjkaxMD2bYIWCtUfyD+zfTeMnv9y+4WH
	rft864sXDsCUWNr40ELaVEPWBgOCNDhdLTPt6t3cjaHmum3PflA4ktHrcInHxo536Kom
	EbOY3NkIHRw6pynMq/M0qzNc6LmDEk6+zkcPw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=I4MugSMsHNfe15ont1s/U8tEKNhfDTbXIF84b5W1K7k=;
	b=e8b6zxAg/247wLUBkn4zH7DPNDvFI9q2j1pJmI36Qzadpy3gAxG/2jUmBBn7ESt3WI
	folYoFRkOJo1aRxtORYiQXmDOTdScYk03lGOhhspwH0yuietDro8vq7Bl4Dsr5abCB2X
	mE2XR2dJJAAQCmeWJtE1G9oog/32LHDWFTfJzsS0fjOtld47MSIAh+pNnsvKsri7NecI
	Wbnj0UuXz+MXVf2dvJoqRBYMugKm1L4OhWAwL/cnEJZzQ+HR6rN3ooxgzJGS6ZSG95cs
	3Ze2b84K/+E6eziSQDgdt2CfYjhp6ASCsVyd82D+aXe5CLfnTQnRwLh8+rT07lWSk+Gu
	NVXw==
X-Gm-Message-State: APt69E1meylA2TbWiYSaaxOd2iRC1GwD0Pa5pMNM+IrxlFFtU6EbjgLf
	UYNYODZGj6XQFbG5MYFPbm9kBA==
X-Google-Smtp-Source: AAOMgpdzj/eILlj5sZl5wsfnitlXqP8jXr9PhvUXjGSod9yTNtu95ionlaCfo5belGFDEYFtWke3Pw==
X-Received: by 2002:a1c:818e:: with SMTP id
	c136-v6mr7192620wmd.107.1530894079694; 
	Fri, 06 Jul 2018 09:21:19 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	i4-v6sm6636671wrq.28.2018.07.06.09.21.18
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 06 Jul 2018 09:21:18 -0700 (PDT)
Date: Fri, 6 Jul 2018 17:21:17 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 1/6] efi: add central copy of grub_efi_find_mmap_size
Message-ID: <20180706162117.xljs52leaozqq3km@bivouac.eciton.net>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-2-leif.lindholm@linaro.org>
	<20180706150045.GM26572@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180706150045.GM26572@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::242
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
X-List-Received-Date: Fri, 06 Jul 2018 16:21:23 -0000

On Fri, Jul 06, 2018 at 05:00:45PM +0200, Daniel Kiper wrote:
> On Wed, Jun 27, 2018 at 06:17:15PM +0100, Leif Lindholm wrote:
> > There are several implementations of this function in the tree.
> > Add a central version in grub-core/efi/mm.c.
> 
> I am happy with the code itself but I am not sure why you are
> not replacing these "several implementations of this function"
> in the existing code. I would like to see a patch which does that.

I am happy to submit further cleanup patches once this set gets in,
but this is a fundamental change in behaviour compared to those other
bits of code (which I do not exercise or use). It is also a
fundamental change in behaviour compared to the previous version
submitted. I feel a temporary duplication minimises risk of further
disruption.

Best Regards,

Leif

