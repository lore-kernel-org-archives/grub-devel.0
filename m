Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QNmwJ-0001qw-FF
	for mharc-grub-devel@gnu.org; Sat, 21 May 2011 10:13:59 -0400
Received: from eggs.gnu.org ([140.186.70.92]:49110)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin@rosenau-ka.de>) id 1QNgem-0002Lg-NL
	for grub-devel@gnu.org; Sat, 21 May 2011 03:31:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <martin@rosenau-ka.de>) id 1QNgel-0002kK-Hs
	for grub-devel@gnu.org; Sat, 21 May 2011 03:31:28 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:61252)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin@rosenau-ka.de>) id 1QNgel-0002k1-3e
	for grub-devel@gnu.org; Sat, 21 May 2011 03:31:27 -0400
Received: from [192.168.178.24] (dslb-088-066-157-136.pools.arcor-ip.net
	[88.66.157.136])
	by mrelayeu.kundenserver.de (node=mreu3) with ESMTP (Nemesis)
	id 0LltrB-1PoLyF3Osb-00Zcmy; Sat, 21 May 2011 09:31:23 +0200
Message-ID: <4DD76A42.70600@rosenau-ka.de>
Date: Sat, 21 May 2011 09:31:14 +0200
From: Martin Rosenau <martin@rosenau-ka.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090817)
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Boot sector for ext2
Content-Type: text/plain; charset=ISO-8859-15; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V02:K0:xF/U5VkiuI8+SxYjy3eOg3RYsH3BXhFYqevZ314tUkT
	nyfAV94qn6vKHrxs+HmUCtF7zcP5R0q3kxfFojcC7QALL48RyI
	fUh7/Q7fZpLIe8cNZbtGJ3JbUVi+rHdMxXLYUNqAjOfcPdRQkk
	k/CoSDyT49OkK5HK0ImAPKbGrJqyi8y5y035gHfRkl7wr3u2ye
	61iNibMSD6g8ILG0z36dg==
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 212.227.126.187
X-Mailman-Approved-At: Sat, 21 May 2011 10:13:58 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 21 May 2011 07:31:29 -0000

Hello everyone.

I am new to GRUB development.

I wrote a tool I wish to publish under GPL that may be integrated into 
GRUB instead of publishing as separate tool:

Background: In a multi-OS-environment it is sometimes not possible 
installing GRUB on the MBR (Windows Vista has problems then!)
Installing GRUB on an ext2 partition (instead of on the MBR) often 
requires "block lists" which often do not work.

I wrote a boot sector that is capable to search a file on the ext2 
partition by file name (not by inode or block number etc...) and load 
it. Because the entire code is quite small it fits into the boot sector 
and "block lists" are not required.

This would also allow to use different "core.img" files (e.g. one 
booting Linux and one booting Memtest) when booting GRUB from a chain 
loader (e.g Windows' boot menu).

I did not have the possibility to fully test the tool, yet.

Are you interested in integrating this tool into GRUB?

Have a nice weekend.

Martin


