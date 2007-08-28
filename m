Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IQ6G5-0007x3-B0
	for mharc-grub-devel@gnu.org; Tue, 28 Aug 2007 14:57:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IQ6G3-0007vG-Jm
	for grub-devel@gnu.org; Tue, 28 Aug 2007 14:57:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IQ6G2-0007uf-Ps
	for grub-devel@gnu.org; Tue, 28 Aug 2007 14:57:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IQ6G2-0007uU-Hz
	for grub-devel@gnu.org; Tue, 28 Aug 2007 14:57:46 -0400
Received: from py-out-1112.google.com ([64.233.166.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <decessus.fatum@gmail.com>) id 1IQ6G1-0000Wo-SK
	for grub-devel@gnu.org; Tue, 28 Aug 2007 14:57:46 -0400
Received: by py-out-1112.google.com with SMTP id f31so1863719pyh
	for <grub-devel@gnu.org>; Tue, 28 Aug 2007 11:57:44 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=ZcuZYScCs2odmZF/Draia0Lf3/98G/vSP15BgcZDdD6UqiR5lm69taGdWFVQXT17x7HKM02VltagScwXRuR+E9hG/tOxwSnkMoRL8VsF4rrSkAn/7Somafmengmbl/y/VGaLTvt7uxheF0lv1W3Xoq/nUfnCnvfmvbCrlpS+eRQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=fGMUDTJnBDNhhLIeBMewg1HglPYxTYfYBsJSp4ce2tZc2QiBuZNwdc14yVRvnzd65FePOoWZx0WE++GAkaIevLY7gTtav9HkJCbseAP04NhYytPnJhP/RPqGybX6gNvkjQ8Hh9ZQapI210hOM7GzeO/3cuRhmMbnf3oNTKG5TD8=
Received: by 10.64.179.12 with SMTP id b12mr13756466qbf.1188327462761;
	Tue, 28 Aug 2007 11:57:42 -0700 (PDT)
Received: by 10.64.193.8 with HTTP; Tue, 28 Aug 2007 11:57:42 -0700 (PDT)
Message-ID: <d94780550708281157l939b25eg743b5474b1106b49@mail.gmail.com>
Date: Tue, 28 Aug 2007 13:57:42 -0500
From: "Siebren Bakker" <decessus.fatum@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <460f92b70708272320x3df040c0t352dec724f5c2388@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_115899_462484.1188327462697"
References: <d94780550708262038k174cced0m6b9c05e6ee8c7e97@mail.gmail.com>
	<460f92b70708272320x3df040c0t352dec724f5c2388@mail.gmail.com>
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
X-List-Received-Date: Tue, 28 Aug 2007 18:57:48 -0000

------=_Part_115899_462484.1188327462697
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Ok, instaling ncurses-dev did indeed fix that issue, thank you for that
urjaman. Now unfortunately, it appears that I am running into an
undefined reference to `__stack_chk_fail'

"
kernel_img-kern_device.o: In function `grub_device_iterate':
/home/aevumdecessus/Desktop/grub/grub-1.95/kern/device.c:140: undefined
reference to `__stack_chk_fail'
kernel_img-kern_disk.o: In function `grub_disk_write':
/home/aevumdecessus/Desktop/grub/grub-1.95/kern/disk.c:531: undefined
reference to `__stack_chk_fail'
kernel_img-kern_misc.o: In function `grub_vsprintf':
/home/aevumdecessus/Desktop/grub/grub-1.95/kern/misc.c:897: undefined
reference to `__stack_chk_fail'
kernel_img-kern_rescue.o: In function `grub_rescue_cmd_cat':
/home/aevumdecessus/Desktop/grub/grub-1.95/kern/rescue.c:169: undefined
reference to `__stack_chk_fail'
kernel_img-kern_i386_pc_init.o: In function `grub_machine_set_prefix':
/home/aevumdecessus/Desktop/grub/grub-1.95/kern/i386/pc/init.c:239:
undefined reference to `__stack_chk_fail'
kernel_img-kern_parser.o:/home/aevumdecessus/Desktop/grub/grub-1.95/kern/parser.c:230:
more undefined references to `__stack_chk_fail' follow
collect2: ld returned 1 exit status
make: *** [kernel.exec] Error 1
"

I looked around, and found that there is a similar issue that some people
have run into when compiling the Xen kernel, and it mentioned adding a
"-fno-stack-protector" to CFLAGS in several files, but those files are Xen
compilation specific, and as I am still new to the way compiling/etc works,
I was wondering if anyone else had run into this issue and maybe had figured
out a way around it. I include the link to the article on the ubuntu forums
as well.
http://ubuntuforums.org/showthread.php?t=303541

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)
Comment: http://firegpg.tuxfamily.org

