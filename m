Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJpxj-0000Ly-VO
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 07:53:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJpxh-0000LN-PR
	for grub-devel@gnu.org; Tue, 29 Jan 2008 07:53:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJpxg-0000L7-9v
	for grub-devel@gnu.org; Tue, 29 Jan 2008 07:53:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJpxg-0000Ky-5Y
	for grub-devel@gnu.org; Tue, 29 Jan 2008 07:53:12 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tgingold@free.fr>) id 1JJpxf-000249-Qc
	for grub-devel@gnu.org; Tue, 29 Jan 2008 07:53:12 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id B62F517F579;
	Tue, 29 Jan 2008 13:53:07 +0100 (CET)
Received: from imp6-g19.free.fr (imp6-g19.free.fr [212.27.42.6])
	by smtp8-g19.free.fr (Postfix) with ESMTP id A6AB617F50F;
	Tue, 29 Jan 2008 13:53:07 +0100 (CET)
Received: by imp6-g19.free.fr (Postfix, from userid 33)
	id 2125B22C4; Tue, 29 Jan 2008 13:53:04 +0100 (CET)
Received: from dhcp-guest.act-europe.fr (dhcp-guest.act-europe.fr
	[212.99.106.127]) by imp.free.fr (IMP) with HTTP 
	for <tgingold@212.27.42.71>; Tue, 29 Jan 2008 13:53:03 +0100
Message-ID: <1201611183.479f21af74422@imp.free.fr>
Date: Tue, 29 Jan 2008 13:53:03 +0100
From: tgingold@free.fr
To: Robert Millan <rmh@aybabtu.com>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129054931.GA12985@saphi> <20080129090858.GF30048@thorin>
	<1201601421.479efb8dd6956@imp.free.fr>
	<20080129110709.GA21934@thorin>
In-Reply-To: <20080129110709.GA21934@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.8
X-Originating-IP: 212.99.106.127
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: tgingold@free.fr, The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: IA64 port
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
X-List-Received-Date: Tue, 29 Jan 2008 12:53:13 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Tue, Jan 29, 2008 at 11:10:21AM +0100, tgingold@free.fr wrote:
> > Quoting Robert Millan <rmh@aybabtu.com>:
> >
> > > On Tue, Jan 29, 2008 at 06:49:31AM +0100, Tristan Gingold wrote:
> > > > -MAINTAINER_CLEANFILES =3D $(srcdir)/configure $(addprefix
> > > $(srcdir)/,$(MKFILES))
> > > > +MAINTAINER_CLEANFILES =3D $(srcdir)/configure $(MKFILES)
> > > >
> > > >  # The default target.
> > > >  all: all-local
> > > >
> > > >  ### Include an arch-specific Makefile.
> > > > -$(addprefix $(srcdir)/,$(MKFILES)): %.mk: %.rmk genmk.rb
> > > > +$(MKFILES): %.mk: %.rmk genmk.rb
> > >
> > > Don't these two break srcdir !=3D objdir builds?
> >
> > We wrote .mk files in srcdir, and this behaviour is kept.  Did I miss=
 your
> point
> > ?
>
> But mkfile generation itself can also happen when srcdir !=3D objdir, c=
an it?

Right.  I fail to understand your point: how did the patch break srcdir !=
=3D
objdir ?  I tested it with srcdir !=3D objdir.


