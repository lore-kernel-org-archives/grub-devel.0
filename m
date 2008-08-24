Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KXK3h-0002gc-5u
	for mharc-grub-devel@gnu.org; Sun, 24 Aug 2008 14:11:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KXK3f-0002gP-Pc
	for grub-devel@gnu.org; Sun, 24 Aug 2008 14:11:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KXK3f-0002gD-6K
	for grub-devel@gnu.org; Sun, 24 Aug 2008 14:11:23 -0400
Received: from [199.232.76.173] (port=43607 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KXK3f-0002gA-3Y
	for grub-devel@gnu.org; Sun, 24 Aug 2008 14:11:23 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:59469
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KXK3e-00036Z-Ra
	for grub-devel@gnu.org; Sun, 24 Aug 2008 14:11:23 -0400
Received: from pinux (unknown [77.210.88.177])
	by mail.pina.cat (Postfix) with ESMTP id 155E528906543
	for <grub-devel@gnu.org>; Sun, 24 Aug 2008 20:11:21 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id EDF3D117E7; Sun, 24 Aug 2008 20:11:15 +0200 (CEST)
Date: Sun, 24 Aug 2008 20:11:15 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080824181115.GB5523@pina.cat>
References: <20080824130216.GA5808@pina.cat> <20080824142944.GA9470@pina.cat>
	<48B187B4.4000302@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <48B187B4.4000302@nic.fi>
User-Agent: Mutt/1.5.18 (2008-05-17)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Correcting GRUB_CONSOLE_KEY_NPAGE/PPAGE
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 24 Aug 2008 18:11:24 -0000


Hi,

On Aug/24/2008, Vesa J=E4=E4skel=E4inen wrote:
> Carles Pina i Estany wrote:
> > I was just thinking... is there any reason that we have the same macr=
os
> > in 4 different files?
> >=20
> > Why not having just a grub/console_scancodes.h:=20
> >=20
> > #ifndef GRUB_CONSOLE_SCAN_CODES
> >=20
> > #define GRUB_CONSOLE_KEY_LEFT           0x4B00

[...]

> > #define GRUB_CONSOLE_KEY_PPAGE          0x4900
> >=20
> > #endif
> >=20
> > and include this file from the other 4 files?
>=20
> Sounds fine. Why do we have same thing with TERM and CONSOLE?

Right now, these macros are in these files:
include/grub/powerpc/ieee1275/console.h
include/grub/sparc64/ieee1275/console.h
include/grub/i386/pc/console.h
include/grub/efi/console.h

In sparc64 there is a FIXME above the macros:
/* FIXME (sparc64).  */

I would merge these macros in a file and include this file if all
architectures uses the same codes. But maybe next architecture (I mean,
right know it's powerpc, sparc64, i386 and efi) will use a different
codes.=20

What are your opinions, merging to a single file
(grub/console_scancodes.h?) or just leave in different files because one
of the files has a FIXME and maybe our next architecture will not share
these codes?

Sorry for so many questions. I guess that you have had the same question
in other areas in Grub.

--=20
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


