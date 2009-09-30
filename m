Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MsuWR-0006zm-Hv
	for mharc-grub-devel@gnu.org; Wed, 30 Sep 2009 04:26:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MsuWO-0006xL-PF
	for grub-devel@gnu.org; Wed, 30 Sep 2009 04:26:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MsuWN-0006vU-2s
	for grub-devel@gnu.org; Wed, 30 Sep 2009 04:26:48 -0400
Received: from [199.232.76.173] (port=42119 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MsuWM-0006vF-Md
	for grub-devel@gnu.org; Wed, 30 Sep 2009 04:26:46 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:47320)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1MsuWM-0005JR-76
	for grub-devel@gnu.org; Wed, 30 Sep 2009 04:26:46 -0400
Received: by fg-out-1718.google.com with SMTP id e21so1153191fga.12
	for <grub-devel@gnu.org>; Wed, 30 Sep 2009 01:26:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=vvcwK/Bh0PRYWO1pE6LI8OlFJhkvFDmBbAr3BULAY8c=;
	b=sXzbOdp9/BqvwoaI8ai6oScxRQNY15Y2pDyv25y/HfKIq5+BeOE/XLjjRcP3x/onPq
	v0MCUwf7/vs+mNheNP9p/OZ+QaGH0Swoj5Pvk679B9bksOEFOlFjQEZXPak7f5ttTBti
	0SCK5k5l0ROgeeokehPsC4wm4JUFXO9CFLqh4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=ZPsIZLTz1tebI5XG1h6y/d/EsUNZuZ8zq1vA/Ra+YOYQhYdP7nt24oTPArtkT7h5U7
	tacilMYHWPeH6LTCGsr1xzypTgGCf42RUji3hNGdNg4ZnC9JWe0Z/Mac3xiGRuL9gszk
	v54wIUE9ytDy9oVNcuH4t+NGlrGu/bDtMcDio=
MIME-Version: 1.0
Received: by 10.86.231.17 with SMTP id d17mr4995538fgh.46.1254299204773; Wed, 
	30 Sep 2009 01:26:44 -0700 (PDT)
In-Reply-To: <4AC2B06F.5020302@impulze.org>
References: <4AC2B06F.5020302@impulze.org>
Date: Wed, 30 Sep 2009 09:26:44 +0100
Message-ID: <ad2655cb0909300126y17b7fda2wb68916a078091ea2@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Faulty BIOS or GRUB issue (USB Stick won't boot)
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
X-List-Received-Date: Wed, 30 Sep 2009 08:26:49 -0000

2009/9/30 Daniel Mierswa <impulze@impulze.org>:
> Hey list,
> in January this year I got my hands dirty with a laptop and tried booting it
> via USB stick. The thing is that, when installed to the MBR of the stick,
> the BIOS just won't detect it and print "Operating system not found" and
> skips to reading the MBR from HDD. If I install it into the active boot
> partition of the stick, it will show me the "GRUB " notification_string
> (boot/i386/pc/boot.S). I'm currently booting this stick via syslinux which
> then loads a GRUB image I created with lnxboot.img. However I find this very
> impractical, as I need to find the UUID of the stick (which GRUB then sees
> as fd0) and load a configuration which itself loads the real GRUB
> configuration. I received quite a few help during that time of year by
> Robert and daChaac via IRC, and I also posted this on help-grub@ but got no
> answer there. I bring this up again, because someone else faced the same
> issue with another USB stick (until that point I seemed to be the only one
> facing it). I "debug"ed as good as I could by putting the output of the
> notification string in the boot.S file to several places and reboot. It
> comes to the point where it executes `jmp *(kernel_address)`.
> If anyone has any idea how to go on with this issue, I'd welcome it.
> Thanks in advance.
>

Can you do a
fdisk -u -l /dev/sdb

or whatever device the usb stick is when plugged in.
If the first partition of the usb stick starts at sector less than 63,
grub has probably not been installed due to lack of embedded area.
Quite a few usb sticks start at sector 32 instead of sector 64.
A simple modification to get the first partition to start at sector 64
might help you.


