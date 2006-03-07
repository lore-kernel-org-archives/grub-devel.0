Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FGioN-0005ve-Ka
	for mharc-grub-devel@gnu.org; Tue, 07 Mar 2006 15:29:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FGioK-0005s5-Ks
	for grub-devel@gnu.org; Tue, 07 Mar 2006 15:29:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FGioI-0005oO-1Y
	for grub-devel@gnu.org; Tue, 07 Mar 2006 15:29:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FGioH-0005oD-OP
	for grub-devel@gnu.org; Tue, 07 Mar 2006 15:29:33 -0500
Received: from [32.97.110.149] (helo=e31.co.us.ibm.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FGiqy-0001on-3p
	for grub-devel@gnu.org; Tue, 07 Mar 2006 15:32:20 -0500
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e31.co.us.ibm.com (8.12.11/8.12.11) with ESMTP id k27KTTOI029033
	for <grub-devel@gnu.org>; Tue, 7 Mar 2006 15:29:29 -0500
Received: from d03av03.boulder.ibm.com (d03av03.boulder.ibm.com [9.17.195.169])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.8) with ESMTP id
	k27KQkv9273662
	for <grub-devel@gnu.org>; Tue, 7 Mar 2006 13:26:48 -0700
Received: from d03av03.boulder.ibm.com (loopback [127.0.0.1])
	by d03av03.boulder.ibm.com (8.12.11/8.13.3) with ESMTP id
	k27KTRuN028458
	for <grub-devel@gnu.org>; Tue, 7 Mar 2006 13:29:27 -0700
Received: from bezerkwookie.rchland.ibm.com (bezerkwookie.rchland.ibm.com
	[9.10.86.237])
	by d03av03.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	k27KTRa2028418
	for <grub-devel@gnu.org>; Tue, 7 Mar 2006 13:29:27 -0700
From: Chris Abbey <cablnx@us.ibm.com>
Organization: IBM LTC
To: grub-devel@gnu.org
Date: Tue, 7 Mar 2006 14:29:26 -0600
User-Agent: KMail/1.8.1
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200603071429.26767.cablnx@us.ibm.com>
Subject: OF default catch on grub2 on 43p-260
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
X-List-Received-Date: Tue, 07 Mar 2006 20:29:38 -0000

I just tried out grub2 on my ppc64 box, a 43p-260 using cvs as of 6 March. It 
all seems to have built ok, I didn't see any kind of issues there, trying to 
boot it however fails with an default catch from OF:

0 > printenv boot-device
-------------- Partition: common -------- Signature: 0x70 ---------------
boot-device              floppy:,grubof.mod
 ok
0 > setenv debug all  ok
0 > 0 > 0 > printenv debug
debug                    all
 ok
0 > boot Failed to claim heap at 0x4000, len 0x1fb000
DEFAULT CATCH!, code=fff00700 at   %SRR0: 00206090   %SRR1: 00023000
 ok
0 > setenv boot-device /pci/scsi/sd@8  ok
0 > reset-all 

That mess mean anything to anyone? Suggestions for further debug?

-- 
Chris Abbey - IBM Linux Technology Center

The value of Open Standards is only evident to Open Minds.


