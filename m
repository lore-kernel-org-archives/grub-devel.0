Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eg9ZP-0002ay-94
	for mharc-grub-devel@gnu.org; Mon, 29 Jan 2018 08:33:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32947)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1eg9ZK-0002ZI-Qh
	for grub-devel@gnu.org; Mon, 29 Jan 2018 08:33:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1eg9ZG-0008Dq-1K
	for grub-devel@gnu.org; Mon, 29 Jan 2018 08:33:54 -0500
Received: from mx2.suse.de ([195.135.220.15]:46356)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jgross@suse.com>) id 1eg9ZF-0008D0-Nm
	for grub-devel@gnu.org; Mon, 29 Jan 2018 08:33:49 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 8CB9BAAB5;
	Mon, 29 Jan 2018 13:33:47 +0000 (UTC)
Subject: Re: [PATCH 0/8] xen: add pvh guest support
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
References: <20171129134650.20102-1-jgross@suse.com>
	<20171130210309.GC16962@olila.local.net-space.pl>
	<48481317-be7a-f91b-8e88-d8270eeee1eb@suse.com>
	<20171201111250.GF16962@olila.local.net-space.pl>
	<20171214111952.GH4531@olila.local.net-space.pl>
	<3e5282dd-c819-5963-52a9-77bc18832ea5@suse.com>
	<20171214113237.GJ4531@olila.local.net-space.pl>
	<f18b85e9-5bfd-8e6a-f939-46f20cf25d95@suse.com>
	<20180129121549.GG16863@olila.local.net-space.pl>
From: Juergen Gross <jgross@suse.com>
Message-ID: <956e1493-f8cb-8587-0a03-6e4346579593@suse.com>
Date: Mon, 29 Jan 2018 14:33:46 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <20180129121549.GG16863@olila.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Mon, 29 Jan 2018 13:33:56 -0000

On 29/01/18 13:15, Daniel Kiper wrote:
> On Thu, Dec 14, 2017 at 12:44:36PM +0100, Juergen Gross wrote:
>> On 14/12/17 12:32, Daniel Kiper wrote:
>>> On Thu, Dec 14, 2017 at 12:26:02PM +0100, Juergen Gross wrote:
>>>> On 14/12/17 12:19, Daniel Kiper wrote:
>>>>> On Fri, Dec 01, 2017 at 12:12:50PM +0100, Daniel Kiper wrote:
>>>>>> On Fri, Dec 01, 2017 at 06:37:37AM +0100, Juergen Gross wrote:
>>>>>>> On 30/11/17 22:03, Daniel Kiper wrote:
>>>>>>>> On Wed, Nov 29, 2017 at 02:46:42PM +0100, Juergen Gross wrote:
>>>>>>>>> This patch series adds support for booting Linux as PVH guest.
>>>>>>>>>
>>>>>>>>> Similar to i386/xen and x86_64/xen platforms the new i386/xenpvh
>>>>>>>>> platform grub is booted as a standalone image directly by Xen.
>>>>>>>>>
>>>>>>>>> For booting Linux kernel it is using the standard linux kernel
>>>>>>>>> loader. The only modification of the linux loader is to pass the
>>>>>>>>> ACPI RSDP address via boot parameters to the kernel, as that table
>>>>>>>>> might not be located at the usual physical address just below 1MB.
>>>>>>>>>
>>>>>>>>> As the related Linux kernel patches are not yet accepted please
>>>>>>>>> wait for this to happen before applying the series.
>>>>>>>>
>>>>>>>> So, may I review the patches or should I hold on? And could you
>>>>>>>> provide a link to the "Linux kernel patches" mentioned above?
>>>>>>>
>>>>>>> Please review!
>>>>>>
>>>>>> Will do in a week or so.
>>>>>
>>>>> Swamped by some urgent internal work. I will try to review this before
>>>>> Xmas but if it do not happen then I will do it in the first halt of
>>>>> January. Sorry for delays.
>>>>
>>>> Thanks.
>>>>
>>>> BTW: the Linux kernel patches have been accepted by the x86 maintainers.
>>>
>>> Perfect! Could you send me their commit ids?
>>
>> Right now they are in the tip tree in the x86/boot branch:
>>
>> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/boot
>>
>> Commit-Ids are:
>> 2f74cbf947f45fa082dda8eac1a1f1299a372f49
>> 0c89cf36424f7c1177de8a5712514d7cc2eb369f
>> 88750a6c33f813b815516990f01fb5ee488c477e
>> 930ba49b2ce7b09a5eddc21385fd944ba6b4e829
> 
> My schedule was completely destroyed by many unexpected work and family
> issues. It looks that I am recovering slowly. I am going to take a look
> at the patches in a week or two. Should I review these ones or are you
> going to post something new?

There is only one issue which has to be fixed: passing on the RSDP
address to the kernel will require some more work, as extending struct
linux_kernel_header won't be so easy (multiple distros seem to have
shipped a grub2 with some patches clobbering the data directly after
that struct in the kernel). So patch 2 will be a little bit more
complicated due to the need to pass the interface version known by
grub2 back to the kernel.

I'm not sure when I'll be able to do that work, as Meltdown has led
to quite some work on my side. :-(

For all other patches I'm not aware of any modifications needed.


Juergen

