Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTARS-0001rS-V3
	for mharc-grub-devel@gnu.org; Tue, 21 Jul 2009 04:11:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTARQ-0001qM-Gy
	for grub-devel@gnu.org; Tue, 21 Jul 2009 04:11:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTARK-0001nk-JQ
	for grub-devel@gnu.org; Tue, 21 Jul 2009 04:11:15 -0400
Received: from [199.232.76.173] (port=43381 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTARK-0001nd-De
	for grub-devel@gnu.org; Tue, 21 Jul 2009 04:11:10 -0400
Received: from mx20.gnu.org ([199.232.41.8]:62867)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <tony.gugo@gmail.com>) id 1MTARK-0004kL-2c
	for grub-devel@gnu.org; Tue, 21 Jul 2009 04:11:10 -0400
Received: from aa.81.b6.static.xlhost.com ([207.182.129.170]
	helo=wombat.diezmil.com) by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tony.gugo@gmail.com>) id 1MTARG-0003cQ-KH
	for grub-devel@gnu.org; Tue, 21 Jul 2009 04:11:06 -0400
Received: from wombat (wombat [127.0.0.1])
	by wombat.diezmil.com (8.14.2/8.14.2) with ESMTP id n6L8B3Gl010018
	for <grub-devel@gnu.org>; Tue, 21 Jul 2009 04:11:04 -0400
Date: Tue, 21 Jul 2009 04:11:03 -0400
From: tony.gugo@gmail.com
To: grub-devel@gnu.org
Message-ID: <32398134.11248163863936.JavaMail.root@wombat>
In-Reply-To: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] PCI serial card support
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
X-List-Received-Date: Tue, 21 Jul 2009 08:11:16 -0000

I want to configure the OXPCIe954 to nDTR auto flow contorol (I want the RS-485 ports).
I add the following code at driver open com port.
WRITE_REGISTER_UCHAR(Port_Addr + 7, 0);
WRITE_REGISTER_UCHAR(Port_Addr + 0xA0 + 5, 0x30);

But the ports are not able to send and receive data. (If I use the oxford's device driver and set the port as RS-485, it works.)

Is there any register I forget to configure?

Thanks All.

--
This message was sent on behalf of tony.gugo@gmail.com at openSubscriber.com
http://www.opensubscriber.com/message/grub-devel@gnu.org/10640386.html


