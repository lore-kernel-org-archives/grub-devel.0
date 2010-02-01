Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nc1dY-0002Ig-EO
	for mharc-grub-devel@gnu.org; Mon, 01 Feb 2010 14:08:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nc1dW-0002Hs-PR
	for grub-devel@gnu.org; Mon, 01 Feb 2010 14:08:38 -0500
Received: from [199.232.76.173] (port=55073 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nc1dV-0002H4-Ph
	for grub-devel@gnu.org; Mon, 01 Feb 2010 14:08:37 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <karvonen.jorma@gmail.com>) id 1Nc1dT-0000PX-1i
	for grub-devel@gnu.org; Mon, 01 Feb 2010 14:08:37 -0500
Received: from mail-fx0-f216.google.com ([209.85.220.216]:56517)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <karvonen.jorma@gmail.com>) id 1Nc1dS-0000PL-O0
	for grub-devel@gnu.org; Mon, 01 Feb 2010 14:08:34 -0500
Received: by fxm8 with SMTP id 8so5084814fxm.26
	for <grub-devel@gnu.org>; Mon, 01 Feb 2010 11:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=QfKlrhrFfMB9OfaSYqYd4p+XA1QWA9LLwRyZJTsOb1c=;
	b=NZz7iaj8/hyHPg1EVceowrv/i3jIVHtkHPpvqmTwqqstY84y//c2I/uE4mP8qM2K4b
	ghn1IgOehwgL8Fhr94eZ6RHOkvkaRTIoO3hlr8rIF4M1KpjQSUb6CSiqAiILsGzFLq8g
	YOpbw0IyGXox0AyF6dBBkKhWnbv8TRmF2dWIQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=rlY+LzOyc1rubMsC4brSMqCGpFojR013LHHaCNrXtVmlA/wdp9FY7fY4pzRlgpeTp8
	cLf8Mo2EFg0OgWgBgyVZrRlEhqSh7j9/pekVe4flSLxQTgyWUqPFURR8GFb5MikjZO8m
	rAfczq1GwHHhqkyc0g+4AHDsIlBegVq82tTWQ=
MIME-Version: 1.0
Received: by 10.223.58.198 with SMTP id i6mr5064961fah.28.1265051313545; Mon, 
	01 Feb 2010 11:08:33 -0800 (PST)
In-Reply-To: <79829cc61002011021w333fc348i194b1093db9896e4@mail.gmail.com>
References: <79829cc61002011021w333fc348i194b1093db9896e4@mail.gmail.com>
Date: Mon, 1 Feb 2010 21:08:33 +0200
Message-ID: <79829cc61002011108n66c7ba3dt23367c5f93990ece@mail.gmail.com>
From: Jorma Karvonen <karvonen.jorma@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: The next TestGettext step?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 01 Feb 2010 19:08:39 -0000

Hello,

I rebooted the system and tried to umount /dev/shm and now it did not fail.

Then I tried the test run:

img$ sudo ./test.sh
Enabling BIOS support ...
(null): error: cannot open .///moddep.lst.
qemu: could not open disk image test.iso

Where should I find that moddep.lst and test.iso ?

br,

Jorma Karvonen


