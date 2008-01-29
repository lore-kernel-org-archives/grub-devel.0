Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJkLV-0003kG-Nd
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 01:53:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJkLU-0003jL-1t
	for grub-devel@gnu.org; Tue, 29 Jan 2008 01:53:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJkLT-0003iC-5C
	for grub-devel@gnu.org; Tue, 29 Jan 2008 01:53:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJkLT-0003hs-08
	for grub-devel@gnu.org; Tue, 29 Jan 2008 01:53:23 -0500
Received: from py-out-1112.google.com ([64.233.166.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJkLS-0003tx-NU
	for grub-devel@gnu.org; Tue, 29 Jan 2008 01:53:22 -0500
Received: by py-out-1112.google.com with SMTP id u52so2204204pyb.1
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 22:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=SkmNKs7nsHGEZS4JxusGfAm6iUhQ/Rf1dZiLPQXKuG0=;
	b=cMocE955H2DLe+i9y58fSW/4dT+pD+OLuhrxzGg4feTt9i+EjDWKp44QXQ5QDxrNyEzlTE8t8MERMx2ukChYMG8WtT6uYxQiPVdWAb99OzycGr6zB4eJih8HWNptVG1O3k4F6ImRFyHGdtlLpLp2wDtKf5EJ5A/kZ4SEo/c1Cvo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=gHqzPG1UcC+xQIM0MmKJmJghOx1t82rc5/dGh9SbC/SXTYTULd1TiXRVHcOI6/0dHyPRdnNhaxFDFjevkyVQvRVa2zvUTEh8e1VDjcNlBV6k8MQrMmnxRQ5DA9oUfIIsQ5yKUJ5FTX+2wroxdhBWMHjia/kDzmzkcZ0pf04idS4=
Received: by 10.110.37.17 with SMTP id k17mr2610292tik.7.1201589599764;
	Mon, 28 Jan 2008 22:53:19 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Mon, 28 Jan 2008 22:53:19 -0800 (PST)
Message-ID: <ca0f59980801282253l6a6b2e61j96360f2b197d85b1@mail.gmail.com>
Date: Tue, 29 Jan 2008 14:53:19 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <fnljhg$hjj$1@ger.gmane.org>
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
	<ca0f59980801280642x2d08ae7ax26b77711ec8c9cba@mail.gmail.com>
	<fnljhg$hjj$1@ger.gmane.org>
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
X-List-Received-Date: Tue, 29 Jan 2008 06:53:24 -0000

On Jan 29, 2008 6:04 AM, walt <wa1ter@myrealbox.com> wrote:
> Bean wrote:
> > On Jan 28, 2008 10:37 PM, walt<wa1ter@myrealbox.com>  wrote:
> ...
> >> Good news and bad news.  With this patch and your most recent ufs patch
> >> I can aout /boot/loader or multiboot /netbsd from a UFS partition, that
> >> is the good news.
> >>
> >> The bad news is that when I type 'boot', /boot/loader prints out its one
> >> line of text to identify itself and then hangs forever.
> >>
> >> When I type 'boot' after loading the netbsd kernel with multiboot, the
> >> machine reboots instantly instead of starting the OS.
> >>
> >> Any ideas?
>
> > is grub legacy ok ?
>
> I'm not sure what information you are asking for.  Nothing has changed
> at my end concerning legacy.  It still works, but why should it not?

this is strange, it's working for me. perhaps you can try to load
netnsd kernel from the ufs image you sent.

loopback loop (hd0,0)/ufs
multiboot (loop)/netbsd
boot

ufs is better placed in non ufs partition.

If this works, then it means there is still bug in the ufs driver.

-- 
Bean


