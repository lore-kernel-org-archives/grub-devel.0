Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RzzI0-0001ai-4o
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 18:38:32 -0500
Received: from eggs.gnu.org ([140.186.70.92]:39752)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1RzzHu-0001Xw-5i
	for grub-devel@gnu.org; Tue, 21 Feb 2012 18:38:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1RzzHp-0002Z4-WD
	for grub-devel@gnu.org; Tue, 21 Feb 2012 18:38:25 -0500
Received: from che.mayfirst.org ([209.234.253.108]:60017)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1RzzHp-0002Yw-Rv
	for grub-devel@gnu.org; Tue, 21 Feb 2012 18:38:21 -0500
Received: from pip.fifthhorseman.net (lair.fifthhorseman.net [108.58.6.98])
	by che.mayfirst.org (Postfix) with ESMTPSA id BBE7CF970
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 18:38:17 -0500 (EST)
Received: by pip.fifthhorseman.net (Postfix, from userid 1000)
	id 4228C1187C; Tue, 21 Feb 2012 18:38:34 -0500 (EST)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: Grub 2 Development List <grub-devel@gnu.org>
Subject: failed to build bzr head on powerpc (ieee1275)
User-Agent: Notmuch/0.11.1 (http://notmuchmail.org) Emacs/23.3.1
	(i486-pc-linux-gnu)
Date: Tue, 21 Feb 2012 18:38:34 -0500
Message-ID: <87aa4biwp1.fsf@pip.fifthhorseman.net>
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 209.234.253.108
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
X-List-Received-Date: Tue, 21 Feb 2012 23:38:30 -0000

In trying to test phcoder's patch for http://bugs.debian.org/611588 , i
pulled the bzr head and built it (using --disable-werror to work around
several remaining warnings about loop unrolling).  I'm running into a
failure with the translations, i think:

0 dkg@hollywood:~/src/grub/grub$ bzr info
Standalone tree (format: 2a)
Location:
  branch root: .

Related branches:
  parent branch: http://bzr.savannah.gnu.org/r/grub/trunk/grub/

0 dkg@hollywood:~/src/grub/grub$ ./autoreconf
  [...]
0 dkg@hollywood:~/src/grub/grub$ ./configure --enable-grub-mkfont --with-platform=ieee1275 --disable-werror
  [...]
0 dkg@hollywood:~/src/grub/grub$ make
  [...]
Making all in po                              
make[2]: Entering directory `/home/dkg/src/grub/grub/po'
make grub.pot-update                          
make[3]: Entering directory `/home/dkg/src/grub/grub/po'
make[3]: *** No rule to make target `.././grub-core/kern/emu/console.c', needed by `grub.pot-update'.  Stop.
make[3]: Leaving directory `/home/dkg/src/grub/grub/po'
make[2]: *** [grub.pot] Error 2              
make[2]: Leaving directory `/home/dkg/src/grub/grub/po'
make[1]: *** [all-recursive] Error 1         
make[1]: Leaving directory `/home/dkg/src/grub/grub'
make: *** [all] Error 2  
2 dkg@hollywood:~/src/grub/grub$ find . -name console.c
./grub-core/term/ieee1275/console.c
./grub-core/term/efi/console.c
./grub-core/term/i386/pc/console.c
./grub-core/term/arc/console.c
./grub-core/term/emu/console.c
0 dkg@hollywood:~/src/grub/grub$ 

Let me know if i can provide more useful information.

    --dkg

