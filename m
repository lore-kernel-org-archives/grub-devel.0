Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7JHb-0002Lo-MS
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 08:28:23 -0400
Received: from eggs.gnu.org ([209.51.188.92]:40744)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h7JHY-0002LL-9l
	for grub-devel@gnu.org; Fri, 22 Mar 2019 08:28:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h7JHX-0000ad-BX
	for grub-devel@gnu.org; Fri, 22 Mar 2019 08:28:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51067)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h7JHW-0000Xw-Ql
	for grub-devel@gnu.org; Fri, 22 Mar 2019 08:28:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54948 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000422AbfCVM2P convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Fri, 22 Mar 2019 13:28:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 22 Mar 2019 13:28:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: cjwatson@ubuntu.com, phcoder@gmail.com,
	alexander.burmashev@oracle.com
Subject: Re: i386 emu build is broken
Message-ID: <20190322122813.rnra5q24b44vs3ga@tomti.i.net-space.pl>
References: <20190319110245.xlbr2dlu6ug5pvjy@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20190319110245.xlbr2dlu6ug5pvjy@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Fri, 22 Mar 2019 12:28:22 -0000

On Tue, Mar 19, 2019 at 12:04:11PM +0100, Daniel Kiper wrote:
> Hey,
>
> I am trying to fix various build hiccups before the release.
> During that I found the following issue in i386 emu build.
> It is configured in the following way:
>   ./configure --target=3Di386 --with-platform=3Demu --enable-grub-mkf=
ont --prefix=3D...
>
> Then during build I see this:
>
>   In file included from lib/gnulib/regex.c:71:0:
>   lib/gnulib/regcomp.c: In function =E2=80=98parse_dup_op=E2=80=99:
>   lib/gnulib/regcomp.c:2637:41: error: cast to pointer from integer o=
f different size [-Werror=3Dint-to-pointer-cast]
>          postorder (elem, mark_opt_subexp, (void *) subidx);
>                                            ^
>   lib/gnulib/regcomp.c: In function =E2=80=98mark_opt_subexp=E2=80=99=
:
>   lib/gnulib/regcomp.c:3859:13: error: cast from pointer to integer o=
f different size [-Werror=3Dpointer-to-int-cast]
>      Idx idx =3D (uintptr_t) extra;
>                ^
>   cc1: all warnings being treated as errors

=46alse alarm. i386 emu on an x86_64 Linux should be configured in the =
following way:

  ./configure CFLAGS=3D-m32 --host=3Di386 --target=3Di386 --with-platfo=
rm=3Demu --prefix=3D...

If you want build emu platform for other CPUs then --host has to be equ=
al --target.

Sorry for the noise.

Daniel

