Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeD2c-0005yI-0y
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 15:11:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeD2a-0005wf-Ga
	for grub-devel@gnu.org; Thu, 20 Aug 2009 15:11:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeD2V-0005uY-G4
	for grub-devel@gnu.org; Thu, 20 Aug 2009 15:11:15 -0400
Received: from [199.232.76.173] (port=42421 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeD2V-0005uN-9i
	for grub-devel@gnu.org; Thu, 20 Aug 2009 15:11:11 -0400
Received: from mail-vw0-f182.google.com ([209.85.212.182]:46348)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <adrian15sgd@gmail.com>) id 1MeD2V-0005TP-0s
	for grub-devel@gnu.org; Thu, 20 Aug 2009 15:11:11 -0400
Received: by vws12 with SMTP id 12so180093vws.24
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 12:11:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=7f7NhQpDsJKSzmIZYuXyqeCMSiimkGF0CBNVdFjobOw=;
	b=dmQSXsYcoz/vMFwB+cwGHISvlExkMD4RVFL05AOuXABLO+MDyQyUIbvTZO4TvTKt4P
	h2c4tRN5ylENX2vVOlaGq+jzg4QQs0/TMK1CH0wbeOUMTX4rkrGlCDrCus4qBxELPVKH
	fP4XJJqZlXaETlYtBGj7nLcAb8j2Bb3HOTVzA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=sdFpa3VrD4O5ydsJ8tzKUiGCzjlSy2z3vYj2lwa2f/npp+y4YRUGt2I4ImXCVVcW7h
	EkxczvWmbP+ydmG2NyyV0dPJZvN/8p0H3IbSc8f+uQyRC9idxEp4qaYBVBCqhrh3Gz2L
	k6Rip8twxIuMGTl1xWvlxS0B8I15Gva9uKnDY=
MIME-Version: 1.0
Received: by 10.220.44.146 with SMTP id a18mr317515vcf.11.1250795469601; Thu, 
	20 Aug 2009 12:11:09 -0700 (PDT)
Date: Thu, 20 Aug 2009 21:11:09 +0200
Message-ID: <9b888b60908201211k5c04421pde5ecaababd8981e@mail.gmail.com>
From: adrian15 adrian15 <adrian15sgd@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Osprober lua script problems when setting root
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
X-List-Received-Date: Thu, 20 Aug 2009 19:11:16 -0000

Hi Grub-devel,

     I have built a custom grub2-based cdrom (I am using grub2 from
debian unstable) that uses osdetect.lua which I have fetched from
phcoder git two or  three days ago.
I have an Ubuntu 9.04 installation in my Virtualbox test machine.
After running the AUTO MAGIC BOOT which actually sources
$prefix/osdetect.lua I get an entry called:
Linux 2.6.28-11-generic.

Its content is:
set root = hd0,1
linux /boot/vmlinuz-2.6.28-11-generic root=UUID= ro
initrd /boot/initrd.img-2.6.28-11-generic

When booting the entry I get:  error: not an assignment.

The first bug is that error message seems not meaningful to me.
The second bug is that it seems that the set root line should not have
spaces around the equals sign.
So it should have produced: set root=hd0,1.

Or is it maybe that Debian's grub2 is not updated enough to allow
spaces around the equals sign and svn version it is?

Thank you for you attention.

phcoder, whenever the bug is fixed can you please send me a download
url for the updated file? Thank you.

adrian15
-- 
Support free software. Donate to Super Grub Disk. Apoya el software
libre. Dona a Super Grub Disk.
http://www.supergrubdisk.org/index.php?pid=10


