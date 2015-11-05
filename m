Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZuPE1-000662-Rr
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2015 13:25:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50888)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1ZuPDx-0005yU-V5
	for grub-devel@gnu.org; Thu, 05 Nov 2015 13:25:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1ZuPDw-0008Bw-Gz
	for grub-devel@gnu.org; Thu, 05 Nov 2015 13:25:25 -0500
Received: from mail-io0-x229.google.com ([2607:f8b0:4001:c06::229]:35798)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1ZuPDw-0008Bp-BQ
	for grub-devel@gnu.org; Thu, 05 Nov 2015 13:25:24 -0500
Received: by ioc74 with SMTP id 74so33483064ioc.2
	for <grub-devel@gnu.org>; Thu, 05 Nov 2015 10:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=BR1H94eYspJ1XKAm0ALZjm5zAT6Wd6MTW5KqwIbEyA8=;
	b=Dlrt0YyOKV1f0vkVq/uVLa0EA4kyZvi7oQhUK31mCanU+wBGZ9/6T442iW78IcTJvU
	CXYpo+z4TN0z/RLEwcgU9RuLTbL8mSHbUfVmB/Egl9yb6kwHQeFiHbC2zSY5Sm0K5cZH
	lt4P2aFQDVmT2ePbGq5jJsgLmU/aVbMChmYlvyu2kuLkmbQvRiK7qaXHpyaKV6UW+TbR
	EI/Krg56GGvwo7nxopnsIE3uQNOVSiG9qaAIqEUNuSS7QLXB4VcMI/g3qo62C8jwJgQK
	yj3pUrqKg0l5ER/cZAQjJ9G7mehBtd56qIte4SPjAHNpcl4MTPNZ8HoyGtI1rSC/dcGN
	dLCg==
MIME-Version: 1.0
X-Received: by 10.107.17.13 with SMTP id z13mr1254267ioi.97.1446747923794;
	Thu, 05 Nov 2015 10:25:23 -0800 (PST)
Received: by 10.36.39.193 with HTTP; Thu, 5 Nov 2015 10:25:23 -0800 (PST)
In-Reply-To: <563999B9.7020108@gmail.com>
References: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
	<CAKCeAn8DGnLv41=06=mQ7kA0wp=E7_nRWKq9TK7Hf16PB4M_iA@mail.gmail.com>
	<CAA0a8nUtS1TQBPpY2qaRfz3KmrwSFWZJDCWBCu9rAXn424E4oQ@mail.gmail.com>
	<563999B9.7020108@gmail.com>
Date: Thu, 5 Nov 2015 13:25:23 -0500
Message-ID: <CAKCeAn-6deosYohUDGnwR6JimC7YWhOzFJi=ovyJ=14GJn2QeA@mail.gmail.com>
Subject: Re: Grub get and set efi variables
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113ecf3213cf910523cf406f
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c06::229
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
X-List-Received-Date: Thu, 05 Nov 2015 18:25:28 -0000

--001a113ecf3213cf910523cf406f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, November 4, 2015, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> 04.11.2015 02:05, Mat Troi =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> Hi SevenBits,
>>
>> Thanks for letting me know.  Out of curiosity, any particular reason why
>> this patch did not get merged?  It looks to be a useful feature.
>>
>>
> First, this patch was reverse patch :)


Yeah, I think I had accidentally passed the arguments to the diff command
in the wrong order.


>
> I am not convinced making it easy to set EFI variable from within GRUB is
> good thing, because there are known reports about systems rendered
> unbootable by writing too much into EFI flash. What is your use case that
> absolutely requires setting EFI variables? How are you going to implement
> it on other platforms?


I should probably note that I wrote this patch for a specific project of
mine which required the ability to read UEFI variables. I added in write
functionality for good measure because I could. But I agree, this would
only encourage tinkering and users messing with their systems and
potentially bricking it, which would of course be blamed on GRUB.


>
> Reading does not harm and may be useful, but then it should provide
> generic interface to access arbitrary vendor namespace, not only EFI glob=
al
> variables, and handle arbitrary binary data, even if initial implementati=
on
> handles only subset of them. Once someone starts to use it changing it wi=
ll
> be much more difficult.
>
> Maybe it should take hints how to interpret variable values, or have
> format option akin to printf.


I would be happy to resume work on this, and debase it on the current code,
if GRUB has a clear need for such functionality. I would prefer to have it
be clear what the patch should consist of, though.

A key question would be how to e.g. handle arbitrary data stored in
variables if it is not something easily represent able like a string. Right
now, the patch stores it's value into an environment variable specified by
the user. Unless the powers that be think otherwise, I think this is the
best way to go.


