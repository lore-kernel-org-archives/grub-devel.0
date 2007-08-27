Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IPVRC-0005Se-HP
	for mharc-grub-devel@gnu.org; Sun, 26 Aug 2007 23:38:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IPVRA-0005SC-Eg
	for grub-devel@gnu.org; Sun, 26 Aug 2007 23:38:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IPVR7-0005R0-4C
	for grub-devel@gnu.org; Sun, 26 Aug 2007 23:38:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IPVR6-0005Qr-Q0
	for grub-devel@gnu.org; Sun, 26 Aug 2007 23:38:44 -0400
Received: from py-out-1112.google.com ([64.233.166.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <decessus.fatum@gmail.com>) id 1IPVR6-0004PG-BI
	for grub-devel@gnu.org; Sun, 26 Aug 2007 23:38:44 -0400
Received: by py-out-1112.google.com with SMTP id f31so718222pyh
	for <grub-devel@gnu.org>; Sun, 26 Aug 2007 20:38:42 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	b=phF5It0Me6atcAFma2mZC/eekCmc+In0qsEGI8uF6inSgGPyXm/Tcy7Su/H6IJMYds/KJ5jN0oWa66omIaudh8jwS7ydKw3qSBpszNpSUQnOnmYDeS4OTd2AM6UdqOxZ7Z81Yjs6F3PnvxJBazj9w0JELKp2giFnbF8vFWnY+yo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=uIBuWog9arr02yB5HFie3gT1GHcOn2WXyES38f11cNBJJNptedragjfwCYoat5WANenoPGeWYY0RfRCz7yA+CxPZA85sgTosDDs4nVKcw/Ps+2bCeYtFYH7271yeNpc0+y+Uvu79TJarcTAipDL6bgrEaHn+h5xV0k3niwwclW4=
Received: by 10.64.250.7 with SMTP id x7mr9768876qbh.1188185921434;
	Sun, 26 Aug 2007 20:38:41 -0700 (PDT)
Received: by 10.64.193.8 with HTTP; Sun, 26 Aug 2007 20:38:41 -0700 (PDT)
Message-ID: <d94780550708262038k174cced0m6b9c05e6ee8c7e97@mail.gmail.com>
Date: Sun, 26 Aug 2007 22:38:41 -0500
From: "Siebren Bakker" <decessus.fatum@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_85823_18844078.1188185921387"
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Cannot make under ubuntu 7.10 Alpha 5(Gutsy Gibbon)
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
X-List-Received-Date: Mon, 27 Aug 2007 03:38:48 -0000

------=_Part_85823_18844078.1188185921387
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I downloaded the 1.95 release from the site, managed to get ./configure to
work perfectly, no errors there. When I try the 'make' command, everything
goes through fine, until the compiler hits the util/console.c file. At this
stage, I receive a list of errors, and the make fails.

gcc -Iutil -I./util -I. -Iinclude -I./include -Wall -W
-DGRUB_LIBDIR=\"/usr/local/lib/grub/i386-pc\" -g -O2 -DGRUB_UTIL=1  -MD -c
-o grub_emu-util_console.o util/console.c
util/console.c: In function 'grub_ncurses_putchar':
util/console.c:89: warning: implicit declaration of function 'addch'
util/console.c: In function 'grub_ncurses_setcolor':
util/console.c:121: warning: implicit declaration of function 'color_set'
util/console.c: At top level:
util/console.c:124: error: 'ERR' undeclared here (not in a function)
util/console.c: In function 'grub_ncurses_checkkey':
util/console.c:136: warning: implicit declaration of function 'wtimeout'
util/console.c:136: error: 'stdscr' undeclared (first use in this function)
util/console.c:136: error: (Each undeclared identifier is reported only once
util/console.c:136: error: for each function it appears in.)
util/console.c:137: warning: implicit declaration of function 'getch'
util/console.c: In function 'grub_ncurses_getkey':
util/console.c:161: error: 'stdscr' undeclared (first use in this function)
util/console.c:167: error: 'KEY_LEFT' undeclared (first use in this
function)
util/console.c:171: error: 'KEY_RIGHT' undeclared (first use in this
function)
util/console.c:175: error: 'KEY_UP' undeclared (first use in this function)
util/console.c:179: error: 'KEY_DOWN' undeclared (first use in this
function)
util/console.c:183: error: 'KEY_IC' undeclared (first use in this function)
util/console.c:187: error: 'KEY_DC' undeclared (first use in this function)
util/console.c:191: error: 'KEY_BACKSPACE' undeclared (first use in this
function)
util/console.c:198: error: 'KEY_HOME' undeclared (first use in this
function)
util/console.c:202: error: 'KEY_END' undeclared (first use in this function)
util/console.c:206: error: 'KEY_NPAGE' undeclared (first use in this
function)
util/console.c:210: error: 'KEY_PPAGE' undeclared (first use in this
function)
util/console.c: In function 'grub_ncurses_getxy':
util/console.c:224: warning: implicit declaration of function 'getyx'
util/console.c:224: error: 'stdscr' undeclared (first use in this function)
util/console.c: In function 'grub_ncurses_getwh':
util/console.c:235: warning: implicit declaration of function 'getmaxyx'
util/console.c:235: error: 'stdscr' undeclared (first use in this function)
util/console.c: In function 'grub_ncurses_gotoxy':
util/console.c:243: warning: implicit declaration of function 'move'
util/console.c: In function 'grub_ncurses_cls':
util/console.c:249: warning: implicit declaration of function 'clear'
util/console.c:250: warning: implicit declaration of function 'refresh'
util/console.c: In function 'grub_ncurses_setcursor':
util/console.c:256: warning: implicit declaration of function 'curs_set'
util/console.c: In function 'grub_ncurses_init':
util/console.c:268: warning: implicit declaration of function 'initscr'
util/console.c:269: warning: implicit declaration of function 'raw'
util/console.c:270: warning: implicit declaration of function 'noecho'
util/console.c:271: warning: implicit declaration of function 'scrollok'
util/console.c:271: error: 'stdscr' undeclared (first use in this function)
util/console.c:271: error: 'TRUE' undeclared (first use in this function)
util/console.c:273: warning: implicit declaration of function 'nonl'
util/console.c:274: warning: implicit declaration of function 'intrflush'
util/console.c:274: error: 'FALSE' undeclared (first use in this function)
util/console.c:275: warning: implicit declaration of function 'keypad'
util/console.c:276: warning: implicit declaration of function 'start_color'
util/console.c: In function 'grub_ncurses_fini':
util/console.c:284: warning: implicit declaration of function 'endwin'
make: *** [grub_emu-util_console.o] Error 1
aevumdecessus@Master:~/Desktop/grub/grub-1.95$

Not exactly sure what's going on there, I get the exact same error when i
try to compile the program with the 1.91, 1.92, 1.93, and 1.94 versions as
well.

------=_Part_85823_18844078.1188185921387
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I downloaded the 1.95 release from the site, managed to get ./configure to work perfectly, no errors there. When I try the &#39;make&#39; command, everything goes through fine, until the compiler hits the util/console.c file. At this stage, I receive a list of errors, and the make fails.
<br><br>gcc -Iutil -I./util -I. -Iinclude -I./include -Wall -W -DGRUB_LIBDIR=\&quot;/usr/local/lib/grub/i386-pc\&quot; -g -O2 -DGRUB_UTIL=1&nbsp; -MD -c -o grub_emu-util_console.o util/console.c<br>util/console.c: In function 'grub_ncurses_putchar':
<br>util/console.c:89: warning: implicit declaration of function 'addch'<br>util/console.c: In function 'grub_ncurses_setcolor':<br>util/console.c:121: warning: implicit declaration of function 'color_set'<br>util/console.c: At top level:
<br>util/console.c:124: error: 'ERR' undeclared here (not in a function)<br>util/console.c: In function 'grub_ncurses_checkkey':<br>util/console.c:136: warning: implicit declaration of function 'wtimeout'<br>util/console.c:136: error: 'stdscr' undeclared (first use in this function)
<br>util/console.c:136: error: (Each undeclared identifier is reported only once<br>util/console.c:136: error: for each function it appears in.)<br>util/console.c:137: warning: implicit declaration of function 'getch'<br>
util/console.c: In function 'grub_ncurses_getkey':<br>util/console.c:161: error: 'stdscr' undeclared (first use in this function)<br>util/console.c:167: error: 'KEY_LEFT' undeclared (first use in this function)<br>util/console.c:171: error: 'KEY_RIGHT' undeclared (first use in this function)
<br>util/console.c:175: error: 'KEY_UP' undeclared (first use in this function)<br>util/console.c:179: error: 'KEY_DOWN' undeclared (first use in this function)<br>util/console.c:183: error: 'KEY_IC' undeclared (first use in this function)
<br>util/console.c:187: error: 'KEY_DC' undeclared (first use in this function)<br>util/console.c:191: error: 'KEY_BACKSPACE' undeclared (first use in this function)<br>util/console.c:198: error: 'KEY_HOME' undeclared (first use in this function)
<br>util/console.c:202: error: 'KEY_END' undeclared (first use in this function)<br>util/console.c:206: error: 'KEY_NPAGE' undeclared (first use in this function)<br>util/console.c:210: error: 'KEY_PPAGE' undeclared (first use in this function)
<br>util/console.c: In function 'grub_ncurses_getxy':<br>util/console.c:224: warning: implicit declaration of function 'getyx'<br>util/console.c:224: error: 'stdscr' undeclared (first use in this function)<br>util/console.c: In function 'grub_ncurses_getwh':
<br>util/console.c:235: warning: implicit declaration of function 'getmaxyx'<br>util/console.c:235: error: 'stdscr' undeclared (first use in this function)<br>util/console.c: In function 'grub_ncurses_gotoxy':<br>util/console.c:243: warning: implicit declaration of function 'move'
<br>util/console.c: In function 'grub_ncurses_cls':<br>util/console.c:249: warning: implicit declaration of function 'clear'<br>util/console.c:250: warning: implicit declaration of function 'refresh'<br>util/console.c: In function 'grub_ncurses_setcursor':
<br>util/console.c:256: warning: implicit declaration of function 'curs_set'<br>util/console.c: In function 'grub_ncurses_init':<br>util/console.c:268: warning: implicit declaration of function 'initscr'<br>util/console.c:269: warning: implicit declaration of function 'raw'
<br>util/console.c:270: warning: implicit declaration of function 'noecho'<br>util/console.c:271: warning: implicit declaration of function 'scrollok'<br>util/console.c:271: error: 'stdscr' undeclared (first use in this function)
<br>util/console.c:271: error: 'TRUE' undeclared (first use in this function)<br>util/console.c:273: warning: implicit declaration of function 'nonl'<br>util/console.c:274: warning: implicit declaration of function 'intrflush'
<br>util/console.c:274: error: 'FALSE' undeclared (first use in this function)<br>util/console.c:275: warning: implicit declaration of function 'keypad'<br>util/console.c:276: warning: implicit declaration of function 'start_color'
<br>util/console.c: In function 'grub_ncurses_fini':<br>util/console.c:284: warning: implicit declaration of function 'endwin'<br>make: *** [grub_emu-util_console.o] Error 1<br>aevumdecessus@Master:~/Desktop/grub/grub-1.95$
 <br><br>Not exactly sure what&#39;s going on there, I get the exact same error when i try to compile the program with the 1.91, 1.92, 1.93, and 1.94 versions as well.<br>

------=_Part_85823_18844078.1188185921387--


