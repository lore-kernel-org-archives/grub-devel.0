Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1BLBQx-00074j-LA
	for mharc-grub-devel@gnu.org; Tue, 04 May 2004 21:42:51 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1BLBQu-00073Q-NT
	for grub-devel@gnu.org; Tue, 04 May 2004 21:42:48 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1BLBQN-0006om-9r
	for grub-devel@gnu.org; Tue, 04 May 2004 21:42:46 -0400
Received: from [203.177.23.162] (helo=eazix-win2ks0.eazix.com)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1BLBFM-00035E-Kt
	for grub-devel@gnu.org; Tue, 04 May 2004 21:30:53 -0400
Received: from zxiv1001 ([192.168.63.57]) by eazix-win2ks0.eazix.com with
	Microsoft SMTPSVC(5.0.2195.6713); Wed, 5 May 2004 09:35:11 +0800
From: "Vic Berdin" <vberdin@eazix.com>
To: <grub-devel@gnu.org>
Date: Wed, 5 May 2004 09:30:47 +0800
Message-ID: <DDEILMFEIOAIPEHIAEPAAEIECAAA.vberdin@eazix.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook IMO, Build 9.0.2416 (9.0.2910.0)
Importance: Normal
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2800.1409
X-OriginalArrivalTime: 05 May 2004 01:35:11.0937 (UTC)
	FILETIME=[35292B10:01C43241]
Subject: boot menu queries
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
X-List-Received-Date: Wed, 05 May 2004 01:42:49 -0000

Hi everyone,

Is there a way to have both serial console and stdout support
work at the same time for the boot menu display?
I noticed that if I enable serial console, menuing is displayed
only via serial console. But I want to be able to choose via
stdout also. Is this possible? Here's a listing of my grub.conf:

default=0
timeout=10
serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
terminal serial

title Mode 0
	root (hd0,0)
	kernel /k0 ro root=/dev/ram0 init=/linuxrc console=tty0
console=ttyS0,115200n8 boot=/dev/hda1
	initrd /i0

title Mode 1
	root (hd0,1)
	kernel /k1 ro root=/dev/ram0 init=/linuxrc console=tty0
console=ttyS0,115200n8 boot=/dev/hda2 vga=0x314
	initrd /i1


TIA - Vic

---
Outgoing mail is certified Virus Free.
Checked by AVG anti-virus system (http://www.grisoft.com).
Version: 6.0.672 / Virus Database: 434 - Release Date: 4/28/2004



