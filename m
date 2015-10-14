Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZmG5C-0000zs-70
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2015 03:02:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53246)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ting.ye@intel.com>) id 1ZmETW-0000Ea-TB
	for grub-devel@gnu.org; Wed, 14 Oct 2015 01:19:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ting.ye@intel.com>) id 1ZmETS-0006xv-VU
	for grub-devel@gnu.org; Wed, 14 Oct 2015 01:19:42 -0400
Received: from mga02.intel.com ([134.134.136.20]:45665)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ting.ye@intel.com>) id 1ZmETS-0006xg-Ik
	for grub-devel@gnu.org; Wed, 14 Oct 2015 01:19:38 -0400
Received: from fmsmga003.fm.intel.com ([10.253.24.29])
	by orsmga101.jf.intel.com with ESMTP; 13 Oct 2015 22:19:36 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.17,681,1437462000"; d="scan'208";a="580338524"
Received: from fmsmsx108.amr.corp.intel.com ([10.18.124.206])
	by FMSMGA003.fm.intel.com with ESMTP; 13 Oct 2015 22:19:35 -0700
Received: from fmsmsx121.amr.corp.intel.com (10.18.125.36) by
	FMSMSX108.amr.corp.intel.com (10.18.124.206) with Microsoft SMTP Server
	(TLS) id 14.3.248.2; Tue, 13 Oct 2015 22:19:35 -0700
Received: from shsmsx152.ccr.corp.intel.com (10.239.6.52) by
	fmsmsx121.amr.corp.intel.com (10.18.125.36) with Microsoft SMTP Server
	(TLS) id 14.3.248.2; Tue, 13 Oct 2015 22:19:35 -0700
Received: from shsmsx104.ccr.corp.intel.com ([169.254.5.194]) by
	SHSMSX152.ccr.corp.intel.com ([169.254.6.106]) with mapi id
	14.03.0248.002; Wed, 14 Oct 2015 13:19:32 +0800
From: "Ye, Ting" <ting.ye@intel.com>
To: Laszlo Ersek <lersek@redhat.com>, "daniel.kiper@oracle.com"
	<daniel.kiper@oracle.com>, "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: [edk2] [grub PATCH] efinet: disable MNP background polling
Thread-Topic: [edk2] [grub PATCH] efinet: disable MNP background polling
Thread-Index: AQHQ/D9pgKrqD+2amEej31vtjlTQ7Z5qEpjXgABXpdA=
Date: Wed, 14 Oct 2015 05:19:32 +0000
Message-ID: <BC0C045B0E2A584CA4575E779FA2C12A0A958734@SHSMSX104.ccr.corp.intel.com>
References: <20151001.182655.371384337.d.hatayama@jp.fujitsu.com>
	<560D1E07.3090902@redhat.com>
	<20151013214919.GA6140@router-fw-old.local.net-space.pl>
	<561D83E9.6050703@redhat.com>
In-Reply-To: <561D83E9.6050703@redhat.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-cr-hashedpuzzle: CV2B JNy2 S93i lGXR zPa6 0fbY 25I+ +wx1 ABp4zQ== AD1uBg==
	AFAC1w== AFG2qg== AGAGSA== AGoHEw== AIIlTQ== AJniTw==; 9;
	YQByAHYAaQBkAGoAYQBhAHIAQABnAG0AYQBpAGwALgBjAG8AbQA7AGQAYQBuAGkAZQBsAC4AawBpAHAAZQByAEAAbwByAGEAYwBsAGUALgBjAG8AbQA7AGUAZABrADIALQBkAGUAdgBlAGwAQABtAGwAMAAxAC4AMAAxAC4AbwByAGcAOwBnAGwAaQBuAEAAcwB1AHMAZQAuAGMAbwBtADsAZwByAHUAYgAtAGQAZQB2AGUAbABAAGcAbgB1AC4AbwByAGcAOwBrAG8AbgByAGEAZAAuAHcAaQBsAGsAQABvAHIAYQBjAGwAZQAuAGMAbwBtADsAbABlAHIAcwBlAGsAQAByAGUAZABoAGEAdAAuAGMAbwBtADsAbQBzAGEAbAB0AGUAcgBAAHIAZQBkAGgAYQB0AC4AYwBvAG0AOwBzAGUAdABoAC4AZwBvAGwAZABiAGUAcgBnAEAAbwByAGEAYwBsAGUALgBjAG8AbQA=;
	Sosha1_v1; 7; {E4C12404-C2E3-4EB6-B689-BCC12FED154C};
	dABpAG4AZwAuAHkAZQBAAGkAbgB0AGUAbAAuAGMAbwBtAA==; Wed,
	14 Oct 2015 05:19:19 GMT;
	UgBFADoAIABbAGUAZABrADIAXQAgAFsAZwByAHUAYgAgAFAAQQBUAEMASABdACAAZQBmAGkAbgBlAHQAOgAgAGQAaQBzAGEAYgBsAGUAIABNAE4AUAAgAGIAYQBjAGsAZwByAG8AdQBuAGQAIABwAG8AbABsAGkAbgBnAA==