>
> Thanks,
>> Mat
>>
>> On Tue, Nov 3, 2015 at 12:12 PM, SevenBits <sevenbitstech@gmail.com>
>> wrote:
>>
>> On Tuesday, November 3, 2015, Mat Troi <mattroisang@gmail.com> wrote:
>>>
>>> Hi,
>>>>
>>>> Searching through google, I see there was an email thread to add a pat=
ch
>>>> for getting and setting efi variable in GRUB2.
>>>> https://lists.gnu.org/archive/html/grub-devel/2013-11/msg00328.html
>>>>
>>>> However, looking at the tree, it doesn't look like this patch was adde=
d,
>>>> am I missing something?  Does anyone know if we have command to get/se=
t
>>>> efi
>>>> variables in GRUB2?
>>>>
>>>>
>>>>
>>>> http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dtree;f=3Dgrub-cor=
e/commands/efi;h=3D005fd2efc9a2eede2a1eb1cab8081c360219107b;hb=3DHEAD
>>>>
>>>>
>>>> I'm the author of that patch. No, it was never merged into the tree. A=
s
>>> far as I know, there is no equivalent functionality; GRUB does not
>>> support
>>> this feature.
>>>
>>>
>>> Thanks,
>>>> Mat
>>>>
>>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113ecf3213cf910523cf406f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, November 4, 2015, Andrei Borzenkov &lt;<a href=3D"mailto:arvi=
djaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">04.11.2015 02:05, Mat Troi =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Hi SevenBits,<br>
<br>
Thanks for letting me know.=C2=A0 Out of curiosity, any particular reason w=
hy<br>
this patch did not get merged?=C2=A0 It looks to be a useful feature.<br>
<br>
</blockquote>
<br>
First, this patch was reverse patch :)</blockquote><div><br></div><div>Yeah=
, I think I had accidentally passed the arguments to the diff command in th=
e wrong order.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
I am not convinced making it easy to set EFI variable from within GRUB is g=
ood thing, because there are known reports about systems rendered unbootabl=
e by writing too much into EFI flash. What is your use case that absolutely=
 requires setting EFI variables? How are you going to implement it on other=
 platforms?</blockquote><div><br></div><div>I should probably note that I w=
rote this patch for a specific project of mine which required the ability t=
o read UEFI variables. I added in write functionality for good measure beca=
use I could. But I agree, this would only encourage tinkering and users mes=
sing with their systems and potentially bricking it, which would of course =
be blamed on GRUB.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Reading does not harm and may be useful, but then it should provide generic=
 interface to access arbitrary vendor namespace, not only EFI global variab=
les, and handle arbitrary binary data, even if initial implementation handl=
es only subset of them. Once someone starts to use it changing it will be m=
uch more difficult.<br>
<br>
Maybe it should take hints how to interpret variable values, or have format=
 option akin to printf.</blockquote><div><br></div><div>I would be happy to=
 resume work on this, and debase it on the current code, if GRUB has a clea=
r need for such functionality. I would prefer to have it be clear what the =
patch should consist of, though.</div><div><br></div><div>A key question wo=
uld be how to e.g. handle arbitrary data stored in variables if it is not s=
omething easily represent able like a string. Right now, the patch stores i=
t&#39;s value into an environment variable specified by the user. Unless th=
e powers that be think otherwise, I think this is the best way to go.</div>=
<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Thanks,<br>
Mat<br>
<br>
On Tue, Nov 3, 2015 at 12:12 PM, SevenBits &lt;<a>sevenbitstech@gmail.com</=
a>&gt; wrote:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
On Tuesday, November 3, 2015, Mat Troi &lt;<a>mattroisang@gmail.com</a>&gt;=
 wrote:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Hi,<br>
<br>
Searching through google, I see there was an email thread to add a patch<br=
>
for getting and setting efi variable in GRUB2.<br>
<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2013-11/msg00328.h=
tml" target=3D"_blank">https://lists.gnu.org/archive/html/grub-devel/2013-1=
1/msg00328.html</a><br>
<br>
However, looking at the tree, it doesn&#39;t look like this patch was added=
,<br>
am I missing something?=C2=A0 Does anyone know if we have command to get/se=
t efi<br>
variables in GRUB2?<br>
<br>
<br>
<a href=3D"http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dtree;f=3Dgr=
ub-core/commands/efi;h=3D005fd2efc9a2eede2a1eb1cab8081c360219107b;hb=3DHEAD=
" target=3D"_blank">http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dtr=
ee;f=3Dgrub-core/commands/efi;h=3D005fd2efc9a2eede2a1eb1cab8081c360219107b;=
hb=3DHEAD</a><br>
<br>
<br>
</blockquote>
I&#39;m the author of that patch. No, it was never merged into the tree. As=
<br>
far as I know, there is no equivalent functionality; GRUB does not support<=
br>
this feature.<br>
<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Thanks,<br>
Mat<br>
<br>
</blockquote>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a>Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
<br>
</blockquote>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a>Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
</blockquote>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a>Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote>

--001a113ecf3213cf910523cf406f--

