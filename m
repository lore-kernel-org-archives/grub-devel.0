Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JRXHq-0002k1-Uo
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2008 13:33:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JRXHn-0002eM-St
	for grub-devel@gnu.org; Tue, 19 Feb 2008 13:33:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JRXHk-0002Xn-Kk
	for grub-devel@gnu.org; Tue, 19 Feb 2008 13:33:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JRXHj-0002Wa-68
	for grub-devel@gnu.org; Tue, 19 Feb 2008 13:33:43 -0500
Received: from ti-out-0910.google.com ([209.85.142.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JRXHi-0002GZ-I5
	for grub-devel@gnu.org; Tue, 19 Feb 2008 13:33:43 -0500
Received: by ti-out-0910.google.com with SMTP id a20so1011757tia.10
	for <grub-devel@gnu.org>; Tue, 19 Feb 2008 10:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=A0FRnY6FPsbfr50W3uijFFg76KkJP08wc6cIzmfJAEY=;
	b=JoOWCwXLgEhtyg6CQzD1kwbrUTm/41BUvTmUZD9vG0GzUFvxtOiuQvzs6CmPL41FplidT+p6Ajop9q2hnyMmIPvnVGUxqtUVbhTeQWa0fUT9dp9+34WtjCh7NkghOK7bVhxKp5weQg+3khbERjIETJw3kuAewhZbsKZSTMzB5SU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=qLJRc2yEfuVBDRvgLARVA/hAuxw4W9F54xPkiRmNeZrc/HJQIlINkELhNjZMdw/TVXA/bV1WpmGsP6lK4swx0wI8HtKDHb4cTDO1arvWSpEgqX6fu1t0xoexJo83mUF2wJW+LQhd+449rxw02Q0J0ntGW4wv7C3Akuu1jSg7ud8=
Received: by 10.110.31.5 with SMTP id e5mr4674442tie.38.1203446020255;
	Tue, 19 Feb 2008 10:33:40 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Tue, 19 Feb 2008 10:33:40 -0800 (PST)
Message-ID: <ca0f59980802191033h41828089r2e558066f928ab1b@mail.gmail.com>
Date: Wed, 20 Feb 2008 02:33:40 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1203445197.27944.13.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <cuhb85-797.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
	<b80f61010802130841l68c25816v9dc37072a462a373@mail.gmail.com>
	<b80f61010802131050j323fd9fek89cf769377ce0ac7@mail.gmail.com>
	<rieo85-ek6.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
	<47BA2968.3090100@comcast.net>
	<20080219012552.07zm93ch40okkosw@webmail.spamcop.net>
	<ca0f59980802182314i543c43c0p644603fc96493501@mail.gmail.com>
	<1203445197.27944.13.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Starting grub 2 from grub legacy?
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
X-List-Received-Date: Tue, 19 Feb 2008 18:33:48 -0000

On Feb 20, 2008 2:19 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Tue, 2008-02-19 at 15:14 +0800, Bean wrote:
>
> > That's because core.img is a.out format multiboot kernel, but the
> > current multiboot loader can only handle elf format. My bsd patch add
> > a.out support for multiboot. with that, you can load core.img
> > successfully.
>
> It's working, thanks!  Just one minor issue - the new core.img is
> confused about the root device:
>
> Welcome to GRUB!
>
> error: unknown device
> Entering into rescue mode...
> grub rescue> set
> prefix=(fd0,1,a)/boot/grub
> root=fd0,1,a
> grub rescue>
>
>
> That's qemu with one hard drive and no floppies.  By the way, "Entering
> into rescue mode" should be "Entering rescue mode".
>

The boot drive isn't passed to core.img.

> > > grub> multiboot /boot/grub/stage2
> > > alloc magic is broken at 0x93c50
> > > Aborted. Press any key to exit.
> >
> > stage2 is not multiboot format, actually, it's not of any format. The
> > alloc magic broken is caused by a bug in the multiboot loader, my bsd
> > also fit this, it will print the error message: "currently only ELF is
> > supported"
>
> Yes, it's better now.
>
> Actually, GRUB 2 modules still confuse multiboot.  Loading _bsd.mod or
> affs.mod would cause GRUB to hand.  But "multiboot configfile.mod"
> actually crashed qemu 0.9.1 with "qemu: fatal: triple fault"!

Multiboot loader would try to load elf kernel if the multiboot header
is not found. The modules file have the elf header, but they're not
really kernels, so it cause the problem.

>
> > however, it's still possible to load GRUB Legacy with my grubutil
> > package. It contain several header file which you can use to load
> > various boot loader from any loader that support linux kernel. For
> > example, the header for grub legacy is ldgrub.bin, you can use it like
> > this:
> >
> > linux ldgrub.bin
> > initrd stage2
>
> I'm thinking maybe the final GRUB 1 should make stage2 multiboot
> compliant, if we are going to release it one day.

it should be trivial, but i think grub1 is not updated any more ?

-- 
Bean


