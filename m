Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SKWTL-0006nR-1M
	for mharc-grub-devel@gnu.org; Wed, 18 Apr 2012 11:07:07 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48017)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SKWTA-0006lx-DM
	for grub-devel@gnu.org; Wed, 18 Apr 2012 11:07:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SKWT4-0004JD-40
	for grub-devel@gnu.org; Wed, 18 Apr 2012 11:06:55 -0400
Received: from smtp.gentoo.org ([140.211.166.183]:37827)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SKWT3-0004Iy-UZ
	for grub-devel@gnu.org; Wed, 18 Apr 2012 11:06:50 -0400
Received: from mail-qa0-f48.google.com (mail-qa0-f48.google.com
	[209.85.216.48])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 5732F1B4012
	for <grub-devel@gnu.org>; Wed, 18 Apr 2012 15:06:47 +0000 (UTC)
Received: by qam2 with SMTP id 2so544056qam.0
	for <grub-devel@gnu.org>; Wed, 18 Apr 2012 08:06:45 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.224.86.137 with SMTP id s9mr1174918qal.8.1334761605698; Wed,
	18 Apr 2012 08:06:45 -0700 (PDT)
Received: by 10.229.24.130 with HTTP; Wed, 18 Apr 2012 08:06:45 -0700 (PDT)
In-Reply-To: <4F8E8836.7020808@gmail.com>
References: <4F80B7AE.9000607@gentoo.org> <4F84F2D4.9030305@gentoo.org>
	<4F857384.10907@gmail.com>
	<CAJ0EP43TTM1K=VCFQtvFL45p=EGz684-Gs50D7XxyfKARir9fg@mail.gmail.com>
	<4F8A30A0.7060401@gentoo.org> <4F8E8836.7020808@gmail.com>
Date: Wed, 18 Apr 2012 11:06:45 -0400
Message-ID: <CAJ0EP40C+4_3SeM2oGkoMy_KoxfRVOGFr_Nr_NRDJGWF1KGK4w@mail.gmail.com>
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
X-List-Received-Date: Wed, 18 Apr 2012 15:07:05 -0000

2012/4/18 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 15.04.2012 04:21, Mike Gilbert wrote:
>> On 04/11/2012 11:52 AM, Mike Gilbert wrote:
>>> 2012/4/11 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com=
>:
>>>> On 11.04.2012 04:56, Mike Gilbert wrote:
>>>>> On 04/07/2012 05:54 PM, Mike Gilbert wrote:
>>>>>> Secondly, genkernel looks for the "real_root" kernel command line op=
tion
>>>>>> to determine the root filesystem. This is a holdover from the days w=
hen
>>>>>> we used true initrd images and we needed to use root=3D/dev/ram0.
>>>>>>
>>>>> It was brought to my attention that genkernel's initramfs code will i=
n
>>>>> fact utilize "root" if "real_root" is unset. This part of my previous
>>>>> patch is therefore pointless.
>>>>>
>>>>> I have attached a revised patch containing only the changes necessary=
 to
>>>>> detect a genkernel initramfs image.
>>>>>
>>>> pushd/popd isn't POSIX so we can't use it in our scripts. Also I don't
>>>> feel like glob expansion is the right thing to use here. Why not infer
>>>> the architecture from uname ?
>>> That should also work. Here's the logic that genkernel uses to populate=
 ARCH:
>>>
>>> ARCH=3D`uname -m`
>>> case "${ARCH}" in
>>> =C2=A0 =C2=A0 =C2=A0i?86)
>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARCH=3D"x86"
>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0;;
>>> =C2=A0 =C2=A0 =C2=A0mips|mips64)
>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARCH=3D"mips"
>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0;;
>>> =C2=A0 =C2=A0 =C2=A0arm*)
>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARCH=3Darm
>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0;;
>>> =C2=A0 =C2=A0 =C2=A0*)
>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0;;
>>> esac
>>>
>>> I'm thinking it would be a good idea to rename ARCH to something like
>>> GENKERNEL_ARCH. We should also let the user override this in
>>> /etc/default/grub.
>>>
>>> Does that sound ok?
>> I have modified my patch to implement what I describe above.
>>
> What is the reason to make it configurable? There shouldn't be any need
> to configure something that is autodetected
>

genkernel allows the user to cross-compile their kernel and/or
initramfs, in which case uname -m would not provide the correct value.

I don't have a clear picture in my mind of how that would work with
grub, but I figure it would be better to err on the side of
flexibility.

