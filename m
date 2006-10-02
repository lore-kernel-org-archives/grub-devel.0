Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GUHKc-0001eA-Vg
	for mharc-grub-devel@gnu.org; Mon, 02 Oct 2006 02:31:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GUHKb-0001cb-It
	for grub-devel@gnu.org; Mon, 02 Oct 2006 02:31:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GUHKZ-0001bp-Rs
	for grub-devel@gnu.org; Mon, 02 Oct 2006 02:31:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GUHKZ-0001bl-LR
	for grub-devel@gnu.org; Mon, 02 Oct 2006 02:31:11 -0400
Received: from [212.27.42.27] (helo=smtp1-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GUHQU-00022W-Ro
	for grub-devel@gnu.org; Mon, 02 Oct 2006 02:37:19 -0400
Received: from imp2-g19.free.fr (imp2-g19.free.fr [212.27.42.2])
	by smtp1-g19.free.fr (Postfix) with ESMTP id 5DB66689B0
	for <grub-devel@gnu.org>; Mon,  2 Oct 2006 08:31:10 +0200 (CEST)
Received: by imp2-g19.free.fr (Postfix, from userid 33)
	id 4E54BA50E; Mon,  2 Oct 2006 08:31:10 +0200 (CEST)
Received: from 129.184.84.11 ([129.184.84.11]) 
	by imp2-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Mon, 02 Oct 2006 08:31:10 +0200
Message-ID: <1159770670.4520b22e3cac4@imp2-g19.free.fr>
Date: Mon, 02 Oct 2006 08:31:10 +0200
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1159443706.451bb4fad4e1a@imp6-g19.free.fr>
	<87zmck15gp.fsf@xs4all.nl>
	<1159451113.451bd1e94a4d9@imp1-g19.free.fr>
	<1159506632.21826.32.camel@diesel>
	<1159513142.451cc4361703a@imp1-g19.free.fr>
	<1159535802.5255.4.camel@diesel>
In-Reply-To: <1159535802.5255.4.camel@diesel>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 129.184.84.11
Content-Transfer-Encoding: quoted-printable
Subject: Re: Grub for ia64 - function descriptors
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
X-List-Received-Date: Mon, 02 Oct 2006 06:31:13 -0000

Quoting Hollis Blanchard <hollis@penguinppc.org>:

> On Fri, 2006-09-29 at 08:59 +0200, tgingold@free.fr wrote:
> > Quoting Hollis Blanchard <hollis@penguinppc.org>:
> >
> > > On Thu, 2006-09-28 at 15:45 +0200, tgingold@free.fr wrote:
> > > >
> > > >           if (grub_strcmp (name, "grub_mod_init") =3D=3D 0)
> > > >             mod->init =3D (void (*) (grub_dl_t)) sym->st_value;
> > > >
> > > > This won't work on ia64 AFAIK.
> > >
> > > Can't this problem be solved with an architecture-specific macro?
> > >
> > > FWIW, 64-bit PowerPC also uses function descriptors. They look some=
thing
> > > like:
> > >         long code_address
> > >         long table_of_contents
> > >         long unused
> > >
> > > The table_of_contents (TOC) value needs to be placed into r2 when
> > > jumping at code_address (and of course the old one needs to be rest=
ored
> > > when returning).
> > Indeed, same issue.
> >
> > >I assume IA64 is similar here, and given that, a
> > > module_jump function implemented in assembly by each architecture w=
ould
> > > solve this problem.
> > I'd prefer modules to export pointers. Seems to be easier to deal.
>
> I don't know what you mean; please elaborate (with pseudo-code if
> possible).

I'd propose modules export struct grub_dl.  This struct contains init and=
 fini
functions pointers.
Getting the address of a data structure is much more portable.
Dealing with function pointers would be a matter of the relocator.

Tristan.


