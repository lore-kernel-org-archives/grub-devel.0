Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OaPV5-0003rs-Ou
	for mharc-grub-devel@gnu.org; Sun, 18 Jul 2010 04:45:31 -0400
Received: from [140.186.70.92] (port=36948 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OaPV2-0003ri-Tl
	for grub-devel@gnu.org; Sun, 18 Jul 2010 04:45:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <james.dutton@gmail.com>) id 1OaPV1-0004aI-Ph
	for grub-devel@gnu.org; Sun, 18 Jul 2010 04:45:28 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:37562)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <james.dutton@gmail.com>) id 1OaPV1-0004a7-LP
	for grub-devel@gnu.org; Sun, 18 Jul 2010 04:45:27 -0400
Received: by fxm20 with SMTP id 20so1899497fxm.0
	for <grub-devel@gnu.org>; Sun, 18 Jul 2010 01:45:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=KlS5+0POa5ABHFMBVEHaePVWLKYwZJoBqPaJq8PrvvE=;
	b=qdDNcvHaDp2/AHQBrE3I1sgyTgho3i5M8lc3V8CeZU+qG4FEqC7ojwiPByRBB/YgGD
	opOulRj5Us+U+FAAnOwptkUsiSDHEbX2XwBG+jH0px/GuDKIyhw7W5etwzlGmiD16jxJ
	eZNdDLeSx+xFgAkoerpKmqZ3Ym36AbLGwqho4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=EXkSpY+7s8cmIbjuolNEM04qNrM5jcEmf0VMrE8w5ZRj+pAjqpytQqzzz2zMdeLox7
	Lo4yC/xDxxHB8dHbIhHE3Rl5M5GrYyIwGAgq/L/ngkoHzpRfEQyIV4E/3ibD9Pd8nNdt
	eyVA+1+cgznwOZMbwO+Z8aKfBdBn883RbfZlY=
MIME-Version: 1.0
Received: by 10.239.191.132 with SMTP id b4mr216925hbi.58.1279442724691; Sun, 
	18 Jul 2010 01:45:24 -0700 (PDT)
Received: by 10.239.144.131 with HTTP; Sun, 18 Jul 2010 01:45:24 -0700 (PDT)
Date: Sun, 18 Jul 2010 09:45:24 +0100
Message-ID: <AANLkTim9k8JPgeFy9HQ9wkReHkk6aE6oAbmb_zkpc2ZI@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Encrypted boot partition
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
X-List-Received-Date: Sun, 18 Jul 2010 08:45:30 -0000

Hi,

Is there any encryption support in grub?

I would like to encrypt the boot partition, and let someone type the
password into the grub boot screens.
So, one would then get:
1) Switch PC on.
2) Type in password
3) Grub Boot menu.

The reason to encrypt the boot partition is to make tampering more difficult.
One then only has to do integrity assurance on the small grub loader
up until the grub boot menu.

I know that one method to reach this integrity is to use a read-only
USB boot memory stick that contains grub and the Linux kernel images,
then only needing the "root" partition to be encrypted.
Boot times are quicker if it can read the kernel/initrd images from
the HD instead of the USB memory stick.
This would also have the advantage that a single usb boot memory stick
could then be able to boot different machines, that might have
different kernels, using the same usb stick.

The usb stick is used to provide the integrity assurance on the small
grub loader in the following scenario.
1) User keeps USB stick at all times. The USB stick is set to read
only, so cannot be tampered with easily.
2) Laptop may be left un-attended when powered off.
3) User returns to laptop, and uses USB stick to boot it.

Summary:
Permit grub boot menu to be in LUKS encrypted partition.

Kind Regards

James

