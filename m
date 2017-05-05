Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d6afr-0004te-9P
	for mharc-grub-devel@gnu.org; Fri, 05 May 2017 06:41:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53594)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d6afo-0004rD-Ic
	for grub-devel@gnu.org; Fri, 05 May 2017 06:41:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d6afn-0008B4-1S
	for grub-devel@gnu.org; Fri, 05 May 2017 06:41:20 -0400
Received: from mail-it0-x22d.google.com ([2607:f8b0:4001:c0b::22d]:33590)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1d6afm-0008Ax-T3
	for grub-devel@gnu.org; Fri, 05 May 2017 06:41:18 -0400
Received: by mail-it0-x22d.google.com with SMTP id w68so1195160itc.0
	for <grub-devel@gnu.org>; Fri, 05 May 2017 03:41:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=Ib5XGQAE1dihQEd1CRJOqV8D6WESjMuwpM1j2jPNnIM=;
	b=AQWHO666nwTWfDLJRqdo+ynjgIPKy5cMR/DJi/GRQzUguoVeZuIp7MSyoQi0Y9uq8O
	TvYpyAQproZNZgFuBF8wB0WfcYz7KRlCDnwA1/voAiI7vL9EZGlDMcLHA6HhE7GCv4Mo
	trarcnzD861053WdEQH7lWdTTXpLp6oay2XAE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=Ib5XGQAE1dihQEd1CRJOqV8D6WESjMuwpM1j2jPNnIM=;
	b=RU1XIwC+yYFlNH4NBqle+huOGxW3yg81UI0Q50tmSwLWwoB+jFyO6UXjKTsO1eSd/v
	5IYz4smtt/CiGQvmrs8ucasrBH/YYtQOuUH8ExtE5DzvFZYwiItg8ESNttAtZTKWxmYi
	PY8UD0/m6KSf661sWPYdDJ/FwvcbwYJE08eR49xuM602ijRuqHRZfRQjlWmfrJ04A92W
	uwNn3tCDIAA+ngyGVsQj3e8ggJlA0ta6ZogsnN1JIbLD7SHqWJrRRECWUkzG1VAxEBZ3
	sma1YtLHxwF68Teqo3Ph/6Gr3r7FePzwTYD8WWCRfdM/jonXEnpuKaxQ++N//DbIt81M
	y5gg==
X-Gm-Message-State: AN3rC/4Obkd44WixAhdIizGUZxhzewzodzj6wYt5VQDxE+FhPNBYxPyX
	lOCf+pA0Lq5nnxwKX8rrPAoBt1XcoXJV
X-Received: by 10.36.172.106 with SMTP id m42mr7750242iti.82.1493980878012;
	Fri, 05 May 2017 03:41:18 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.142.137 with HTTP; Fri, 5 May 2017 03:41:17 -0700 (PDT)
In-Reply-To: <951d5cfa-c880-95b5-fa20-57fa7ad5635b@arm.com>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
	<680df766-68fa-4506-837b-48906594a6c2@citrix.com>
	<alpine.DEB.2.10.1705031346040.9240@sstabellini-ThinkPad-X260>
	<CADyBb7uqwpDZ_Fexd-Xuk1OKJMecYusrZXT1Cj-ciuPtgfrqsg@mail.gmail.com>
	<a510a4b0-c7d4-7a50-18b6-a170e1e208cc@citrix.com>
	<951d5cfa-c880-95b5-fa20-57fa7ad5635b@arm.com>
From: Fu Wei <fu.wei@linaro.org>
Date: Fri, 5 May 2017 18:41:17 +0800
Message-ID: <CADyBb7tg9q=oHW6obDE22bRjvVJ+71oQDF3R49pchUMgQ-tOWQ@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add
	xen_boot command support for aarch64
To: Julien Grall <julien.grall@arm.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Stefano Stabellini <sstabellini@kernel.org>, 
	Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com, 
	Vladimir Serbinenko <phcoder@gmail.com>, xen-devel@lists.xensource.com, 
	Jon Masters <jcm@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>, 
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::22d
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
X-List-Received-Date: Fri, 05 May 2017 10:41:22 -0000

Hi Julien,

On 5 May 2017 at 18:11, Julien Grall <julien.grall@arm.com> wrote:
> Hi Andrew,
>
>
> On 05/05/17 10:01, Andrew Cooper wrote:
>>
>> On 05/05/17 09:57, Fu Wei wrote:
>>>
>>> Hi Stefano,
>>>
>>> On 4 May 2017 at 04:53, Stefano Stabellini <sstabellini@kernel.org>
>>> wrote:
>>>>
>>>> On Wed, 3 May 2017, Andrew Cooper wrote:
>>>>>
>>>>> On 02/05/17 08:06, fu.wei@linaro.org wrote:
>>>>>>
>>>>>> From: Fu Wei <fu.wei@linaro.org>
>>>>>>
>>>>>> This patch adds the support of xen_boot command for aarch64:
>>>>>>     xen_hypervisor
>>>>>>     xen_module
>>>>>> These two commands are only for aarch64, since it has its own protocol
>>>>>> and
>>>>>> commands to boot xen hypervisor and Dom0, but not multiboot.
>>>>>>
>>>>>> For other architectures, they are still using multiboot and module
>>>>>> commands.
>>>>>>
>>>>>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>>>>>
>>>>> Sorry if I am jumping in late and asking awkward questions, but what is
>>>>> special about Xen/aarch64 here?  Why is it using a non-standard entry
>>>>> mechanism?
>>>>
>>>> Multiboot is not available on ARM. The boot protocol we have on ARM is
>>>> FDT based:
>>>>
>>>>
>>>> http://xenbits.xen.org/gitweb/?p=xen.git;a=blob;f=docs/misc/arm/device-tree/booting.txt
>>>>
>>>> We often refer to it as "multiboot for arm" but in fact it is not
>>>> related to the x86 multiboot in any way.
>>>>
>>>> In Grub, the two protocols (multiboot and
>>>> docs/misc/arm/device-tree/booting.txt) are kept clearly distinct
>>>> (55A687E5.4070106@gmail.com). Hence, the need for this patch.
>>>
>>> Exactly, great thanks for your explanation! :-)
>>
>>
>> So it really is an entirely custom Xen booting protocol.
>
>
> Not really, Xen is using the Linux boot protocol. It does not allow to pass
> multiple modules. The multiboot used by x86 does not support ARM (see [1])
> and hence not supported by any bootloaders existing on ARM.
>
> The "multiboot for ARM" has been designed to be generic enough to be used by
> anyone (see [2]). And the original intention was to use "module" in
> grub.cfg. I don't know why we did this change.

yes, in the early patchset, I used multiboot and module command name,
But since the protocol we are using is not a real multiboot, so I
followed the suggestion (using xen_hypervisor and xen_module) to do
this change.

We don't want to confuse people. "module" is a command in the real
multiboot module.
if we don't use the real multiboot protocol, we avoid re-using its commands.

>
>>
>> It is unfortunate that this wasn't reviewed sensibly at the time (and
>> implemented in a project-neutral way), but it looks like the time to fix
>> that properly has long since passed.
>
>
> The bindings are project neutral. Only the commands in grub are not neutral,
> I cannot find why it is not.
>
> Cheers,
>
> [1] https://www.gnu.org/software/grub/manual/multiboot/multiboot.html
> [2]
> https://wiki.xen.org/wiki/Xen_ARM_with_Virtualization_Extensions/Multiboot
>
> --
> Julien Grall



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat

