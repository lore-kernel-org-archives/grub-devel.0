Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HP0Hg-0004JT-55
	for mharc-grub-devel@gnu.org; Wed, 07 Mar 2007 12:50:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HP0Hd-0004IR-Bf
	for grub-devel@gnu.org; Wed, 07 Mar 2007 12:50:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HP0Hb-0004Hi-Kq
	for grub-devel@gnu.org; Wed, 07 Mar 2007 12:50:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HP0Hb-0004Hb-G5
	for grub-devel@gnu.org; Wed, 07 Mar 2007 12:50:35 -0500
Received: from mailhub.znyx.com ([208.2.156.141])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dan.weaver@znyx.com>) id 1HP0HT-0002RN-5c
	for grub-devel@gnu.org; Wed, 07 Mar 2007 12:50:28 -0500
Received: from fre_eng_dan.znyx.com (znx208-2-156-125.znyx.com [208.2.156.125])
	by mailhub.znyx.com (8.12.9/8.12.8) with ESMTP id l27HpQmc026629
	for <grub-devel@gnu.org>; Wed, 7 Mar 2007 09:51:27 -0800 (PST)
	(envelope-from dan.weaver@znyx.com)
Message-Id: <5.2.1.1.2.20070307094407.02701008@znyx.com>
X-Sender: danweaver@znyx.com
X-Mailer: QUALCOMM Windows Eudora Version 5.2.1
Date: Wed, 07 Mar 2007 09:47:53 -0800
To: grub-devel@gnu.org
From: Daniel Weaver <dan.weaver@znyx.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="us-ascii"; format=flowed
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Native Endianess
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
X-List-Received-Date: Wed, 07 Mar 2007 17:50:37 -0000


I would like to propose a definition for "Native Endianess"

The data has Native Endianess when a 32-bit read will return the
correct value without byte swap.


-----------------------------
Dan Weaver, ZNYX Networks
dan.weaver@znyx.com 




