Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDoDv-00057j-I0
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2007 17:16:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDoDu-00057e-FE
	for grub-devel@gnu.org; Wed, 25 Jul 2007 17:16:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDoDs-00057S-TR
	for grub-devel@gnu.org; Wed, 25 Jul 2007 17:16:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDoDs-00057P-R0
	for grub-devel@gnu.org; Wed, 25 Jul 2007 17:16:44 -0400
Received: from pne-smtpout4-sn2.hy.skanova.net ([81.228.8.154])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1IDoDs-0004Zv-Eq
	for grub-devel@gnu.org; Wed, 25 Jul 2007 17:16:44 -0400
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout4-sn2.hy.skanova.net
	(7.2.075) id 45B6216900894F2B for grub-devel@gnu.org;
	Wed, 25 Jul 2007 23:16:43 +0200
Message-ID: <46A7BDBF.3040903@nic.fi>
Date: Thu, 26 Jul 2007 00:16:47 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.5 (Windows/20070716)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E1IDUyx-00052s-AR@cvs.savannah.gnu.org>
In-Reply-To: <E1IDUyx-00052s-AR@cvs.savannah.gnu.org>
X-Enigmail-Version: 0.95.2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: Solaris 8 (1)
Subject: Re: grub2 ChangeLog conf/i386-pc.rmk conf/powerpc-i...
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
X-List-Received-Date: Wed, 25 Jul 2007 21:16:46 -0000

Jerone Young wrote:
> Added files:
> 	include        : multiboot.h multiboot2.h 
> 	include/grub   : multiboot.h multiboot2.h multiboot_loader.h 

include directory should be clean of grub includes, so I suppose first
line is mistake commit?



