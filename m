Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYSx9-0002Ak-52
	for mharc-grub-devel@gnu.org; Fri, 13 Oct 2006 15:44:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYSx7-00026e-83
	for grub-devel@gnu.org; Fri, 13 Oct 2006 15:44:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYSx5-00021b-Bj
	for grub-devel@gnu.org; Fri, 13 Oct 2006 15:44:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYSx4-00021G-Sn
	for grub-devel@gnu.org; Fri, 13 Oct 2006 15:44:15 -0400
Received: from [66.111.4.25] (helo=out1.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GYT5a-0000p7-BF
	for grub-devel@gnu.org; Fri, 13 Oct 2006 15:53:02 -0400
Received: from db2.internal (db2.internal [10.202.2.12])
	by frontend1.messagingengine.com (Postfix) with ESMTP id CB172DB2948
	for <grub-devel@gnu.org>; Fri, 13 Oct 2006 15:44:12 -0400 (EDT)
Received: from heartbeat1.messagingengine.com ([10.202.2.160])
	by db2.internal (MEProxy); Fri, 13 Oct 2006 15:44:15 -0400
X-Sasl-enc: ui4VauKuFBhjZwSdY4isILB85GeQwwSWo4AVxf+UjnvN 1160768655
Received: from basalt.austin.ibm.com (bi01p1.co.us.ibm.com [32.97.110.142])
	by mail.messagingengine.com (Postfix) with ESMTP id EB3AEFA5F
	for <grub-devel@gnu.org>; Fri, 13 Oct 2006 15:44:14 -0400 (EDT)
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Fri, 13 Oct 2006 14:44:11 -0500
Message-Id: <1160768651.21017.39.camel@basalt.austin.ibm.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: multiboot for PowerPC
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
X-List-Received-Date: Fri, 13 Oct 2006 19:44:17 -0000

For Xen development, I need multiboot for PowerPC. In a week or so, I
will be starting this work based on Okuji-san's wiki page at
http://grub.enbug.org/MultibootDraft .

I just wanted to let people know in case anybody has some additional
comments about it. (I haven't read the page fully yet myself.)

-Hollis



