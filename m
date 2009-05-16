Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5MfV-0003YJ-5f
	for mharc-grub-devel@gnu.org; Sat, 16 May 2009 12:23:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5MfS-0003We-Rd
	for grub-devel@gnu.org; Sat, 16 May 2009 12:23:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5MfO-0003Vo-Cs
	for grub-devel@gnu.org; Sat, 16 May 2009 12:23:22 -0400
Received: from [199.232.76.173] (port=56125 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5MfO-0003Vl-6y
	for grub-devel@gnu.org; Sat, 16 May 2009 12:23:18 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:50597)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1M5MfN-0002ij-Lw
	for grub-devel@gnu.org; Sat, 16 May 2009 12:23:18 -0400
Received: from [85.180.37.101] (e180037101.adsl.alicedsl.de [85.180.37.101])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1M5MfM1oF2-000jjq; Sat, 16 May 2009 18:23:16 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Sat, 16 May 2009 18:23:15 +0200
Message-Id: <1242490995.3701.3.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18+jCOtJZ81n8F6UPu5rf6yrngf/lEWX6COjfr
	ScENoV81vcxTMCocuYYAJGdzAh3TN2O4IAXhg/VIRC6kIklh59
	bDvZLg/070LG+2bYFzRzw==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: can't compile r220 because of setjmp.S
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
X-List-Received-Date: Sat, 16 May 2009 16:23:23 -0000

Hi list,

r2220 on amd64 fails for me with:

cc -Ilib/i386 -I/tmp/buildd/grub2-1.96+20090516/lib/i386 -I. -I./include -I/tmp/buildd/grub2-1.96+20090516/include -Wall -W -DASM_FILE=1   -MD -c -o setjmp_mod-lib_i386_setjmp.o /tmp/buildd/grub2-1.96+20090516/lib/i386/setjmp.S
setjmp.S: Assembler messages:
setjmp.S:33: Error: suffix or operands invalid for `pop'
setjmp.S:37: Error: suffix or operands invalid for `jmp'
setjmp.S:55: Error: suffix or operands invalid for `jmp'

Both with binutils from Debian sid and experimental
GNU assembler version 2.19.1 (x86_64-linux-gnu) using BFD version (GNU Binutils for Debian) 2.19.1
GNU assembler version 2.19.51 (x86_64-linux-gnu) using BFD version (GNU Binutils for Debian) 2.19.51.20090508

I don't know any ASM at all so I can't fix this.
--
Felix Zielcke



