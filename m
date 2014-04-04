Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WWB1G-0005H1-1A
	for mharc-grub-devel@gnu.org; Fri, 04 Apr 2014 16:47:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55739)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dvaleev@suse.de>) id 1WW8nb-0005ZH-9H
	for grub-devel@gnu.org; Fri, 04 Apr 2014 14:25:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dvaleev@suse.de>) id 1WW8nV-0004uF-6v
	for grub-devel@gnu.org; Fri, 04 Apr 2014 14:25:07 -0400
Received: from cantor2.suse.de ([195.135.220.15]:57233 helo=mx2.suse.de)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dvaleev@suse.de>) id 1WW8nV-0004u3-0s
	for grub-devel@gnu.org; Fri, 04 Apr 2014 14:25:01 -0400
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 38C99ABE5;
	Fri,  4 Apr 2014 18:24:59 +0000 (UTC)
Message-ID: <1396635898.2170.12.camel@petersburg.suse.cz>
Subject: Re: [RFC PATCH 21/23] powerpc64 is not necessarily BigEndian
	anymore! :)
From: Dinar Valeev <dvaleev@suse.de>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Date: Fri, 04 Apr 2014 20:24:58 +0200
In-Reply-To: <20140404221744.1ac39311@opensuse.site>
References: <20140401214945.209b4894@opensuse.site>
	<533B1FF2.9040503@gmail.com>
	<20140403173336.GA16534@ram.oc3035372033.ibm.com>
	<20140403215356.1b953172@opensuse.site>
	<20140403183705.GK29218@ram.oc3035372033.ibm.com>
	<20140403230329.06d61900@opensuse.site>
	<20140403192657.GM29218@ram.oc3035372033.ibm.com>
	<20140403235446.2c69a649@opensuse.site>
	<20140403203222.GO29218@ram.oc3035372033.ibm.com>
	<20140404062851.1228cd3b@opensuse.site>
	<20140404174735.GB16534@ram.oc3035372033.ibm.com>
	<20140404221744.1ac39311@opensuse.site>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.8.5 
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 195.135.220.15
X-Mailman-Approved-At: Fri, 04 Apr 2014 16:47:20 -0400
Cc: The development of GNU GRUB <grub-devel@gnu.org>, linuxram@us.ibm.com,
	pfsmorigo@br.ibm.com, phcoder@gmail.com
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
X-List-Received-Date: Fri, 04 Apr 2014 18:25:13 -0000

On Fri, 2014-04-04 at 22:17 +0400, Andrey Borzenkov wrote:
> =D0=92 Fri, 4 Apr 2014 10:47:35 -0700
> Ram Pai <linuxram@us.ibm.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
> > On Fri, Apr 04, 2014 at 06:28:51AM +0400, Andrey Borzenkov wrote:
> > > =D0=92 Thu, 3 Apr 2014 13:32:22 -0700
> > > Ram Pai <linuxram@us.ibm.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > >=20
> > > >=20
> > > > They generate a 32bit BE grub binary  on a LE system?  No. I dont=
 think
> > > > so. Because the cross-compile tool chain is not enabled do so.
> > > >=20
> > >=20
> > > bor@opensuse:/tmp/binaries> file usr/bin/grub2-mkimage
> > > usr/bin/grub2-mkimage: ELF 64-bit LSB executable, 64-bit PowerPC or=
 cisco 7500, version 1 (SYSV), dynamically linked (uses shared libs), for=
 GNU/Linux 3.0.0, BuildID[sha1]=3D4a9b7759e1c41a2b2de9f4d33bc179186bf04f8=
f, stripped
> > > bor@opensuse:/tmp/binaries> file usr/lib/grub2/powerpc-ieee1275/ker=
nel.exec
> > > usr/lib/grub2/powerpc-ieee1275/kernel.exec: ELF 32-bit MSB executab=
le, PowerPC or cisco 4500, version 1 (SYSV), statically linked, not strip=
ped
> > > bor@opensuse:/tmp/binaries>=20
> >=20
> > I know Dinar had attempted and abondoned the work, because it did not=
 work for him.
> >=20
> > As of now that thing is not there anymore...if you look at openSUSE:F=
actory:PowerPC/grub2
>=20
> What do you mean? openSUSE:Factory:PowerPC/grub2 does not exist because
> openSUSE:Factory:PowerPC links to openSUSE:Factory and pulls everything
> not explicitly defined from there. And openSUSE:Factory itself gets
> updates from Base:System.
>=20
> Cc'ing to clear confusion :)

Right, my mistake. I recall a message message with 64bit LE patches. But
seems that came from somewhere else.

Long story short. With 32Bit BE stage one I had several issues like
accessing btrfs and booting from media. I gave up on my hack, and now
use proposed patches (64Bit LE).

I'll submit it to Base:System.

Have fun,
Dinar
>=20
> Fri Jan 31 14:42:26 UTC 2014 - dvaleev@suse.com
>=20
> - Enable grub2 for PowerPC LE (ppc64le)
> - Add ppc64le to exclusive arches
> - Don't require gcc-32bit (PowerLE don't have 32bit toolchain)
>=20
> - added patches:
>   * grub2-powerpc-libgcc.patch
>      Provide 32bit libgcc functions for PowerLE
>=20
>   * grub2-ppc64le-core-bigendian.patch
>      Build grub kernel and images as BE on ppc64le (BL is BE there)
>=20
>   * grub2-ppc64le-platform.patch
>      Enable ppc64le platform
>=20
>=20