x-cr-puzzleid: {E4C12404-C2E3-4EB6-B689-BCC12FED154C}
x-originating-ip: [10.239.127.40]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 134.134.136.20
X-Mailman-Approved-At: Wed, 14 Oct 2015 03:01:29 -0400
Cc: "arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	edk2-devel-01 <edk2-devel@ml01.01.org>, "glin@suse.com" <glin@suse.com>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>,
	Mark Salter <msalter@redhat.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Oct 2015 05:19:44 -0000

Hi all,

If I understand the issue correctly, I don't quite agree that UEFI spec is =
imprecise about SNP constraints described as following.
The "constraint" described here is that the grub should use attribute "EXCL=
USIVE" to open SNP protocol to gain exclusive access. This usage is clearly=
 described in page 184, chapter 6.3 EFI_BOOT_SERVICES.OpenProtocol().=20

EXCLUSIVE		Used by applications to gain exclusive access to a protocol inte=
rface.=20
			If any drivers have the protocol interface opened with an attribute of B=
Y_DRIVER,=20
			then an attempt will be made to remove them by calling the driver's Stop=
() function.

The grub code should not assume that the SNP is not occupied by other drive=
rs, instead, it should use EXCLUSIVE to open SNP protocol, or to be more pr=
ecise, use OpenProtocolInformation() to check whether SNP is already opened=
 by other driver, then decide whether need to use EXCLUSIVE to disconnect t=
he other drivers. This is the typical usage for all UEFI protocol, not part=
icular constraints to SNP protocol.


> Taking into account above and sentences in UEFI spec (v2.5) like "Once th=
e
> remote image is successfully loaded, it may utilize the EFI_PXE_BASE_CODE=
_PROTOCOL
> interfaces, or even the EFI_SIMPLE_NETWORK_PROTOCOL interfaces, to contin=
ue
> the remote process." I have a feeling that UEFI spec is very imprecise ho=
w
> to use SNP. I have not seen any single word saying that there are any con=
straints
> on SNP usage (am I missing something?). I heard about that in our interna=
l
> discussions but I was not convinced that it is true until I have seen you=
r
> email with all details. So, now I think that UEFI spec should have specia=
l
> paragraph saying how to play with SNP. What do you think about that?

I think that a request for clarification should be filed with the USWG,
or at least raised on edk2-devel :)


Best Regards,
Ye Ting

-----Original Message-----
From: edk2-devel [mailto:edk2-devel-bounces@lists.01.org] On Behalf Of Lasz=
lo Ersek
Sent: Wednesday, October 14, 2015 6:21 AM
To: daniel.kiper@oracle.com; grub-devel@gnu.org
Cc: konrad.wilk@oracle.com; arvidjaar@gmail.com; edk2-devel-01; glin@suse.c=
om; seth.goldberg@oracle.com; Mark Salter
Subject: Re: [edk2] [grub PATCH] efinet: disable MNP background polling

