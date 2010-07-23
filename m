Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcMcj-0006uI-Bg
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 14:05:29 -0400
Received: from [140.186.70.92] (port=39210 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcMcd-0006fw-P2
	for grub-devel@gnu.org; Fri, 23 Jul 2010 14:05:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcMU7-0007PI-Sl
	for grub-devel@gnu.org; Fri, 23 Jul 2010 13:56:37 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:48992)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcMU7-0007P7-MU
	for grub-devel@gnu.org; Fri, 23 Jul 2010 13:56:35 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id C797DB3EA
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 13:56:34 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id B5C6DB40B; Fri, 23 Jul 2010 13:56:34 -0400 (EDT)
Date: Fri, 23 Jul 2010 13:56:34 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100723175634.GO2632@caffeine.csclub.uwaterloo.ca>
References: <20100722212326.GJ2632@caffeine.csclub.uwaterloo.ca>
	<4C492F0B.6020701@gmail.com>
	<20100723135737.GK2632@caffeine.csclub.uwaterloo.ca>
	<20100723153925.GL2632@caffeine.csclub.uwaterloo.ca>
	<4C49CB17.5040307@gmail.com>
	<20100723173608.GM2632@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20100723173608.GM2632@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 on power6 box.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Jul 2010 18:05:27 -0000

On Fri, Jul 23, 2010 at 01:36:08PM -0400, Lennart Sorensen wrote:
> On Fri, Jul 23, 2010 at 07:02:15PM +0200, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
> > Right now grub2 lists only aliased devices. You can either alias your
> > disk or directly use:
>=20
> Unfortunately I think IBM doesn't generate aliases at all.  I have no
> idea how to set one (I can't find any documentation on what commands
> are available on IBM's openfirmware).
>=20
> > prefix=3D(/pci@800000020000200/pci1014\,02BD@1/sas/disk@20000,4)/
> > I have some code on ls issue but the problem is to reliably determine=
 if 2 nodes are really the same device
>=20
> So that syntax should work?
>=20
> I tried doing something like:
> ls (/pci@800000020000200/pci1014\,02BD@1/sas/disk@20000,4)/
>=20
> It didn't like it.
>=20
> ls (/pci@800000020000200/pci1014\,02BD@1/sas/disk@20000:4)/
>=20
> didn't work either as far as I recall.
>=20
> I will keep trying though.

OK, so after setting the devalias I tried booting grub from the PReP boot=
 partition I dd'd it to.  Now I get:

grub> ls (                                                               =
                                                                         =
                                                                         =
                                                   =20
Possible devices are:                                                    =
                                                                         =
                                                                         =
                                                   =20
                                                                         =
                                                                         =
                                                                         =
                                                   =20
 md0 md1 hd                                                              =
                                                                         =
                                                                         =
                                                   =20
grub> ls (                                                               =
                                                                         =
                                                                         =
                                                   =20
Possible devices are:                                                    =
                                                                         =
                                                                         =
                                                   =20
                                                                         =
                                                                         =
                                                                         =
                                                   =20
 md0 md1 hd                                                              =
                                                                         =
                                                                         =
                                                   =20
grub> ls (hd,                                                            =
                                                                         =
                                                                         =
                                                   =20
Possible partitions are:                                                 =
                                                                         =
                                                                         =
                                                   =20
                                                                         =
                                                                         =
                                                                         =
                                                   =20
        Partition hd,msdos1: Unknown filesystem                          =
                                                                         =
                                                                         =
                                                   =20
        Partition hd,msdos2: Filesystem type ext2 - Label "ROOT" - Last m=
odification time                                                         =
                                                                         =
                                                   =20
2010-07-23 16:19:51 Friday, UUID 43073e86-01fb-4371-8598-863fbd0beddf    =
                                                                         =
                                                                         =
                                                   =20
        Partition hd,msdos3: Unknown filesystem                          =
                                                                         =
                                                                         =
                                                   =20
        Partition hd,msdos4: Filesystem type fat, UUID 4183-cb50         =
                                                                         =
                                                                         =
                                                   =20
                                                                         =
                                                                         =
                                                                         =
                                                   =20
grub> ls (hd,msdos                                                       =
                                                                         =
                                                                         =
                                                   =20
Possible partitions are:                                                 =
                                                                         =
                                                                         =
                                                   =20
                                                                         =
                                                                         =
                                                                         =
                                                   =20
        Partition hd,msdos1: Unknown filesystem                          =
                                                                         =
                                                                         =
                                                   =20
        Partition hd,msdos2: Filesystem type ext2 - Label "ROOT" - Last m=
odification time                                                         =
                                                                         =
                                                   =20
2010-07-23 16:19:51 Friday, UUID 43073e86-01fb-4371-8598-863fbd0beddf    =
                                                                         =
                                                                         =
                                                   =20
        Partition hd,msdos3: Unknown filesystem                          =
                                                                         =
                                                                         =
                                                   =20
        Partition hd,msdos4: Filesystem type fat, UUID 4183-cb50         =
                                                                         =
                                                                         =
                                                   =20
                                                                         =
                                                                         =
                                                                         =
                                                   =20
grub> ls (hd,msdos

Now we are getting somewhere.  So it seems even with a fat12 partition,
the open firmware on the IBM box still won't boot from a file.

Unfortunately on reboot, my devalias is gone.  How do I make it remember =
it?

--=20
Len Sorensen

