Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtMyN-0007jb-HZ
	for mharc-grub-devel@gnu.org; Wed, 18 Dec 2013 14:39:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36654)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stefano.Stabellini@citrix.com>) id 1VtMyF-0007ff-5j
	for grub-devel@gnu.org; Wed, 18 Dec 2013 14:39:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Stefano.Stabellini@citrix.com>) id 1VtMy9-0000Gb-5t
	for grub-devel@gnu.org; Wed, 18 Dec 2013 14:39:51 -0500
Received: from smtp.citrix.com ([66.165.176.89]:17768)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stefano.Stabellini@citrix.com>) id 1VtMy9-0000GT-1e
	for grub-devel@gnu.org; Wed, 18 Dec 2013 14:39:45 -0500
X-IronPort-AV: E=Sophos;i="4.95,508,1384300800"; d="scan'208";a="85888713"
Received: from accessns.citrite.net (HELO FTLPEX01CL03.citrite.net)
	([10.9.154.239])
	by FTLPIPO01.CITRIX.COM with ESMTP; 18 Dec 2013 19:39:42 +0000
Received: from ukmail1.uk.xensource.com (10.80.16.128) by smtprelay.citrix.com
	(10.13.107.80) with Microsoft SMTP Server id 14.2.342.4;
	Wed, 18 Dec 2013 14:39:41 -0500
Received: from kaball.uk.xensource.com ([10.80.2.59])	by
	ukmail1.uk.xensource.com with esmtp (Exim 4.69)	(envelope-from
	<stefano.stabellini@eu.citrix.com>)	id 1VtMy6-00043N-0h;
	Wed, 18 Dec 2013 19:39:42 +0000
Date: Wed, 18 Dec 2013 19:39:09 +0000
From: Stefano Stabellini <stefano.stabellini@eu.citrix.com>
X-X-Sender: sstabellini@kaball.uk.xensource.com
To: =?UTF-8?Q?Vladimir_'=CF=86-coder=2Fphcoder'_Serbinenko?=
	<phcoder@gmail.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
In-Reply-To: <52B1B82D.9050501@gmail.com>
Message-ID: <alpine.DEB.2.02.1312181936470.8667@kaball.uk.xensource.com>
References: <527EA084.6000706@gmail.com> <529617B7.2020507@gmail.com>
	<52961CD5.1040009@m2r.biz> <20131127213552.3120f5e5@opensuse.site>
	<52973FF8.7040502@m2r.biz> <52974D98.3090608@gmail.com>
	<5297508C.40607@m2r.biz> <52987A43.9070806@m2r.biz>
	<52987D7F.3050006@gmail.com> <52988F86.6050008@m2r.biz>
	<529DB2F1.4080509@m2r.biz> <529DB363.7080003@gmail.com>
	<529DBED9.80105@m2r.biz> <529DC07E.8000201@gmail.com>
	<529DE3FD.90002@m2r.biz> <529DF9D5.2060301@gmail.com>
	<529E03FB.90603@m2r.biz>
	<52A1B0CB.3000705@m2r.biz> <52A1B5E8.5090709@gmail.com>
	<52A1E2CD.9030002@m2r.biz> <52A1E56E.3070105@gmail.com>
	<52A1EBAB.5090006@m2r.biz> <52A2F341.9010606@gmail.com>
	<52A5961A.2010608@m2r.biz> <52B02B13.1000103@m2r.biz>
	<52B02F84.6070403@gmail.com>
	<52B04D6E.3070700@m2r.biz> <52B0527C.40104@gmail.com>
	<52B057BD.8070701@m2r.biz> <52B05AF1.1040508@gmail.com>
	<52B05B5C.1080901@m2r.biz> <52B06131.8040809@m2r.biz>
	<52B1B82D.9050501@gmail.com>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="1342847746-1730941624-1387395549=:8667"
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Fabio Fantoni <fabio.fantoni@m2r.biz>,
	xen-devel <xen-devel@lists.xensource.com>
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
X-List-Received-Date: Wed, 18 Dec 2013 19:39:57 -0000

--1342847746-1730941624-1387395549=:8667
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Wed, 18 Dec 2013, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 17.12.2013 15:35, Fabio Fantoni wrote:
> > Il 17/12/2013 15:10, Fabio Fantoni ha scritto:
> >> Il 17/12/2013 15:08, Vladimir '=CF=86-coder/phcoder' Serbinenko ha scr=
itto:
> >>>> Thanks.
> >>>> Now there is another error, probably introduced by xenfb support:
> >>>>
> >>> doesn't look like related to xenfb. Is it 64-bit or PAE guest?
> >>
> >> 64 bit
> >=20
> > I did "git reset --hard" to commit "Remove grub_bios_interrupt on
> > coreboot." and then I applied only
> > "grub-core/lib/x86_64/xen/relocator.S: Fix hypercall ABI violation."
> > commit.
> > Now the Sid domU boot correctly, therefore the regression is caused by
> > "xenfb" or "xen grants to v1" commit, should I find the exact commit
> > that causes that problem or these informations are enough for you?
>=20
> It's because of vfb. Apparently vfb framebuffer stays mapped as rw even
> after vfb shutdown
> phcoder@debian:15:52:40:~/grub2$ sudo xenstore-ls
> /local/domain/54/device/vfb
> 0 =3D ""
>  backend =3D "/local/domain/0/backend/vfb/54/0"
>  backend-id =3D "0"
>  state =3D "1"
> phcoder@debian:15:52:51:~/grub2$ sudo xenstore-ls
> /local/domain/0/backend/vfb/54/0
> frontend =3D "/local/domain/54/device/vfb/0"
> frontend-id =3D "54"
> online =3D "1"
> state =3D "2"
> domain =3D "grub"
> vnc =3D "1"
> vnclisten =3D "127.0.0.1"
> vncdisplay =3D "0"
> vncunused =3D "1"
> sdl =3D "0"
> opengl =3D "0"
> feature-resize =3D "1"
> hotplug-status =3D "connected"
>=20
> When I do "dry vfb": do everything except writing vfb state problem
> disappears. So my question would be:
> - how can I inspect how backend maps framebuffer pages?

There is only one xenfb backend: hw/display/xenfb.c in the QEMU source
tree.


> - Why does it map as rw and not ro? It doesn't need to write to framebuff=
er?

Actually it is mapping it RO, see hw/display/xenfb.c:xenfb_map_fb


> - How do I force it to drop the mapping?

Theoretically QEMU should drop the mapping at disconnect time:

hw/display/xenfb.c:fb_disconnect

    /*
     * FIXME: qemu can't un-init gfx display (yet?).
     *   Replacing the framebuffer with anonymous shared memory
     *   instead.  This releases the guest pages and keeps qemu happy.
     */
    fb->pixels =3D mmap(fb->pixels, fb->fbpages * XC_PAGE_SIZE,
                      PROT_READ | PROT_WRITE, MAP_SHARED | MAP_ANON,
                      -1, 0);
--1342847746-1730941624-1387395549=:8667--