iD8DBQFG1HAX07DvTednSKQRAmM5AKC4RLrT61wi/3FAMVFw6CK9UVkP2gCeK4gE
XYHYd6Xu0BGbdjG1Ld/wNXA=
=7HJq
-----END PGP SIGNATURE-----
On 8/28/07, UrJiZ <urjaman@gmail.com> wrote:
>
> I'm not a regular, but this looks like you don't have ncurses headers. You
> should install ncurses-dev or something like that.
>
> On 8/27/07, Siebren Bakker <decessus.fatum@gmail.com> wrote:
>
> > I downloaded the 1.95 release from the site, managed to get ./configure
> > to work perfectly, no errors there. When I try the 'make' command,
> > everything goes through fine, until the compiler hits the util/console.c
> > file. At this stage, I receive a list of errors, and the make fails.
> >
> > gcc -Iutil -I./util -I. -Iinclude -I./include -Wall -W
> > -DGRUB_LIBDIR=\"/usr/local/lib/grub/i386-pc\" -g -O2 -DGRUB_UTIL=1  -MD -c
> > -o grub_emu-util_console.o util/console.c
> > util/console.c: In function 'grub_ncurses_putchar':
> > util/console.c:89: warning: implicit declaration of function 'addch'
> > util/console.c: In function 'grub_ncurses_setcolor':
> > util/console.c:121: warning: implicit declaration of function
> > 'color_set'
> > util/console.c: At top level:
> > util/console.c:124: error: 'ERR' undeclared here (not in a function)
> > util/console.c: In function 'grub_ncurses_checkkey':
> > util/console.c:136: warning: implicit declaration of function 'wtimeout'
> >
> > util/console.c:136: error: 'stdscr' undeclared (first use in this
> > function)
> > util/console.c:136: error: (Each undeclared identifier is reported only
> > once
> > util/console.c:136: error: for each function it appears in.)
> > util/console.c:137: warning: implicit declaration of function 'getch'
> > util/console.c: In function 'grub_ncurses_getkey':
> > util/console.c:161: error: 'stdscr' undeclared (first use in this
> > function)
> > util/console.c:167: error: 'KEY_LEFT' undeclared (first use in this
> > function)
> > util/console.c:171: error: 'KEY_RIGHT' undeclared (first use in this
> > function)
> > util/console.c:175: error: 'KEY_UP' undeclared (first use in this
> > function)
> > util/console.c:179: error: 'KEY_DOWN' undeclared (first use in this
> > function)
> > util/console.c:183: error: 'KEY_IC' undeclared (first use in this
> > function)
> > util/console.c:187: error: 'KEY_DC' undeclared (first use in this
> > function)
> > util/console.c:191: error: 'KEY_BACKSPACE' undeclared (first use in this
> > function)
> > util/console.c:198: error: 'KEY_HOME' undeclared (first use in this
> > function)
> > util/console.c:202: error: 'KEY_END' undeclared (first use in this
> > function)
> > util/console.c:206: error: 'KEY_NPAGE' undeclared (first use in this
> > function)
> > util/console.c:210: error: 'KEY_PPAGE' undeclared (first use in this
> > function)
> > util/console.c: In function 'grub_ncurses_getxy':
> > util/console.c:224: warning: implicit declaration of function 'getyx'
> > util/console.c:224: error: 'stdscr' undeclared (first use in this
> > function)
> > util/console.c: In function 'grub_ncurses_getwh':
> > util/console.c:235: warning: implicit declaration of function 'getmaxyx'
> > util/console.c:235: error: 'stdscr' undeclared (first use in this
> > function)
> > util/console.c: In function 'grub_ncurses_gotoxy':
> > util/console.c:243: warning: implicit declaration of function 'move'
> > util/console.c: In function 'grub_ncurses_cls':
> > util/console.c:249: warning: implicit declaration of function 'clear'
> > util/console.c:250: warning: implicit declaration of function 'refresh'
> > util/console.c: In function 'grub_ncurses_setcursor':
> > util/console.c:256: warning: implicit declaration of function 'curs_set'
> > util/console.c: In function 'grub_ncurses_init':
> > util/console.c:268: warning: implicit declaration of function 'initscr'
> > util/console.c:269: warning: implicit declaration of function 'raw'
> > util/console.c:270: warning: implicit declaration of function 'noecho'
> > util/console.c:271: warning: implicit declaration of function 'scrollok'
> > util/console.c:271: error: 'stdscr' undeclared (first use in this
> > function)
> > util/console.c:271: error: 'TRUE' undeclared (first use in this
> > function)
> > util/console.c:273: warning: implicit declaration of function 'nonl'
> > util/console.c:274: warning: implicit declaration of function
> > 'intrflush'
> > util/console.c:274: error: 'FALSE' undeclared (first use in this
> > function)
> > util/console.c:275: warning: implicit declaration of function 'keypad'
> > util/console.c:276: warning: implicit declaration of function
> > 'start_color'
> > util/console.c: In function 'grub_ncurses_fini':
> > util/console.c:284: warning: implicit declaration of function 'endwin'
> > make: *** [grub_emu-util_console.o] Error 1
> > aevumdecessus@Master:~/Desktop/grub/grub- 1.95$
> >
> > Not exactly sure what's going on there, I get the exact same error when
> > i try to compile the program with the 1.91, 1.92, 1.93, and 1.94versions as well.
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
>
> -- urjaman
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Siebren Bakker(Aevum Decessus)

