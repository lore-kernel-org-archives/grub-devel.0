Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJVCa-0006Zb-6j
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 09:43:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJVCY-0006ZT-QY
	for grub-devel@gnu.org; Mon, 28 Jan 2008 09:43:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJVCX-0006Z2-98
	for grub-devel@gnu.org; Mon, 28 Jan 2008 09:43:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJVCX-0006Yz-6w
	for grub-devel@gnu.org; Mon, 28 Jan 2008 09:43:09 -0500
Received: from wx-out-0506.google.com ([66.249.82.228])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJVCX-0006qP-9y
	for grub-devel@gnu.org; Mon, 28 Jan 2008 09:43:09 -0500
Received: by wx-out-0506.google.com with SMTP id s7so1172737wxc.24
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 06:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=zl7uUsF9ZUf6D3EO2I/1BEi+f4UjzlOWpMk7Gl1tdCg=;
	b=IxwjkulGTuqlmXTQM9yhY2U/dSkk570JPXvJdqYJ8WUKuKvhXnSUJlNvCVfWfKd+J2vqWHZaJFfEuti2O2YvjxNuxiCU8zXtyxI85JO5AR0iXs9mOdUWLqy0Jtp4IOhB3gtXVaMV827PEJ1G3jvTlLufgd5ag/InPqjPN7YFxWY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=fnSP4QUYAN/zT0Vz2quSGBAb7DVFwuRJP43Izbj+wk/hluZSlEtsjiEQboGToKCLXgM6NU5pU+vApOEKQG/5VX0PNtTH8VBJ3VbzuIRDxvPnEwY21eesL1Q4eTGpbm2HyDf9ExpSy8R0805mXNFr5bJqtZ2XsxTcjt5aFKiULLE=
Received: by 10.110.46.14 with SMTP id t14mr1976067tit.15.1201531362699;
	Mon, 28 Jan 2008 06:42:42 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Mon, 28 Jan 2008 06:42:42 -0800 (PST)
Message-ID: <ca0f59980801280642x2d08ae7ax26b77711ec8c9cba@mail.gmail.com>
Date: Mon, 28 Jan 2008 22:42:42 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1201531036.5105.12.camel@k9.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801271053s49b8dfbes356e6e496687759b@mail.gmail.com>
	<20080127194135.GA7041@thorin>
	<ca0f59980801271155w1890348fr7c0ac3a0f0e7c60c@mail.gmail.com>
	<20080127200634.GA8249@thorin>
	<ca0f59980801271210o276831acs9ca4eca2badf4f8a@mail.gmail.com>
	<20080128091133.GA14058@thorin>
	<ca0f59980801280348r686d3445qc24a7641228ffd29@mail.gmail.com>
	<1201531036.5105.12.camel@k9.localnet>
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
X-List-Received-Date: Mon, 28 Jan 2008 14:43:11 -0000

On Jan 28, 2008 10:37 PM, walt <wa1ter@myrealbox.com> wrote:
>
> On Mon, 2008-01-28 at 19:48 +0800, Bean wrote:
> > On Jan 28, 2008 5:11 PM, Robert Millan <rmh@aybabtu.com> wrote:
> > > On Mon, Jan 28, 2008 at 04:10:42AM +0800, Bean wrote:
> > > > > > >
> > > > > > > How FreeBSD-specific is this?  Will the same module apply to other a.out
> > > > > > > binaries ?  (I ask since you gave it a generic name)
> > > > > >
> > > > > > it's an old format of the unix system:
> > > > > >
> > > > > > http://en.wikipedia.org/wiki/A.out
> > > > >
> > > > > I know.. I was referring to your loader.
> > > >
> > > > it should be generic, but i only test it using the loader from freebsd.
> > >
> > > In that case, I'd suggest putting it directly in loader/ (without i386/pc/).
> > >
> > > Moving files on CVS is a PITA :-/
> >
> > ok, here is the new patch...
>
> Good news and bad news.  With this patch and your most recent ufs patch
> I can aout /boot/loader or multiboot /netbsd from a UFS partition, that
> is the good news.
>
> The bad news is that when I type 'boot', /boot/loader prints out its one
> line of text to identify itself and then hangs forever.
>
> When I type 'boot' after loading the netbsd kernel with multiboot, the
> machine reboots instantly instead of starting the OS.
>
> Any ideas?

is grub legacy ok ?

-- 
Bean


