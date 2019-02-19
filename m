Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gw1bv-0008JK-As
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2019 04:22:43 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34770)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gw1bn-0008GF-8Y
	for grub-devel@gnu.org; Tue, 19 Feb 2019 04:22:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gw1be-000488-IY
	for grub-devel@gnu.org; Tue, 19 Feb 2019 04:22:30 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44601)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gw1bd-00046u-3T
	for grub-devel@gnu.org; Tue, 19 Feb 2019 04:22:26 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58212 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000304AbfBSJWU convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Tue, 19 Feb 2019 10:22:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 19 Feb 2019 10:22:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/1] Add new module msr
Message-ID: <20190219092218.6t5hlbgrxz5k6zhi@tomti.i.net-space.pl>
References: <20190216172901.20108-1-jesusdf@gmail.com>
	<20190216172901.20108-2-jesusdf@gmail.com>
	<20190218132430.ea74imfok54uixyq@tomti.i.net-space.pl>
	<512f59fa-e56b-8537-ea2c-bd247b49982e@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <512f59fa-e56b-8537-ea2c-bd247b49982e@gmail.com>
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
X-List-Received-Date: Tue, 19 Feb 2019 09:22:41 -0000

On Mon, Feb 18, 2019 at 08:09:37PM +0100, Jes=FAs Di=E9guez Fern=E1ndez=
 wrote:
> Hi,
>
>     I have some doubts that I mention below.
>
> El 18/2/19 a las 14:24, Daniel Kiper escribi=F3:
> > Hi,
> >
> > Thank you for the contribution. A few comments below...
> >
> > On Sat, Feb 16, 2019 at 06:29:01PM +0100, JesusDF wrote:

[...]

