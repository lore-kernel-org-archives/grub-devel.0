Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HMD04-0000Ah-CE
	for mharc-grub-devel@gnu.org; Tue, 27 Feb 2007 19:48:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HMD02-00009r-6A
	for grub-devel@gnu.org; Tue, 27 Feb 2007 19:48:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HMD01-00009S-DS
	for grub-devel@gnu.org; Tue, 27 Feb 2007 19:48:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HMD01-00009M-6w
	for grub-devel@gnu.org; Tue, 27 Feb 2007 19:48:53 -0500
Received: from mailhub.znyx.com ([208.2.156.141])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HMD00-0005nU-M2
	for grub-devel@gnu.org; Tue, 27 Feb 2007 19:48:52 -0500
Received: from fre_eng_dan.znyx.com (znx208-2-156-125.znyx.com [208.2.156.125])
	by mailhub.znyx.com (8.12.9/8.12.9) with ESMTP id l1S045C3046376
	for <grub-devel@gnu.org>; Tue, 27 Feb 2007 16:04:06 -0800 (PST)
Message-Id: <5.2.1.1.2.20070227164442.00d372e8@znyx.com>
X-Sender: danweaver@znyx.com
X-Mailer: QUALCOMM Windows Eudora Version 5.2.1
Date: Tue, 27 Feb 2007 16:46:27 -0800
To: grub-devel@gnu.org
From: Daniel Weaver <dan.weaver@znyx.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="us-ascii"; format=flowed
X-detected-kernel: FreeBSD 4.6-4.9
Subject: GRUB header magic numbers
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
X-List-Received-Date: Wed, 28 Feb 2007 00:48:54 -0000

Hello,

I have created a proprietary loader that serves much the same function as GRUB.
It is used to load a proprietary operating system.  One of the things I need
in my system is the load length of the operating system.  Rather than
reinvent the wheel I wish to use a GRUB style header to provide this
information.  Some day in the future we may decide to change either the
loader or the operating system and the use of a standard loader header
will make the transition much easier.

My web searches have turned up two very similar multiboot headers.
One with a magic number of 0x1BAD002 and another with a magic
number of 0xe85250d6.

First off, why are there two numbers?
And which is more likely to be used in the long run?

Thank you,
Dan Weaver


-----------------------------
Dan Weaver, ZNYX Networks
dan.weaver@znyx.com 




