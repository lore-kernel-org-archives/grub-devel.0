Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJnQP-0008TI-St
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 05:10:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJnQO-0008TD-OT
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:10:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJnQN-0008T1-4J
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:10:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJnQM-0008Sx-V2
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:10:39 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tgingold@free.fr>) id 1JJnQM-0000tQ-KA
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:10:38 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id C21A917F542;
	Tue, 29 Jan 2008 11:10:24 +0100 (CET)
Received: from imp6-g19.free.fr (imp6-g19.free.fr [212.27.42.6])
	by smtp8-g19.free.fr (Postfix) with ESMTP id ADA4017F541;
	Tue, 29 Jan 2008 11:10:24 +0100 (CET)
Received: by imp6-g19.free.fr (Postfix, from userid 33)
	id 1D19042BA; Tue, 29 Jan 2008 11:10:22 +0100 (CET)
Received: from dhcp-guest.act-europe.fr (dhcp-guest.act-europe.fr
	[212.99.106.127]) by imp.free.fr (IMP) with HTTP 
	for <tgingold@212.27.42.71>; Tue, 29 Jan 2008 11:10:21 +0100
Message-ID: <1201601421.479efb8dd6956@imp.free.fr>
Date: Tue, 29 Jan 2008 11:10:21 +0100
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>,
	Robert Millan <rmh@aybabtu.com>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129054931.GA12985@saphi> <20080129090858.GF30048@thorin>
In-Reply-To: <20080129090858.GF30048@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.8
X-Originating-IP: 212.99.106.127
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 29 Jan 2008 10:10:40 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Tue, Jan 29, 2008 at 06:49:31AM +0100, Tristan Gingold wrote:
> > -MAINTAINER_CLEANFILES =3D $(srcdir)/configure $(addprefix
> $(srcdir)/,$(MKFILES))
> > +MAINTAINER_CLEANFILES =3D $(srcdir)/configure $(MKFILES)
> >
> >  # The default target.
> >  all: all-local
> >
> >  ### Include an arch-specific Makefile.
> > -$(addprefix $(srcdir)/,$(MKFILES)): %.mk: %.rmk genmk.rb
> > +$(MKFILES): %.mk: %.rmk genmk.rb
>
> Don't these two break srcdir !=3D objdir builds?

We wrote .mk files in srcdir, and this behaviour is kept.  Did I miss you=
r point
?


