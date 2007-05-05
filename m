Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HkNEt-00016W-HQ
	for mharc-grub-devel@gnu.org; Sat, 05 May 2007 12:36:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HkNEs-00015V-HI
	for grub-devel@gnu.org; Sat, 05 May 2007 12:36:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HkNEr-00015C-RW
	for grub-devel@gnu.org; Sat, 05 May 2007 12:36:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HkNEr-00014v-MQ
	for grub-devel@gnu.org; Sat, 05 May 2007 12:36:05 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HkN85-0005e4-Sc
	for grub-devel@gnu.org; Sat, 05 May 2007 12:29:06 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HkN84-00058w-6A
	for grub-devel@gnu.org; Sat, 05 May 2007 18:29:04 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HkN9C-0003Sn-1K
	for grub-devel@gnu.org; Sat, 05 May 2007 18:30:14 +0200
Date: Sat, 5 May 2007 18:30:14 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070505163013.GA13246@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: pretty colors in gfxterm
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
X-List-Received-Date: Sat, 05 May 2007 16:36:06 -0000


Hi,

Is it possible to archieve a similar effect to what "color cyan/blue white/blue"
does in grub legacy, but with grub2 gfxterm?

This setup has been the default in debian for a while, and we need to provide
something similar if we don't want our users to miss the "blue thingy" during
the big migration we're planning.

Ah yes, I forgot to mention we're planning a big migration :-).  Here are the
details:

  http://wiki.debian.org/GrubTransition

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


