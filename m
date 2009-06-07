Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDN5k-00081X-Mv
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 14:27:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDN5j-0007zd-6c
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:27:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDN5e-0007u2-DI
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:27:34 -0400
Received: from [199.232.76.173] (port=49701 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDN5e-0007tz-61
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:27:30 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:48247)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oliver.henshaw@gmail.com>) id 1MDN5d-0003va-R8
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:27:30 -0400
Received: by ewy6 with SMTP id 6so5556998ewy.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 11:27:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=3v+T1VBSuheplP9av5XHzLwy5uzf7GfWRqHXXlO6O1s=;
	b=hmfn1mlblZOAQnUigLQ/1nlVOr2INCcq4Jlp2aZlrULUwfUsx/Q27vNsVz8qWzIKJ/
	DoI/NCl+7h3fqPO4x661PviwHJUgMPxCu0N+AHUORuObuxk1IVE2s+865o/AfD5BrgNd
	hU62g+VG3hFK0THXkdSdkUY3pvbXLL9Ub6SNM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=WhqLYC2LrcbhScMT/7r97d3aLhjn5FNd/G8okpCZSdeeX4s3CFvHa4maPTwbN1J6Ck
	UyER4IdxNzMhEph0/efmjo0EUxkn6NcVPIOuNDUcG4TEeNbU3xKT/n44pTme23fBh8fo
	F9VMoneKK7Lb/JgsvjytkanmBNHHUYtb+K1t8=
MIME-Version: 1.0
Received: by 10.216.10.72 with SMTP id 50mr2017218weu.127.1244399248971; Sun, 
	07 Jun 2009 11:27:28 -0700 (PDT)
Date: Sun, 7 Jun 2009 19:27:28 +0100
Message-ID: <6d6c12960906071127l4f73e145s38b8f0937eef8f40@mail.gmail.com>
From: Oliver Henshaw <oliver.henshaw@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Grub needs to check the programming interface for usb controllers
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
X-List-Received-Date: Sun, 07 Jun 2009 18:27:35 -0000

Grub needs to check that the usb programming interface is of the
correct type. Otherwise, hilarity ensues when e.g. bus/usb/ohci.c
attempts to initialise an uhci controller. This can easily be
reproduced by typing 'insmod ohci' in the grub rescue disk in qemu,
with usb enabled.

Additionally, the usb interface (which was defined but not used in
bus/usb/ohci.c) was set to the wrong value.

I've split this into a patch series bookended by more cosmetic
patches. The first patch consists of minor fixes: removing some
doubled lines (which look like a pasto, but I could be wrong),
changing an int to a grub_uint32_t (to match the types of all other
similar variables) and I've added some whitespace fixes. The final
patch is purely cosmetic: it defines the pci Class, Subclass and
Programming Interface fields in terms of the Class Code register, so
that the code better reflects the spec.

This last patch may seem minor, but the (previously unused) usb
interface was set to the wrong value in bus/usb/ohci.c up to now -
this means that the code now better reflects the structure of the
Class Code register, and better documents the specification.

The patch series has been tested on on real hardware, and each patch
has been tested with qemu and a grub rescue image. Both ohci and uhci
cases have been tested (qemu has a virtual ohci controller, but the
option to enable it must be patched in).


Thanks,
Oliver


