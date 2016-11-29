Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBfk4-0007ay-ME
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2016 05:34:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42082)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1cBfk2-0007Z7-0q
	for grub-devel@gnu.org; Tue, 29 Nov 2016 05:34:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1cBfjx-0006vg-O6
	for grub-devel@gnu.org; Tue, 29 Nov 2016 05:34:26 -0500
Received: from st13p35im-asmtp004.me.com ([17.164.199.67]:32967)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tsoome@me.com>) id 1cBfjx-0006vX-Ga
	for grub-devel@gnu.org; Tue, 29 Nov 2016 05:34:21 -0500
Received: from process-dkim-sign-daemon.st13p35im-asmtp004.me.com by
	st13p35im-asmtp004.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	id <0OHE00F00FUZZ500@st13p35im-asmtp004.me.com> for grub-devel@gnu.org;
	Tue, 29 Nov 2016 10:34:20 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=4d515a;
	t=1480415660; bh=I+BwRCV2RAuYY/Z1oxmPHXF0GwkkhdiRGm+cRNVyEIs=;
	h=Content-type:MIME-version:Subject:From:Date:Message-id:To;
	b=b3NE+5F/vbiko8ZTKL6611ji93lFBlvwZAJKS19HatyCzxQAr/vD8JAf5v8PPRAf5
	aIIU5LIBagRA3uZGy34vL8QmXmP8tR+WinqMv+R6toOdJRyGE8R1ZamyO3MkS3MrdF
	uIK9pFxRnaAGfkjgaT4enMaVk0gS+42FZvv9J5BilUMsSOEa8j/hpdFYoVd3t7YXid
	6trMuDWtCxqGZ68L5xKNqEBUSfycRdkQSfLqNyivuFtRfHgwnkFSE2f0T23XwrLcBE
	SXjeTwqePp+7xlqbTmTrMkijDrR2HNMkuT9AwBUfirCB1qQpoTTzuuLFy7Iir0FX3n
	BZhMlD/wzlnPQ==
Received: from 41-11-196-88.dyn.estpak.ee
	(41-11-196-88.dyn.estpak.ee [88.196.11.41]) by
	st13p35im-asmtp004.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	with ESMTPSA id <0OHE00I0GG14L820@st13p35im-asmtp004.me.com>; Tue,
	29 Nov 2016 10:34:20 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-11-29_01:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1034 suspectscore=3 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1603290000 definitions=main-1611290182
Content-type: text/plain; charset=us-ascii
MIME-version: 1.0 (Mac OS X Mail 10.1 \(3251\))
Subject: Re: [MULTIBOOT2 DOC PATCH v2 05/11] multiboot2: Add description of
	support for EFI boot services
From: Toomas Soome <tsoome@me.com>
In-reply-to: <20161129100938.GE1485@router-fw-old.local.net-space.pl>
Date: Tue, 29 Nov 2016 12:34:16 +0200
Cc: jgross@suse.com, eric.snowberg@oracle.com,
	Andrei Borzenkov <arvidjaar@gmail.com>, andrew.cooper3@citrix.com,
	daniel.kiper@oracle.com, seth.goldberg@oracle.com,
	Vladimir '??-coder/phcoder' Serbinenko <phcoder@gmail.com>,
	xen-devel@lists.xenproject.org
Content-transfer-encoding: quoted-printable
Message-id: <5070A9C2-F172-45BB-B815-1C9BB3131DB2@me.com>
References: <1480020010-18421-1-git-send-email-daniel.kiper@oracle.com>
	<1480020010-18421-6-git-send-email-daniel.kiper@oracle.com>
	<cc3a5cd6-4ff9-af12-b0e9-5fcd1c746bdd@gmail.com>
	<20161129090806.GC1485@router-fw-old.local.net-space.pl>
	<5952D76F-D708-4BFE-B8FF-41696C0815DF@me.com>
	<20161129100938.GE1485@router-fw-old.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3251)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 17.164.199.67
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
X-List-Received-Date: Tue, 29 Nov 2016 10:34:27 -0000


