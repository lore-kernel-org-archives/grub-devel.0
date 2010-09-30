Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1ECS-0003Ia-Ry
	for mharc-grub-devel@gnu.org; Thu, 30 Sep 2010 04:09:08 -0400
Received: from [140.186.70.92] (port=43909 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1ECP-0003HJ-Au
	for grub-devel@gnu.org; Thu, 30 Sep 2010 04:09:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <teresaejunior@gmail.com>) id 1P1ECO-0005i0-8t
	for grub-devel@gnu.org; Thu, 30 Sep 2010 04:09:05 -0400
Received: from mail-gw0-f41.google.com ([74.125.83.41]:53772)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <teresaejunior@gmail.com>) id 1P1ECO-0005hs-5R
	for grub-devel@gnu.org; Thu, 30 Sep 2010 04:09:04 -0400
Received: by gwj16 with SMTP id 16so875196gwj.0
	for <grub-devel@gnu.org>; Thu, 30 Sep 2010 01:09:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=Dy6LiP60wndnKzbjVVsx1gkexcKRuvRgA7R+wDmihBk=;
	b=ch8UYxRJ2gOZ+G4nyqNmnb+MfgRDx0yKK2/y2/5pdG8ryA2ofj3RfqFlKpQg4F4wfc
	DktwykIIWXnryijELFJmjkWFI7r4pQ64RX29SEATq5c8j0U8yvDUWxYLtGFynAWweMYH
	4UaSYDrTZ/FI1AaZJOLstGX+f56zL4Y8nyZaM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	b=rD2qzoAkr6/+ZapF1HR2Gy9VQSKDXz21mMk4KrvRjF0W7MasLqgdPQSgSGq4huqPDV
	p762IZYNinS/CZpsHpRH7J0fcTbvVtk98rA4Ejg+IlUWW/d7jq59/j8YXob0ItswrvZC
	zOybkhvTfftQpD3z4j418zwNi5e1U0vtmWeEA=
Received: by 10.101.68.8 with SMTP id v8mr3513457ank.121.1285834143277;
	Thu, 30 Sep 2010 01:09:03 -0700 (PDT)
Received: from localhost ([189.64.70.64])
	by mx.google.com with ESMTPS id u14sm11945975ann.0.2010.09.30.01.09.00
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 30 Sep 2010 01:09:02 -0700 (PDT)
Date: Thu, 30 Sep 2010 05:09:44 -0300
From: Teresa e Junior <teresaejunior@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100930050944.68d0cb35@gmail.com>
X-Mailer: Claws Mail 3.7.6 (GTK+ 2.20.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: LiveCD works only in QEMU!!!
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 30 Sep 2010 08:09:06 -0000

Hello GRUB development team and others too!

The other day I requested help about using GRUB2 to boot a LiveCD. It
worked for me, indeed, but only in QEMU! If I burn the CD, which is BTW
a CD-RW, I get the following at boot:
hd96 cannot get C/H/S values

It's interesting that, when I try:
  set root='(hd96)'
the error changes to:
  error: no such disk

If I try:
  set root=hd96
I get back the first error.

But in my grub.cfg I have already:
  set root='(hd96)'
and not:
  set root=hd96
which seems more interesting!

  insmod linux
gives the first error too.

  insmod normal
  normal
brings me back to the GRUB prompt, but doesn't change anything.

Trying to use:
  search --no-floppy --fs-uuid --set ${iso_uuid}
is difficult to try, for I cannot get the ISO UUID before building the
ISO.

Your help will be very appreciated, for we generally spent hours trying
before asking for help! Now every test requires burning a media and
rebooting!

Best regards!
Teresa e Junior