------=_Part_115899_462484.1188327462697
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-----BEGIN PGP SIGNED MESSAGE-----<br>Hash: SHA1<br><br>Ok, instaling ncurses-dev did indeed fix that issue, thank you for that urjaman. Now unfortunately, it appears that I am running into an<br>undefined reference to `__stack_chk_fail&#39;
<br><br>&quot;<br>kernel_img-kern_device.o: In function `grub_device_iterate&#39;:<br>/home/aevumdecessus/Desktop/grub/grub-1.95/kern/device.c:140: undefined reference to `__stack_chk_fail&#39;<br>kernel_img-kern_disk.o: In function `grub_disk_write&#39;:
<br>/home/aevumdecessus/Desktop/grub/grub-1.95/kern/disk.c:531: undefined reference to `__stack_chk_fail&#39;<br>kernel_img-kern_misc.o: In function `grub_vsprintf&#39;:<br>/home/aevumdecessus/Desktop/grub/grub-1.95/kern/misc.c:897: undefined reference to `__stack_chk_fail&#39;
<br>kernel_img-kern_rescue.o: In function `grub_rescue_cmd_cat&#39;:<br>/home/aevumdecessus/Desktop/grub/grub-1.95/kern/rescue.c:169: undefined reference to `__stack_chk_fail&#39;<br>kernel_img-kern_i386_pc_init.o: In function `grub_machine_set_prefix&#39;:
<br>/home/aevumdecessus/Desktop/grub/grub-1.95/kern/i386/pc/init.c:239: undefined reference to `__stack_chk_fail&#39;<br>kernel_img-kern_parser.o:/home/aevumdecessus/Desktop/grub/grub-1.95/kern/parser.c:230: more undefined references to `__stack_chk_fail&#39; follow
<br>collect2: ld returned 1 exit status<br>make: *** [kernel.exec] Error 1<br>&quot;<br><br>I looked around, and found that there is a similar issue that some people have run into when compiling the Xen kernel, and it mentioned adding a 
<br>&quot;-fno-stack-protector&quot; to CFLAGS in several files, but those files are Xen compilation specific, and as I am still new to the way compiling/etc works, I was wondering if anyone else had run into this issue and maybe had figured out a way around it. I include the link to the article on the ubuntu forums as well.
<br><a href="http://ubuntuforums.org/showthread.php?t=303541">http://ubuntuforums.org/showthread.php?t=303541</a><br><br>-----BEGIN PGP SIGNATURE-----<br>Version: GnuPG v1.4.6 (GNU/Linux)<br>Comment: <a href="http://firegpg.tuxfamily.org">
http://firegpg.tuxfamily.org</a><br><br>iD8DBQFG1HAX07DvTednSKQRAmM5AKC4RLrT61wi/3FAMVFw6CK9UVkP2gCeK4gE<br>XYHYd6Xu0BGbdjG1Ld/wNXA=<br>=7HJq<br>-----END PGP SIGNATURE-----<br><span class="gmail_quote">On 8/28/07, <b class="gmail_sendername">
UrJiZ</b> &lt;<a href="mailto:urjaman@gmail.com">urjaman@gmail.com</a>&gt; wrote:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">I&#39;m not a regular, but this looks like you don&#39;t have ncurses headers. You should install ncurses-dev or something like that.
<br><br><div><div><span class="e" id="q_114ab209eddf20e8_1"><span class="gmail_quote">On 8/27/07, <b class="gmail_sendername">Siebren Bakker
</b> &lt;<a href="mailto:decessus.fatum@gmail.com" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">decessus.fatum@gmail.com</a>&gt; wrote:</span></span></div><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div><span class="e" id="q_114ab209eddf20e8_3">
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
<br></span></div>_______________________________________________<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">Grub-devel@gnu.org
</a><br><a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br><br></blockquote></div><br><br>-- urjaman<br>
<br>_______________________________________________<br>Grub-devel mailing list<br><a onclick="return top.js.OpenExtLink(window,event,this)" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a onclick="return top.js.OpenExtLink(window,event,this)" href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br><br></blockquote><br><br clear="all"><br>-- <br>Siebren Bakker(Aevum Decessus)<br><br><br>

------=_Part_115899_462484.1188327462697--


