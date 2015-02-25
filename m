Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQgyg-0006s0-12
	for mharc-grub-devel@gnu.org; Wed, 25 Feb 2015 13:46:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33974)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQgyd-0006qp-Hq
	for grub-devel@gnu.org; Wed, 25 Feb 2015 13:46:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQgya-0007Tm-D2
	for grub-devel@gnu.org; Wed, 25 Feb 2015 13:46:31 -0500
Received: from mail-wg0-x230.google.com ([2a00:1450:400c:c00::230]:34417)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQgya-0007Tb-5z
	for grub-devel@gnu.org; Wed, 25 Feb 2015 13:46:28 -0500
Received: by wghn12 with SMTP id n12so5577446wgh.1
	for <grub-devel@gnu.org>; Wed, 25 Feb 2015 10:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=Rjk+F/+KxIHZxkyy1RhvL1gkZdWmEAkj3Nn9yBwVzaA=;
	b=ECbueoWatsQndxuAk+yvsmtqcobczniPmn2ePqXKoFOKidFcjMYkAOeHNZ2UoCT9Ig
	4G596BBQvVnY6wSv6pFk+7muoyFeI4GAUekonLZrGiKsyrMRPiza1T6cZfGbjBRVZGXx
	Sib7id/my8aL62SV5x3F3X0JGFDNO9xSKfgRALJzCKm4/MGwZhz/8BKyIqNraMsJFw88
	jtMP6YgqzmF0fOp44Q7jN477zY9DQ+wIEwhDN2P0OYMbt6Lhf0oDu61kDLn+SbnpWqbm
	DkO4pxMZqej6ZRgmtziNaUJg+Xs496ntyiWZITcJk+RXujy/ABCDg/hy0mkyCm87O6Au
	lmYA==
MIME-Version: 1.0
X-Received: by 10.194.234.40 with SMTP id ub8mr9231522wjc.100.1424889987498;
	Wed, 25 Feb 2015 10:46:27 -0800 (PST)
Received: by 10.194.45.37 with HTTP; Wed, 25 Feb 2015 10:46:27 -0800 (PST)
In-Reply-To: <CAEaD8JPUMrRGEHqz0-QU2T9QX69Nx6ixAdW3e+MjWWoyYcAHxQ@mail.gmail.com>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<20150225154540.GR4278@bivouac.eciton.net>
	<20150225162352.GT4278@bivouac.eciton.net>
	<CAN9vWDJpRWdmu1e54=x5X887PHHPMrR7wFyru46HR4AjD+uVCQ@mail.gmail.com>
	<CAEaD8JPUMrRGEHqz0-QU2T9QX69Nx6ixAdW3e+MjWWoyYcAHxQ@mail.gmail.com>
Date: Wed, 25 Feb 2015 19:46:27 +0100
Message-ID: <CAN9vWDJxY5qgvBrtHXkT5jdYNGO9nsjp7Ud2axku=1yndWUOpA@mail.gmail.com>
Subject: Re: Image scaling performance
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::230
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
X-List-Received-Date: Wed, 25 Feb 2015 18:46:33 -0000

oh ok so linux's div/mod/... assembler is as slow/fast as grub's code?
Linux uses armv5>=3D ifdefs. Maybe we could optimized things a little :)
About scale_nn,
amarullz(https://plus.google.com/u/0/+AhmadAmarullah/about) wrote a
optimized version without divs:
loops: http://pastebin.com/MaZqWSA9
memcpy: http://pastebin.com/iNq0V5Tw

this code works a little faster. I'm still questioning the efficiency
math operations because on slow devices there are other bottlenecks of
the same kind(like de/compression).

On Wed, Feb 25, 2015 at 7:41 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> ARMv7 doesn't mandate div instructions. It's a separate flag in features.
> GRUB supports earlier CPUs as well and we use them for testing. My only t=
est
> machine is armv6
>
> Le 2015-02-25 19:38, "Michael Zimmermann" <sigmaepsilon92@gmail.com> a =
=C3=A9crit
> :
>
>> Why u think the native div code would crash on most devices? I support
>> ARMv7+ only anyway.
>>
>> On Wed, Feb 25, 2015 at 5:23 PM, Leif Lindholm <leif.lindholm@linaro.org=
>
>> wrote:
>> > On Wed, Feb 25, 2015 at 03:45:40PM +0000, Leif Lindholm wrote:
>> >> > >> Some technical info:
>> >> > >> ARMv7
>> >> > >> Linaro GCC 4.9
>> >>
>> >> I don't see any calls to any of the __aeabi helpers generated for thi=
s
>> >> file with current head. Which specific Linaro toolchain are you using=
?
>> >> (mine is"Linaro GCC 4.9-2014.09").
>> >
>> > Scratch that, I do see them. Just failing to drive the tools properly.
>> >
>> > /
>> >     Leif
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

