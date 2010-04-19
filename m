Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O3oIO-00088j-8N
	for mharc-grub-devel@gnu.org; Mon, 19 Apr 2010 06:33:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O3oIJ-00086C-RU
	for grub-devel@gnu.org; Mon, 19 Apr 2010 06:33:36 -0400
Received: from [140.186.70.92] (port=38460 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O3oHc-0007Yv-Ix
	for grub-devel@gnu.org; Mon, 19 Apr 2010 06:33:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <baishuwei@gmail.com>) id 1O3oHS-000075-Sp
	for grub-devel@gnu.org; Mon, 19 Apr 2010 06:32:47 -0400
Received: from mail-iw0-f202.google.com ([209.85.223.202]:43833)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <baishuwei@gmail.com>) id 1O3oHQ-00006Z-C5
	for grub-devel@gnu.org; Mon, 19 Apr 2010 06:32:40 -0400
Received: by iwn40 with SMTP id 40so3257683iwn.1
	for <grub-devel@gnu.org>; Mon, 19 Apr 2010 03:32:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:received:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=R5u35HYudIJ86Mu7o2WuDbi9jyKiRLkt1szzr6A/a5M=;
	b=CJ5X95KDILyDjc5kcCjDCNcRmUWEQCGcrkvj3C9Oyu8ZVDZI9tVripHxf5iqcrMIVb
	+U9LK0pBBvX8Np7by3vDsGCWQZR+ntOhCdbREXNNKmfARqhgkgE001xlmKf1HS9NOaKT
	8ZtAIS0QmeBHCZzD0INkPt4J86vVhnKwl9FZQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=C76JkeooS5h3DkHDRQiIFGA+GItO30vLWZGC3rW3a1zAi5eDJYyyCWfs9Hn0BkkV0X
	u0sX4siJLoV23IkFqiZhopwSYc74x+vv43OwYdQmuiUGgSPdDXArVBYPkZvfYb4fAaVv
	BBwsnNNZc5JKZHJ89infwPGJFhDBaD+FNvy7A=
MIME-Version: 1.0
Received: by 10.231.183.67 with HTTP; Mon, 19 Apr 2010 03:32:39 -0700 (PDT)
In-Reply-To: <20100419091754.GN11833@riva.ucam.org>
References: <u2jf3566d61004190106od2513c63te63341d5854c5f1d@mail.gmail.com>
	<20100419091754.GN11833@riva.ucam.org>
Date: Mon, 19 Apr 2010 18:32:39 +0800
Received: by 10.231.149.10 with SMTP id r10mr1852466ibv.63.1271673159629; Mon, 
	19 Apr 2010 03:32:39 -0700 (PDT)
Message-ID: <v2yf3566d61004190332id7c77567w8cd03d28824af4cd@mail.gmail.com>
From: Bai Shuwei <baishuwei@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: how to compile the grub legacy on AMD64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 19 Apr 2010 10:33:36 -0000

On 19 April 2010 17:17, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Mon, Apr 19, 2010 at 04:06:32PM +0800, Bai Shuwei wrote:
>> =A0 =A0 When i compile grub on my AMD64, i get the error for configure
>> command without options.
>
> To save other people's time, you should always quote exact error
> messages rather than paraphrasing them like this.
I paste error bellow. But I want to know whether i can compile the
grub legacy on my system (AMD64-Debian) and generate a grub i can run
on my system.

grub-0.97$ ./configure
checking for a BSD-compatible install... /usr/bin/install -c
checking whether build environment is sane... yes
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking whether to enable maintainer-specific portions of Makefiles... no
checking for gcc... gcc
checking for gcc... (cached) gcc
checking for C compiler default output file name... configure: error:
C compiler cannot create executables
See `config.log' for more details.

and the log information are listed bellow.
configure: failed program was:
| /* confdefs.h.  */
|
| #define PACKAGE_NAME "GRUB"
| #define PACKAGE_TARNAME "grub"
| #define PACKAGE_VERSION "0.97"
| #define PACKAGE_STRING "GRUB 0.97"
| #define PACKAGE_BUGREPORT "bug-grub@gnu.org"
| #define PACKAGE "grub"
| #define VERSION "0.97"
| /* end confdefs.h.  */
|
| int
| main ()
| {
|
|   ;
|   return 0;
| }
configure:2466: error: C compiler cannot create executables
See `config.log' for more details.

my system information is
$ uname -a
Linux 2.6.32 #2 SMP Sat Apr 17 23:05:05 CST 2010 x86_64 GNU/Linux
>
>> And it is successful when i use the ./configure --host=3Di386-linux, i
>> use the cross-compile tool. But i get the 32bits binary grub.
>
> Well, that is what the Debian package does too even on amd64, so you're
> in good company.
>
> Leaving out configure options at least ought to get you something that
> basically works - if it doesn't, it's a bug - but the options used by
> your distribution's packaging will generally be better.
>
> Anyway, I don't believe that GRUB Legacy worked on amd64 without
> patches,
Maybe this line is what i want to get. I just want to know "So i want
to know how to compile the grub-v1.0 on my AMD64 to generate grub
command run on my system".  So if some patchs are used for grub legacy
to meet my requirement, i will switch other maillist to get patch. As
dome expert on GRUB, i hope someone know where i can get them. Thanks!
and it certainly doesn't work on modern toolchains without
> patches. =A0Those patches are in the Debian source package and probably
> elsewhere.
>
>> And the grub2.0 has replace grub1.0 in the apt mirror. I cannot
>> download the grub from source mirror.
>
> Again, detail - several different distributions use apt, so it's only
> meaningful to talk about an apt mirror when you also say what
> distribution you're using. =A0If it's Debian, then while the grub package
> does now depend on grub-pc (i.e. GRUB 2), you should still find that
> 'apt-get source grub' gets you the source package for GRUB Legacy. =A0In
> fact, I'm not aware of an apt-using distribution for which this is
> untrue.
I have checked some mirror, but no one has it. Maybe others have it.
>
> Since this is the development list for GRUB 2 and few people here are
> interested in hacking on GRUB Legacy any more, a different question to
> you: why do you need to use GRUB Legacy rather than GRUB 2? =A0What could
> we improve so that you can use GRUB 2 instead?
I know few people interest with GRUB legacy. But  I meet the problem
on GRUB Legacy, and I think the mailist can give the answer with the
most probabilities.
If bootloader can meet the requirement, i think we can use it. The
grub legacy can meet my requirement now. Although GRUB 2 is better
than grub legacy, but it's enough for me now. And if i switch to GRUB
2, i have do more job and I don't know much on GRUB 2. But i will
switch to grub 2 in the future ;)
>
> Regards,
>
> --
> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Love other people, as same as love yourself!
Don't think all the time, do it by your hands!

E-Mail: baishuwei@gmail.com


