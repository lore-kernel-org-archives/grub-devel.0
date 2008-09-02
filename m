Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KaYz5-0001jG-HB
	for mharc-grub-devel@gnu.org; Tue, 02 Sep 2008 12:44:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KaYz3-0001hw-23
	for grub-devel@gnu.org; Tue, 02 Sep 2008 12:44:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KaYz0-0001fl-M1
	for grub-devel@gnu.org; Tue, 02 Sep 2008 12:43:59 -0400
Received: from [199.232.76.173] (port=57224 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KaYz0-0001fh-9K
	for grub-devel@gnu.org; Tue, 02 Sep 2008 12:43:58 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:58491)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KaYyz-0005Fh-ET
	for grub-devel@gnu.org; Tue, 02 Sep 2008 12:43:58 -0400
Received: from [85.180.13.152] (e180013152.adsl.alicedsl.de [85.180.13.152])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1KaYyx3o98-0006x7; Tue, 02 Sep 2008 18:43:56 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Tue, 02 Sep 2008 18:43:54 +0200
Message-Id: <1220373834.6359.42.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+z9lVGi+rnMipn8zIBaBfzUyRsrmiYCVh0UCC
	cpnsmJ/WWcjQLa42PSbA41hr9DVqRvPDos4cbibbJqrKoxh+S/
	1BbQv+R5W4AABXAD7YWM3GDSC1WwuMz
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: [RFC] make output of compiling a bit less verbose to make warnings
	more visible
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
X-List-Received-Date: Tue, 02 Sep 2008 16:44:01 -0000


Hello,

I think it would be good if the output from compiling wouldn't be that
verbose.
Just like on compiling the Linux kernel.
It shows only something like:

CC source.c
LD built-in.o
VDSO-SYM? bla

instead of that whole `gcc -D GRUB_UTIL -o xx x.c ...' thing.

I haven't bothered to check yet how complicated it would be to implement
this but I think it would be better to ask first if you even like this
idea :)

-- 
Felix Zielcke



