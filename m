Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7J6i-0006YL-PE
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 08:17:08 -0400
Received: from eggs.gnu.org ([209.51.188.92]:35042)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h7J6f-0006YB-Pb
	for grub-devel@gnu.org; Fri, 22 Mar 2019 08:17:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h7J6e-0000Ba-7z
	for grub-devel@gnu.org; Fri, 22 Mar 2019 08:17:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51032)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h7J6d-0008UP-Ov
	for grub-devel@gnu.org; Fri, 22 Mar 2019 08:17:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54940 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000199AbfCVMQw convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Fri, 22 Mar 2019 13:16:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 22 Mar 2019 13:16:46 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	=?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Subject: Re: [PATCH v3 2/2] Add new MSR modules (rdmsr/wrmsr)
Message-ID: <20190322121646.ozlypri4lzz6zwys@tomti.i.net-space.pl>
References: <20190308002637.31530-1-jesusdf@gmail.com>
	<20190308002637.31530-3-jesusdf@gmail.com>
	<94E704D1-69AE-4B1F-8F07-338918114FDC@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <94E704D1-69AE-4B1F-8F07-338918114FDC@oracle.com>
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
X-List-Received-Date: Fri, 22 Mar 2019 12:17:07 -0000

On Thu, Mar 21, 2019 at 05:23:58PM -0600, Eric Snowberg wrote:
> > On Mar 7, 2019, at 5:26 PM, Jes=C3=BAs Di=C3=A9guez Fern=C3=A1ndez =
<jesusdf@gmail.com> wrote:

[...]

> > diff --git a/include/grub/i386/rdmsr.h b/include/grub/i386/rdmsr.h
> > new file mode 100644
> > index 000000000..f6d7b72ca
> > --- /dev/null
> > +++ b/include/grub/i386/rdmsr.h
> > @@ -0,0 +1,34 @@
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2019  Free Software Foundation, Inc.
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as publis=
hed by
> > + *  the Free Software Foundation, either version 3 of the License,=
 or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public Lice=
nse
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#ifndef GRUB_RDMSR_H
> > +#define GRUB_RDMSR_H 1
> > +
> > +/* TODO: Add a general protection exception handler.
> > +         Accessing a reserved or unimplemented MSR address results=
 in a GP#. */
> > +
> > +extern __inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
>
> I=E2=80=99m seeing a compile error with this patch:
>
> In file included from commands/i386/rdmsr.c:29:0:
> ../include/grub/i386/rdmsr.h:27:29: error: no previous prototype for =
_grub_msr_read_ [-Werror=3Dmissing-prototypes]
>  extern inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
>                              ^
> cc1: all warnings being treated as errors

I am not able to reproduce this. Eric, could you tell us more about you=
r
build environment and how you compile the GRUB?

Anyway, I missed that during review but

extern inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
{
=2E..

should be changed to

grub_uint64_t inline
grub_msr_read (grub_uint32_t msr_id)
{
=2E..

Jes=C3=BAs, please post the fix for that.

Daniel

