Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSOBc-0000EB-O6
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 00:39:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSOBa-0000CX-IT
	for grub-devel@gnu.org; Sun, 19 Jul 2009 00:39:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSOBV-0000AF-Gv
	for grub-devel@gnu.org; Sun, 19 Jul 2009 00:39:41 -0400
Received: from [199.232.76.173] (port=47744 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSOBV-0000A9-C4
	for grub-devel@gnu.org; Sun, 19 Jul 2009 00:39:37 -0400
Received: from c60.cesmail.net ([216.154.195.49]:31780)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MSOBU-0006jG-P8
	for grub-devel@gnu.org; Sun, 19 Jul 2009 00:39:37 -0400
Received: from unknown (HELO webmail1) ([192.168.1.181])
	by c60.cesmail.net with ESMTP; 19 Jul 2009 00:39:35 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 19 Jul 2009
	00:40:27 -0400
Message-ID: <20090719004027.1xid5g640sww8wkg-cebfxv@webmail.spamcop.net>
Date: Sun, 19 Jul 2009 00:40:27 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <ca0f59980907171117m77ee8bb9x2607a95359811fff@mail.gmail.com>
	<20090719000602.k42q2e5k5wo4o8oo-cebfxv@webmail.spamcop.net>
In-Reply-To: <20090719000602.k42q2e5k5wo4o8oo-cebfxv@webmail.spamcop.net>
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
Subject: Re: [PATCH] xfs bug fix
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
X-List-Received-Date: Sun, 19 Jul 2009 04:39:42 -0000

Quoting Pavel Roskin <proski@gnu.org>:

> ==11029== Conditional jump or move depends on uninitialised value(s)
> ==11029==    at 0x403CAE: grub_disk_adjust_range (disk.c:373)
> ==11029==    by 0x403D6C: grub_disk_read (disk.c:392)
> ==11029==    by 0x41CB8C: grub_xfs_read_inode (xfs.c:222)

P.S. It looks like struct grub_xfs_inode hardcodes size 256, so every  
use of sizeof (struct grub_xfs_inode) is suspicious.  Likewise, struct  
grub_fshelp_node and struct grub_xfs_data should not be used blindly  
with sizeof.

-- 
Regards,
Pavel Roskin


