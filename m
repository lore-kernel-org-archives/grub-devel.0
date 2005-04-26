Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DQY5O-0000iT-Ds
	for mharc-grub-devel@gnu.org; Tue, 26 Apr 2005 17:59:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DQY5L-0000hN-MC
	for grub-devel@gnu.org; Tue, 26 Apr 2005 17:59:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DQY5H-0000dt-6s
	for grub-devel@gnu.org; Tue, 26 Apr 2005 17:59:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DQY5G-0007uU-Vi
	for grub-devel@gnu.org; Tue, 26 Apr 2005 17:59:11 -0400
Received: from [217.72.192.225] (helo=smtp07.web.de)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DQXtk-0002V0-SS
	for grub-devel@gnu.org; Tue, 26 Apr 2005 17:47:17 -0400
Received: from [84.58.18.187] (helo=bauerbob.hirsch.lan)
	by smtp07.web.de with esmtp (TLSv1:RC4-MD5:128) (WEB.DE 4.105 #275)
	id 1DQXqC-00031U-00
	for grub-devel@gnu.org; Tue, 26 Apr 2005 23:43:37 +0200
From: Thorsten Hirsch <t.hirsch@web.de>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Tue, 26 Apr 2005 23:40:26 +0200
Message-Id: <1114551626.14788.14.camel@bauerbob.hirsch.lan>
Mime-Version: 1.0
X-Mailer: Evolution 2.0.4 
Content-Transfer-Encoding: 7bit
Sender: t.hirsch@web.de
X-Sender: t.hirsch@web.de
Subject: invalid storage class for some functions in grub_ls_list_files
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
X-List-Received-Date: Tue, 26 Apr 2005 21:59:16 -0000

Hi,

I couldn't find much in the archive about that one, so here's a
compilation error of grub2 (gcc (GCC) 4.0.0 (Gentoo Linux 4.0.0)):

gcc -Icommands -I./commands -I. -Iinclude -I./include -Wall -W
-DGRUB_DATADIR=\"/opt/grub2/share/grub/i386-pc\" -g -O2 -DGRUB_UTIL=1
-c -o grub_emu-commands_ls.o commands/ls.c
commands/ls.c: In function 'grub_ls_list_files':
commands/ls.c:107: error: invalid storage class for function
'print_files'
commands/ls.c:115: error: invalid storage class for function
'print_files_long'
commands/ls.c: In function 'grub_cmd_ls':
commands/ls.c:223: error: invalid storage class for function
'grub_ls_print_files'
make: *** [grub_emu-commands_ls.o] Error 1


Regards,
Thorsten



