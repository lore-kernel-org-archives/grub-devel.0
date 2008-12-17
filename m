Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LCzoa-0003pJ-AQ
	for mharc-grub-devel@gnu.org; Wed, 17 Dec 2008 12:04:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LCzoZ-0003os-9D
	for grub-devel@gnu.org; Wed, 17 Dec 2008 12:04:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LCzoW-0003nl-JR
	for grub-devel@gnu.org; Wed, 17 Dec 2008 12:04:02 -0500
Received: from [199.232.76.173] (port=39709 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LCzoW-0003nh-Et
	for grub-devel@gnu.org; Wed, 17 Dec 2008 12:04:00 -0500
Received: from www2.bccnetworks.net ([67.151.65.238]:1839
	helo=ns1.bccnetworks.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pbrunnen@bccglobal.com>) id 1LCzoV-0005UX-Qz
	for grub-devel@gnu.org; Wed, 17 Dec 2008 12:03:59 -0500
Received: from localhost (localhost [127.0.0.1])
	by ns1.bccnetworks.net (Postfix) with ESMTP id 5EB481F3B0
	for <grub-devel@gnu.org>; Wed, 17 Dec 2008 12:03:59 -0500 (EST)
Received: from ns1.bccnetworks.net ([127.0.0.1])
	by localhost (mailgate.bccnetworks.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 05712-08 for <grub-devel@gnu.org>;
	Wed, 17 Dec 2008 12:03:58 -0500 (EST)
Received: from gw-mail1.roc.in.bccnetworks.net (unknown [74.43.172.134])
	by ns1.bccnetworks.net (Postfix) with SMTP id 07A351F26A
	for <grub-devel@gnu.org>; Wed, 17 Dec 2008 12:03:57 -0500 (EST)
Received: from localhost (localhost [127.0.0.1])
	by gw-mail1.roc.in.bccnetworks.net (Postfix) with ESMTP id 566ECFF96
	for <grub-devel@gnu.org>; Wed, 17 Dec 2008 12:03:58 -0500 (EST)
X-Virus-Scanned: amavisd-new at 
Received: from gw-mail1.roc.in.bccnetworks.net ([127.0.0.1])
	by localhost (gw-mail1.roc.in.bccnetworks.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id A7qhepa+fgy0 for <grub-devel@gnu.org>;
	Wed, 17 Dec 2008 12:03:50 -0500 (EST)
Received: from gw-mail1.roc.in.bccnetworks.net
	(gw-mail1.roc.in.bccnetworks.net [10.10.0.57])
	by gw-mail1.roc.in.bccnetworks.net (Postfix) with ESMTP id 8C9FFFF95
	for <grub-devel@gnu.org>; Wed, 17 Dec 2008 12:03:50 -0500 (EST)
Date: Wed, 17 Dec 2008 12:03:50 -0500 (EST)
From: =?utf-8?Q?Peter_Brunnengr=C3=A4ber?= <pbrunnen@bccglobal.com>
To: grub-devel@gnu.org
Message-ID: <16760921.45281229533430078.JavaMail.root@gw-mail1.roc.in.bccnetworks.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [74.39.186.44]
X-Mailer: Zimbra 5.0.6_GA_2313.SuSEES10 (ZimbraWebClient - SAF3
	(Mac)/5.0.6_GA_2313.SuSEES10)
X-Virus-Scanned: amavisd-new at mailgate.bccnetworks.net
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: follow-up: debugging efi on apple xserve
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
X-List-Received-Date: Wed, 17 Dec 2008 17:04:03 -0000

Hello all,
 In follow-up to my last post. I have been talking with daChaac in the IRC channel. (Thanks daChaac again for all you help!!)

With debug on, the system hangs initing the module.  I originally had this with the "apple" module, but I rebuilt the efi image without the "apple" module and now I have the same hiccup with the "normal" module.

../kern/dl.c:527: module at 0x7c7d4028, size 0x11db0
../kern/dl.c:556: relocating to 0x27fffcc40
../kern/dl.c:513: flushing 0x720 bytes at 0x27fff4460
../kern/dl.c:513: flushing 0x4 bytes at 0x27fff4be0
../kern/dl.c:513: flushing 0x10b0 bytes at 0x27fff4c60
../kern/dl.c:513: flushing 0xb81 bytes at 0x27fff5d80
../kern/dl.c:513: flushing 0x780 bytes at 0x27fff6980
../kern/dl.c:513: flushing 0x5a34 bytes at 0x27fff7160
../kern/dl.c:570: module name: normal
../kern/dl.c:571: init function: 0x27fff9914


Thanks! -Cheers, Peter


