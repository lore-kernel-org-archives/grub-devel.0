Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cPxLL-0002qz-Pf
	for mharc-grub-devel@gnu.org; Sat, 07 Jan 2017 15:11:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35855)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wbx@openadk.org>) id 1cPxLJ-0002qm-Kw
	for grub-devel@gnu.org; Sat, 07 Jan 2017 15:11:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wbx@openadk.org>) id 1cPxLI-0000Ic-Jm
	for grub-devel@gnu.org; Sat, 07 Jan 2017 15:11:57 -0500
Received: from helium.openadk.org ([2a00:1828:2000:679::23]:58888)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <wbx@openadk.org>) id 1cPxLI-0000IG-DX
	for grub-devel@gnu.org; Sat, 07 Jan 2017 15:11:56 -0500
Received: by helium.openadk.org (Postfix, from userid 1000)
	id 67BD310157; Sat,  7 Jan 2017 21:11:54 +0100 (CET)
Date: Sat, 7 Jan 2017 21:11:54 +0100
From: Waldemar Brodkorb <wbx@openadk.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: sgi O2 supported?
Message-ID: <20170107201154.GU1913@waldemar-brodkorb.de>
References: <20170107193419.GT1913@waldemar-brodkorb.de>
	<06ff07d2-1196-e404-804b-21e03df8cefa@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <06ff07d2-1196-e404-804b-21e03df8cefa@gmail.com>
X-Operating-System: Linux 3.16.0-4-amd64 x86_64
User-Agent: Mutt/1.5.23 (2014-03-12)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1828:2000:679::23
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
X-List-Received-Date: Sat, 07 Jan 2017 20:11:58 -0000

Hi,
Andrei Borzenkov wrote,

> 07.01.2017 22:34, Waldemar Brodkorb =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Hi,
> >=20
> > can I use grub to bootup Linux/mips64 from SCSI disk on a
> > SGI O2 machine?
> >=20
> > I cross-compiled grub (git hash
> > 07662af7aed55bcec448bc2a6610de1f0cb62100).=20
> > The toolchain is fine, I can bootup a Linux system via TFTP.
> >=20
> > I create a grub.img
>=20
> For which platform?

Grub is cross-compiled for platform arc.
Isn't arc the right choice? I thought ARC/ARCS is the prom=20
inside the SGI machine.

http://cgit.openadk.org/cgi/cgit/openadk.git/tree/package/grub/Makefile

best regards
 Waldemar=20

