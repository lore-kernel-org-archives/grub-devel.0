Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B3t6K-00013N-Pe
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2004 03:42:04 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B3t69-00010D-RT
	for grub-devel@gnu.org; Thu, 18 Mar 2004 03:41:53 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B3t5c-0000mh-Bq
	for grub-devel@gnu.org; Thu, 18 Mar 2004 03:41:51 -0500
Received: from [213.147.57.66] (helo=mail.ciam.ru)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.30) id 1B3t44-0000LR-4b
	for grub-devel@gnu.org; Thu, 18 Mar 2004 03:39:44 -0500
Received: from ppp136-8.dialup.mtu-net.ru ([62.118.136.8] helo=ciam.ru)
	by mail.ciam.ru with esmtp (Exim 4.x) id 1B3t3n-000N95-7b
	for grub-devel@gnu.org; Thu, 18 Mar 2004 11:39:27 +0300
Message-ID: <4059603F.2080507@ciam.ru>
Date: Thu, 18 Mar 2004 11:39:27 +0300
From: Sergey Matveychuk <sem@ciam.ru>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.6) Gecko/20040113
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Score: 2.6 (++)
Subject: GRUB2 hangs on boot from floppy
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
X-List-Received-Date: Thu, 18 Mar 2004 08:42:02 -0000

Hello!

I've made a floppy as described in README file.
It start booting with message:
PUPA loadind kernel

clears screen and hangs with three flashed color chars in random positions.

When I press a reset button I can't boot with BIOS beeping. I need to 
turn off my computer on a few seconds and turn on again for the normal 
operation.

I have Epox 8RDA3+ motherboad with nForce2 Ultra400 chipset. Builtin 
ATA133 controller and two Maxtor disks.

Need you more info about my hardware?

I've build GRUB2 on FreeBSD. But I've write core.img on my floppy I've 
got this message:

# dd if=core.img of=/dev/fd0 bs=512 seek=1
dd: /dev/fd0: Invalid argument
41+1 records in
41+0 records out
20992 bytes transferred in 1.038010 secs (20223 bytes/sec)

I've tried different floppy disks to be sure they are good. With all of 
them I've got that message.

# ls -la boot.img core.img
-rwxr-xr-x  1 root  wheel    512 Mar 16 10:10 boot.img
-rw-r--r--  1 root  wheel  21256 Mar 16 10:11 core.img

It looks like dd can't write full core.img? Why?
How can I fix it?

(GRUB1 boots well for me)
-- 
Sem.


