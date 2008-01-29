Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJvAC-0004t8-KE
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 13:26:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJvAA-0004rA-Oc
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:26:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJvA8-0004pv-MI
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:26:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJvA8-0004ps-F1
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:26:24 -0500
Received: from wx-out-0506.google.com ([66.249.82.231])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJvA8-0003Z5-3J
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:26:24 -0500
Received: by wx-out-0506.google.com with SMTP id s7so1787393wxc.24
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 10:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=5+wkIryqavadfm3qA5c81kq6Ox0x10S4vhEzGr5MCa4=;
	b=Pr+9kskO8deALRl3O+Flz2qVLpBZOCU3V2D0CKmN82LeB2yXaOvxwYyhIVP2vKZ3BfGYR2Ge4B8yMH7zRg9FwJwW58rU7F9jK2bHgQkFPzvJH2Vo/1timvVmikG15ZDLxel1jRjz4dryP9q2RYJdmjwhvx4mmsaePc2M/uM5Ekg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=v0E6F+Tfv3ZxF/tSxfxbWYKm5acfh55S09bpRDV1/4fzLkVOw5O+Ngw2y3HsHnO7BKYhZ/EOlZQ5UttFgxV0/SvHK9VrlR+UR7poTXuVJYgiV/PyDU4Au2NN4kNRBZiltZTSmg3o9mpC13mEWNPZZNtb9NP7HjNJ56cNOE5nQGA=
Received: by 10.110.42.13 with SMTP id p13mr3098784tip.31.1201631181917;
	Tue, 29 Jan 2008 10:26:21 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Tue, 29 Jan 2008 10:26:21 -0800 (PST)
Message-ID: <ca0f59980801291026l4fba3980t63eb37f6a5975a06@mail.gmail.com>
Date: Wed, 30 Jan 2008 02:26:21 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080129181124.GA1341@kirkkit.kollasch.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801271053s49b8dfbes356e6e496687759b@mail.gmail.com>
	<ca0f59980801271155w1890348fr7c0ac3a0f0e7c60c@mail.gmail.com>
	<20080127200634.GA8249@thorin>
	<ca0f59980801271210o276831acs9ca4eca2badf4f8a@mail.gmail.com>
	<20080128091133.GA14058@thorin>
	<ca0f59980801280348r686d3445qc24a7641228ffd29@mail.gmail.com>
	<1201531036.5105.12.camel@k9.localnet>
	<20080129071156.GZ1341@kirkkit.kollasch.net>
	<ca0f59980801282320k1377d952gcdefffd6e10cd237@mail.gmail.com>
	<20080129181124.GA1341@kirkkit.kollasch.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out kernel loader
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
X-List-Received-Date: Tue, 29 Jan 2008 18:26:27 -0000

On Jan 30, 2008 2:11 AM,  <jakllsch@kollasch.net> wrote:
>
> On Tue, Jan 29, 2008 at 03:20:12PM +0800, Bean wrote:
> > On Jan 29, 2008 3:11 PM,  <jakllsch@kollasch.net> wrote:
> > > On Mon, Jan 28, 2008 at 06:37:16AM -0800, walt wrote:
> > > >
> > > > When I type 'boot' after loading the netbsd kernel with multiboot, the
> > > > machine reboots instantly instead of starting the OS.
> > > >
> > > > Any ideas?
> > > >
> > >
> > > I've encountered this in qemu where it tells you you are executing code
> > > outside ram/rom at the kernel virtual entry address of 0xc0100000. The
> > > NetBSD/i386 kernel needs to be loaded/entered at physical address
> > > 0x00100000, it's, however, linked to run at 0xc0100000.
> > >
> > > This is trivial to fix, but the trivial fix may not be the right fix.
> > >
> > > Now if only I was having more luck when grub2 was loaded from coreboot.
> > > But that's another thread maybe.
> >
> > my previous multiboot patch fix this problem.
>
> Did that make it into the repository yet?

no, you need to find it among the replies.

-- 
Bean


