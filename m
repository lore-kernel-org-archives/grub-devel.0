Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1k63-0001pE-3w
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 14:49:27 -0500
Received: from eggs.gnu.org ([208.118.235.92]:35906)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1k60-0001ox-N5
	for grub-devel@gnu.org; Sun, 26 Feb 2012 14:49:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1k5z-0007DN-Eu
	for grub-devel@gnu.org; Sun, 26 Feb 2012 14:49:24 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:35963)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1k5z-0007CR-9u
	for grub-devel@gnu.org; Sun, 26 Feb 2012 14:49:23 -0500
Received: from mail-pw0-f41.google.com (mail-pw0-f41.google.com
	[209.85.160.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 61BD564C5D
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 19:49:21 +0000 (UTC)
Received: by pbcun15 with SMTP id un15so909265pbc.0
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 11:49:19 -0800 (PST)
Received-SPF: pass (google.com: domain of floppym@gentoo.org designates
	10.68.220.7 as permitted sender) client-ip=10.68.220.7; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of floppym@gentoo.org
	designates 10.68.220.7 as permitted sender)
	smtp.mail=floppym@gentoo.org
Received: from mr.google.com ([10.68.220.7])
	by 10.68.220.7 with SMTP id ps7mr31740107pbc.160.1330285759962
	(num_hops = 1); Sun, 26 Feb 2012 11:49:19 -0800 (PST)
MIME-Version: 1.0
Received: by 10.68.220.7 with SMTP id ps7mr27028559pbc.160.1330285759947; Sun,
	26 Feb 2012 11:49:19 -0800 (PST)
Received: by 10.68.46.135 with HTTP; Sun, 26 Feb 2012 11:49:19 -0800 (PST)
In-Reply-To: <4F4A6F77.7010002@gmail.com>
References: <CAMPnHXxYkjvTmRnuT7AdzCOT-Urh5jEfz98F92OE_BnK05pAyA@mail.gmail.com>
	<4F42DDF4.5080204@gmail.com> <4F4A6F77.7010002@gmail.com>
Date: Sun, 26 Feb 2012 14:49:19 -0500
Message-ID: <CAJ0EP40evK339rk0dSstdbr6_ecKwTCws-+iBUSOQGWD0Yja1A@mail.gmail.com>
Subject: Re: Fix for pkgdatadir grub-mkconfig_lib in all util scripts and
	grub.d scripts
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
X-List-Received-Date: Sun, 26 Feb 2012 19:49:25 -0000

2012/2/26 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 21.02.2012 00:57, Gr=C3=A9goire Sutre wrote:
>>
>> On 02/20/2012 06:47 PM, Keshav P R wrote:
>>>
>>> Hi,
>>> =C2=A0 =C2=A0 Attached patch fixes runtime error due to sed transform u=
sed in
>>> pkgdatadir
>>
>>
>> Maybe we should apply the sed transform to grub-mkconfig_lib's
>> installation directory, i.e., install grub-mkconfig_lib alongside
>> unicode.pf2 and friends?
>>
> It seems that the guys on autoconf ML use another convention for
> pkgdatadir/pkglibdir. So I made GRUB to behave more like what autoconf gu=
ys
> told me. I didn't use any of supplied patches since sed is faster than
> checking a patch by hand.
>

Ok, so now I get the following error from grub2-install:

floppym@naomi /boot % sudo grub2-install /dev/sda
cp: cannot stat `/lib64/grub/i386-pc/*.mod': No such file or directory

The modules are actually installed in /lib64/grub2/i386-pc.

This happens with --libdir=3D/lib64 and --program-transform-name=3Ds,grub,g=
rub2,

