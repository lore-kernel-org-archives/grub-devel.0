Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JRMg7-0007R9-PV
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2008 02:14:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JRMg5-0007Qb-Cj
	for grub-devel@gnu.org; Tue, 19 Feb 2008 02:14:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JRMg3-0007Oq-Q7
	for grub-devel@gnu.org; Tue, 19 Feb 2008 02:14:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JRMg3-0007Og-Mu
	for grub-devel@gnu.org; Tue, 19 Feb 2008 02:14:07 -0500
Received: from ti-out-0910.google.com ([209.85.142.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JRMg3-0000k6-Aj
	for grub-devel@gnu.org; Tue, 19 Feb 2008 02:14:07 -0500
Received: by ti-out-0910.google.com with SMTP id a20so910243tia.10
	for <grub-devel@gnu.org>; Mon, 18 Feb 2008 23:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=H0gcuC/FeRC50R47AOhTfe+B6uqRvH8cF4sNFoxNFZE=;
	b=bWXkFxk9yI//byZ5NsOVELPTS0xNnN6aGkF1UJ6Osxh1Ujnv8P6tSRbLtBI3mzZH8Co+rv0LPKKew+bogPx7DN5kWSb5mCYPX7qgqlrg+YmtGN5rdmP2bXgYLCJOiyeoJG5fIekgV3B7s0/RwhNqoD6UtLei/ad2Bw80QF4F4EM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Du6Cq8FGG31/cS36Z06hj52ZD2knt3cCEBODs4TEHpfvm5CS4UJKlAmHlg408CSVE+OZmVBdbtvYV9I4z6KohEM5cOTLFO/Q/s3wL36oNbmcdeHMPvi3UtxJ++xzoGJYpGwPpg5OAVG0xOWRgJLVdTPvTxU6MNuSUMdcWxQjJMY=
Received: by 10.110.41.17 with SMTP id o17mr4039698tio.29.1203405244778;
	Mon, 18 Feb 2008 23:14:04 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Mon, 18 Feb 2008 23:14:04 -0800 (PST)
Message-ID: <ca0f59980802182314i543c43c0p644603fc96493501@mail.gmail.com>
Date: Tue, 19 Feb 2008 15:14:04 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080219012552.07zm93ch40okkosw@webmail.spamcop.net>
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
X-List-Received-Date: Tue, 19 Feb 2008 07:14:09 -0000

On Feb 19, 2008 2:25 PM, Pavel Roskin <proski@gnu.org> wrote:
> Quoting George Lengel <lengel1@comcast.net>:
>
> >> What should be the correct lines in /boot/grub/menu.lst to start
> >> grub 2 from grub legacy?
> >
> > I installed this about two weeks ago and this was the entry that was
> > added for me by the process.
> >
> >
> > title           Grb2 chainload
> > root            (hd2,6)
> > kernel          /boot/grub/core.img
> > boot
> > savedefault
>
> Yes, I installed both GRUB 1 and GRUB 2, and loading core.img from
> GRUB 1 is working fine.  But GRUB 2 cannot load its own core.img, and
> neither can it load stage2:
>
> grub> multiboot /boot/grub/core.img
> error: unknown ELF class

That's because core.img is a.out format multiboot kernel, but the
current multiboot loader can only handle elf format. My bsd patch add
a.out support for multiboot. with that, you can load core.img
successfully.

> grub> multiboot /boot/grub/stage2
> alloc magic is broken at 0x93c50
> Aborted. Press any key to exit.

stage2 is not multiboot format, actually, it's not of any format. The
alloc magic broken is caused by a bug in the multiboot loader, my bsd
also fit this, it will print the error message: "currently only ELF is
supported"

however, it's still possible to load GRUB Legacy with my grubutil
package. It contain several header file which you can use to load
various boot loader from any loader that support linux kernel. For
example, the header for grub legacy is ldgrub.bin, you can use it like
this:

linux ldgrub.bin
initrd stage2

-- 
Bean


