Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDNeg-0001Qr-Ma
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 15:03:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDNee-0001Ps-Jb
	for grub-devel@gnu.org; Sun, 07 Jun 2009 15:03:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDNeZ-0001NO-B0
	for grub-devel@gnu.org; Sun, 07 Jun 2009 15:03:39 -0400
Received: from [199.232.76.173] (port=53893 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDNeZ-0001NL-5F
	for grub-devel@gnu.org; Sun, 07 Jun 2009 15:03:35 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:53775)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oliver.henshaw@gmail.com>) id 1MDNeY-0006PH-A2
	for grub-devel@gnu.org; Sun, 07 Jun 2009 15:03:34 -0400
Received: by ewy6 with SMTP id 6so5580630ewy.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 12:03:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=gRbwu3wtPD8uKHEnktEXPJnvL2p+hdssYso8mI05HlY=;
	b=EM6oVlCWwN0wzSd+TEG83kCaeSCdw7eQLsUxHo0y4blSEF7rpC4pZXTFhPFRLAJ5PH
	rN7HHyh4HwBFjdpFkl6hGCR7oR5IzHpPmtFatvfj2gJR9ODw9LGiC4FzoLQzQDgkqWeQ
	uyZ6uCegzJOBCTu8KTJ38XAYt282pNgCxbsKo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=LMtXdJhL4cQuhjQQqD54acH7x0tbDpHnAOIeYsrVbiZ0zbLsHzzqgJXizJmJAG9SL9
	Kw+ijahsBcJRyeylIdUcO/ItF6oZm3ZVS0PrkjE0byZraixY6JMzKDTbAAYOpGqUjlQn
	KqxYGbh9tpHyVV12yzrQ4Qdz1jtc5jjGc4buo=
MIME-Version: 1.0
Received: by 10.216.6.213 with SMTP id 63mr2059699wen.208.1244401412456; Sun, 
	07 Jun 2009 12:03:32 -0700 (PDT)
Date: Sun, 7 Jun 2009 20:03:32 +0100
Message-ID: <6d6c12960906071203r6e4a5dfek9a9da7522feaab4e@mail.gmail.com>
From: Oliver Henshaw <oliver.henshaw@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: insmod uhci causes computer to reset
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
X-List-Received-Date: Sun, 07 Jun 2009 19:03:41 -0000

Even with the fixes described previously, grub fails with an UHCI
controller (VIA uhci
chipset on the motherboard). When no devices are attached, module
loading completes
successfully. When a mouse is attached, module loading completes but
listing the device with
'usb' causes the machine to reset. If I try without 'set debug=uhci'
then 'insmod uhci' causes
the computer to hang.





With no devices:



grub> insmod uhci

../bus/usb/uhci.c:188: class=0x0c 0x03 interface 0x00 base=0xe400

../bus/usb/uhci.c:278: UHCI initialized

../bus/usb/uhci.c:188: class=0x0c 0x03 interface 0x00 base=0xe800

../bus/usb/uhci.c:278: UHCI initialized

../bus/usb/uhci.c:636: detect=0x48a port=0

../bus/usb/uhci.c:636: detect=0x58a port=1

../bus/usb/uhci.c:636: detect=0x48a port=0

../bus/usb/uhci.c:636: detect=0x48a port=1

../bus/usb/uhci.c:668: registered


grub>


With a mouse attached:



grub> insmod uhci

../bus/usb/uhci.c:188: class=0x0c 0x03 interface 0x00 base=0xe400

../bus/usb/uhci.c:278: UHCI initialized

../bus/usb/uhci.c:188: class=0x0c 0x03 interface 0x00 base=0xe800

../bus/usb/uhci.c:278: UHCI initialized

../bus/usb/uhci.c:636: detect=0x48a port=0

../bus/usb/uhci.c:636: detect=0x5ab port=1

../bus/usb/uhci.c:582: enable=1 port=1

../bus/usb/uhci.c:593: detect=0x5ab

../bus/usb/uhci.c:602: reset completed

../bus/usb/uhci.c:608: waiting for the port to be enabled

../bus/usb/uhci.c:613: >3detect=0x5a7

../bus/usb/usbtrans.c:43: control: reqtype=0x80 req=0x06 val=0x100 idx=0x00 size

=18

../bus/usb/uhci.c:408: transaction: endp=0, type=2, addr=0, toggle=0, size=8 dat

a=0x67ad0 td=0x2403e000

../bus/usb/uhci.c:408: transaction: endp=0, type=0, addr=0, toggle=1, size=18 da

ta=0x2403d760 td=0x2403e020

../bus/usb/uhci.c:408: transaction: endp=0, type=1, addr=0, toggle=1, size=0 dat

a=0x0 td=0x2403e040

../bus/usb/uhci.c:481: setup transaction 0

../bus/usb/uhci.c:487: initiate transaction

../bus/usb/uhci.c:498: >t status=0x440007 data=0x67ad0 td=0x2403e000

../bus/usb/uhci.c:504: t status=0x440007

../bus/usb/uhci.c:509: >>t status=0x440007

../bus/usb/uhci.c:548: transaction failed

../bus/usb/usbtrans.c:43: control: reqtype=0x00 req=0x05 val=0x01 idx=0x00 size=
0

../bus/usb/uhci.c:408: transaction: endp=0, type=2, addr=0, toggle=0, size=8 dat
a=0x67b10 td=0x2403e040

../bus/usb/uhci.c:408: transaction: endp=0, type=0, addr=0, toggle=1, size=0 dat
a=0x0 td=0x2403e020

../bus/usb/uhci.c:481: setup transaction 0

../bus/usb/uhci.c:487: initiate transaction

../bus/usb/uhci.c:498: >t status=0x440007 data=0x67b10 td=0x2403e040

../bus/usb/uhci.c:504: t status=0x440007

../bus/usb/uhci.c:509: >>t status=0x440007

../bus/usb/uhci.c:548: transaction failed

../bus/usb/uhci.c:636: detect=0x48a port=0

../bus/usb/uhci.c:636: detect=0x48a port=1

../bus/usb/uhci.c:668: registered

grub> usb

USB devices:



USB version 0.0, VendorID: 0x00, ProductID: 0x00, #conf: 0

Low speed device

Interface #0: #Endpoints: 22   ../bus/usb/usbtrans.c:43: control: reqtype=0x80 r
eq=0x06 val=0x3c3 idx=0x409 size=1


(and then the computer resets)


