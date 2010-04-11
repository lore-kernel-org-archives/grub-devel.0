Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O15Kr-0000kE-So
	for mharc-grub-devel@gnu.org; Sun, 11 Apr 2010 18:08:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O15Kq-0000jP-1k
	for grub-devel@gnu.org; Sun, 11 Apr 2010 18:08:56 -0400
Received: from [140.186.70.92] (port=35704 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O15Ko-0000ia-32
	for grub-devel@gnu.org; Sun, 11 Apr 2010 18:08:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jordan.uggla@gmail.com>) id 1O15Km-0003fv-I4
	for grub-devel@gnu.org; Sun, 11 Apr 2010 18:08:53 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:33532)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jordan.uggla@gmail.com>) id 1O15Km-0003fq-Dt
	for grub-devel@gnu.org; Sun, 11 Apr 2010 18:08:52 -0400
Received: by vws15 with SMTP id 15so1172615vws.0
	for <grub-devel@gnu.org>; Sun, 11 Apr 2010 15:08:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:received
	:message-id:subject:to:content-type;
	bh=+ORi/ASR/MOfI8Q2uMs0gGothg9pAXpKUFWaSBzu68I=;
	b=atYEQMxpxZQgqmznwNSZJxANn3RinuG3kABvQnGdkjKA06SXxNNK9dJQMPhd0NqHPy
	p++OXzyXyNTxQNQYlO9Bie/7Kuj42cVFgnzGGHzx0LwZGpwJoe6yTGGq2XXpo0SH/ciq
	mj+VmzLM8grdMpyXPxA/5N1oRdLeO02dSwmek=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=ZtHeQkc+3iWP1jLqO+l40XbM7KJF00JZ6+tz513tB/aO3Lw7FeKjH96knvA64SRWov
	rPrYXfiMvRxWOPwxdTWelyPZWCzidyou2jffnxcVk6FOT+vhdcwVumKwEu7oCYFQ2BfX
	qzLCEzbZ5HC5tGCNgVbZp6mQtEJsGi0U8zONo=
MIME-Version: 1.0
Received: by 10.220.106.201 with HTTP; Sun, 11 Apr 2010 15:08:30 -0700 (PDT)
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Sun, 11 Apr 2010 15:08:30 -0700
Received: by 10.220.107.167 with SMTP id b39mr1549819vcp.16.1271023730238; 
	Sun, 11 Apr 2010 15:08:50 -0700 (PDT)
Message-ID: <y2v9dd6c8711004111508xf2bf2e72m60c6da9a928fa74d@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: "standard" for loop bootable iso images.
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
X-List-Received-Date: Sun, 11 Apr 2010 22:08:56 -0000

Super GRUB2 disk 1.98s1 will include an option that will look for loop
bootable iso files in /boot-isos/ on all devices and, for supported
distributions, present a menu allowing you to boot from them.
Currently the lua script that does this has to search for specific
files on the iso to try to guess the distribution, and from there uses
distribution-specific hard coded paths and kernel parameters. This is
sub-optimal for many reasons, among them that new distributions need
to be added to the script manually and even old ones may need updating
for newer versions of the distribution. (This was the case for grml.)

On the supergrub mailing list I proposed that distributions include a
loopback.cfg, which would be a regular grub.cfg with the addition of
extra kernel parameters needed to loop mount the iso file. To boot
such an iso from grub you would loop mount the iso, set
root=(loop-device), export a variable $iso_path with the path to the
iso file, and then "configfile /boot/grub/loopback.cfg". You then get
the distribution's full, up to date, list of options, and no
special-casing of distributions is required.

Creating a suitable loopback.cfg is fairly easy, especially if the
live distribution already uses grub2.  As an example, here is a commit
modifying grml's grub.cfg so that it can be used normally or as a
loopback.cfg (so they only have to maintain one file):
http://tinyurl.com/y52w5se

Adrian responded to my proposal pointing me to
http://mgerards.net/blog/?p=16 and suggesting I ask here if there had
been any progress with that idea. That post suggests having a
multiboot bootloader on the iso, passing the iso path to the
bootloader via the multiboot cmdline.

Any comments on either proposal, or an entirely different one, are
welcome and encouraged.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)


