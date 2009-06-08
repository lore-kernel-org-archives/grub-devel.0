Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDius-0000uN-UG
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2009 13:45:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDiur-0000tv-Jk
	for grub-devel@gnu.org; Mon, 08 Jun 2009 13:45:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDiun-0000rG-Sz
	for grub-devel@gnu.org; Mon, 08 Jun 2009 13:45:49 -0400
Received: from [199.232.76.173] (port=49899 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDiun-0000rC-Nn
	for grub-devel@gnu.org; Mon, 08 Jun 2009 13:45:45 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:52212)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oliver.henshaw@gmail.com>) id 1MDiun-0005Nh-C7
	for grub-devel@gnu.org; Mon, 08 Jun 2009 13:45:45 -0400
Received: by mail-ew0-f210.google.com with SMTP id 6so6603935ewy.42
	for <grub-devel@gnu.org>; Mon, 08 Jun 2009 10:45:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:user-agent:date
	:from:to:subject:references:content-disposition;
	bh=66dSOeKM2X7wYg7MgfSzi9yntrllIGm0jSrZsX3fjDw=;
	b=AdUOqj2RpYT9Yi8ts9Fn1iu9HLlzM6f+MpCU4BviydNDS+1nK6+mjkLfUBpt5p9RTW
	5D0FAK4qDy6xznZ+Z7P2N6pr9KR4Bh/Gwy64QIbWYJv1mdvCB/W8S382e0L/WeL5M/Du
	KgADjJcf4r3DG7GhklCO4YaZKKqp4n6359aHI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:user-agent:date:from:to:subject:references
	:content-disposition;
	b=JSMmAN1I8AV04Qo95x0OppVoFyWlkhpzEL7Qxo8h85WOst/wWWGsvO/TRBftL4c5j9
	lm835S9faJF2ctEKgeDUv8PX1/Z1UPOEv/EL2CRfO3FjnOVZ0l9QgiPpFdxMWmFac6sV
	QceLgImrhS+6gCaiWSjQf8nLK5dttzmpNX5ug=
Received: by 10.210.78.7 with SMTP id a7mr1537672ebb.25.1244483143420;
	Mon, 08 Jun 2009 10:45:43 -0700 (PDT)
Received: from localhost (host86-171-7-124.range86-171.btcentralplus.com
	[86.171.7.124])
	by mx.google.com with ESMTPS id 28sm266714eye.26.2009.06.08.10.45.42
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 08 Jun 2009 10:45:43 -0700 (PDT)
Message-Id: <20090608174540.758396564@gmail.com>
User-Agent: quilt/0.47-1
Date: Mon, 08 Jun 2009 18:45:17 +0100
From: oliver.henshaw@gmail.com
To: grub-devel@gnu.org
References: <6d6c12960906071127l4f73e145s38b8f0937eef8f40@mail.gmail.com>
	<20090608174515.881183682@gmail.com>
Content-Disposition: inline; filename=usb-fix-interface
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 2/4] Fix inteface definition for ohci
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
X-List-Received-Date: Mon, 08 Jun 2009 17:45:50 -0000

Changelog:
	* bus/usb/ohci.c: Set interf with correct field.
---
 bus/usb/ohci.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Index: grub2/bus/usb/ohci.c
===================================================================
--- grub2.orig/bus/usb/ohci.c
+++ grub2/bus/usb/ohci.c
@@ -128,7 +128,7 @@ grub_ohci_pci_iter (int bus, int device,
   addr = grub_pci_make_address (bus, device, func, 2);
   class = grub_pci_read (addr);
 
-  interf = class & 0xFF;
+  interf = (class >> 8) & 0xFF;
   subclass = (class >> 16) & 0xFF;
   class >>= 24;
 



