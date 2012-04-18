Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SKWyP-0000U7-9h
	for mharc-grub-devel@gnu.org; Wed, 18 Apr 2012 11:39:13 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39423)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SKWyM-0000Tj-7v
	for grub-devel@gnu.org; Wed, 18 Apr 2012 11:39:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SKWyH-00067l-Cf
	for grub-devel@gnu.org; Wed, 18 Apr 2012 11:39:09 -0400
Received: from smtp.gentoo.org ([140.211.166.183]:40899)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SKWyH-00067Z-3k
	for grub-devel@gnu.org; Wed, 18 Apr 2012 11:39:05 -0400
Received: from mail-qa0-f41.google.com (mail-qa0-f41.google.com
	[209.85.216.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 560421B400D
	for <grub-devel@gnu.org>; Wed, 18 Apr 2012 15:39:03 +0000 (UTC)
Received: by qafl39 with SMTP id l39so663975qaf.14
	for <grub-devel@gnu.org>; Wed, 18 Apr 2012 08:39:01 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.229.136.19 with SMTP id p19mr1069284qct.102.1334763541633;
	Wed, 18 Apr 2012 08:39:01 -0700 (PDT)
Received: by 10.229.24.130 with HTTP; Wed, 18 Apr 2012 08:39:01 -0700 (PDT)
In-Reply-To: <4F8EDAC1.7040402@gmail.com>
References: <4F80B7AE.9000607@gentoo.org> <4F84F2D4.9030305@gentoo.org>
	<4F857384.10907@gmail.com>
	<CAJ0EP43TTM1K=VCFQtvFL45p=EGz684-Gs50D7XxyfKARir9fg@mail.gmail.com>
	<4F8A30A0.7060401@gentoo.org> <4F8E8836.7020808@gmail.com>
	<CAJ0EP40C+4_3SeM2oGkoMy_KoxfRVOGFr_Nr_NRDJGWF1KGK4w@mail.gmail.com>
	<4F8EDAC1.7040402@gmail.com>
Date: Wed, 18 Apr 2012 11:39:01 -0400
Message-ID: <CAJ0EP42_Srz8hWRzonS8hAtD_5QijjsKOyegAbeSCnmrGPpxow@mail.gmail.com>
Subject: Re: Improve support for genkernel in 10_linux
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Wed, 18 Apr 2012 15:39:11 -0000

2012/4/18 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 18.04.2012 17:06, Mike Gilbert wrote:
>> 2012/4/18 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=
:
>>> On 15.04.2012 04:21, Mike Gilbert wrote:
>>>> On 04/11/2012 11:52 AM, Mike Gilbert wrote:
>>>>> 2012/4/11 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.c=
om>:
>>>>>> On 11.04.2012 04:56, Mike Gilbert wrote:
>>>>>>> On 04/07/2012 05:54 PM, Mike Gilbert wrote:
>>>>>>>> Secondly, genkernel looks for the "real_root" kernel command line =
option
>>>>>>>> to determine the root filesystem. This is a holdover from the days=
 when
>>>>>>>> we used true initrd images and we needed to use root=3D/dev/ram0.
>>>>>>>>
>>>>>>> It was brought to my attention that genkernel's initramfs code will=
 in
>>>>>>> fact utilize "root" if "real_root" is unset. This part of my previo=
us
>>>>>>> patch is therefore pointless.
>>>>>>>
>>>>>>> I have attached a revised patch containing only the changes necessa=
ry to
>>>>>>> detect a genkernel initramfs image.
>>>>>>>
>>>>>> pushd/popd isn't POSIX so we can't use it in our scripts. Also I don=
't
>>>>>> feel like glob expansion is the right thing to use here. Why not inf=
er
>>>>>> the architecture from uname ?
>>>>> That should also work. Here's the logic that genkernel uses to popula=
te ARCH:
>>>>>
>>>>> ARCH=3D`uname -m`
>>>>> case "${ARCH}" in
>>>>> =C2=A0 =C2=A0 =C2=A0i?86)
>>>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARCH=3D"x86"
>>>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0;;
>>>>> =C2=A0 =C2=A0 =C2=A0mips|mips64)
>>>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARCH=3D"mips"
>>>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0;;
>>>>> =C2=A0 =C2=A0 =C2=A0arm*)
>>>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARCH=3Darm
>>>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0;;
>>>>> =C2=A0 =C2=A0 =C2=A0*)
>>>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0;;
>>>>> esac
>>>>>
>>>>> I'm thinking it would be a good idea to rename ARCH to something like
>>>>> GENKERNEL_ARCH. We should also let the user override this in
>>>>> /etc/default/grub.
>>>>>
>>>>> Does that sound ok?
>>>> I have modified my patch to implement what I describe above.
>>>>
>>> What is the reason to make it configurable? There shouldn't be any need
>>> to configure something that is autodetected
>>>
>> genkernel allows the user to cross-compile their kernel and/or
>> initramfs, in which case uname -m would not provide the correct value.
>>
>> I don't have a clear picture in my mind of how that would work with
>> grub, but I figure it would be better to err on the side of
>> flexibility.
> grub-mkconfig doesn't support cross-configuration and arch name is just
> one of the problems. Unless we have a designed system for this case it's
> useless to add stray bits which don't work anyway.
>

Alright, not a bit deal. Do you need a new patch from me?

