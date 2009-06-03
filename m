Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBwWG-0007iS-Ny
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 15:53:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBwWE-0007hr-Rh
	for grub-devel@gnu.org; Wed, 03 Jun 2009 15:53:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBwWD-0007hT-Jt
	for grub-devel@gnu.org; Wed, 03 Jun 2009 15:53:02 -0400
Received: from [199.232.76.173] (port=41086 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBwWD-0007hQ-Ga
	for grub-devel@gnu.org; Wed, 03 Jun 2009 15:53:01 -0400
Received: from relay1.mail.masterhost.ru ([83.222.23.61]:14611)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <dron@osrc.info>) id 1MBwWC-00007C-Ve
	for grub-devel@gnu.org; Wed, 03 Jun 2009 15:53:01 -0400
Received: from [UNAVAILABLE] ([91.76.225.246] helo=mdf4.localnet)
	by relay1.mail.masterhost.ru with esmtp 
	envelope from <dron@osrc.info> authenticated with dron@osrc.info
	message id 1MBwW6-0008AH-Mz
	for grub-devel@gnu.org; Wed, 03 Jun 2009 23:52:54 +0400
From: Andrey Valyaev <dron@osrc.info>
Organization: Infosec
To: grub-devel@gnu.org
Date: Wed, 3 Jun 2009 23:52:50 +0400
User-Agent: KMail/1.11.3 (Linux/2.6.27-gentoo-r8; KDE/4.2.3; i686; ; )
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200906032352.51827.dron@osrc.info>
X-SpamTest-Envelope-From: dron@osrc.info
X-SpamTest-Group-ID: 00000000
X-SpamTest-Info: Profiles 8628 [Jun 03 2009]
X-SpamTest-Info: helo_type=3
X-SpamTest-Info: {UDS BL}
X-SpamTest-Info: {DNSBL Rate: low}
X-SpamTest-Method: none
X-SpamTest-Rate: 30
X-SpamTest-Status: Not detected
X-SpamTest-Status-Extended: not_detected
X-SpamTest-Version: SMTP-Filter Version 3.0.0 [0284], KAS30/Release
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: multiboot take partial mmap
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
X-List-Received-Date: Wed, 03 Jun 2009 19:53:03 -0000

Try create gub2 multiboot cd. 
My kernel worked fine with grub-legacy.

But encounter problem.
kernel receive mmap up to 1meg...
lsmmap command show full mmap.

multiboot fill mmap over grub_mmap_iterate, 
lsmmap get mmap over grub_machine_mmap_iterate.

May be machine_mmap is better?

Sometime, kernel, loaded from console, see full mmap.
from menu always fail.. :(

Help me, please!!!

PS: sorry for bad english.

-- 
Andrey Valyaev
http://mdf-i.blogspot.com


