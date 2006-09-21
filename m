Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQTj1-0000H6-9D
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2006 14:56:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQTj0-0000EZ-2P
	for grub-devel@gnu.org; Thu, 21 Sep 2006 14:56:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQTix-0000EM-T7
	for grub-devel@gnu.org; Thu, 21 Sep 2006 14:56:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQTix-0000EJ-Ny
	for grub-devel@gnu.org; Thu, 21 Sep 2006 14:56:39 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GQTmP-0001A6-WE; Thu, 21 Sep 2006 15:00:14 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1GQTia-00063s-Rw; Thu, 21 Sep 2006 20:56:17 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1GQTik-0004V2-Jb; Thu, 21 Sep 2006 20:56:26 +0200
Date: Thu, 21 Sep 2006 20:56:26 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20060921185626.GA17233@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
User-Agent: Mutt/1.5.13 (2006-08-11)
Cc: Johan Rydberg <jrydberg@gnu.org>
Subject: CVS fails to build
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
X-List-Received-Date: Thu, 21 Sep 2006 18:56:42 -0000


CVS fails to build:

  In file included from include/grub/normal.h:28,
                   from commands/boot.c:21:
  include/grub/script.h:27:29: error: grub_script.tab.h: No such file or directory
  In file included from include/grub/normal.h:28,
                   from commands/boot.c:21:
  include/grub/script.h:242: error: expected ‘)’ before ‘*’ token
  make: *** [grub_emu-commands_boot.o] Error 1

As Marco said on IRC, the culprit is:

2006-08-15  Johan Rydberg  <jrydberg@gnu.org>

        * genmk.rb: Let GCC generate dependenceies the first time it
        compiles a file; using the -MD option.
        * conf/common.mk: Regenerate.
        * conf/i386-pc.mk: Likewise.
        * conf/i386-efi.mk: Likewise.
        * conf/powerpc-ieee1275.mk: Likewise.
        * conf/sparc64-ieee1275.mk: Likewise.

I don't understand the commit to produce a proper fix.  Perhaps it should be reverted?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


