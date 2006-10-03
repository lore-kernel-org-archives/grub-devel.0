Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GUbC4-0003HS-Tk
	for mharc-grub-devel@gnu.org; Mon, 02 Oct 2006 23:43:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GUbC2-0003GX-Iu
	for grub-devel@gnu.org; Mon, 02 Oct 2006 23:43:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GUbC0-0003FY-Sk
	for grub-devel@gnu.org; Mon, 02 Oct 2006 23:43:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GUbC0-0003FV-NW
	for grub-devel@gnu.org; Mon, 02 Oct 2006 23:43:40 -0400
Received: from [212.27.42.27] (helo=smtp1-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GUbI8-0005Rh-3s
	for grub-devel@gnu.org; Mon, 02 Oct 2006 23:50:00 -0400
Received: from imp3-g19.free.fr (imp3-g19.free.fr [212.27.42.3])
	by smtp1-g19.free.fr (Postfix) with ESMTP id CC132BA85
	for <grub-devel@gnu.org>; Tue,  3 Oct 2006 05:43:39 +0200 (CEST)
Received: by imp3-g19.free.fr (Postfix, from userid 33)
	id 9C6DE8CF1; Tue,  3 Oct 2006 06:04:59 +0200 (CEST)
Received: from boi78-1-82-232-198-173.fbx.proxad.net
	(boi78-1-82-232-198-173.fbx.proxad.net [82.232.198.173]) 
	by imp3-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Tue, 03 Oct 2006 06:04:59 +0200
Message-ID: <1159848299.4521e16b8c68d@imp3-g19.free.fr>
Date: Tue, 03 Oct 2006 06:04:59 +0200
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1159443706.451bb4fad4e1a@imp6-g19.free.fr>
	<87zmck15gp.fsf@xs4all.nl>
	<1159451113.451bd1e94a4d9@imp1-g19.free.fr>
	<1159506632.21826.32.camel@diesel>
	<1159513142.451cc4361703a@imp1-g19.free.fr>
	<1159535802.5255.4.camel@diesel>
	<1159770670.4520b22e3cac4@imp2-g19.free.fr>
	<1159841871.3746.272390756@webmail.messagingengine.com>
In-Reply-To: <1159841871.3746.272390756@webmail.messagingengine.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 82.232.198.173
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
X-List-Received-Date: Tue, 03 Oct 2006 03:43:43 -0000

Selon Hollis Blanchard <hollis@penguinppc.org>:

>
> On Mon, 02 Oct 2006 08:31:10 +0200, tgingold@free.fr said:
> > Quoting Hollis Blanchard <hollis@penguinppc.org>:
[...]
> > > > >I assume IA64 is similar here, and given that, a
> > > > > module_jump function implemented in assembly by each architectu=
re
> would
> > > > > solve this problem.
> > > > I'd prefer modules to export pointers. Seems to be easier to deal=
.
> > >
> > > I don't know what you mean; please elaborate (with pseudo-code if
> > > possible).
> >
> > I'd propose modules export struct grub_dl.  This struct contains init=
 and
> > fini
> > functions pointers.
> > Getting the address of a data structure is much more portable.
> > Dealing with function pointers would be a matter of the relocator.
>
> It looks like this is only done twice in the current code: mod->init an=
d
> mod->fini. Wouldn't it be easy to do this:
> --- kern/dl.c   28 May 2006 23:01:43 -0000      1.12
> +++ kern/dl.c   3 Oct 2006 02:15:51 -0000
> @@ -380,9 +380,9 @@ grub_dl_resolve_symbols (grub_dl_t mod,
>               return grub_errno;
>
>           if (grub_strcmp (name, "grub_mod_init") =3D=3D 0)
> -           mod->init =3D (void (*) (grub_dl_t)) sym->st_value;
> +           mod->init =3D grub_dl_arch_func (sym->st_value);
>           else if (grub_strcmp (name, "grub_mod_fini") =3D=3D 0)
> -           mod->fini =3D (void (*) (void)) sym->st_value;
> +           mod->fini =3D grub_dl_arch_func (sym->st_value);
>           break;
>
>         case STT_SECTION:
To create descriptor, grub_dl_arch_func have to grub_malloc memory.  How =
to free
it ?

I always prefer to use static memory when I can do that: code is smaller =
and
safer.  That's the reason why I'd prefer to have struct grub_dl declared =
static.
Of course this is just my opinion.

Tristan.


