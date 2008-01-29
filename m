Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJklY-0006VW-DL
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 02:20:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJklW-0006Uk-Bx
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:20:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJklV-0006U6-Ci
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:20:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJklV-0006Tz-4O
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:20:17 -0500
Received: from py-out-1112.google.com ([64.233.166.177])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJklU-0008As-VN
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:20:17 -0500
Received: by py-out-1112.google.com with SMTP id u52so2213443pyb.1
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 23:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=JnmYVbo0KTCWrgPplOiJ/SF4tG0/ejR1YncPcaIA55c=;
	b=CDeMbjm5XSfbd+uv1Lh+Pbe7iXfWjc52Doq4lYEWj+fs7fAlvjK2AKAHa5U+E9d2v/wc8P5s62VpTqeYOHraFCDW2A/Ut191ShHJFYSCgDh+z2Z4u5Sb4E4rKjcBs5wkKz88Atz3jm2jyk8fhPSxGZGDxU/I4y24pxjod2zN6OI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=joAY6vrGHgR5hsg9kDIf8ERAvu8fi2lEaVqZF22G3x8dO4pyoHDZFu37q4h1InGesZNlGw7VmwJ4lWsi6UDT+x8nLNm8QIDUHYnkHXh5MjPCHIRtbUe3+cR3zBR93BNG05wE2SIbmyjC+OIF1w2rH1udXyMfD5xtwOWeuibtXwM=
Received: by 10.110.8.5 with SMTP id 5mr2624766tih.4.1201591212505;
	Mon, 28 Jan 2008 23:20:12 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Mon, 28 Jan 2008 23:20:12 -0800 (PST)
Message-ID: <ca0f59980801282320k1377d952gcdefffd6e10cd237@mail.gmail.com>
Date: Tue, 29 Jan 2008 15:20:12 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080129071156.GZ1341@kirkkit.kollasch.net>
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
	<20080129071156.GZ1341@kirkkit.kollasch.net>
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
X-List-Received-Date: Tue, 29 Jan 2008 07:20:18 -0000

On Jan 29, 2008 3:11 PM,  <jakllsch@kollasch.net> wrote:
> On Mon, Jan 28, 2008 at 06:37:16AM -0800, walt wrote:
> >
> > When I type 'boot' after loading the netbsd kernel with multiboot, the
> > machine reboots instantly instead of starting the OS.
> >
> > Any ideas?
> >
>
> I've encountered this in qemu where it tells you you are executing code
> outside ram/rom at the kernel virtual entry address of 0xc0100000. The
> NetBSD/i386 kernel needs to be loaded/entered at physical address
> 0x00100000, it's, however, linked to run at 0xc0100000.
>
> This is trivial to fix, but the trivial fix may not be the right fix.
>
> Now if only I was having more luck when grub2 was loaded from coreboot.
> But that's another thread maybe.

my previous multiboot patch fix this problem.

-- 
Bean


