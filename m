Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZ82g-0008Ay-0G
	for mharc-grub-devel@gnu.org; Sun, 24 Jan 2010 14:22:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZ82d-0008AC-ST
	for grub-devel@gnu.org; Sun, 24 Jan 2010 14:22:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZ82Z-00088f-As
	for grub-devel@gnu.org; Sun, 24 Jan 2010 14:22:35 -0500
Received: from [199.232.76.173] (port=33944 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZ82Z-00088b-70
	for grub-devel@gnu.org; Sun, 24 Jan 2010 14:22:31 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:58524)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <enopatch@gmail.com>) id 1NZ82Y-0007XA-Sd
	for grub-devel@gnu.org; Sun, 24 Jan 2010 14:22:31 -0500
Received: by bwz7 with SMTP id 7so2206330bwz.26
	for <grub-devel@gnu.org>; Sun, 24 Jan 2010 11:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=iASKooK5B74BMysWMaxVqtJfCpS59xdpP/NcxmsNv+o=;
	b=RGx8SH5gd4HLmuKLnIDF2F+gmdPB4h/WPcZUMmDo/5oaULZmGydv2Hl07SUMs9COqV
	AAR+8FXOtvlzv7TzKnOOxbHbStm+ORxjEFC+J0YdT1d7Ij0mwO2+W2L6q43Z5Ou19R3H
	bTXv4V/EN/k/PXr1jqQuhxVUO+4Y+hsdvM1MU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=dfm4FwfOPMsJhdl5upJTdQ1MwJYXi78pKjVNS4wBCwqpI7x8ovYPXFqS4WGHpUO0hE
	hna3KCafidhp5s9Rrw89Bs8GJ8Iph2WGHqYnyBlOfiaAU+BeT2XcbeCfBwhwvm8gfWPc
	Mq/aOKd87nuHw4kKbSddmAaUsIUHsfinUZdWs=
MIME-Version: 1.0
Received: by 10.204.156.212 with SMTP id y20mr3224539bkw.126.1264360949838; 
	Sun, 24 Jan 2010 11:22:29 -0800 (PST)
In-Reply-To: <2d03e2931001241049j231dc0b7gb51a7c4c9aaff9b2@mail.gmail.com>
References: <2d03e2931001241049j231dc0b7gb51a7c4c9aaff9b2@mail.gmail.com>
Date: Sun, 24 Jan 2010 19:22:29 +0000
Message-ID: <2d03e2931001241122qb8b156bk7c472b9861a930a9@mail.gmail.com>
From: j t <enopatch@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub2 can't see my linux kernel file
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
X-List-Received-Date: Sun, 24 Jan 2010 19:22:36 -0000

Hi.

I have a problem using grub2 version 1.97~beta4 on my Thinkpad X31.
I've installed grub2 successfully, and when I switch on, the grub
screen appears, but when I try to find my linux kernel file, grub2
can't see it. I've had a great conversation with Jordan Uggla over on
the help-grub mailing list (the archive for the thread is at
http://www.mail-archive.com/help-grub@gnu.org/msg00109.html), but I
can't seem to get past this problem.

In case the reason why grub2 can't see my kernel file is due to a bios
limitation, I've tried using the ata module instead of the "normal"
access method (Jordan mentioned that using the ata module would
overcome bios limitations) but even using the ata module,
I can tab-complete to the correct partition, then on to the correct
directory, but grub2 then thinks that the correct directory is empty.

What's the best thing for me to do? If I should log this as a bug, is
there a preference between using the web interface at
https://savannah.gnu.org/bugs/?group=grub&func=additem versus sending
an email to the bug-grub mailing list?

Thank you for your help.

Jaime


