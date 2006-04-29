Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FZrXp-0003Ye-Ht
	for mharc-grub-devel@gnu.org; Sat, 29 Apr 2006 11:39:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FZrXn-0003YX-MF
	for grub-devel@gnu.org; Sat, 29 Apr 2006 11:39:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FZrXl-0003YL-4Y
	for grub-devel@gnu.org; Sat, 29 Apr 2006 11:39:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FZrXk-0003YI-TU
	for grub-devel@gnu.org; Sat, 29 Apr 2006 11:39:36 -0400
Received: from [155.198.117.152] (helo=crumpet.cpn.ee.ic.ac.uk)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1FZrb8-0002nM-VQ
	for grub-devel@gnu.org; Sat, 29 Apr 2006 11:43:07 -0400
Received: from localhost ([127.0.0.1])
	by crumpet.cpn.ee.ic.ac.uk with esmtp (Exim 4.44) id 1FZrXh-0004Jc-8l
	for grub-devel@gnu.org; Sat, 29 Apr 2006 16:39:33 +0100
Message-ID: <445388B5.1010601@imperial.ac.uk>
Date: Sat, 29 Apr 2006 16:39:33 +0100
From: vincent guffens <v.guffens@imperial.ac.uk>
User-Agent: Mozilla Thunderbird 1.0.7 (X11/20051013)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: netboot related projects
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
X-List-Received-Date: Sat, 29 Apr 2006 15:39:39 -0000

Hi,

I just wanted to let you know that I contacted the maintainer of
Etherboot to inform him of my current attempt to port the etherboot
drivers to grub2.

As I understand (don't hesitate to correct me or give more details if
you know them), the development of etherboot will stop and future
development will be done on a new project called gpxe. This will occur
shortly when Etherboot will reach its version 5.5. gpxe will have more
features such as memory allocation, availability for more platforms and
so on. gpxe will also replace the development of nilo.

The etherboot drivers will be used but I was told that the interface
will change.

--
	Vincent Guffens



