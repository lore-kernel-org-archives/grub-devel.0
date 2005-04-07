Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJYic-0006XY-Sf
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2005 11:14:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJYiX-0006Vc-K1
	for grub-devel@gnu.org; Thu, 07 Apr 2005 11:14:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJYiX-0006UF-CE
	for grub-devel@gnu.org; Thu, 07 Apr 2005 11:14:49 -0400
Received: from [32.97.110.130] (helo=e32.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DJZ9f-0007kq-B8
	for grub-devel@gnu.org; Thu, 07 Apr 2005 11:42:51 -0400
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e32.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j37Fg85j838000
	for <grub-devel@gnu.org>; Thu, 7 Apr 2005 11:42:08 -0400
Received: from d03av04.boulder.ibm.com (d03av04.boulder.ibm.com [9.17.195.170])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j37Fg7wX206292
	for <grub-devel@gnu.org>; Thu, 7 Apr 2005 09:42:07 -0600
Received: from d03av04.boulder.ibm.com (loopback [127.0.0.1])
	by d03av04.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j37Fg6op027027
	for <grub-devel@gnu.org>; Thu, 7 Apr 2005 09:42:06 -0600
Received: from [192.168.0.101] (sig-9-65-60-150.mts.ibm.com [9.65.60.150])
	by d03av04.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j37Fg6Dx027010
	for <grub-devel@gnu.org>; Thu, 7 Apr 2005 09:42:06 -0600
Mime-Version: 1.0 (Apple Message framework v619.2)
Content-Transfer-Encoding: 7bit
Message-Id: <ecab1dcc2ebd02086880c6714e42244e@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 7 Apr 2005 10:42:04 -0500
X-Mailer: Apple Mail (2.619.2)
Subject: PPC stack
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
X-List-Received-Date: Thu, 07 Apr 2005 15:14:52 -0000

Marco, can you remind me why we stopped assigning our own stack on PPC? 
I seem to recall something failing, but I don't remember what.

I've found that some things work better when we use our own stack. For 
example, running "suspend" does not spew a bunch of OF messages to the 
screen, but rather quietly returns to the OF prompt. Also, I think the 
trap exception doesn't work (crashes OF) when we use the OF-assigned 
stack, but I will try to investigate more later.

-Hollis


