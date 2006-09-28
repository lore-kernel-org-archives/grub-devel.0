Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GSwCV-0004vf-JG
	for mharc-grub-devel@gnu.org; Thu, 28 Sep 2006 09:45:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GSwCT-0004tg-J9
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:45:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GSwCQ-0004pH-MT
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:45:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GSwCQ-0004p3-IM
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:45:14 -0400
Received: from [212.27.42.29] (helo=smtp3-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GSwHW-0005Zf-47
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:50:30 -0400
Received: from imp1-g19.free.fr (imp1-g19.free.fr [212.27.42.1])
	by smtp3-g19.free.fr (Postfix) with ESMTP id 9A4454974C
	for <grub-devel@gnu.org>; Thu, 28 Sep 2006 15:45:13 +0200 (CEST)
Received: by imp1-g19.free.fr (Postfix, from userid 33)
	id 707204627; Thu, 28 Sep 2006 15:45:13 +0200 (CEST)
Received: from 129.184.84.11 ([129.184.84.11]) 
	by imp1-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Thu, 28 Sep 2006 15:45:13 +0200
Message-ID: <1159451113.451bd1e94a4d9@imp1-g19.free.fr>
Date: Thu, 28 Sep 2006 15:45:13 +0200
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1159443706.451bb4fad4e1a@imp6-g19.free.fr>
	<87zmck15gp.fsf@xs4all.nl>
In-Reply-To: <87zmck15gp.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 129.184.84.11
Content-Transfer-Encoding: quoted-printable
Subject: Re: Grub for ia64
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
X-List-Received-Date: Thu, 28 Sep 2006 13:45:18 -0000

Quoting Marco Gerards <mgerards@xs4all.nl>:

> tgingold@free.fr writes:
>
> Hi,
>
> > this is a port of grub2 to ia64.  ia64 systems (itanium) are EFI base=
d so
> this
> > port reuse existing EFI infrastructure.
>
> This is truly great, thanks a lot for doing this! :-)
>
> First of all, the same comment as for your other emails.  Please use
> diff -up and inline the patches and write changelog entries.  I like
> that you split up the patches so they can be reviewed and separately.
>
> Next week or weeks I will be quite busy and won't have time for GRUB
> hacking or to review patches.  But I will try to do so ASAP, or
> hopefully Okuji will have the time to do so.  I hope you will be
> patient, I want this in ASAP. :)
>
> > fat.diffs: fix 64bits issues and make filename match case insensitive=
.
>
> Can you please explain why you want this in detail?  I know there are
> issues with EFI to determine the prefix.  My guess is that is why you
> want to change this.
Yes.

>  But I am afraid this might not be a generic
> solution so I hope we can discuss the problem first.
I suppose you can't use mixed case filename currently for FAT fs.  This
patch fixes that.

> > [I think most 64 bits issues have already been reported recently and
> > independently by the mail grub2 64bit system compatible]
>
> Cool.  I assume these patches are in CVS now?
AFAIK not yet integrated.

> > modules.diffs:
> > currently the ia64 port cannot load modules.  This patch makes slight
> changes
> > so that grub can be completly prelinked without removing the dynamic
> loading
> > feature.
> > I think it is worth for three reasons:
> > * it makes initial port easier.
>
> Right, we had that with the PPC port too.  I will have a look if it
> doesn't break anything for other archs.
>
> I hope you are willing to implement whatever is required for module
> loading for IA64.  Module loading is an essential part of the GRUB 2
> design and I prefer having the same behavior for every port.
Sure.

> > * the current common code can't work on ia64 (on ia64 a function poin=
ter is
> a
> > descriptor and not the address of the first function instruction).
>
> Can you give some examples by using code?  Certainly we would have to
> aim for module loading at some point in time. :)
Yes, cf kern/dl.c:

	  if (grub_strcmp (name, "grub_mod_init") =3D=3D 0)
	    mod->init =3D (void (*) (grub_dl_t)) sym->st_value;

This won't work on ia64 AFAIK.

> > * grub-emu doesn't have dynamic modules and could reuse this work to =
remove
> > most of #ifdef/#endif GRUB_UTIL
>
> *Please* do not mess around too much with grub-emu.  I can perfectly
> understand why people want all kind of things changed in grub-emu and
> I would certainly like to have module support there (IIRC there were
> patches sent in, some of which I still have to review, etc :-/).
>
> It's important to know why I wrote grub-emu.  It is mainly a debugging
> tool.  For example you don't want to implement a filesystem or work on
> the commandline interface without such tool.  Having module loading
> only is just annoying so GRUB_UTIL can't and won't be removed.
From my point of view, GRUB_UTIL could be removed without adding modules
to grub-emu.  This would be slightly cleaner.

> Actually, it is technically almost impossible to do modules loading in
> every case on every processor.  For example take the PPC, some
> relocations are almost impossible or very hard to implement in
> userspace.
Looks strange.  How does ld.so works on these systems ?

> > I have also written a few additionnal EFI specific commands I will po=
st
> later.
>
> I am looking forwards to your patches.
Ok.

Thanks,
Tristan.


