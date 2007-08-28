Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IPuQn-0003Io-Ge
	for mharc-grub-devel@gnu.org; Tue, 28 Aug 2007 02:20:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IPuQl-0003Ib-Lo
	for grub-devel@gnu.org; Tue, 28 Aug 2007 02:20:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IPuQl-0003IP-1T
	for grub-devel@gnu.org; Tue, 28 Aug 2007 02:20:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IPuQk-0003IM-Sr
	for grub-devel@gnu.org; Tue, 28 Aug 2007 02:20:02 -0400
Received: from wx-out-0506.google.com ([66.249.82.237])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <urjaman@gmail.com>) id 1IPuQk-0005QT-Ft
	for grub-devel@gnu.org; Tue, 28 Aug 2007 02:20:02 -0400
Received: by wx-out-0506.google.com with SMTP id s7so1675693wxc
	for <grub-devel@gnu.org>; Mon, 27 Aug 2007 23:20:01 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=OismybeQt7qufs8b7oEK6LYN+62K0yc87dQlby+fA28AieMbJxGFvnvRjJTjjhq2iEJzCSK+Ji/69DbFNsEFm7vHC1hbhR3NjwfpSo28VG1AUKKlHPn/0RcpkpUvhLRjWjMd3SVJLZL8KAhWnDwHnkTSOiKbFOE3b5f7swtJohc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=Mzxs7uuGbUx/POF/58ptManwcazRVWuzKT9cYypw44EWRXB0g+2LDwI76yhjfrlQDAqqpoFon49Cexe/RnNk8sjQVTbIIqRw6YA8vFq4eYja/50TLtyfvpSWeSM1sMxRMK9kC7L+Sg3LhDnt752+64czrKixTUWh3MD3C3kAy58=
Received: by 10.90.81.14 with SMTP id e14mr149413agb.1188282001533;
	Mon, 27 Aug 2007 23:20:01 -0700 (PDT)
Received: by 10.90.99.14 with HTTP; Mon, 27 Aug 2007 23:20:01 -0700 (PDT)
Message-ID: <460f92b70708272320x3df040c0t352dec724f5c2388@mail.gmail.com>
Date: Tue, 28 Aug 2007 09:20:01 +0300
From: UrJiZ <urjaman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <d94780550708262038k174cced0m6b9c05e6ee8c7e97@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_123782_10698769.1188282001501"
References: <d94780550708262038k174cced0m6b9c05e6ee8c7e97@mail.gmail.com>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: Cannot make under ubuntu 7.10 Alpha 5(Gutsy Gibbon)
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
X-List-Received-Date: Tue, 28 Aug 2007 06:20:04 -0000

------=_Part_123782_10698769.1188282001501
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I'm not a regular, but this looks like you don't have ncurses headers. You
should install ncurses-dev or something like that.

