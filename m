Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MNdoV-0001eh-QU
	for mharc-grub-devel@gnu.org; Sun, 05 Jul 2009 22:20:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MNdoT-0001eA-Mg
	for grub-devel@gnu.org; Sun, 05 Jul 2009 22:20:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MNdoP-0001dy-H0
	for grub-devel@gnu.org; Sun, 05 Jul 2009 22:20:13 -0400
Received: from [199.232.76.173] (port=57701 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MNdoP-0001dv-DZ
	for grub-devel@gnu.org; Sun, 05 Jul 2009 22:20:09 -0400
Received: from c60.cesmail.net ([216.154.195.49]:16960)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MNdoO-0003B7-Uw
	for grub-devel@gnu.org; Sun, 05 Jul 2009 22:20:09 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 05 Jul 2009 22:20:07 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 05 Jul 2009
	22:20:07 -0400
Message-ID: <20090705222007.l8b1dpgoco048cok-cebfxv@webmail.spamcop.net>
Date: Sun, 05 Jul 2009 22:20:07 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Linux loader breakage fixed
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
X-List-Received-Date: Mon, 06 Jul 2009 02:20:13 -0000

Hello!

I have just fixed a breakage in the Linux loader that was committed  
yesterday.  Linux would not be able to mount the root partition.  If  
anyone ended up with an unbootable system, please use linux16 and  
initrd16 instead on linux and initrd commands in the menu.

-- 
Regards,
Pavel Roskin


