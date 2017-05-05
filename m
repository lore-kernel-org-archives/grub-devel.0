Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d6aCz-0001LU-BL
	for mharc-grub-devel@gnu.org; Fri, 05 May 2017 06:11:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46592)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1d6aCx-0001KG-8I
	for grub-devel@gnu.org; Fri, 05 May 2017 06:11:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1d6aCt-0005AF-7x
	for grub-devel@gnu.org; Fri, 05 May 2017 06:11:31 -0400
Received: from foss.arm.com ([217.140.101.70]:56820)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1d6aCt-00058F-1k
	for grub-devel@gnu.org; Fri, 05 May 2017 06:11:27 -0400
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D832B142F;
	Fri,  5 May 2017 03:11:24 -0700 (PDT)
Received: from [10.1.206.53] (e108454-lin.cambridge.arm.com [10.1.206.53])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 282B63F23B;
	Fri,  5 May 2017 03:11:23 -0700 (PDT)
Subject: Re: [Xen-devel] [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add
	xen_boot command support for aarch64
To: Andrew Cooper <andrew.cooper3@citrix.com>, Fu Wei <fu.wei@linaro.org>,
	Stefano Stabellini <sstabellini@kernel.org>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
	<680df766-68fa-4506-837b-48906594a6c2@citrix.com>
	<alpine.DEB.2.10.1705031346040.9240@sstabellini-ThinkPad-X260>
	<CADyBb7uqwpDZ_Fexd-Xuk1OKJMecYusrZXT1Cj-ciuPtgfrqsg@mail.gmail.com>
	<a510a4b0-c7d4-7a50-18b6-a170e1e208cc@citrix.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com, 
	Vladimir Serbinenko <phcoder@gmail.com>, xen-devel@lists.xensource.com, 
	Jon Masters <jcm@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>, 
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>
From: Julien Grall <julien.grall@arm.com>
Message-ID: <951d5cfa-c880-95b5-fa20-57fa7ad5635b@arm.com>
Date: Fri, 5 May 2017 11:11:21 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <a510a4b0-c7d4-7a50-18b6-a170e1e208cc@citrix.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 217.140.101.70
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
X-List-Received-Date: Fri, 05 May 2017 10:11:32 -0000

Hi Andrew,

On 05/05/17 10:01, Andrew Cooper wrote:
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

Not really, Xen is using the Linux boot protocol. It does not allow to 
pass multiple modules. The multiboot used by x86 does not support ARM 
(see [1]) and hence not supported by any bootloaders existing on ARM.

The "multiboot for ARM" has been designed to be generic enough to be 
used by anyone (see [2]). And the original intention was to use "module" 
in grub.cfg. I don't know why we did this change.

>
> It is unfortunate that this wasn't reviewed sensibly at the time (and
> implemented in a project-neutral way), but it looks like the time to fix
> that properly has long since passed.

The bindings are project neutral. Only the commands in grub are not 
neutral, I cannot find why it is not.

Cheers,

[1] https://www.gnu.org/software/grub/manual/multiboot/multiboot.html
[2] 
https://wiki.xen.org/wiki/Xen_ARM_with_Virtualization_Extensions/Multiboot

-- 
Julien Grall

