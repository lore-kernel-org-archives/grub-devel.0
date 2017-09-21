Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv2X0-0005m8-9o
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 10:32:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48977)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dv2Wx-0005lu-Jz
	for grub-devel@gnu.org; Thu, 21 Sep 2017 10:32:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dv2Ws-0002xm-PM
	for grub-devel@gnu.org; Thu, 21 Sep 2017 10:32:43 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:51353)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1dv2Ws-0002xG-KY
	for grub-devel@gnu.org; Thu, 21 Sep 2017 10:32:38 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 4C599C1578; Thu, 21 Sep 2017 10:32:37 -0400 (EDT)
Date: Thu, 21 Sep 2017 10:32:37 -0400
To: Frank Scheiner <frank.scheiner@web.de>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>, 664128@bugs.debian.org,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
Message-ID: <20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Thu, 21 Sep 2017 14:32:44 -0000

On Thu, Sep 21, 2017 at 02:49:53PM +0200, Frank Scheiner wrote:
> On 09/21/2017 02:21 PM, John Paul Adrian Glaubitz wrote:
> > [...]
> > What we need are people who are willing to extensively test d-i
> > images with GRUB on powerpc and ppc64 and report back.
>=20
> I can offer to test with all sorts of Power Mac G4s and an Xserve G4 fo=
r
> powerpc. I still need to buy a few CD-RWs though. :-)
>=20
>  Also, I'm
> > not yet sure whether I have understood how exactly GRUB is properly
> > configured and used on powerpc and ppc64.
>=20
> (1) Mathieu's pointer to [1] (with Grub's expectations) came a little t=
oo
> late for me and the howto I provided on [2].
>=20
> (2) It looks like Rog=C3=A9rio Brito on [3] wanted to make sure that hi=
s Grub
> installation also works with what yaboot "dictated" during installation
> (e.g. 800 KB HFS partition, etc.).
>=20
> I'm unsure what the best approach would be. Assuming that on updates to=
 Grub
> a new grub.img needs to be created, with approach (2) only a single fil=
e
> needs to be copied to the HFS partition. With approach (1) I actually d=
on't
> know if the HFS partition will contain all the Grub modules in addition=
. But
> approach (1) seems to be the "default" for Grub and most likely the shi=
pped
> tools also have the same expectations.
>=20
> [1]: https://bugs.debian.org/691207
>=20
> [2]: https://lists.debian.org/debian-powerpc/2017/09/msg00034.html
>=20
> [3]: http://cynic.cc/blog/posts/running_grub2_on_powerpc_macs/

Well in the case of IBM power systems, you use a DOS MBR partition scheme
and you create a Prep boot partition, which should be 1MB or so in size,
and grub is installed there as a raw image.  Has been working fine for
a while as far as I have been able to tell.  The grub modules stay in
whatever /boot is on, and the grub image generated contains enough of
grub to read filesystems and is loaded by the firmware from the prep
boot partition (it litterally reads that partition into ram as raw data,
and executes it).  This is why the prep boot partition has to be large
enough to hold whatever the grub image with required starting modules
needs.

--=20
Len Sorensen

