Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BNHL5-0007f6-UT
	for mharc-grub-devel@gnu.org; Mon, 10 May 2004 16:25:28 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BNHL3-0007es-N0
	for grub-devel@gnu.org; Mon, 10 May 2004 16:25:25 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BNHKX-0007Wc-Ni
	for grub-devel@gnu.org; Mon, 10 May 2004 16:25:24 -0400
Received: from [61.1.128.45] (helo=bgl1mr1-a-fixed.sancharnet.in)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BNHKW-0007Vm-TN
	for grub-devel@gnu.org; Mon, 10 May 2004 16:24:53 -0400
Received: from conversion-daemon.bgl1mr1-a-fixed.sancharnet.in by
	bgl1mr1-a-fixed.sancharnet.in
	(iPlanet Messaging Server 5.2 HotFix 1.17 (built Jun 23 2003))
	id <0HXI00E01L89N9@bgl1mr1-a-fixed.sancharnet.in> for
	grub-devel@gnu.org; Tue, 11 May 2004 01:54:29 +0530 (IST)
Received: from 61.1.74.40 ([61.1.74.40]) by bgl1mr1-a-fixed.sancharnet.in
	(iPlanet Messaging Server 5.2 HotFix 1.17 (built Jun 23 2003))
	with ESMTPA id <0HXI008R9LYVAM@bgl1mr1-a-fixed.sancharnet.in> for
	grub-devel@gnu.org; Tue, 11 May 2004 01:54:28 +0530 (IST)
Date: Tue, 11 May 2004 01:53:19 +0530
From: Shivram Khandeparker <shivramk@sancharnet.in>
In-reply-to: <1084184130.409f5642890af@webmail.han.nl>
Sender: shivramk@sancharnet.in
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <200405110153.19692.shivramk@sancharnet.in>
MIME-version: 1.0
Content-type: text/plain; charset=iso-8859-1
Content-transfer-encoding: 7BIT
Content-disposition: inline
User-Agent: KMail/1.5
References: <409F4D86.80709@iinet.net.au>
	<1084184130.409f5642890af@webmail.han.nl>
Subject: Re: Anyone working on graphics console for GRUB 2?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 10 May 2004 20:25:26 -0000

On Monday 10 May 2004 15:45, M. Gerards wrote:

> I think the best way to do this is by using VESA.  At the moment there
> is a VGA framebuffer, but it needs to be fixed.  If you want to work
> on this, can you fix the VGA framebuffer?
>

I had written a VESA splashimage patch for grub legacy.
It was working fine, but i wasnt really able to add more features to it.
Since the new grub is supposed to have a graphics console i could
integrate my old patch into it.

I was wondering if i could start right away or should i wait for the
new source to mature a bit. Please point me in the right direction.

regards
Shivram


