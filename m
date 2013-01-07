Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TsDvh-0001oa-6n
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2013 09:43:57 -0500
Received: from eggs.gnu.org ([208.118.235.92]:56124)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TsDvb-0001hQ-KG
	for grub-devel@gnu.org; Mon, 07 Jan 2013 09:43:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TsDva-0007FJ-J8
	for grub-devel@gnu.org; Mon, 07 Jan 2013 09:43:51 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:33129
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TsDva-0007F8-Dg
	for grub-devel@gnu.org; Mon, 07 Jan 2013 09:43:50 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1TsDvZ-0002nG-9G
	for grub-devel@gnu.org; Mon, 07 Jan 2013 14:43:49 +0000
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1TsDvV-0001sX-Kq
	for grub-devel@gnu.org; Mon, 07 Jan 2013 14:43:45 +0000
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 253953E40C5
	for <grub-devel@gnu.org>; Mon,  7 Jan 2013 14:43:03 +0000 (GMT)
Date: Mon, 7 Jan 2013 14:43:01 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Clean up dangling references to grub-setup
Message-ID: <20130107144301.GA29895@riva.dynamic.greenend.org.uk>
References: <20130102171852.GC21216@riva.dynamic.greenend.org.uk>
	<50E5BC27.5090209@gmail.com>
	<20130107105404.GC26167@riva.dynamic.greenend.org.uk>
	<20130107160135.7787866a@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20130107160135.7787866a@opensuse.site>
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
X-List-Received-Date: Mon, 07 Jan 2013 14:43:53 -0000

On Mon, Jan 07, 2013 at 04:01:35PM +0400, Andrey Borzenkov wrote:
> =D0=92 Mon, 7 Jan 2013 10:54:04 +0000
> Colin Watson <cjwatson@ubuntu.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > On Thu, Jan 03, 2013 at 06:13:11PM +0100, Vladimir '=CF=86-coder/phco=
der' Serbinenko wrote:
> > > In general it's better to avoid mentionning grub-*-setup in user do=
cs at
> > > all. Such info is inner workings and belongs to dev docs.
> >=20
> > OK.  How about this?
>=20
> It does "avoid mentioning". It would be nice if it also did "belongs to
> dev docs" ...

Somebody else is welcome to write up a new section for grub-dev.texi on
how grub-install works under the covers; I'm afraid I don't have time at
the moment.  I don't think my patch loses anything desperately important
that would be valuable for somebody writing such a section.

--=20
Colin Watson                                       [cjwatson@ubuntu.com]