On 8/27/07, Siebren Bakker <decessus.fatum@gmail.com> wrote:
>
> I downloaded the 1.95 release from the site, managed to get ./configure to
> work perfectly, no errors there. When I try the 'make' command, everything
> goes through fine, until the compiler hits the util/console.c file. At this
> stage, I receive a list of errors, and the make fails.
>
> gcc -Iutil -I./util -I. -Iinclude -I./include -Wall -W
> -DGRUB_LIBDIR=\"/usr/local/lib/grub/i386-pc\" -g -O2 -DGRUB_UTIL=1  -MD -c
> -o grub_emu-util_console.o util/console.c
> util/console.c: In function 'grub_ncurses_putchar':
> util/console.c:89: warning: implicit declaration of function 'addch'
> util/console.c: In function 'grub_ncurses_setcolor':
> util/console.c:121: warning: implicit declaration of function 'color_set'
> util/console.c: At top level:
> util/console.c:124: error: 'ERR' undeclared here (not in a function)
> util/console.c: In function 'grub_ncurses_checkkey':
> util/console.c:136: warning: implicit declaration of function 'wtimeout'
> util/console.c:136: error: 'stdscr' undeclared (first use in this
> function)
> util/console.c:136: error: (Each undeclared identifier is reported only
> once
> util/console.c:136: error: for each function it appears in.)
> util/console.c:137: warning: implicit declaration of function 'getch'
> util/console.c: In function 'grub_ncurses_getkey':
> util/console.c:161: error: 'stdscr' undeclared (first use in this
> function)
> util/console.c:167: error: 'KEY_LEFT' undeclared (first use in this
> function)
> util/console.c:171: error: 'KEY_RIGHT' undeclared (first use in this
> function)
> util/console.c:175: error: 'KEY_UP' undeclared (first use in this
> function)
> util/console.c:179: error: 'KEY_DOWN' undeclared (first use in this
> function)
> util/console.c:183: error: 'KEY_IC' undeclared (first use in this
> function)
> util/console.c:187: error: 'KEY_DC' undeclared (first use in this
> function)
> util/console.c:191: error: 'KEY_BACKSPACE' undeclared (first use in this
> function)
> util/console.c:198: error: 'KEY_HOME' undeclared (first use in this
> function)
> util/console.c:202: error: 'KEY_END' undeclared (first use in this
> function)
> util/console.c:206: error: 'KEY_NPAGE' undeclared (first use in this
> function)
> util/console.c:210: error: 'KEY_PPAGE' undeclared (first use in this
> function)
> util/console.c: In function 'grub_ncurses_getxy':
> util/console.c:224: warning: implicit declaration of function 'getyx'
> util/console.c:224: error: 'stdscr' undeclared (first use in this
> function)
> util/console.c: In function 'grub_ncurses_getwh':
> util/console.c:235: warning: implicit declaration of function 'getmaxyx'
> util/console.c:235: error: 'stdscr' undeclared (first use in this
> function)
> util/console.c: In function 'grub_ncurses_gotoxy':
> util/console.c:243: warning: implicit declaration of function 'move'
> util/console.c: In function 'grub_ncurses_cls':
> util/console.c:249: warning: implicit declaration of function 'clear'
> util/console.c:250: warning: implicit declaration of function 'refresh'
> util/console.c: In function 'grub_ncurses_setcursor':
> util/console.c:256: warning: implicit declaration of function 'curs_set'
> util/console.c: In function 'grub_ncurses_init':
> util/console.c:268: warning: implicit declaration of function 'initscr'
> util/console.c:269: warning: implicit declaration of function 'raw'
> util/console.c:270: warning: implicit declaration of function 'noecho'
> util/console.c:271: warning: implicit declaration of function 'scrollok'
> util/console.c:271: error: 'stdscr' undeclared (first use in this
> function)
> util/console.c:271: error: 'TRUE' undeclared (first use in this function)
> util/console.c:273: warning: implicit declaration of function 'nonl'
> util/console.c:274: warning: implicit declaration of function 'intrflush'
> util/console.c:274: error: 'FALSE' undeclared (first use in this function)
> util/console.c:275: warning: implicit declaration of function 'keypad'
> util/console.c:276: warning: implicit declaration of function
> 'start_color'
> util/console.c: In function 'grub_ncurses_fini':
> util/console.c:284: warning: implicit declaration of function 'endwin'
> make: *** [grub_emu-util_console.o] Error 1
> aevumdecessus@Master:~/Desktop/grub/grub-1.95$
>
> Not exactly sure what's going on there, I get the exact same error when i
> try to compile the program with the 1.91, 1.92, 1.93, and 1.94 versions as
> well.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

-- urjaman

