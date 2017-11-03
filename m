Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eAdb5-0006nr-Fo
	for mharc-grub-devel@gnu.org; Fri, 03 Nov 2017 11:09:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60311)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <boris.ostrovsky@oracle.com>) id 1eAdb3-0006lk-Hk
	for grub-devel@gnu.org; Fri, 03 Nov 2017 11:09:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <boris.ostrovsky@oracle.com>) id 1eAdb0-0007RY-Bq
	for grub-devel@gnu.org; Fri, 03 Nov 2017 11:09:25 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:35631)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <boris.ostrovsky@oracle.com>)
	id 1eAdb0-0007R7-31
	for grub-devel@gnu.org; Fri, 03 Nov 2017 11:09:22 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vA3F9HFg018611
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 3 Nov 2017 15:09:18 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id vA3F9G6S008489
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 3 Nov 2017 15:09:17 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id vA3F9GXX025335;
	Fri, 3 Nov 2017 15:09:16 GMT
Received: from dhcp-burlington7-2nd-B-east-10-152-55-162.usdhcp.oraclecorp.com
	(/10.152.32.65) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 03 Nov 2017 08:09:15 -0700
Subject: Re: [Xen-devel] Xen PVH support in grub2
To: Juergen Gross <jgross@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=c3=a9?=
	<roger.pau@citrix.com>
References: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
	<20170929152439.iibhzqtwfmqi4yx2@dhcp-3-128.uk.xensource.com>
	<230ef18e-6739-58c6-1f95-b04e7245beaf@suse.com>
	<20170929155104.45wv3c7civz6uif6@dhcp-3-128.uk.xensource.com>
	<fd4dc0be-57a3-6548-b111-7d3b324f39d3@suse.com>
	<20171103121750.jztbuimjjt34efk6@dhcp-3-128.uk.xensource.com>
	<7d4ea582-e936-35bf-fadb-58e11b1315ee@suse.com>
	<20171103140722.lrlokgese4mttojs@dhcp-3-128.uk.xensource.com>
	<ce48c908-2dfc-828e-7074-d1dbdff44688@suse.com>
	<e7160afa-36d5-cb23-c54e-613ea167c52d@oracle.com>
	<25996301-31b8-a9d9-90d0-5221292801c4@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	xen-devel <xen-devel@lists.xenproject.org>
From: Boris Ostrovsky <boris.ostrovsky@oracle.com>
Message-ID: <92edc5f4-3ab0-1010-0a7d-b27b78f8eb6b@oracle.com>
Date: Fri, 3 Nov 2017 11:10:47 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <25996301-31b8-a9d9-90d0-5221292801c4@suse.com>
Content-Type: text/plain; charset=utf-8
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp1040.oracle.com id
	vA3F9HFg018611
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Fri, 03 Nov 2017 15:09:26 -0000

On 11/03/2017 10:59 AM, Juergen Gross wrote:
> On 03/11/17 15:36, Boris Ostrovsky wrote:
>> On 11/03/2017 10:24 AM, Juergen Gross wrote:
>>> On 03/11/17 15:07, Roger Pau Monn=C3=A9 wrote:
>>>> On Fri, Nov 03, 2017 at 01:50:11PM +0100, Juergen Gross wrote:
>>>>> On 03/11/17 13:17, Roger Pau Monn=C3=A9 wrote:
>>>>>> On Fri, Nov 03, 2017 at 01:00:46PM +0100, Juergen Gross wrote:
>>>>>>> On 29/09/17 17:51, Roger Pau Monn=C3=A9 wrote:
>>>>>>>> On Fri, Sep 29, 2017 at 03:33:58PM +0000, Juergen Gross wrote:
>>>>>>>>> On 29/09/17 17:24, Roger Pau Monn=C3=A9 wrote:
>>>>>>>>>> On Fri, Sep 29, 2017 at 02:46:53PM +0000, Juergen Gross wrote:
>>>>>>>>>> Then, I also wonder whether it would make sense for this grub =
to load
>>>>>>>>>> the kernel using the PVH entry point or the native entry point=
. Would
>>>>>>>>>> it be possible to boot a Linux kernel up to the point where cp=
uid can
>>>>>>>>>> be used inside of a PVH container?
>>>>>>>>> I don't think today's Linux allows that. This has been discusse=
d
>>>>>>>>> very thoroughly at the time Boris added PVH V2 support to the k=
ernel.
>>>>>>>> OK, I'm not going to insist on that, but my plans for FreeBSD is=
 to
>>>>>>>> make the native entry point capable of booting inside of a PVH
>>>>>>>> container up to the point where cpuid (or whatever method) can b=
e used
>>>>>>>> to detect the environment.
>>>>>>> Looking more thoroughly into the Linux boot code I think this cou=
ld
>>>>>>> work for Linux, too. But only if we can tell PVH from HVM in the =
guest.
>>>>>>> How would you do that in FreeBSD? Via flags in the boot params? T=
his
>>>>>>> would the have to be done in the boot loader (e.g. grub or OVMF).
>>>>>> My plan was not to differentiate between HVM and PVH, but rather t=
o
>>>>>> make use of the ACPI information in order to decide which devices =
are
>>>>>> available and which are not inside of a PVH guest.
>>>>>>
>>>>>> For example in the FADT "IA-PC Boot Architecture Flags" field for =
PVH
>>>>>> we already set "VGA Not Present" and "CMOS RTC Not Present". There
>>>>>> might be other flags/fields that must be set, but I would like to
>>>>>> avoid having a CPUID bit or similar saying "PVH", because then Xen
>>>>>> will be tied to always providing the same set of devices in PVH
>>>>>> containers.
>>>>> Why? This would depend on the semantics tied to the flag. It could =
just
>>>>> mean "don't assume availability of legacy stuff" (e.g. BIOS calls).
>>>>>
>>>>> Linux would have a problem with the ACPI approach as it would try B=
IOS
>>>>> calls way before it is initializing its ACPI handling. So in Linux =
I'd
>>>>> need another way to tell I'm running in PVH mode, e.g. a "no legacy=
"
>>>>> bit in the Xen HVM cpuid leaf.
>>>> If you are booted from the PVH entry point, there's no BIOS or UEFI
>>>> (ie: no firmware), if you are booted from the BIOS entry point there=
's
>>>> a BIOS and the same applies to UEFI. How does Linux differentiate
>>>> whether it's booted from BIOS or UEFI?
>>> They use different entries.
>> In fact, we had a discussion with Matt Fleming (Linux EFI maintainer) =
to
>> see if we can use EFI entry point to also be able to boot PVH guest bu=
t
>> found some issues with that approach, which is why we ended up with a
>> dedicated PVH entry point.
>>
>> I am curious though, Juergen --- what do we need besides zeropage to
>> allow us to boot PVH from startup_64?
> Oh, you are right. I managed to get lost in the early boot paths.
>
> Only setting up the hyperpage seems to be missing, but this should be
> doable. And setting xen_pvh, of course.

That last part was actually my question --- do we need to have xen_pvh
set before we get to xen-specific code for the first time (which I think
is init_hypervisor_platform()) from startup_64?

Because if we do --- who will set it?


-boris

