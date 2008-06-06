Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4Xrt-0001g0-I3
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 05:04:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4Xrr-0001fo-Dt
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:04:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4Xrq-0001fX-6E
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:04:14 -0400
Received: from [199.232.76.173] (port=60006 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4Xrq-0001fU-1N
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:04:14 -0400
Received: from mx04.lb01.inode.at ([62.99.145.4]:36325 helo=mx.inode.at)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <cs@gup.uni-linz.ac.at>)
	id 1K4Xrp-0002n7-JO
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:04:13 -0400
Received: from [83.65.55.34] (port=10356 helo=[192.168.0.11])
	by smartmx-04.inode.at with esmtpa (Exim 4.50) id 1K4Xrn-00029g-Pw
	for grub-devel@gnu.org; Fri, 06 Jun 2008 11:04:11 +0200
Message-ID: <4848FD8B.4040902@gup.uni-linz.ac.at>
Date: Fri, 06 Jun 2008 11:04:11 +0200
From: Christian Schaubschlaeger <cs@gup.uni-linz.ac.at>
User-Agent: Thunderbird 2.0.0.14 (X11/20080508)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4848F5C6.1060706@gup.uni-linz.ac.at>
	<ca0f59980806060156m4f994907ge632d63b5213570b@mail.gmail.com>
In-Reply-To: <ca0f59980806060156m4f994907ge632d63b5213570b@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: Grub-2 Multiboot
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
X-List-Received-Date: Fri, 06 Jun 2008 09:04:16 -0000


> Hi,
> 
> you should use core.img created by grub-mkimage.

core.img apparently is not an ELF image. When I try to load it,
grub says:

error: unknown ELF class

Regards
Christian




