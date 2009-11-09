Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7UCi-0006hg-Lm
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 08:22:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7UCg-0006h3-Iw
	for grub-devel@gnu.org; Mon, 09 Nov 2009 08:22:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7UCe-0006gP-5T
	for grub-devel@gnu.org; Mon, 09 Nov 2009 08:22:41 -0500
Received: from [199.232.76.173] (port=50367 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7UCe-0006gM-02
	for grub-devel@gnu.org; Mon, 09 Nov 2009 08:22:40 -0500
Received: from adelie.canonical.com ([91.189.90.139]:54592)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <colin.king@ubuntu.com>) id 1N7UCd-0000cZ-LC
	for grub-devel@gnu.org; Mon, 09 Nov 2009 08:22:39 -0500
Received: from hutte.canonical.com ([91.189.90.181])
	by adelie.canonical.com with esmtp (Exim 4.69 #1 (Debian))
	id 1N7UCc-0008E6-Lj; Mon, 09 Nov 2009 13:22:38 +0000
Received: from 82-44-34-207.cable.ubr03.craw.blueyonder.co.uk ([82.44.34.207]
	helo=[192.168.1.21]) by hutte.canonical.com with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.69)
	(envelope-from <colin.king@ubuntu.com>)
	id 1N7UCc-00043t-Gn; Mon, 09 Nov 2009 13:22:38 +0000
From: Colin Ian King <colin.king@ubuntu.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 09 Nov 2009 13:22:34 +0000
Message-ID: <1257772954.2145.82.camel@lenovo>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Grub EFI ia32 in QEMU using TianoCore EFI BIOS
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Nov 2009 13:22:42 -0000

Hi,
        
I've noticed only just recently that an EFI BIOS has been ported to
QEMU http://www.qemu.org/efi-bios.tar.bz2 from the TianoCore EFI
sources.
        
Has anyone had any success at getting EFI enabled grub2 to load and boot
a kernel inside of QEMU using this TianoCore EFI BIOS? 
        
I'm trying to get it to work based on the Ubuntu Karmic grub-efi-ia32
package (based on grub2-1.97 beta4) and I'm having all sorts of problems
trying to make it parse and execute the commands in a menu correctly.
        
Any one else had any luck with this?
        
Colin

-- 
Colin Ian King <colin.king@ubuntu.com>



