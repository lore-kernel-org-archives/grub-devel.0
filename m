Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4ImG-000690-0E
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2005 09:43:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4ImE-00068O-Qn
	for grub-devel@gnu.org; Sun, 14 Aug 2005 09:43:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4IcV-0005EJ-LH
	for grub-devel@gnu.org; Sun, 14 Aug 2005 09:33:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4IcT-0004zU-VX
	for grub-devel@gnu.org; Sun, 14 Aug 2005 09:33:46 -0400
Received: from [68.164.221.210] (helo=mailgate.ka8zrt.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4IoC-00071h-3K
	for grub-devel@gnu.org; Sun, 14 Aug 2005 09:45:52 -0400
Received: from pell.home.ka8zrt.com (pell.home.ka8zrt.com [192.168.0.2])
	by mailgate.ka8zrt.com (8.13.4/8.12.10) with ESMTP id j7EDTlKr004648
	for <grub-devel@gnu.org>; Sun, 14 Aug 2005 09:29:47 -0400 (EDT)
Received: from pell.home.ka8zrt.com (localhost [127.0.0.1])
	by pell.home.ka8zrt.com (8.12.10/8.12.10) with ESMTP id j7EDTkkm027283
	for <grub-devel@gnu.org>; Sun, 14 Aug 2005 09:29:46 -0400 (EDT)
Received: (from cinnion@localhost)
	by pell.home.ka8zrt.com (8.12.10/8.12.10/Submit) id j7EDTkI5027282
	for grub-devel@gnu.org; Sun, 14 Aug 2005 09:29:46 -0400 (EDT)
Date: Sun, 14 Aug 2005 09:29:46 -0400
From: Douglas Wade Needham <site.grub@ka8zrt.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050814132946.GB27055@pell.home.ka8zrt.com>
References: <42FF0C53.1070601@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <42FF0C53.1070601@gmail.com>
User-Agent: Mutt/1.4.2i
X-Mailer-Info: http://www.math.fu-berlin.de/~guckes/mutt/
X-Editor: Emacs 20.7.1
X-Loop: cinnion@ka8zrt.com
Subject: Re: [DISCUSSION] Scripts and menus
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
X-List-Received-Date: Sun, 14 Aug 2005 13:43:51 -0000

The problem with your idea is that it at least appears to be too
Linux-centric, and forgets entirely about other operating systems,
invalidating the "unified" part of the GRUB name.  And I get fed up
when on my machine which as FC3 has one of the OSes (along with NetBSD
and several others), up2date ignores the fact that FC3 **is not** the
default.

BTW...If 1.9 is supposed to be indicating that we are nearing a 2.0
release, I don't think that now would be the time for such a major
change.  After nearly 30 years of programming, one of the problems I
have seen in too many Open Source projects is that a release cycle is
supposedly started, but...

    1) No release branch is started in the source repository.

or

    2) Major, non-critical changes are committed to the release
       branch, which in turn delay the release or make it unstable.

In short...if you have the features in which you have decided upon for
a release, branch, start testing, and the only thing which goes on the
branch are fixes for problems or pullups related to security.  All
other work stays on the mainline branch for the next major release.

Just my opinion...

- Doug

Quoting Vladimir Serbinenko (phcoder@gmail.com):
> IMHO. Current system with title command is ugly because:
>     -grub.cfg requires the separate parser. IMHO it should be
> parsed the same way as user input.
>     -Even when scripting support will be ready it's impossible
> to create multiple menus of the same kind by just a loop
> (like
>     for x in /boot/vmlinuz-*;
>        do
>           menuitem name="linux-$x" title="Linux with kernel $x"
>              linux $x [....]
>           endmenuitem;
>        done;
> )
>     - if in future menu entrys will have more parameters
>     (e.g: name, keyboard shortcut) how could we specify them?
> 
> As arisen in discussion about serial console multiple menus could be
> useful. I propose to split munu.c in general (e.g: run_entry) and
> menu-specific (like run_menu) and then make multiple menu support like
> done with terminals. Then we could add other menus: like lilo menu
> (additional parameters could be stored in variable: then boot function
> could also look at this variable for parameters (of course parameters from
> unauthorized users will be ignored)), vesa menu
> (and 3rd party programmers could write vesa menus then it would be like
> skin support), x-menu over ssh/network, ...
> 
> IMHO grub2 needs scripting support to be more powerful I propose to
> use bison translating commands in the structures like:
> struct command
> {
>     enum type {SCRIPT_CMD_NORMAL, SCRIPT_CMD_IF, [...]}; /* type of
> command*/
>     enum link {SCRIPT_LINK_NORMAL, SCRIPT_LINK_AND, [...]}; /* Was there
> a &&, ||, ... before command?*/
>     union
>     {
>        char *command;
>        struct command *if_jump; /* Bison could translate the condition
> as preceding command*/
>        [...]
>     }  
> };
> 
> then menu-entrys could be
> menuentry name=<name> title=<title> [key-shortcut=<..>] [picture=<...>]
>     <....>
> endmenuentry
> 
> I'm ready to make the work of menu-splitting, lilo-menu and scripting
> 
> What do you think about it?
> 
>                                                                         
>                   Vladimir
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

-- 
Douglas Wade Needham - KA8ZRT        UN*X Consultant & UW/BSD kernel programmer
Email:  cinnion @ ka8zrt . com       http://cinnion.ka8zrt.com
Disclaimer: My opinions are my own.  Since I don't want them, why
            should my employer, or anybody else for that matter! 


