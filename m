Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ei30W-0002Ya-KJ
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2005 23:58:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ei30U-0002Xo-AG
	for grub-devel@gnu.org; Thu, 01 Dec 2005 23:58:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ei30Q-0002XD-T1
	for grub-devel@gnu.org; Thu, 01 Dec 2005 23:58:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ei30P-0002X8-Ui
	for grub-devel@gnu.org; Thu, 01 Dec 2005 23:58:46 -0500
Received: from [69.17.117.25] (helo=mail23.sea5.speakeasy.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1Ei30P-0000y5-Uh
	for grub-devel@gnu.org; Thu, 01 Dec 2005 23:58:46 -0500
Received: (qmail 18151 invoked from network); 2 Dec 2005 04:58:44 -0000
Received: from dsl093-053-089.blt1.dsl.speakeasy.net (HELO [10.0.1.2])
	([66.93.53.89]) (envelope-sender <andre-smith@speakeasy.net>)
	by mail23.sea5.speakeasy.net (qmail-ldap-1.03) with RC4-SHA encrypted
	SMTP for <grub-devel@gnu.org>; 2 Dec 2005 04:58:44 -0000
Mime-Version: 1.0 (Apple Message framework v746.2)
Content-Transfer-Encoding: 7bit
Message-Id: <7AD654D7-3FC1-452B-99EA-6B43B67C85FF@speakeasy.net>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
To: grub-devel@gnu.org
From: Andre Smith <andre-smith@speakeasy.net>
Date: Fri, 2 Dec 2005 00:00:50 -0500
X-Mailer: Apple Mail (2.746.2)
Subject: Broken Build on Mac OS X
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
X-List-Received-Date: Fri, 02 Dec 2005 04:58:50 -0000

I would like to report a broken build on Mac OS X using cross  
compiler powerpc-elf version 4.0.2 using binutils 2.16.1 and newlib  
1.13.0. I get the following error message after running configure -- 
host=powerpc-elf followed by a make:

grub2/commands/help.c: In function 'grub_cmd_help':
grub2/commands/help.c:42: error: nested functions are not supported  
on MacOSX
grub2/commands/help.c:65: error: nested functions are not supported  
on MacOSX
make: *** [grub_emu-commands_help.o] Error 1
console:~/opensource/bootcode/source asmith$


Fair warning, I am new to the list and GRUB2 source code. I wanted to  
report this to the list first, to see if anyone was aware and/or  
working on this issue. I am interested in getting GRUB2 to work on  
the Mac in an effort to support porting efforts of OpenSolaris on  
Apple hardware. Any help on this is greatly appreciated.

Thanks,
Andre


