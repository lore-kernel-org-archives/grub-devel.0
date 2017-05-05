Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d6ZUo-0001jN-Vl
	for mharc-grub-devel@gnu.org; Fri, 05 May 2017 05:25:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36575)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d6ZUm-0001iC-HB
	for grub-devel@gnu.org; Fri, 05 May 2017 05:25:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d6ZUl-0006IU-Fe
	for grub-devel@gnu.org; Fri, 05 May 2017 05:25:52 -0400
Received: from mail-io0-x235.google.com ([2607:f8b0:4001:c06::235]:33111)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1d6ZUl-0006I7-9o
	for grub-devel@gnu.org; Fri, 05 May 2017 05:25:51 -0400
Received: by mail-io0-x235.google.com with SMTP id p24so809009ioi.0
	for <grub-devel@gnu.org>; Fri, 05 May 2017 02:25:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=D/lIeAOwMzGrSfkqoXpfjBMd2rhuXfiI+bZqDHC3GTA=;
	b=ISgNYRvvIh2QbfcMoT1cBU80tcY6P/CQvS3CUciHlNrYuyy+O4ZFn1WHJA4ZP6Mcn2
	CUQ2gYm5nMgAqh1XqivZNpCmPOgV2ru4QSTDg8CFPA4nWmDMUJiYsCbLQDeFNjPZjSqS
	N6Dicas1MIzsBkxC0nk4FXtsyBeJVM+ggEIZg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=D/lIeAOwMzGrSfkqoXpfjBMd2rhuXfiI+bZqDHC3GTA=;
	b=QtvlOm9zfL0QAgkJ+dcZqcvlHnWNozPRGCAtJ94+XMpIef6izNHmlyHP/R4NCW4VWq
	jCHbYx0FcGvAaFw6d1OI+8PGcKLgb+XiYL/Tlh89U4CIWpBG4W46c7sUMHcMx+Q/nPfr
	xgcs5vhiEUY53wEgnOh/eIdO7oS3rRn6NTChRGndE6qbTQY8zD+rV9Q2fV7Ev5BCV4X1
	f4yILMHC/ykXbjAnrliuwypJsD7YHCAEosn+eKyNWDj0olW1YnE74eDHgi8iXZWqPFth
	SrIXPh3f4l1uJiTQNgOflmnyJTlGhr3TWx0EtMekSPLtaGGWU3kH2sZoGl1Gfd+9APqt
	uPvA==
X-Gm-Message-State: AN3rC/64p6WXzPgoy/u0R8B3A+AaeW5UODV9NaDblxOAYlgIAUq27MwA
	IZXhtJm/ET8J0P0vk0oc3A1nNFKiU3uN
X-Received: by 10.107.19.90 with SMTP id b87mr44248263ioj.7.1493976350469;
	Fri, 05 May 2017 02:25:50 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.142.137 with HTTP; Fri, 5 May 2017 02:25:50 -0700 (PDT)
In-Reply-To: <a510a4b0-c7d4-7a50-18b6-a170e1e208cc@citrix.com>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
	<680df766-68fa-4506-837b-48906594a6c2@citrix.com>
	<alpine.DEB.2.10.1705031346040.9240@sstabellini-ThinkPad-X260>
	<CADyBb7uqwpDZ_Fexd-Xuk1OKJMecYusrZXT1Cj-ciuPtgfrqsg@mail.gmail.com>
	<a510a4b0-c7d4-7a50-18b6-a170e1e208cc@citrix.com>
From: Fu Wei <fu.wei@linaro.org>
Date: Fri, 5 May 2017 17:25:50 +0800
Message-ID: <CADyBb7sKzp2gAM4T5sCX2YWxN4Aij9YmcT6LrWfxQXaRJmyD4Q@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add
	xen_boot command support for aarch64
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Daniel Kiper <dkiper@net-space.pl>, 
	The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com, 
	Vladimir Serbinenko <phcoder@gmail.com>, xen-devel@lists.xensource.com, 
	Jon Masters <jcm@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>, 
	Julien Grall <julien.grall@arm.com>, 
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::235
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
X-List-Received-Date: Fri, 05 May 2017 09:25:53 -0000

Hi Andrew,

On 5 May 2017 at 17:01, Andrew Cooper <andrew.cooper3@citrix.com> wrote:
> On 05/05/17 09:57, Fu Wei wrote:
>> Hi Stefano,
>>
>> On 4 May 2017 at 04:53, Stefano Stabellini <sstabellini@kernel.org> wrote:
>>> On Wed, 3 May 2017, Andrew Cooper wrote:
>>>> On 02/05/17 08:06, fu.wei@linaro.org wrote:
>>>>> From: Fu Wei <fu.wei@linaro.org>
>>>>>
>>>>> This patch adds the support of xen_boot command for aarch64:
>>>>>     xen_hypervisor
>>>>>     xen_module
>>>>> These two commands are only for aarch64, since it has its own protocol and
>>>>> commands to boot xen hypervisor and Dom0, but not multiboot.
>>>>>
>>>>> For other architectures, they are still using multiboot and module
>>>>> commands.
>>>>>
>>>>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>>>> Sorry if I am jumping in late and asking awkward questions, but what is
>>>> special about Xen/aarch64 here?  Why is it using a non-standard entry
>>>> mechanism?
>>> Multiboot is not available on ARM. The boot protocol we have on ARM is
>>> FDT based:
>>>
>>> http://xenbits.xen.org/gitweb/?p=xen.git;a=blob;f=docs/misc/arm/device-tree/booting.txt
>>>
>>> We often refer to it as "multiboot for arm" but in fact it is not
>>> related to the x86 multiboot in any way.
>>>
>>> In Grub, the two protocols (multiboot and
>>> docs/misc/arm/device-tree/booting.txt) are kept clearly distinct
>>> (55A687E5.4070106@gmail.com). Hence, the need for this patch.
>> Exactly, great thanks for your explanation! :-)
>
> So it really is an entirely custom Xen booting protocol.

Yes, it is.

>
> It is unfortunate that this wasn't reviewed sensibly at the time (and
> implemented in a project-neutral way), but it looks like the time to fix
> that properly has long since passed.

I guess the reason Xen use an entirely custom(lightweight) booting
protocol on aarch64 is that the multiboot maybe a little "heavy" for
aarch64.

>
> ~Andrew



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat

