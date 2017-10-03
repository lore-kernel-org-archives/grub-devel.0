Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dzMbe-00055y-Db
	for mharc-grub-devel@gnu.org; Tue, 03 Oct 2017 08:47:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51286)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <boris.ostrovsky@oracle.com>) id 1dzMbc-00055b-0c
	for grub-devel@gnu.org; Tue, 03 Oct 2017 08:47:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <boris.ostrovsky@oracle.com>) id 1dzMbY-0007AL-Tq
	for grub-devel@gnu.org; Tue, 03 Oct 2017 08:47:24 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:24308)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <boris.ostrovsky@oracle.com>)
	id 1dzMbY-00073m-KQ
	for grub-devel@gnu.org; Tue, 03 Oct 2017 08:47:20 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v93ClFr7019988
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 3 Oct 2017 12:47:16 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v93ClF0k003300
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 3 Oct 2017 12:47:15 GMT
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v93ClE8e025857;
	Tue, 3 Oct 2017 12:47:14 GMT
Received: from [10.154.100.49] (/10.154.100.49)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 03 Oct 2017 05:47:14 -0700
Subject: Re: [Xen-devel] Xen PVH support in grub2
To: =?UTF-8?Q?Roger_Pau_Monn=c3=a9?= <roger.pau@citrix.com>
Cc: Juergen Gross <jgross@suse.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	xen-devel <xen-devel@lists.xenproject.org>
References: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
	<20170929152439.iibhzqtwfmqi4yx2@dhcp-3-128.uk.xensource.com>
	<230ef18e-6739-58c6-1f95-b04e7245beaf@suse.com>
	<20170929155104.45wv3c7civz6uif6@dhcp-3-128.uk.xensource.com>
	<74f11822-4471-9462-ae84-ee57fe216ffc@oracle.com>
	<20170929170714.gmejwoww3ybecman@dhcp-3-128.uk.xensource.com>
	<2d6e2b3a-4750-98a1-85a0-10b690a1b060@oracle.com>
	<20171003085658.4jftgr3jumck566v@MacBook-Pro-de-Roger.local>
From: Boris Ostrovsky <boris.ostrovsky@oracle.com>
Message-ID: <4fae169f-9092-947d-4777-30013426ce5c@oracle.com>
Date: Tue, 3 Oct 2017 08:47:04 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <20171003085658.4jftgr3jumck566v@MacBook-Pro-de-Roger.local>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
X-Source-IP: userv0022.oracle.com [156.151.31.74]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp1040.oracle.com id
	v93ClFr7019988
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Tue, 03 Oct 2017 12:47:25 -0000



On 10/03/2017 04:56 AM, Roger Pau Monn=C3=A9 wrote:
> On Fri, Sep 29, 2017 at 05:22:25PM +0000, Boris Ostrovsky wrote:
>> On 09/29/2017 01:07 PM, Roger Pau Monn=C3=A9 wrote:
>>> On Fri, Sep 29, 2017 at 05:02:48PM +0000, Boris Ostrovsky wrote:
>>>> On 09/29/2017 11:51 AM, Roger Pau Monn=C3=A9 wrote:
>>>>> On Fri, Sep 29, 2017 at 03:33:58PM +0000, Juergen Gross wrote:
>>>>>> On 29/09/17 17:24, Roger Pau Monn=C3=A9 wrote:
>>>>>>> On Fri, Sep 29, 2017 at 02:46:53PM +0000, Juergen Gross wrote:
>>>>>>> Then, I also wonder whether it would make sense for this grub to =
load
>>>>>>> the kernel using the PVH entry point or the native entry point. W=
ould
>>>>>>> it be possible to boot a Linux kernel up to the point where cpuid=
 can
>>>>>>> be used inside of a PVH container?
>>>>>> I don't think today's Linux allows that. This has been discussed
>>>>>> very thoroughly at the time Boris added PVH V2 support to the kern=
el.
>>>>> OK, I'm not going to insist on that, but my plans for FreeBSD is to
>>>>> make the native entry point capable of booting inside of a PVH
>>>>> container up to the point where cpuid (or whatever method) can be u=
sed
>>>>> to detect the environment.
>>>>>
>>>>> Do you recall what's preventing the native entry point from booting
>>>>> inside of a PVH container? If certain emulated devices not present =
are
>>>>> needed at early boot we could look into either replacing them with
>>>>> other options available inside of a PVH container, or as a last res=
ort
>>>>> making them available on a PVH container.
>>>> Very much IIRC one of the reasons was the fact that zeropage
>>>> (bootparams) needed to be properly formatted. And the hypercall page
>>>> needs to be set up.
>>> But in this case bootparams is going to be setup by grub, so it shoul=
d
>>> be fine (just like it's done on bare metal).
>> Yes, I think so.
>>
>>> Couldn't the hypercall page be setup at some point during early boot?
>>> Not sure if setting it up at the same point HVM does would be fine fo=
r
>>> PVH?
>> Probably --- I think the only reason we set it early is because we nee=
d
>> to call XENMEM_memory_map to set bootparams. One other thing I noticed
>> is that we need to set acpi_irq_model before hypervisor is discovered
>> (can't remember why) but I suppose this can be worked around.
>>
>> Having said that --- since for direct boot we still need to go via
>> PVH-specific entry point I am not sure how much we will gain by having
>> grub avoid it.
> Being able to boot inside of a PVH container using the native entry
> point would prevent us from having to add PVH loader specific code to
> each firmware we plan to support in PVH mode.
>
> If Linux must be started using the PVH entry point in order to run
> inside of a PVH container, it means we would have to add a PVH loader
> to OVFM and grub at least.
>
> OTOH if Linux is capable of booting from the native entry point inside
> of a PVH container, we would only have to port OVMF and grub in order
> to work inside of a PVH container, leaving the rest of the logic
> untouched.

Right, I understand that. I was simply trying to say that PVH-specific=20
entry point is likely to stay for us to continue booting PVH guests=20
directly.

-boris

-boris

