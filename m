Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EazeU-0001LR-LH
	for mharc-grub-devel@gnu.org; Sat, 12 Nov 2005 12:58:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EazeS-0001LL-UB
	for grub-devel@gnu.org; Sat, 12 Nov 2005 12:58:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EazeR-0001L9-Es
	for grub-devel@gnu.org; Sat, 12 Nov 2005 12:58:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EazeR-0001L6-Be
	for grub-devel@gnu.org; Sat, 12 Nov 2005 12:58:55 -0500
Received: from [209.86.89.62] (helo=smtpauth02.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EazeR-0001Aa-L6
	for grub-devel@gnu.org; Sat, 12 Nov 2005 12:58:55 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth02.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EazeP-0002Oz-VJ
	for grub-devel@gnu.org; Sat, 12 Nov 2005 12:58:54 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <E3085441-4E5C-46EC-A21C-6030862550E8@brucemaudesign.com>
References: <E3085441-4E5C-46EC-A21C-6030862550E8@brucemaudesign.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <23556f4766d07b6bdfeec77f91ebbb06@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 12 Nov 2005 11:58:54 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7919474fc1ee54ca610d939c975d512989350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: grub2 ppc test compile problem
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
X-List-Received-Date: Sat, 12 Nov 2005 17:58:57 -0000

On Nov 10, 2005, at 2:03 PM, Mark Guertin wrote:

> Not sure if this is a grub or distro problem (is pre-release of YDL 
> 4.1).  I haven't had time to look at this closely yet, but told Hollis 
> I would post the info so here goes:
>
> This is where it seems to choke out:
>
> if (grub_script_lexer_done)
>     return 0;
>
> If anything else is useful please let me know (CC me as I'm not subbed 
> to this list yet).
>
> Mark
>
> <snip>
> gcc -Inormal -I../normal -I. -Iinclude -I../include -Wall -W 
> -DGRUB_DATADIR=\"/usr/local/share/grub/powerpc-ieee1275\" -g -O2 
> -DGRUB_UTIL=1  -c -o grub_emu-normal_lexer.o ../normal/lexer.c
> ../normal/lexer.c: In function `grub_script_yylex':
> ../normal/lexer.c:89: error: called object is not a function
> ../normal/lexer.c:90: error: syntax error before "return"
> ../normal/lexer.c:92: error: called object is not a function
> ../normal/lexer.c:93: error: syntax error before '{' token
> ../normal/lexer.c:84: warning: unused variable `newstate'
> ../normal/lexer.c:85: warning: unused variable `use'
> ../normal/lexer.c:86: warning: unused variable `buffer'
> ../normal/lexer.c:87: warning: unused variable `bp'

Since this problem is so odd, it might be interesting to compile by 
hand with the gcc line above and add the -save-temps flag, then have a 
look at the .i file to see if there's any unusual preprocessing going 
on.

-Hollis



