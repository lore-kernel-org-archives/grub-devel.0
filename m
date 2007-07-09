Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I7umU-0001vu-N2
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2007 11:04:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I7umS-0001v8-V3
	for grub-devel@gnu.org; Mon, 09 Jul 2007 11:04:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I7umR-0001ub-8u
	for grub-devel@gnu.org; Mon, 09 Jul 2007 11:04:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I7umR-0001uY-3z
	for grub-devel@gnu.org; Mon, 09 Jul 2007 11:04:03 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I7umQ-0003xh-Ji
	for grub-devel@gnu.org; Mon, 09 Jul 2007 11:04:02 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I7umP-0001xx-4L
	for grub-devel@gnu.org; Mon, 09 Jul 2007 17:04:01 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I7uoA-0003Uq-KQ
	for grub-devel@gnu.org; Mon, 09 Jul 2007 17:05:50 +0200
Date: Mon, 9 Jul 2007 17:05:50 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070709150550.GA13390@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: GRUB_IEEE1275_FLAG_NO_PARTITION_0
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
X-List-Received-Date: Mon, 09 Jul 2007 15:04:05 -0000


What's the point of GRUB_IEEE1275_FLAG_NO_PARTITION_0 ?  We have code that
checks this flag, but nobody initialises it:

  disk/ieee1275/ofdisk.c:  if (! grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_NO_PARTITION_0))
  include/grub/ieee1275/ieee1275.h:  GRUB_IEEE1275_FLAG_NO_PARTITION_0,

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


