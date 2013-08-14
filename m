Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V9bYk-0002lo-Ui
	for mharc-grub-devel@gnu.org; Wed, 14 Aug 2013 09:56:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51920)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1V9bYX-0002FF-PA
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:56:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1V9bYN-0002vA-3t
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:56:09 -0400
Received: from e9.ny.us.ibm.com ([32.97.182.139]:52838)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1V9bYN-0002uz-0L
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:55:59 -0400
Received: from /spool/local
	by e9.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Wed, 14 Aug 2013 09:55:58 -0400
Received: from d01dlp01.pok.ibm.com (9.56.250.166)
	by e9.ny.us.ibm.com (192.168.1.109) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Wed, 14 Aug 2013 09:55:54 -0400
Received: from d01relay01.pok.ibm.com (d01relay01.pok.ibm.com [9.56.227.233])
	by d01dlp01.pok.ibm.com (Postfix) with ESMTP id 30DAA38C804A
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 09:55:52 -0400 (EDT)
Received: from d01av05.pok.ibm.com (d01av05.pok.ibm.com [9.56.224.195])
	by d01relay01.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	r7EDtrrG122448
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 09:55:53 -0400
Received: from d01av05.pok.ibm.com (loopback [127.0.0.1])
	by d01av05.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	r7EDtqPw019980
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 09:55:52 -0400
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av05.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	r7EDtqIA019977
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 09:55:52 -0400
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 96DCB1600002; Wed, 14 Aug 2013 09:55:52 -0400 (EDT)
Received: from 9.8.8.244 ([9.8.8.244]) by imap.linux.ibm.com (Horde
	Framework) with HTTP; Wed, 14 Aug 2013 09:55:52 -0400
Date: Wed, 14 Aug 2013 09:55:52 -0400
Message-ID: <20130814095552.Horde.V1o0VZir309SC4xoRJuBrdA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] Send tftp ack packet before closing the socket
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_NrpQDJir309SC4xoRHWhrdA"
MIME-Version: 1.0
X-TM-AS-MML: No
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13081413-7182-0000-0000-000008159A84
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.139
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Aug 2013 13:56:20 -0000

This message is in MIME format.

--=_NrpQDJir309SC4xoRHWhrdA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hi all,

This is another patch from Avik Sil. Bellow are the bug explanation:

I found another grub bug in tftp transfer. The issue comes for a  
subtle corner case.

While grub sends tftp acks, it maintains a 'count' variable that is  
incremented on each data packet received from tftp server. On every  
data packet received, if 'count' is less than 50, it
sends an ack, otherwise it wont. So for this '50'th packet the ack is  
sent by another function 'tftp_packets_pulled' that is called later  
from net read routine through a function pointer.

When the last block of a file is received as a data packet it is  
verified that it's the last block and the socket is closed.

Now there is a corner case. In case the last block happens to be that  
'50'th block the ack is not sent (as usual) and the socket is closed.  
Afterwards, when the net read routine calls 'tftp_packets_pulled' it
tries to send the ack using that closed socket, resulting in failure  
in sending the ack packet! This happened to be the case for the  
vmlinuz file I'm trying to load.

The attached patch fixes this issue by checking if the ack packet is  
already sent before closing the packet; if not sent call the ack  
routine.

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group

--=_NrpQDJir309SC4xoRHWhrdA
Content-Type: text/x-patch; charset=us-ascii;
 name=grub_send_tftp_ack_packet.patch
Content-Disposition: attachment; filename=grub_send_tftp_ack_packet.patch;
 size=776

=== modified file 'ChangeLog'
--- ChangeLog	2013-08-14 13:36:18 +0000
+++ ChangeLog	2013-08-14 13:38:05 +0000
@@ -1,5 +1,9 @@
 2013-08-14 Avik Sil <aviksil@in.ibm.com>
 
+	* grub-core/net/tftp.c: Send tftp ack packet before closing the socket.
+
+2013-08-14 Avik Sil <aviksil@in.ibm.com>
+
 	* grub-core/net/drivers/ieee1275/ofnet.c: Get proper mac address when
 	using qemu.
 

=== modified file 'grub-core/net/tftp.c'
--- grub-core/net/tftp.c	2012-07-02 09:22:50 +0000
+++ grub-core/net/tftp.c	2013-08-14 13:36:51 +0000
@@ -243,6 +243,8 @@
 	    data->block++;
 	    if (size < data->block_size)
 	      {
+		if (data->ack_sent < data->block)
+		  ack (data, data->block);
 		file->device->net->eof = 1;
 		file->device->net->stall = 1;
 		grub_net_udp_close (data->sock);


--=_NrpQDJir309SC4xoRHWhrdA--