> >> diff --git a/include/grub/i386/msr.h b/include/grub/i386/msr.h
> >> new file mode 100644
> >> index 000000000..a14b3dcfb
> >> --- /dev/null
> >> +++ b/include/grub/i386/msr.h
> >> @@ -0,0 +1,67 @@
> >> +/*
> >> + *  GRUB  --  GRand Unified Bootloader
> >> + *  Copyright (C) 2019  Free Software Foundation, Inc.
> >> + *
> >> + *  GRUB is free software: you can redistribute it and/or modify
> >> + *  it under the terms of the GNU General Public License as publi=
shed by
> >> + *  the Free Software Foundation, either version 3 of the License=
, or
> >> + *  (at your option) any later version.
> >> + *
> >> + *  GRUB is distributed in the hope that it will be useful,
> >> + *  but WITHOUT ANY WARRANTY; without even the implied warranty o=
f
> >> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> >> + *  GNU General Public License for more details.
> >> + *
> >> + *  You should have received a copy of the GNU General Public Lic=
ense
> >> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> >> + */
> >> +
> >> +#ifndef GRUB_CPU_MSR_HEADER
> >> +#define GRUB_CPU_MSR_HEADER 1
> >> +#endif
> >> +
> >> +#ifdef __x86_64__
> >> +
> >> +extern __inline grub_uint64_t grub_msr_read (grub_uint64_t msr_id=
)
> >> +{
> >> +    grub_uint32_t low;
> >> +    grub_uint32_t high;
> >
> > grub_uint32_t low, high;
> >
> > And please add empty space after it.

Err... Of course empty line...

> >> +    __asm__ __volatile__ ( "rdmsr"
> >> +                           : "=3Da"(low), "=3Dd"(high)
> >> +                           : "c"(msr)
> >> +                           );
> >
> > "asm volatile" seems more common in the GRUB code. If you change th=
at
> > then probably everything will fit in one line.
> >
> > And could you add preparatory patch which replaces each> "__asm__ _=
_volatile__" occurence with "asm volatile"?
> >
>
> Just to be sure, do you want me to patch any file in the repository?
>
> Those would be the affected files (excluding *.pp and
> gettext_strings_test.in):
>
> grub-core/efiemu/runtime/efiemu.c
> grub-core/gnulib/stdio.h
> grub-core/gnulib/stdio.in.h
> grub-core/lib/i386/halt.c
> grub-core/lib/libgcrypt/cipher/bithelp.h
> grub-core/lib/libgcrypt/cipher/cast5.c
> grub-core/lib/libgcrypt-grub/cipher/bithelp.h
> grub-core/lib/libgcrypt-grub/cipher/cast5.c
> grub-core/lib/libgcrypt-grub/mpi/longlong.h
> grub-core/lib/libgcrypt/mpi/longlong.h
> grub-core/lib/libgcrypt/src/hmac256.c
> grub-core/lib/zstd/cpu.h
> include/grub/arm64/time.h
> include/grub/arm/time.h
> include/grub/cpu/cpuid.h
> include/grub/cpu/io.h
> include/grub/cpu/time.h
> include/grub/cpu/tsc.h
> include/grub/i386/cpuid.h
> include/grub/i386/io.h
> include/grub/i386/time.h
> include/grub/i386/tsc.h
> include/grub/x86_64/time.h

Yes, please. Do this in separate patch. It can be first patch in the
patch series.

> >> +    return ((grub_uint64_t)high << 32) | low;
> >> +}
> >> +
> >> +extern __inline void grub_msr_write(grub_uint64_t msr, grub_uint6=
4_t value)
> >> +{
> >> +    grub_uint32_t low =3D value & 0xFFFFFFFF;
> >
> > Hmmm... What?
>
> I looked at an example on the osdev wiki which looked like it was cor=
rect:
>
> https://wiki.osdev.org/Inline_Assembly/Examples#WRMSR
>
> In 32 bit mode it uses the A constraint to assign the 64 bit value (i=
t
> uses both EAX and EDX). In 64 bit mode the A constraint would use eit=
her
> EAX or EDX, so it can't be used.
>
> There's also an example on the gcc docs using rdtsc:
>
> https://gcc.gnu.org/onlinedocs/gcc-8.2.0/gcc/Machine-Constraints.html=
#Machine-Constraints

I do not complain about constraints. value & 0xFFFFFFFF looks strange t=
o
me. I have a feeling that this is a copy paste mistake. Probably low or
variable named differently was earlier 64-bit. Then it made sense. Righ=
t
now it does not. Could you test your module without "& 0xFFFFFFFF"? How
disassembly looks like with and without "& 0xFFFFFFFF"? There is a chan=
ce
that compiler will drop it.

> >> +    grub_uint32_t high =3D value >> 32;
> >> +    __asm__ __volatile__ (
> >> +                "wrmsr"
> >> +                :
> >> +                : "c"(msr), "a"(low), "d"(high)
> >> +                );
> >
> > And most comments for grub_msr_read() apply here too.
> >
> >> +}
> >> +
> >> +#else
> >> +
> >> +extern __inline grub_uint64_t grub_msr_read (grub_uint64_t msr_id=
)
> >> +{
> >> +    /* We use uint64 in msr_id just to keep the same function sig=
nature */
> >> +    grub_uint32_t low_id =3D msr_id & 0xFFFFFFFF;
> >> +    grub_uint64_t msr_value;
> >> +    __asm__ __volatile__ ( "rdmsr" : "=3DA" (msr_value) : "c" (lo=
w_id) );
> >> +    return msr_value;
> >
> > Ditto.
> >
> >> +}
> >> +
> >> +extern __inline void grub_msr_write(grub_uint64_t msr_id, grub_ui=
nt64_t msr_value)
> >> +{
> >> +    /* We use uint64 in msr_id just to keep the same function sig=
nature */
> >> +    grub_uint32_t low_id =3D msr_id & 0xFFFFFFFF;
> >> +    grub_uint32_t low_value =3D msr_value & 0xFFFFFFFF;
> >> +    __asm__ __volatile__ ( "wrmsr" : : "c" (low_id), "A" (low_val=
ue) );
> >
> > Ditto.
> >
> > And please do not forget about Paul's comments too.
>
> Yes, I totally forgot about the docs.
>
> When submitting the V2 version, should I sent it as a new patch (with=
 V2
> on the subject) or should I respond to this original thread?

Please start new thread.

Daniel

