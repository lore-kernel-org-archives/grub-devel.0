Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HvhNd-000165-Pm
	for mharc-grub-devel@gnu.org; Tue, 05 Jun 2007 18:19:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HvhNb-00014L-OV
	for grub-devel@gnu.org; Tue, 05 Jun 2007 18:19:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HvhNa-00013k-1W
	for grub-devel@gnu.org; Tue, 05 Jun 2007 18:19:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HvhNZ-00013e-Q1
	for grub-devel@gnu.org; Tue, 05 Jun 2007 18:19:53 -0400
Received: from mx1.apinc.org ([88.191.250.15] helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1HvhNZ-0007Ns-ET
	for grub-devel@gnu.org; Tue, 05 Jun 2007 18:19:53 -0400
Received: from visseuz.hq.apinc.org ([192.168.3.12] helo=visseuz.apinc.org)
	by smtp.apinc.org with smtp (Exim 4.63)
	(envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1HvhIY-0007Bo-EE
	for grub-devel@gnu.org; Wed, 06 Jun 2007 00:14:42 +0200
Received: (nullmailer pid 30338 invoked by uid 1345);
	Tue, 05 Jun 2007 22:14:31 -0000
Received: from 62.147.4.2 (SquirrelMail authenticated user 
	jean-christophe.haessig@dianosis.org) by webmail.apinc.org with HTTP;
	Wed, 6 Jun 2007 00:14:31 +0200 (CEST)
Message-ID: <57681.62.147.4.2.1181081671.squirrel@webmail.apinc.org>
Date: Wed, 6 Jun 2007 00:14:31 +0200 (CEST)
From: jean-christophe.haessig@dianosis.org
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
X-Priority: 3 (Normal)
Importance: Normal
X-Scan-Signature: 34c5798b944ebeffb719be5454218be8
X-auth-smtp-user: 
X-abuse-contact: apinc-admins@apinc.org
X-detected-kernel: Linux 2.6 (newer, 3)
Subject: Grub overwrites LVM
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
X-List-Received-Date: Tue, 05 Jun 2007 22:19:55 -0000

Hello,

I used Grub for a long time, but I switched to LVM some months
ago and I realized I couldn't use grub anymore so I switched
back to Lilo.

Since then, I followed Grub development and tried to return to a
Grub-and-full-LVM setup. When installed on a floppy disk, the
latest Grub can boot my machine. However, installing the
bootloader on the first harddisk fries the LVM metadata...

The setup procedure wants to embed the core image (29k, about
60 sectors) right after the first sector, which is inappropriate,
since the LVM labels sit here (Sectors 2, 5 and next contain
the volume ID and the metadata ring buffer). Fortunately thanks
to vgcfgrestore the volumes can be easily recovered.

To be clear : my disks are NOT dos-partitioned.

I don't understand why the core image can't stay on /boot and the
boot image be patched with a blocklist. Can someone help ?

Thanks,
JC



