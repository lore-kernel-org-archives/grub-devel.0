Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d6Z30-0001ZW-IC
	for mharc-grub-devel@gnu.org; Fri, 05 May 2017 04:57:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59036)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d6Z2x-0001Yt-EH
	for grub-devel@gnu.org; Fri, 05 May 2017 04:57:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d6Z2w-00039Q-Hc
	for grub-devel@gnu.org; Fri, 05 May 2017 04:57:07 -0400
Received: from mail-it0-x22f.google.com ([2607:f8b0:4001:c0b::22f]:34257)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1d6Z2w-00039M-DD
	for grub-devel@gnu.org; Fri, 05 May 2017 04:57:06 -0400
Received: by mail-it0-x22f.google.com with SMTP id 131so824936itz.1
	for <grub-devel@gnu.org>; Fri, 05 May 2017 01:57:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=KDA5F+dKjkeojkAZSjGTCvckw7DXmi5aVYcw96tyV4s=;
	b=VAbW18MHYdg6rM+OmMvZzS6a/+CL+hHJl2mznsfjmEtiuG8P6htnrvYxTHqA04aB6K
	O99n9NmXxiuuI1xbaetemU+7zarO9OFWFikwhlKS2Q/gyXmQlkxmVlrhnReeSlf6Quq8
	h3epyIuY0fovp2y5Fuufv2XuTkX1VoHGIEUrw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=KDA5F+dKjkeojkAZSjGTCvckw7DXmi5aVYcw96tyV4s=;
	b=YqG4UBLo/GblVBR/Iq8MJUfjsDzXxmIUdRhH8vMWG7RnN+wTkRsVvZpuPHBcOgAeft
	RsaR2My84IZL6FEm6ADDXDic3bgqO2ppHZb6//YgbXJfBHely6YvICpj8wUu3X8GLET6
	fP3QCSM48cp/R/O5I2XIhIfTLUHhgtZTQ7rrpqmpPI9dPhCnxvlncQIiffZgHudXkvao
	tuCiG+G1SQmaakmzkdwBs4e2qtOLAROIxUKtbiIVaX6wxVHe4F9MC5qyQmNssTITOmX2
	hFNomDDFs1lgGZTYkTA9nkCkuxs4SKQdkVKQen53XUySMAwqkNsOvegSHBCKLBchYbHL
	iDjg==
X-Gm-Message-State: AN3rC/49QEtZGKT2izPWmeCK8E4ou0f+ca8K7LtcDPpPrCpbSy1SrK1i
	4tNP5o1RGkQ/n3NXq5+TBqGKKHryBmbm
X-Received: by 10.36.60.132 with SMTP id m126mr7232092ita.113.1493974625473;
	Fri, 05 May 2017 01:57:05 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.142.137 with HTTP; Fri, 5 May 2017 01:57:05 -0700 (PDT)
In-Reply-To: <alpine.DEB.2.10.1705031346040.9240@sstabellini-ThinkPad-X260>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
	<680df766-68fa-4506-837b-48906594a6c2@citrix.com>
	<alpine.DEB.2.10.1705031346040.9240@sstabellini-ThinkPad-X260>
From: Fu Wei <fu.wei@linaro.org>
Date: Fri, 5 May 2017 16:57:05 +0800
Message-ID: <CADyBb7uqwpDZ_Fexd-Xuk1OKJMecYusrZXT1Cj-ciuPtgfrqsg@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add
	xen_boot command support for aarch64
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Daniel Kiper <dkiper@net-space.pl>, 
	The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com, 
	Vladimir Serbinenko <phcoder@gmail.com>, xen-devel@lists.xensource.com, 
	Jon Masters <jcm@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>, 
	Julien Grall <julien.grall@arm.com>, 
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c0b::22f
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
X-List-Received-Date: Fri, 05 May 2017 08:57:08 -0000

Hi Stefano,

On 4 May 2017 at 04:53, Stefano Stabellini <sstabellini@kernel.org> wrote:
> On Wed, 3 May 2017, Andrew Cooper wrote:
>> On 02/05/17 08:06, fu.wei@linaro.org wrote:
>> > From: Fu Wei <fu.wei@linaro.org>
>> >
>> > This patch adds the support of xen_boot command for aarch64:
>> >     xen_hypervisor
>> >     xen_module
>> > These two commands are only for aarch64, since it has its own protocol and
>> > commands to boot xen hypervisor and Dom0, but not multiboot.
>> >
>> > For other architectures, they are still using multiboot and module
>> > commands.
>> >
>> > Signed-off-by: Fu Wei <fu.wei@linaro.org>
>>
>> Sorry if I am jumping in late and asking awkward questions, but what is
>> special about Xen/aarch64 here?  Why is it using a non-standard entry
>> mechanism?
>
> Multiboot is not available on ARM. The boot protocol we have on ARM is
> FDT based:
>
> http://xenbits.xen.org/gitweb/?p=xen.git;a=blob;f=docs/misc/arm/device-tree/booting.txt
>
> We often refer to it as "multiboot for arm" but in fact it is not
> related to the x86 multiboot in any way.
>
> In Grub, the two protocols (multiboot and
> docs/misc/arm/device-tree/booting.txt) are kept clearly distinct
> (55A687E5.4070106@gmail.com). Hence, the need for this patch.

Exactly, great thanks for your explanation! :-)



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat

