Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDNfo-0002rl-3K
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 15:04:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDNfm-0002oi-Kb
	for grub-devel@gnu.org; Sun, 07 Jun 2009 15:04:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDNfi-0002eU-4B
	for grub-devel@gnu.org; Sun, 07 Jun 2009 15:04:50 -0400
Received: from [199.232.76.173] (port=53915 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDNfh-0002eI-Vt
	for grub-devel@gnu.org; Sun, 07 Jun 2009 15:04:46 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:57479)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oliver.henshaw@gmail.com>) id 1MDNfh-0006e7-G9
	for grub-devel@gnu.org; Sun, 07 Jun 2009 15:04:45 -0400
Received: by ewy6 with SMTP id 6so5581398ewy.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 12:04:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=8dDYa2Dx3aH3yRKI9aKTx5QmRO8RLiURoNN6lR8sVb8=;
	b=nvB4yQjHrnBx7neau0bi2ECyw7D7+DF8MCLrZDxPqNKouB0GujeP2RHpQ+9TZIMl/b
	+uxM4bbl3AGkyyUsriyVMPdtZPVyQJFTVvFm1N3Qfsf/zdAPx2UTXPGIcnEy3zexysTN
	cC+FVuOC7NamhgZEGYSCT/TMhtPXOrWna4Evw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=SqwzU8D5Jlq7lYzPH9bRRXra8wmkfcNgu/eieB8OIiUW8f+Glrx0Z4B/3CX2OY30QE
	8BCVRdyCJ5kWcZuEmhYF5QAW0XBGVa2pfn1Eemn8OuyakaAcARXWRbc94Wns2d5FHMSh
	I9SIyOXC+Nw8/5JNzEmcEhPe5HEccuUflrKyU=
MIME-Version: 1.0
Received: by 10.216.6.200 with SMTP id 50mr2046373wen.117.1244401484651; Sun, 
	07 Jun 2009 12:04:44 -0700 (PDT)
Date: Sun, 7 Jun 2009 20:04:44 +0100
Message-ID: <6d6c12960906071204o52b3fec1o73667f2d5f3bf83e@mail.gmail.com>
From: Oliver Henshaw <oliver.henshaw@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: insmod ohci fails to register usb ports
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
X-List-Received-Date: Sun, 07 Jun 2009 19:04:50 -0000

Even with the fixes mentioned previously, grub fails with an OHCI
controller (NEC ohci/ehci

chipset on a PCI card). It seems to successfully initialise the
controller, but fails to

enumerate the ports. The same output is seen with a mouse attached as
with no devices

attached.



grub> insmod ohci

../bus/usb/ohci.c:180: class=0x0c 0x03 interface 0x10 base=0xe2102000

../bus/usb/ohci.c:184: OHCI revision=0x10

../bus/usb/ohci.c:195: OHCI reset

../bus/usb/ohci.c:213: OHCI HCCA

../bus/usb/ohci.c:219: OHCI enable: 0x02

../bus/usb/ohci.c:180: class=0x0c 0x03 interface 0x10 base=0xe2103000

../bus/usb/ohci.c:184: OHCI revision=0x10

../bus/usb/ohci.c:195: OHCI reset

../bus/usb/ohci.c:213: OHCI HCCA

../bus/usb/ohci.c:219: OHCI enable: 0x02

../bus/usb/ohci.c:622: root hub ports=2

../bus/usb/ohci.c:604: detect_dev status=0x00

../bus/usb/ohci.c:604: detect_dev status=0x00

../bus/usb/ohci.c:622: root hub ports=3

../bus/usb/ohci.c:604: detect_dev status=0x00

../bus/usb/ohci.c:604: detect_dev status=0x00

../bus/usb/ohci.c:604: detect_dev status=0x00