------=_Part_123782_10698769.1188282001501
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I&#39;m not a regular, but this looks like you don&#39;t have ncurses headers. You should install ncurses-dev or something like that.<br><br><div><span class="gmail_quote">On 8/27/07, <b class="gmail_sendername">Siebren Bakker
</b> &lt;<a href="mailto:decessus.fatum@gmail.com">decessus.fatum@gmail.com</a>&gt; wrote:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
I downloaded the 1.95 release from the site, managed to get ./configure to work perfectly, no errors there. When I try the &#39;make&#39; command, everything goes through fine, until the compiler hits the util/console.c file. At this stage, I receive a list of errors, and the make fails.
<br><br>gcc -Iutil -I./util -I. -Iinclude -I./include -Wall -W -DGRUB_LIBDIR=\&quot;/usr/local/lib/grub/i386-pc\&quot; -g -O2 -DGRUB_UTIL=1&nbsp; -MD -c -o grub_emu-util_console.o util/console.c<br>util/console.c: In function &#39;grub_ncurses_putchar&#39;:
<br>util/console.c:89: warning: implicit declaration of function &#39;addch&#39;<br>util/console.c: In function &#39;grub_ncurses_setcolor&#39;:<br>util/console.c:121: warning: implicit declaration of function &#39;color_set&#39;
<br>util/console.c: At top level:
<br>util/console.c:124: error: &#39;ERR&#39; undeclared here (not in a function)<br>util/console.c: In function &#39;grub_ncurses_checkkey&#39;:<br>util/console.c:136: warning: implicit declaration of function &#39;wtimeout&#39;
<br>util/console.c:136: error: &#39;stdscr&#39; undeclared (first use in this function)
<br>util/console.c:136: error: (Each undeclared identifier is reported only once<br>util/console.c:136: error: for each function it appears in.)<br>util/console.c:137: warning: implicit declaration of function &#39;getch&#39;
<br>
util/console.c: In function &#39;grub_ncurses_getkey&#39;:<br>util/console.c:161: error: &#39;stdscr&#39; undeclared (first use in this function)<br>util/console.c:167: error: &#39;KEY_LEFT&#39; undeclared (first use in this function)
<br>util/console.c:171: error: &#39;KEY_RIGHT&#39; undeclared (first use in this function)
<br>util/console.c:175: error: &#39;KEY_UP&#39; undeclared (first use in this function)<br>util/console.c:179: error: &#39;KEY_DOWN&#39; undeclared (first use in this function)<br>util/console.c:183: error: &#39;KEY_IC&#39; undeclared (first use in this function)
<br>util/console.c:187: error: &#39;KEY_DC&#39; undeclared (first use in this function)<br>util/console.c:191: error: &#39;KEY_BACKSPACE&#39; undeclared (first use in this function)<br>util/console.c:198: error: &#39;KEY_HOME&#39; undeclared (first use in this function)
<br>util/console.c:202: error: &#39;KEY_END&#39; undeclared (first use in this function)<br>util/console.c:206: error: &#39;KEY_NPAGE&#39; undeclared (first use in this function)<br>util/console.c:210: error: &#39;KEY_PPAGE&#39; undeclared (first use in this function)
<br>util/console.c: In function &#39;grub_ncurses_getxy&#39;:<br>util/console.c:224: warning: implicit declaration of function &#39;getyx&#39;<br>util/console.c:224: error: &#39;stdscr&#39; undeclared (first use in this function)
<br>util/console.c: In function &#39;grub_ncurses_getwh&#39;:
<br>util/console.c:235: warning: implicit declaration of function &#39;getmaxyx&#39;<br>util/console.c:235: error: &#39;stdscr&#39; undeclared (first use in this function)<br>util/console.c: In function &#39;grub_ncurses_gotoxy&#39;:
<br>util/console.c:243: warning: implicit declaration of function &#39;move&#39;
<br>util/console.c: In function &#39;grub_ncurses_cls&#39;:<br>util/console.c:249: warning: implicit declaration of function &#39;clear&#39;<br>util/console.c:250: warning: implicit declaration of function &#39;refresh&#39;
<br>util/console.c: In function &#39;grub_ncurses_setcursor&#39;:
<br>util/console.c:256: warning: implicit declaration of function &#39;curs_set&#39;<br>util/console.c: In function &#39;grub_ncurses_init&#39;:<br>util/console.c:268: warning: implicit declaration of function &#39;initscr&#39;
<br>util/console.c:269: warning: implicit declaration of function &#39;raw&#39;
<br>util/console.c:270: warning: implicit declaration of function &#39;noecho&#39;<br>util/console.c:271: warning: implicit declaration of function &#39;scrollok&#39;<br>util/console.c:271: error: &#39;stdscr&#39; undeclared (first use in this function)
<br>util/console.c:271: error: &#39;TRUE&#39; undeclared (first use in this function)<br>util/console.c:273: warning: implicit declaration of function &#39;nonl&#39;<br>util/console.c:274: warning: implicit declaration of function &#39;intrflush&#39;
<br>util/console.c:274: error: &#39;FALSE&#39; undeclared (first use in this function)<br>util/console.c:275: warning: implicit declaration of function &#39;keypad&#39;<br>util/console.c:276: warning: implicit declaration of function &#39;start_color&#39;
<br>util/console.c: In function &#39;grub_ncurses_fini&#39;:<br>util/console.c:284: warning: implicit declaration of function &#39;endwin&#39;<br>make: *** [grub_emu-util_console.o] Error 1<br>aevumdecessus@Master:~/Desktop/grub/grub-
1.95$
 <br><br>Not exactly sure what&#39;s going on there, I get the exact same error when i try to compile the program with the 1.91, 1.92, 1.93, and 1.94 versions as well.<br>
<br>_______________________________________________<br>Grub-devel mailing list<br><a onclick="return top.js.OpenExtLink(window,event,this)" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a onclick="return top.js.OpenExtLink(window,event,this)" href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br><br></blockquote></div><br><br>-- urjaman<br>

------=_Part_123782_10698769.1188282001501--


