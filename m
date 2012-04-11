Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SHzr0-0000yQ-MS
	for mharc-grub-devel@gnu.org; Wed, 11 Apr 2012 11:53:06 -0400
Received: from eggs.gnu.org ([208.118.235.92]:54641)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SHzqt-0000xu-Pb
	for grub-devel@gnu.org; Wed, 11 Apr 2012 11:53:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SHzqr-0000pS-W7
	for grub-devel@gnu.org; Wed, 11 Apr 2012 11:52:59 -0400
Received: from smtp.gentoo.org ([140.211.166.183]:55461)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SHzqr-0000pA-QY
	for grub-devel@gnu.org; Wed, 11 Apr 2012 11:52:57 -0400
Received: from mail-qc0-f169.google.com (mail-qc0-f169.google.com
	[209.85.216.169])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 82B1664194
	for <grub-devel@gnu.org>; Wed, 11 Apr 2012 15:52:55 +0000 (UTC)
Received: by qcsd16 with SMTP id d16so746311qcs.0
	for <grub-devel@gnu.org>; Wed, 11 Apr 2012 08:52:53 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.224.179.201 with SMTP id br9mr20551234qab.34.1334159573463;
	Wed, 11 Apr 2012 08:52:53 -0700 (PDT)
Received: by 10.229.24.130 with HTTP; Wed, 11 Apr 2012 08:52:53 -0700 (PDT)
In-Reply-To: <4F857384.10907@gmail.com>
References: <4F80B7AE.9000607@gentoo.org> <4F84F2D4.9030305@gentoo.org>
	<4F857384.10907@gmail.com>
Date: Wed, 11 Apr 2012 11:52:53 -0400
Message-ID: <CAJ0EP43TTM1K=VCFQtvFL45p=EGz684-Gs50D7XxyfKARir9fg@mail.gmail.com>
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
X-List-Received-Date: Wed, 11 Apr 2012 15:53:05 -0000

2012/4/11 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 11.04.2012 04:56, Mike Gilbert wrote:
>> On 04/07/2012 05:54 PM, Mike Gilbert wrote:
>>> Secondly, genkernel looks for the "real_root" kernel command line optio=
n
>>> to determine the root filesystem. This is a holdover from the days when
>>> we used true initrd images and we needed to use root=3D/dev/ram0.
>>>
>> It was brought to my attention that genkernel's initramfs code will in
>> fact utilize "root" if "real_root" is unset. This part of my previous
>> patch is therefore pointless.
>>
>> I have attached a revised patch containing only the changes necessary to
>> detect a genkernel initramfs image.
>>
> pushd/popd isn't POSIX so we can't use it in our scripts. Also I don't
> feel like glob expansion is the right thing to use here. Why not infer
> the architecture from uname ?

That should also work. Here's the logic that genkernel uses to populate ARC=
H:

ARCH=3D`uname -m`
case "${ARCH}" in
	i?86)
		ARCH=3D"x86"
		;;
	mips|mips64)
		ARCH=3D"mips"
		;;
	arm*)
		ARCH=3Darm
		;;
	*)
		;;
esac

I'm thinking it would be a good idea to rename ARCH to something like
GENKERNEL_ARCH. We should also let the user override this in
/etc/default/grub.

Does that sound ok?

