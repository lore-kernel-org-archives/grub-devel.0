Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TsADX-0003tW-Tf
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2013 05:46:07 -0500
Received: from eggs.gnu.org ([208.118.235.92]:40345)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TsADR-0003t0-UO
	for grub-devel@gnu.org; Mon, 07 Jan 2013 05:46:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TsADQ-000862-E3
	for grub-devel@gnu.org; Mon, 07 Jan 2013 05:46:01 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:46908
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TsADQ-00085w-7w
	for grub-devel@gnu.org; Mon, 07 Jan 2013 05:46:00 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1TsADP-0006eA-NC
	for grub-devel@gnu.org; Mon, 07 Jan 2013 10:45:59 +0000
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1TsADP-0000DE-4Z
	for grub-devel@gnu.org; Mon, 07 Jan 2013 10:45:59 +0000
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id CA9CC3E4FDD
	for <grub-devel@gnu.org>; Mon,  7 Jan 2013 10:45:16 +0000 (GMT)
Date: Mon, 7 Jan 2013 10:45:15 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Remove unnecessary zero-initialisations from *io.c
Message-ID: <20130107104515.GB26167@riva.dynamic.greenend.org.uk>
References: <20130101145852.GA21398@riva.dynamic.greenend.org.uk>
	<50E5DAA7.6040801@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <50E5DAA7.6040801@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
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
X-List-Received-Date: Mon, 07 Jan 2013 10:46:06 -0000

On Thu, Jan 03, 2013 at 08:23:19PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 01.01.2013 15:58, Colin Watson wrote:
> > This patch removes explicit zero-initialisations from *io.c in favour=
 of
> > grub_zalloc.  Is there any good reason to initialise these explicitly=
?
> > This reduces the size of all four of these modules on i386-pc as
> > follows:
> >=20
> >   bufio         -56
> >   gzio          -24
> >   lzopio        -20
> >   xzio          -64
>=20
> Go ahead.

Committed, thanks.

--=20
Colin Watson                                       [cjwatson@ubuntu.com]

