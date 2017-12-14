Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ePReX-0001Oz-5E
	for mharc-grub-devel@gnu.org; Thu, 14 Dec 2017 06:26:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1ePReT-0001Ob-O4
	for grub-devel@gnu.org; Thu, 14 Dec 2017 06:26:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1ePReR-00012w-30
	for grub-devel@gnu.org; Thu, 14 Dec 2017 06:26:09 -0500
Received: from mx2.suse.de ([195.135.220.15]:36878)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jgross@suse.com>) id 1ePReQ-000109-SR
	for grub-devel@gnu.org; Thu, 14 Dec 2017 06:26:07 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id D376AABB0;
	Thu, 14 Dec 2017 11:26:03 +0000 (UTC)
Subject: Re: [PATCH 0/8] xen: add pvh guest support
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
References: <20171129134650.20102-1-jgross@suse.com>
	<20171130210309.GC16962@olila.local.net-space.pl>
	<48481317-be7a-f91b-8e88-d8270eeee1eb@suse.com>
	<20171201111250.GF16962@olila.local.net-space.pl>
	<20171214111952.GH4531@olila.local.net-space.pl>
From: Juergen Gross <jgross@suse.com>
Message-ID: <3e5282dd-c819-5963-52a9-77bc18832ea5@suse.com>
Date: Thu, 14 Dec 2017 12:26:02 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
MIME-Version: 1.0
In-Reply-To: <20171214111952.GH4531@olila.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: de-DE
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
X-List-Received-Date: Thu, 14 Dec 2017 11:26:11 -0000

On 14/12/17 12:19, Daniel Kiper wrote:
> On Fri, Dec 01, 2017 at 12:12:50PM +0100, Daniel Kiper wrote:
>> On Fri, Dec 01, 2017 at 06:37:37AM +0100, Juergen Gross wrote:
>>> On 30/11/17 22:03, Daniel Kiper wrote:
>>>> On Wed, Nov 29, 2017 at 02:46:42PM +0100, Juergen Gross wrote:
>>>>> This patch series adds support for booting Linux as PVH guest.
>>>>>
>>>>> Similar to i386/xen and x86_64/xen platforms the new i386/xenpvh
>>>>> platform grub is booted as a standalone image directly by Xen.
>>>>>
>>>>> For booting Linux kernel it is using the standard linux kernel
>>>>> loader. The only modification of the linux loader is to pass the
>>>>> ACPI RSDP address via boot parameters to the kernel, as that table
>>>>> might not be located at the usual physical address just below 1MB.
>>>>>
>>>>> As the related Linux kernel patches are not yet accepted please
>>>>> wait for this to happen before applying the series.
>>>>
>>>> So, may I review the patches or should I hold on? And could you
>>>> provide a link to the "Linux kernel patches" mentioned above?
>>>
>>> Please review!
>>
>> Will do in a week or so.
> 
> Swamped by some urgent internal work. I will try to review this before
> Xmas but if it do not happen then I will do it in the first halt of
> January. Sorry for delays.

Thanks.

BTW: the Linux kernel patches have been accepted by the x86 maintainers.


Juergen

