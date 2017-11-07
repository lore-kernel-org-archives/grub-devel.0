Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eC6R4-0000rV-3m
	for mharc-grub-devel@gnu.org; Tue, 07 Nov 2017 11:09:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55367)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <boris.ostrovsky@oracle.com>) id 1eC6R1-0000rJ-Q6
	for grub-devel@gnu.org; Tue, 07 Nov 2017 11:09:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <boris.ostrovsky@oracle.com>) id 1eC6Qy-0002o6-EZ
	for grub-devel@gnu.org; Tue, 07 Nov 2017 11:09:07 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:38076)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <boris.ostrovsky@oracle.com>)
	id 1eC6Qy-0002mf-4j
	for grub-devel@gnu.org; Tue, 07 Nov 2017 11:09:04 -0500
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vA7G8x4P029237
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 7 Nov 2017 16:09:00 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id vA7G8xtF016599
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 7 Nov 2017 16:08:59 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id vA7G8w1g017441;
	Tue, 7 Nov 2017 16:08:58 GMT
Received: from dhcp-burlington7-2nd-B-east-10-152-55-162.usdhcp.oraclecorp.com
	(/10.152.32.65) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 07 Nov 2017 08:08:58 -0800
Subject: Re: [Xen-devel] Xen PVH support in grub2
To: Juergen Gross <jgross@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=c3=a9?=
	<roger.pau@citrix.com>
References: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
	<7d4ea582-e936-35bf-fadb-58e11b1315ee@suse.com>
	<20171103140722.lrlokgese4mttojs@dhcp-3-128.uk.xensource.com>
	<ce48c908-2dfc-828e-7074-d1dbdff44688@suse.com>
	<e7160afa-36d5-cb23-c54e-613ea167c52d@oracle.com>
	<25996301-31b8-a9d9-90d0-5221292801c4@suse.com>
	<92edc5f4-3ab0-1010-0a7d-b27b78f8eb6b@oracle.com>
	<82a3aa2a-dc63-01c0-737c-8c0529850d6d@suse.com>
	<3c916549-7f0c-b676-4bbe-08be68534afe@suse.com>
	<85903a23-a8eb-09cf-7858-f0b8a73bc2f9@oracle.com>
	<fceea314-cbed-6a6e-ffe4-34410793e20c@suse.com>
	<cbbd82aa-a412-4115-9f60-59b62beb306c@oracle.com>
	<8b518988-dc93-1a82-5055-c3effaf3355a@suse.com>
	<f5214118-8977-861a-9426-13f4ec12d57e@oracle.com>
	<04a4c318-552c-da75-a372-15fc64fd395d@suse.com>
	<073e6470-f844-d22f-22ab-4d47500fdfb5@oracle.com>
	<6bb6959e-403c-9abd-e8e7-27090ee6aa02@suse.com>
	<09a7d748-a5ac-afb0-1158-a5e49b30edac@oracle.com>
	<d934a043-2c61-f16c-8b97-bc3952a978b8@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	xen-devel <xen-devel@lists.xenproject.org>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
From: Boris Ostrovsky <boris.ostrovsky@oracle.com>
Message-ID: <f35cbf85-1d03-89b1-46de-60a881327dd2@oracle.com>
Date: Tue, 7 Nov 2017 11:10:29 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <d934a043-2c61-f16c-8b97-bc3952a978b8@suse.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Source-IP: userv0022.oracle.com [156.151.31.74]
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
X-List-Received-Date: Tue, 07 Nov 2017 16:09:09 -0000

On 11/07/2017 02:42 AM, Juergen Gross wrote:
> On 06/11/17 17:42, Boris Ostrovsky wrote:
>> On 11/06/2017 10:05 AM, Juergen Gross wrote:
>>> On 06/11/17 15:51, Boris Ostrovsky wrote:
>>>> On 11/06/2017 02:16 AM, Juergen Gross wrote:
>>>>> On 03/11/17 20:00, Boris Ostrovsky wrote:
>>>>>> On 11/03/2017 02:40 PM, Juergen Gross wrote:
>>>>>>> On 03/11/17 19:35, Boris Ostrovsky wrote:
>>>>>>>> On 11/03/2017 02:23 PM, Juergen Gross wrote:
>>>>>>>>> On 03/11/17 19:19, Boris Ostrovsky wrote:
>>>>>>>>>> On 11/03/2017 02:05 PM, Juergen Gross wrote:
>>>>>>>>>>> So again the question: how to tell whether we are PVH or HVM in
>>>>>>>>>>> init_hypervisor_platform()? ACPi tables are scanned way later...
>>>>>>>>>> Can we make grub/OVMF append a boot option?
>>>>>>>>>>
>>>>>>>>>> Or set setup_header.hardware_subarch to something? We already have
>>>>>>>>>> X86_SUBARCH_XEN but it is only used by PV.  Or we might be able to use
>>>>>>>>>> hardware_subarch_data (will need to get a buy-in from x86 maintainers, I
>>>>>>>>>> think).
>>>>>>>>> But wouldn't this break the idea to reuse the native boot paths in
>>>>>>>>> grub/OVMF without further modifications?
>>>>>>>> WDYM? We will have to have some sort of a plugin in either one to build
>>>>>>>> the zeropage anyway. So we'd set hardware_subarch there, in addition to
>>>>>>>> other things like setting memory and such.
>>>>>>> But isn't the zeropage already being built? I admit that setting subarch
>>>>>>> isn't a big deal, but using another entry with a passed-through pvh
>>>>>>> start struct isn't either...
>>>>>> I don't follow, sorry. My understanding is that zeropage will be built
>>>>>> by PVH-enlightened grub so part of this process would be setting the
>>>>>> subarch bit.
>>>>> My reasoning was based on Roger's remark:
>>>>>
>>>>> "OTOH if Linux is capable of booting from the native entry point inside
>>>>> of a PVH container, we would only have to port OVMF and grub in order
>>>>> to work inside of a PVH container, leaving the rest of the logic
>>>>> untouched."
>>>> Right, and in my mind porting OVMF/grub includes creating proper zeropage.
>>> Aah, okay. I reasoned on the assumption to just enable OVMF/grub to run
>>> in PVH environment without touching the parts setting up anything for
>>> the new kernel.
>> Someone needs to do what xen_prepare_pvh() does.
> As the loader is filling in the memory map information 

That's the thing that I thought may need to be done by us (setting
commandline too) . But I haven't looked at Xen support in grub so maybe
it's already there.

> the only thing
> remaining would be setting xen_pvh. And this could be delayed as my test
> have shown, so we only need to detect the PVH case from inside the
> kernel. One possibility would be the flags in the ACPI FADT table as
> Roger mentioned, another idea would be a flag in zeropage set by the
> loader.
>
>> And, for 64-bit, we also may need to build early pagetables since
>> startup_64() (unlike startup_32()) expects paging to be on. (I don't
>> know whether this is already part of standard FW codepath)
> This would be done the same way as for a native kernel.

This is done by Linux trampoline code. AFAIK grub loads kernel in realmode.


-boris

