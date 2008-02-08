Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNRYX-0004NL-JZ
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2008 06:38:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNRYV-0004N1-UR
	for grub-devel@gnu.org; Fri, 08 Feb 2008 06:38:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNRYV-0004Mp-Eb
	for grub-devel@gnu.org; Fri, 08 Feb 2008 06:38:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNRYV-0004Mm-8P
	for grub-devel@gnu.org; Fri, 08 Feb 2008 06:38:07 -0500
Received: from bigbox.boeglin.org ([88.191.20.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@boeglin.org>) id 1JNRYU-0004ec-VO
	for grub-devel@gnu.org; Fri, 08 Feb 2008 06:38:07 -0500
Received: by bigbox.boeglin.org (Postfix, from userid 1000)
	id 18B549408A; Fri,  8 Feb 2008 12:38:06 +0100 (CET)
Date: Fri, 8 Feb 2008 12:38:06 +0100
From: Alexandre Boeglin <alex@boeglin.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080208113806.GA3167@boeglin.org>
References: <20071118181403.GA11941@boeglin.org>
	<1c2f080f2d1aa07d2b518dc179bea58c@boeglin.org>
	<873asorcso.fsf@xs4all.nl> <20080205213409.GA21086@boeglin.org>
	<20080205221152.GB30724@thorin>
	<20080205231141.GD21086@boeglin.org> <20080206001104.GA2704@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20080206001104.GA2704@thorin>
User-Agent: Mutt/1.5.17+20080114 (2008-01-14)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2 efi patches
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
X-List-Received-Date: Fri, 08 Feb 2008 11:38:08 -0000

Le mer 06 f=E9v 2008 =E0 01:11:04 +0100, Robert Millan a =E9crit :
> On Wed, Feb 06, 2008 at 12:11:41AM +0100, Alexandre Boeglin wrote:
> > This was just a one line fix:
> >=20
> > Index: normal/arg.c
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > RCS file: /sources/grub/grub2/normal/arg.c,v
> > retrieving revision 1.7
> > diff -u -p -r1.7 arg.c
> > --- normal/arg.c        21 Jul 2007 23:32:28 -0000      1.7
> > +++ normal/arg.c        18 Nov 2007 15:12:05 -0000
> > @@ -313,7 +313,7 @@ grub_arg_parse (grub_command_t cmd, int
> >           if (grub_strlen (arg) =3D=3D 2)
> >             {
> >               for (curarg++; curarg < argc; curarg++)
> > -               if (add_arg (arg) !=3D 0)
> > +               if (add_arg (argv[curarg]) !=3D 0)
> >                   goto fail;
> >               break;
> >             }
>=20
> No idea what this is about.  Is there a thread that explains it?  :-)

Sorry, I should have been more verbose ... This is discussed in the begin=
ning
of this thread. Basically, when you type in the grub console
"echo -- a b", it will echo "-- --" instead of "a b"

Alex


