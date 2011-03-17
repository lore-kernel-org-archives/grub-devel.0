Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q0E2e-00050U-Cy
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2011 10:19:08 -0400
Received: from [140.186.70.92] (port=35181 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q0E2Z-0004qe-FD
	for grub-devel@gnu.org; Thu, 17 Mar 2011 10:19:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q0E2Q-0008Th-1H
	for grub-devel@gnu.org; Thu, 17 Mar 2011 10:18:55 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:52227)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q0E2P-0008TZ-Sk
	for grub-devel@gnu.org; Thu, 17 Mar 2011 10:18:53 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 4952CFED; Thu, 17 Mar 2011 10:18:53 -0400 (EDT)
Date: Thu, 17 Mar 2011 10:18:53 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20110317141853.GK343@caffeine.csclub.uwaterloo.ca>
References: <20110316151332.GC343@caffeine.csclub.uwaterloo.ca>
	<4D80D75C.9080007@gmail.com>
	<20110316173216.GE343@caffeine.csclub.uwaterloo.ca>
	<4D810D54.1020008@cfl.rr.com>
	<20110316192358.GG343@caffeine.csclub.uwaterloo.ca>
	<20110316200908.GH343@caffeine.csclub.uwaterloo.ca>
	<4D811B40.5090302@gmail.com>
	<20110316220021.GI343@caffeine.csclub.uwaterloo.ca>
	<4D8136A5.10502@gmail.com>
	<20110317140606.GJ343@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20110317140606.GJ343@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Subject: Re: How to debug 'out of disk' error.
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
X-List-Received-Date: Thu, 17 Mar 2011 14:19:07 -0000

On Thu, Mar 17, 2011 at 10:06:06AM -0400, Lennart Sorensen wrote:
> On Wed, Mar 16, 2011 at 11:16:05PM +0100, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
> > On 16.03.2011 23:00, Lennart Sorensen wrote:
> > > On Wed, Mar 16, 2011 at 09:19:12PM +0100, Vladimir '=CF=86-coder/ph=
coder' Serbinenko wrote:
> > >  =20
> > >> Following may help:
> > >> =3D=3D=3D modified file 'grub-core/disk/i386/pc/biosdisk.c'
> > >> --- grub-core/disk/i386/pc/biosdisk.c    2011-01-04 14:42:47 +0000
> > >> +++ grub-core/disk/i386/pc/biosdisk.c    2011-03-16 20:17:57 +0000
> > >> @@ -80,6 +80,9 @@
> > >>    regs.flags =3D GRUB_CPU_INT_FLAGS_DEFAULT;
> > >> =20
> > >>    grub_bios_interrupt (0x13, &regs);
> > >> +  if (!(regs.flags & GRUB_CPU_INT_FLAGS_CARRY))
> > >> +    return 0;
> > >> +
> > >>    return (regs.eax >> 8) & 0xff;
> > >>  }
> > >>    =20
> > > I now got this:
> > >
> > > GRUB loading.
> > > Welcome to GRUB!
> > >
> > > int13_ext fixup due to CARRY flag
> > > int13_ext fixup due to CARRY flag
> > > int13_ext fixup due to CARRY flag
> > > int13_ext fixup due to CARRY flag
> > > int13_ext fixup due to CARRY flag
> > > int13_ext fixup due to CARRY flag
> > > int13_ext fixup due to CARRY flag
> > > int13_ext fixup due to CARRY flag
> > > int13_ext fixup due to CARRY flag
> > >  =20
> > It's not really a fixup. Correct return on no error is CF=3D0 AH=3D0.=
 Some
> > BIOSes in some other functions returned CF=3D0, AH!=3D 0 on no error =
so it
> > was a wild guess.
> > > Failed int13_ext call: ah=3D42, drive=3D80, dap=3D   6fe00 returned=
 eax=3D8000
> > >  =20
> > Error 0x80 according to
> > http://www.delorie.com/djgpp/doc/rbinter/it/34/2.html means timeout.
> > Following code would retry on timeout:
> > =3D=3D=3D modified file 'grub-core/disk/i386/pc/biosdisk.c'
> > --- grub-core/disk/i386/pc/biosdisk.c    2011-01-04 14:42:47 +0000
> > +++ grub-core/disk/i386/pc/biosdisk.c    2011-03-16 22:13:12 +0000
> > @@ -72,6 +72,8 @@
> >  grub_biosdisk_rw_int13_extensions (int ah, int drive, void *dap)
> >  {
> >    struct grub_bios_int_registers regs;
> > +  int tries =3D 4;
> > + retry:
> >    regs.eax =3D ah << 8;
> >    /* compute the address of disk_address_packet */
> >    regs.ds =3D (((grub_addr_t) dap) & 0xffff0000) >> 4;
> > @@ -80,6 +82,16 @@
> >    regs.flags =3D GRUB_CPU_INT_FLAGS_DEFAULT;
> > =20
> >    grub_bios_interrupt (0x13, &regs);
> > +  if (!(regs.flags & GRUB_CPU_INT_FLAGS_CARRY))
> > +    return 0;
> > +
> > +  if (((regs.eax >> 8) & 0xff) =3D=3D 0x80 && tries)
> > +    {
> > +      grub_millisleep (10);
> > +      tries--;
> > +      goto retry;
> > +    }
> > +
> >    return (regs.eax >> 8) & 0xff;
> >  }
> > =20
> >=20
> > > error: hd0 out of disk.
> > > Entering rescue mode...
> > > grub rescue>
> > >
> > > I am now using 1.99-rc1.  Here is the biosdisk.c with my changes.
> > >
> > >  =20
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > http://lists.gnu.org/mailman/listinfo/grub-devel
> > >  =20
>=20
> I am trying that now.
>=20
> By the way I think I spotted a bug:
>=20
>       else
>         if (grub_biosdisk_rw_int13_extensions (cmd + 0x42, data->drive,=
 dap))
>           {
>             /* Fall back to the CHS mode.  */
>             data->flags &=3D ~GRUB_BIOSDISK_FLAG_LBA;
>             disk->total_sectors =3D data->cylinders * data->heads * dat=
a->sectors;
>             return grub_biosdisk_rw (cmd, disk, sector, size, segment);
>           }
>=20
> I think that + 0x42 is wrong.  The extended commands are 0x40 above the
> normal ones.  + 0x40 makes more sense to me.
>=20
> 0x42 =3D extended read.
> 0x02 =3D normal read.
>=20
> 0x48 =3D extended parameter read.
> 0x08 =3D normal parameter read.

Never mind.  cmd =3D 0 for read, not 0x2.  Oh well.  I found it adds 0x02
in _standard, so it works the same.

Still testing the other stuff.

--=20
Len Sorensen

