Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EiC0N-0001CK-C3
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2005 09:35:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EiC0J-00019e-SJ
	for grub-devel@gnu.org; Fri, 02 Dec 2005 09:35:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EiC0A-00016V-O7
	for grub-devel@gnu.org; Fri, 02 Dec 2005 09:35:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EiC0A-00016D-9v
	for grub-devel@gnu.org; Fri, 02 Dec 2005 09:35:06 -0500
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EiC09-0002qU-Rl
	for grub-devel@gnu.org; Fri, 02 Dec 2005 09:35:06 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EiC03-0006WR-Ee
	for grub-devel@gnu.org; Fri, 02 Dec 2005 09:34:59 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <7AD654D7-3FC1-452B-99EA-6B43B67C85FF@speakeasy.net>
References: <7AD654D7-3FC1-452B-99EA-6B43B67C85FF@speakeasy.net>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <4d84612795ff256ef07442b799a03518@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Fri, 2 Dec 2005 08:34:53 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7910f5efbd85deaac01747eebdf61c0cf2350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Broken Build on Mac OS X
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
X-List-Received-Date: Fri, 02 Dec 2005 14:35:17 -0000

On Dec 1, 2005, at 11:00 PM, Andre Smith wrote:

> I would like to report a broken build on Mac OS X using cross compiler 
> powerpc-elf version 4.0.2 using binutils 2.16.1 and newlib 1.13.0. I 
> get the following error message after running configure 
> --host=powerpc-elf followed by a make:
>
> grub2/commands/help.c: In function 'grub_cmd_help':
> grub2/commands/help.c:42: error: nested functions are not supported on 
> MacOSX
> grub2/commands/help.c:65: error: nested functions are not supported on 
> MacOSX
> make: *** [grub_emu-commands_help.o] Error 1
> console:~/opensource/bootcode/source asmith$

You omitted the full gcc invocation, but I suspect that you are not 
actually using your powerpc-elf cross-compiler here. Could you verify 
that?

-Hollis