> On 29. nov 2016, at 12:09, Daniel Kiper <dkiper@net-space.pl> wrote:
>=20
> On Tue, Nov 29, 2016 at 11:39:39AM +0200, Toomas Soome wrote:
>>> On 29. nov 2016, at 11:08, Daniel Kiper <dkiper@net-space.pl> wrote:
>>> On Mon, Nov 28, 2016 at 08:53:51PM +0300, Andrei Borzenkov wrote:
>>>> 24.11.2016 23:40, Daniel Kiper ?????:
>>>>> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>>>>> ---
>>>>> v2 - suggestions/fixes:
>>>>>  - clarify physical address meaning for EFI amd64
>>>>>    mode with boot services enabled
>>>>>    (suggested by Andrew Cooper).
>>>>> ---
>>>>> doc/multiboot.texi |  115 =
+++++++++++++++++++++++++++++++++++++++++++++++++++-
>>>>> doc/multiboot2.h   |    2 +
>>>>> 2 files changed, 115 insertions(+), 2 deletions(-)
>>>>>=20
>>>>> diff --git a/doc/multiboot.texi b/doc/multiboot.texi
>>>>> index f0f167e..cc1edab 100644
>>>>> --- a/doc/multiboot.texi
>>>>> +++ b/doc/multiboot.texi
>>>>> @@ -534,6 +534,66 @@ The physical address to which the boot loader =
should jump in order to
>>>>> start running the operating system.
>>>>> @end table
>>>>>=20
>>>>> +@subsection EFI i386 entry address tag of Multiboot2 header
>>>>> +
>>>>> +@example
>>>>> +@group
>>>>> +        +-------------------+
>>>>> +u16     | type =3D 8          |
>>>>> +u16     | flags             |
>>>>> +u32     | size              |
>>>>> +u_virt  | entry_addr        |
>>>>> +        +-------------------+
>>>>> +@end group
>>>>> +@end example
>>>>> +
>>>>> +All of the address fields in this tag are physical addresses.
>>>>=20
>>>> Should not entry_addr be u_phys then? Otherwise what is exact =
difference
>>>=20
>>> Please look at my earlier email to Toomas.
>>>=20
>>>> between u_phys and u_virt? Also for type =3D=3D 3?
>>>=20
>>> Short excerpt from multiboot.texi:
>>>=20
>>> @item u_phys
>>> The type of unsigned data of the same size as target architecture
>>> physical address size.
>>>=20
>>> @item u_virt
>>> The type of unsigned data of the same size as target architecture
>>> virtual address size.
>>>=20
>>> Anyway, I agree that entry_addr type should be changed here.
>>=20
>> Just to give an example about the scale of the mess here???
>>=20
>> We boot BIOS system and get 32bit addresses as grub is running in =
32bit protected mode.
>> We boot UEFI32, and get 32bit addresses.
>> We boot UEFI64, and get 64bit addresses.
>>=20
>> Now, what is ???target architecture physical/virtual address size??? =
in case we start
>> 64bit kernel from UEFI32? (or from BIOS for that matter). Also in =
fact, the grub2 itself
>> is *not* using this ???target architecture address size???, but is =
explicitly using
>> multiboot_uint32_t - which from practical point of view seems to work =
out just fine,
>> but does not match at all with documentation.
>>=20
>> So, suppose I need to review and verify the implementation??? ;)
>=20
> Ugh... Then I think that we can safely replace u_phys/u_virt with u32. =
I have
> checked spec and it looks that it requires less changes than I =
expected. So,
> I can add separate patch(es) fixing that. Though I should take a look =
at MIPS
> part in spec too to not break its stuff. Does it make sense?
>=20
>=20

I *think* it does, however, I can not tell about mips - I just do not =
know about the requirements mips does set:)

rgds,
toomas=

