Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ctr96-00012a-B2
	for mharc-grub-devel@gnu.org; Wed, 26 Jan 2005 12:40:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ctr94-00011l-N3
	for grub-devel@gnu.org; Wed, 26 Jan 2005 12:39:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ctr93-000114-Ad
	for grub-devel@gnu.org; Wed, 26 Jan 2005 12:39:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ctr93-00010U-5z
	for grub-devel@gnu.org; Wed, 26 Jan 2005 12:39:57 -0500
Received: from [165.212.64.32] (helo=cmsout02.mbox.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CtqvS-0006nY-Gt
	for grub-devel@gnu.org; Wed, 26 Jan 2005 12:25:54 -0500
Received: from cmsout02.mbox.net (cmsout02.mbox.net [165.212.64.32])
	by cmsout02.mbox.net (Postfix) with ESMTP id 7A7034C9BF
	for <grub-devel@gnu.org>; Wed, 26 Jan 2005 17:25:53 +0000 (GMT)
Received: from cmsapps01.cms.usa.net [165.212.11.136] by cmsout02.mbox.net via
	smtad (C8.MAIN.3.21U); Wed, 26 Jan 2005 17:25:53 GMT
X-USANET-Source: 165.212.11.136  IN   misnagid@usa.net cmsapps01.cms.usa.net
X-USANET-MsgId: XID393JaZRZ21093X02
Received: from 192.168.1.102 [69.246.99.234] by cmsapps01.cms.usa.net
	(ASMTP/misnagid@usa.net) via mtad (C8.MAIN.3.21E) 
	with ESMTP id 962JaZRZz0442M36; Wed, 26 Jan 2005 17:25:51 GMT
X-USANET-Auth: 69.246.99.234   AUTH misnagid@usa.net 192.168.1.102
From: misnagid <misnagid@usa.net>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Wed, 26 Jan 2005 12:25:51 -0500
Message-Id: <1106760351.5513.8.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.0.2 (2.0.2-3) 
Content-Transfer-Encoding: 7bit
Z-USANET-MsgId: XID962JaZRZ10442X36
Subject: Disk Boot Failure on cold boot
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
X-List-Received-Date: Wed, 26 Jan 2005 17:39:59 -0000

Hello,

I am using Fedora Core 3 (FC3) with the latest updates/upgrades.
Upon a cold boot, I receive the following message:
Disk Boot Failure, Insert System Disk and Press Enter.
A warm boot is successful with grub level 2 (grub 2)
grub-0.95-3

I have replaced the motherboard, an Asus A7N8X-E Deluxe with a new one.
I have tried the latest bios 1013 for the motherboard as well as the
older one 1012.  I have tried a new booting hard drive.  I have
essentially tried replacing all the hardware, everything but I still
cannot do a cold boot.  I believe that grub is at fault.


Please assist.
Thanks,
Jerry





