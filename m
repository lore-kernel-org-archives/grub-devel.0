Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nc0uZ-0003T3-4f
	for mharc-grub-devel@gnu.org; Mon, 01 Feb 2010 13:22:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nc0uX-0003SB-DB
	for grub-devel@gnu.org; Mon, 01 Feb 2010 13:22:09 -0500
Received: from [199.232.76.173] (port=53221 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nc0uW-0003Rf-VF
	for grub-devel@gnu.org; Mon, 01 Feb 2010 13:22:09 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <karvonen.jorma@gmail.com>) id 1Nc0u9-0001qI-LQ
	for grub-devel@gnu.org; Mon, 01 Feb 2010 13:22:02 -0500
Received: from mail-fx0-f216.google.com ([209.85.220.216]:43914)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <karvonen.jorma@gmail.com>) id 1Nc0u6-0001p1-4p
	for grub-devel@gnu.org; Mon, 01 Feb 2010 13:21:42 -0500
Received: by fxm8 with SMTP id 8so5034120fxm.26
	for <grub-devel@gnu.org>; Mon, 01 Feb 2010 10:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=XSj/aqIjVzh6x+ftkBmrFQ5mD8oLQhdfFt1OSOsVYYI=;
	b=RYruHxPXm9hgt50EIx04zbl40GPfakkiWJaV5yz8ELVZDtAkBGzdk4+s2b5j4LMmXX
	THbdFa0+qPX/0GDTaHL+5iva1j8T5lTK07VvnKcFiDRGqQXBJfeBEh0xoGiaBKVor2G8
	oKXlBV760xt+ptmFXGF+JZ9N8/l2vBDsuOgo0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=qfVSi98sVZnv5iCDWxldDO4T7VJDo+aX62cjNUIgExfy1d0LUyQnieJSRf+8C4EadW
	h+rYl6dqqtPq/0y0lGMHkZfdNJyqTK0LF7tZBICmdJCF96BgdmaQrcKMj5HtrHL778os
	nbGHEhe0t6hR63Mu8YXxrxa8+vcGidUNXEeR4=
MIME-Version: 1.0
Received: by 10.223.132.209 with SMTP id c17mr4938628fat.37.1265048498912; 
	Mon, 01 Feb 2010 10:21:38 -0800 (PST)
Date: Mon, 1 Feb 2010 20:21:38 +0200
Message-ID: <79829cc61002011021w333fc348i194b1093db9896e4@mail.gmail.com>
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
X-List-Received-Date: Mon, 01 Feb 2010 18:22:09 -0000

Hello,

I tried to test according to the following document:
http://grub.enbug.org/TestGettext

I installed everything and changed the path to grub-mkrescue a bit:

/usr/local/bin/grub-mkrescue  --override-directory=. --output=test.iso img/
qemu -cdrom test.iso

Then I tried the following test (first without --no-kqemu option and
after that with that one):

img$ sudo ./test.sh -no-kqemu
Enabling BIOS support ...
(null): error: cannot open .///moddep.lst.
You do not have enough space in '/dev/shm' for the 128 MB of QEMU virtual RAM.
To have more space available provided you have enough RAM and swap, do as root:
umount /dev/shm
mount -t tmpfs -o size=144m none /dev/shm
Or disable the accelerator module with -no-kqemu

I tried to umount /dev/shm but got the following message
img$ sudo umount /dev/shm
umount: /dev/shm: device is busy
umount: /dev/shm: device is busy

So I can't umount and mount again. What would be the next step?

Best regards,

Jorma Karvonen


