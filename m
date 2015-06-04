Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z0YHf-00071T-5Z
	for mharc-grub-devel@gnu.org; Thu, 04 Jun 2015 12:46:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60309)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Z0YHc-00071J-Tl
	for grub-devel@gnu.org; Thu, 04 Jun 2015 12:46:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Z0YHZ-0004p1-KT
	for grub-devel@gnu.org; Thu, 04 Jun 2015 12:46:20 -0400
Received: from nk11p03mm-asmtpout001.mac.com ([17.158.232.236]:47511
	helo=nk11p03mm-asmtp001.mac.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Z0YHZ-0004ov-B9
	for grub-devel@gnu.org; Thu, 04 Jun 2015 12:46:17 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NPF00793IKUYK50@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Thu, 04 Jun 2015 16:46:09 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.14.151,1.0.33,0.0.0000
	definitions=2015-06-04_12:2015-06-03, 2015-06-04,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1506040217
From: Toomas Soome <tsoome@me.com>
Content-type: multipart/mixed;
	boundary="Apple-Mail=_EAE7B315-2C68-4536-804C-4DE42F85AEEF"
Message-id: <723C8F05-88DB-457E-8F4F-771348A4A9F0@me.com>
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: multiboot2.h & multiboot_header_tag_module_align
Date: Thu, 04 Jun 2015 19:46:06 +0300
References: <B82A32A2-6542-40DC-9271-B42E9184AB17@me.com>
	<55706F68.5080100@gmail.com>
	<BC265572-A17F-45D5-AAEF-E92B3B8D757A@me.com>
	<20150604191914.41653084@opensuse.site>
	<397C2E4D-B5C1-4937-B761-7C5A4A05E527@me.com>
	<20150604193651.75e8ab04@opensuse.site>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-reply-to: <20150604193651.75e8ab04@opensuse.site>
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.236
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
X-List-Received-Date: Thu, 04 Jun 2015 16:46:22 -0000


--Apple-Mail=_EAE7B315-2C68-4536-804C-4DE42F85AEEF
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii


patch attached. 



--Apple-Mail=_EAE7B315-2C68-4536-804C-4DE42F85AEEF
Content-Disposition: attachment;
	filename=0001-multiboot_header_tag_module_align-fix-to-confirm-mul.patch
Content-Type: application/octet-stream;
	name="0001-multiboot_header_tag_module_align-fix-to-confirm-mul.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=203b7d382f384a2e79e2adcdd8d4ef09f28f45f26a=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Toomas=20Soome=20<tsoome@me.com>=0ADate:=20=
Thu,=204=20Jun=202015=2019:41:54=20+0300=0ASubject:=20[PATCH]=20=
multiboot_header_tag_module_align=20fix=20to=20confirm=20multiboot=0A=20=
specification=0A=0A---=0A=20include/multiboot2.h=20|=203=20---=0A=201=20=
file=20changed,=203=20deletions(-)=0A=0Adiff=20--git=20=
a/include/multiboot2.h=20b/include/multiboot2.h=0Aindex=20=
3ccff15..9d48627=20100644=0A---=20a/include/multiboot2.h=0A+++=20=
b/include/multiboot2.h=0A@@=20-156,9=20+156,6=20@@=20struct=20=
multiboot_header_tag_module_align=0A=20=20=20multiboot_uint16_t=20type;=0A=
=20=20=20multiboot_uint16_t=20flags;=0A=20=20=20multiboot_uint32_t=20=
size;=0A-=20=20multiboot_uint32_t=20width;=0A-=20=20multiboot_uint32_t=20=
height;=0A-=20=20multiboot_uint32_t=20depth;=0A=20};=0A=20=0A=20struct=20=
multiboot_color=0A--=20=0A1.9.4=0A=0A=

--Apple-Mail=_EAE7B315-2C68-4536-804C-4DE42F85AEEF
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On 04.06.2015, at 19:36, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>=20
> =D0=92 Thu, 04 Jun 2015 19:29:17 +0300
> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>>> On 04.06.2015, at 19:19, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>>=20
>>> =D0=92 Thu, 04 Jun 2015 19:04:46 +0300
>>> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>=20
>>>>=20
>>>>> On 04.06.2015, at 18:31, Vladimir '=CF=86-coder/phcoder' =
Serbinenko <phcoder@gmail.com> wrote:
>>>>>=20
>>>>> On 04.06.2015 14:18, Toomas Soome wrote:
>>>>>> hi!
>>>>>>=20
>>>>>> i know this tag (multiboot_header_tag_module_align) is not really =
used, but it still would be nice if the copy/paste error of the actual =
structure would be fixed;)
>>>>>>=20
>>>>> Can you propose a patch?
>>>>>> rgds,
>>>>=20
>>>> as its header tag, i think following should be it; header tags have =
16bit ints for type and flags, 32bit size and based on name, this tag is =
to request bootloader to use specified alignment, so the data field =
should be 32bit uint as well (default MULTIBOOT_MOD_ALIGN is =
0x00001000).
>>>>=20
>>>> diff --git a/include/multiboot2.h b/include/multiboot2.h
>>>> index 3ccff15..e3064da 100644
>>>> --- a/include/multiboot2.h
>>>> +++ b/include/multiboot2.h
>>>> @@ -156,9 +156,7 @@ struct multiboot_header_tag_module_align
>>>>  multiboot_uint16_t type;
>>>>  multiboot_uint16_t flags;
>>>>  multiboot_uint32_t size;
>>>> -  multiboot_uint32_t width;
>>>> -  multiboot_uint32_t height;
>>>> -  multiboot_uint32_t depth;
>>>> +  multiboot_uint32_t align;
>>> What about consulting multiboot2 specification? :)
>>=20
>>=20
>> oh right, for some reason i missed the actual specification and was =
stumbling on link to this broken header;)
>>=20
>> this is of course the correct one =
(http://nongnu.askapache.com/grub/phcoder/multiboot.pdf 3.1.9 If this =
tag is present modules must be page aligned):
>>=20
>> diff --git a/include/multiboot2.h b/include/multiboot2.h
>> index 3ccff15..9d48627 100644
>> --- a/include/multiboot2.h
>> +++ b/include/multiboot2.h
>> @@ -156,9 +156,6 @@ struct multiboot_header_tag_module_align
>>   multiboot_uint16_t type;
>>   multiboot_uint16_t flags;
>>   multiboot_uint32_t size;
>> -  multiboot_uint32_t width;
>> -  multiboot_uint32_t height;
>> -  multiboot_uint32_t depth;
>> };
>>=20
>> struct multiboot_color
>>=20
>=20
> Could you make properly formatted git patch either as attachment or as
> git send-email?
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_EAE7B315-2C68-4536-804C-4DE42F85AEEF--

