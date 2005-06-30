Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Do1Iq-0006kQ-Ss
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2005 11:50:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Do1In-0006is-P2
	for grub-devel@gnu.org; Thu, 30 Jun 2005 11:50:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Do1Go-0005nv-OS
	for grub-devel@gnu.org; Thu, 30 Jun 2005 11:48:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Do1Gm-0005ev-0E
	for grub-devel@gnu.org; Thu, 30 Jun 2005 11:48:04 -0400
Received: from [81.56.128.63] (helo=xiii.metz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Do17A-000705-4U
	for grub-devel@gnu.org; Thu, 30 Jun 2005 11:38:08 -0400
Received: from joebar.metz ([192.168.0.4] ident=ludo)
	by xiii.metz with esmtp (Exim 3.36 #1 (Debian)) id 1Do12E-0004fa-00
	for <grub-devel@gnu.org>; Thu, 30 Jun 2005 17:33:02 +0200
Message-ID: <42C410AE.1030707@linbox.com>
Date: Thu, 30 Jun 2005 17:33:02 +0200
From: Ludovic Drolez <ldrolez@linbox.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US; rv:1.7.2) Gecko/20040803
X-Accept-Language: en-us, en, fr
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Broken A20 gate handling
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
X-List-Received-Date: Thu, 30 Jun 2005 15:50:11 -0000

Hi !

Recently I tried to use grub(2) with a compaq evo D510. These boxes do not seem 
to have a keyboard controller, so grub freeze in gatea20().

Most free bootloaders fail, but one is okay: syslinux/isolinux.

I've taken a look at syslinux's code, and indeed A20 activation is done much 
more carefully than in grub, and more tricks are used.

I think it's really important to fix grub's code (by stealing code from isolinux 
?), because more and more PCs without a good old keyboard controller will hit 
the market.

Are there any plans to improve gatea20() ? (Moreover, grub2's code for gatea20 
is even worse than grub-legacy)

Regards,

-- 
Ludovic DROLEZ