On 10/13/15 23:49, Daniel Kiper wrote:
> Hi Laszlo,
>=20
> First of all, thanks a lot for very nice explanation!
>=20
> On Thu, Oct 01, 2015 at 01:50:31PM +0200, Laszlo Ersek wrote:
>> CC'ing Mark Salter, and edk2-devel, also updating the subject slightly
>> for better context.
>>
>> On 10/01/15 11:26, HATAYAMA Daisuke wrote:
>>> Currently, as of the commit f348aee7b33dd85e7da62b497a96a7319a0bf9dd,
>>> SNP is exclusively reopened to avoid slowdown or complete failure to
>>> load files due to races between MNP background polling and grub's
>>> receiving and transmitting packets.
>>>
>>> This exclusive SNP reopen affects some EFI applications/drivers that
>>> use SNP and causes PXE boot on such systems to fail. Hardware filter
>>> issue fixed by the commit 49426e9fd2e562c73a4f1206f32eff9e424a1a73 is
>>> one example.
>>
>> I think the above two commit references are in inverse order. That is,
>> commit 49426e9f is the one responsible for the (needed) exclusive open,
>> and commit f348aee7 fixes up the former by reconfiguring the receive
>> filters.
>>
>> In other words, the first two paragraphs here seem accurate, just please
>> reorder the commit hashes.
>>
>>> The difficulty here is that effects of the exclusive SNP reopen
>>> differs from system to system depending their UEFI firmware
>>> implementations. One system works well with the commit
>>> f348aee7b33dd85e7da62b497a96a7319a0bf9dd only, another system still
>>> needs the commit 49426e9fd2e562c73a4f1206f32eff9e424a1a73, and there
>>> could be other systems where PXE boot still fails.
>>
>> Here too I think the commit hashes should be switched around.
>>
>>>
>>> Actually, PXE boot fails on Fujitsu PRIMEQUEST 2000 series now.
>>>
>>> Thus, it seems to me that the exclusive SNP reopen makes grub
>>> maintenance difficult by affecting a variety of systems differently.
>>
>> (Admittedly, this is going to be a bit of speculation:) I think the
>> difference in behavior is not due to SNP implementations, but due to
>> differences in higher level protocol implementations -- i.e., the
>> behavior depends on what those drivers do to the underlying SNP that are
>> *closed*.
>>
>> According to the spec of OpenProtocol(), in case of a successful
>> exclusive open, the other BY_DRIVER reference is kicked off with
>> DisconnectController(), which in turn calls the other driver's
>> EFI_DRIVER_BINDING_PROTOCOL.Stop() function.
>>
>> So, the question is what that *other* (higher level) driver does in its
>> Stop() function, when it unbinds the handle with the underlying SNP
>> interface. Does it mess with SNP's receive filters? And so on.
>>
>>>
>>> Instead, the idea of this patch is to disable MNP background polling
>>> temporarily while grub uses SNP. Then, the race issue must be removed.
>>
>> This is not the right approach in my opinion.
>>
>> The original problem is that GRUB's direct access to SNP races with
>> *several* MNP instances to the same SNP. The MNP instances are correctly
>> arbitrated between each other (see more on this later), but the SNP
>> accesses from GRUB are not.
>>
>> SNP is meant as an exclusive-access interface to the NIC, so those
>> parallel clients won't work.
>>
>> One way to solve that is to kick out those other SNP accessors, by way
>> of exclusive open. This is correct from a UEFI driver model perspective,
>> but -- unless GRUB does full reconfiguration on the SNP level -- brittle
>> in practice, as you've experienced; apparently different implementations
>> of higher level protocols leave the SNP in different states when they go
>> away. (It's perfectly possible that some of those driver binding Stop()
>> functions have bugs.)
>>
>> However, the other way (because there is another way, yes) is different
>> from interfering with existing MNP instances (note: plural). MNP (and a
>> bunch of other networking related protocols) don't work like your usual
>> UEFI device drivers; they are child protocols (=3D protocol interfaces o=
n
>> child handles) that are created *as needed* with the help of Service
>> Binding protocol instances.
>>
>> Please read the following sections of the UEFI spec (v2.5) carefully:
>>
>> - 2.5.8 EFI Services Binding
>> - 10.6 EFI Service Binding Protocol
>> - 24.1 EFI Managed Network Protocol
>>   EFI_MANAGED_NETWORK_SERVICE_BINDING_PROTOCOL
>=20
> Taking into account above and sentences in UEFI spec (v2.5) like "Once th=
e
> remote image is successfully loaded, it may utilize the EFI_PXE_BASE_CODE=
_PROTOCOL
> interfaces, or even the EFI_SIMPLE_NETWORK_PROTOCOL interfaces, to contin=
ue
> the remote process." I have a feeling that UEFI spec is very imprecise ho=
w
> to use SNP. I have not seen any single word saying that there are any con=
straints
> on SNP usage (am I missing something?). I heard about that in our interna=
l
> discussions but I was not convinced that it is true until I have seen you=
r
> email with all details. So, now I think that UEFI spec should have specia=
l
> paragraph saying how to play with SNP. What do you think about that?

I think that a request for clarification should be filed with the USWG,
or at least raised on edk2-devel :)

> By the way, I saw that other boot loaders like PXELINUX or iPXE use SNP.
> Do you suggest that all of them should be rewritten to avoid issues with
> this protocol?

I don't know these projects overly well :), but I wouldn't suggest such
an indiscriminate rewrite for each. The main incentive for thinking
about MNP at all is that the exclusive open of SNP, which *should* work,
hangs various proprietary UEFI implementations.

When Mark Salter pinged me on IRC quite a few months back about the
original grub problem, the first thing that I recommended (although
clearly not immediately -- I had to research the spec) was the exclusive
open. Mark went ahead and implemented that, and grub started working on
the UEFI platform we had. (Then he contributed the patch(es) to upstream.)

The exclusive open is a valid (and simple) thing to do, according to the
UEFI spec. So the alternative to the elaborate MNP(SB) patch is to debug
and fix the UEFI implementations on which the current (otherwise
spec-conformant) grub code -- the exclusive open -- exposes a hang /
crash etc.

The people who are likely most interested in either fixing those
problematic UEFI implementations, *or* in converting the various open
source projects to MNP(SB), should be those that want to run the latter
on the former. :) Hatayama-san is certainly at liberty to solve the
issue either way.

Thanks!
Laszlo

>=20
> Daniel
>=20

_______________________________________________
edk2-devel mailing list
edk2-devel@lists.01.org
https://lists.01.org/mailman/listinfo/edk2-devel

