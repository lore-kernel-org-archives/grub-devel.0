Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OrJ0c-0006bx-TC
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2010 19:15:54 -0400
Received: from [140.186.70.92] (port=54233 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OrJ0a-0006bo-De
	for grub-devel@gnu.org; Thu, 02 Sep 2010 19:15:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OrJ0Y-00088B-PZ
	for grub-devel@gnu.org; Thu, 02 Sep 2010 19:15:52 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:58990)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OrJ0Y-00087p-Gv
	for grub-devel@gnu.org; Thu, 02 Sep 2010 19:15:50 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OrJ0T-0003eM-TQ
	for grub-devel@gnu.org; Thu, 02 Sep 2010 23:15:48 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OrJ0M-0006HA-00; Fri, 03 Sep 2010 00:15:38 +0100
Date: Fri, 3 Sep 2010 00:15:38 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100902231537.GR21862@riva.ucam.org>
References: <AANLkTi=tm_KY=YuXFhzCOtxMg503Wb+fYyWGbwppgo_v@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTi=tm_KY=YuXFhzCOtxMg503Wb+fYyWGbwppgo_v@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Documentation update for recent GRUB script changes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Sep 2010 23:15:54 -0000

On Fri, Aug 20, 2010 at 04:18:14PM +0530, BVK Chaitanya wrote:
> === modified file 'docs/grub.texi'
> --- docs/grub.texi	2010-08-01 16:25:09 +0000
> +++ docs/grub.texi	2010-08-20 10:38:22 +0000
> @@ -1206,8 +1206,10 @@
>  The backslash retains its special meaning only when followed by one of the
>  following characters: @samp{$}, @samp{"}, @samp{\}, or newline.  A
>  backslash-newline pair is treated as a line continuation (that is, it is
> -removed from the input stream and effectively ignored).  A double quote may
> -be quoted within double quotes by preceding it with a backslash.
> +removed from the input stream and effectively ignored@footnote{Currently
> +backslash-newline pair within a variable name is not handled properly, so
   ^ insert "a", so "a backslash-newline pair"

> @@ -1219,11 +1221,15 @@
>  Normal variable names begin with an alphabetic character, followed by zero
>  or more alphanumeric characters.
>  
> -Positional variable names consist of one or more digits.  These are reserved
> -for future expansion.
> +Positional variable names consist of one or more digits.  They represent
> +parameters passed to function calls, with @samp{$1} representing first
> +parameter, and so on.

"the first parameter"

>  The special variable name @samp{?} expands to the exit status of the most
> -recently executed command.
> +recently executed command.  When positional variable names are active, other
> +special variable names @samp{@@}, @samp{*} and @samp{#} are defined and they
> +expand to all positional parameters with necessary quoting, positional
> +parameters without any quoting, and positional parameter count respectively.

So does this have different magic quoting properties from bash, then?
In bash, $@ and $* have specially-defined expansions when they occur
within double quotes.  If GRUB script is different then I think it would
be worth spelling out the differences.

> +@heading Built-in Commands
> +
> +Some built-in commands are also provided by GRUB script to help script
> +writers perform actions that are otherwise not possible.  For example, these
> +include commands to jump out of the loop statements without fully completing
> +them, etc.

"to jump out of the loop statements without fully completing them" reads
oddly to me; perhaps "to jump out of a loop without fully completing it"
instead.

> +@table @asis
> +@item break [n]
> +When this command is executed from loops, it jumps out of the @code{for},
> +@code{while}, and @code{until} loops without executing any following

"from loops" -> "within a loop", and likewise below under "continue".

"or @code{until}" rather than "and @code{until}" (otherwise it sounds as
though it breaks out of all those loops at once or something).

> +commands in the loop body.  Optional integer argument @code{n} specifies the
> +number of enclosing loops to jump out off, and it defaults to one.

"Optional integer argument" -> "An optional integer argument", and
likewise below under "continue" and "while".

> +@item continue [n]
> +When this command is executed from loops, it skips the rest of commands in

"the rest of commands" -> "the remaining commands".

> +the loop body and proceeds with next iteration from the beginning.  For

"the next iteration".

> +@code{while} and @code{until} loops, execution starts with their condition.
> +Optional integer argument @code{n} specifies the number of enclosing loops
> +to jump out off, and it defaults to one.

"out off" -> "out of".

> +@item shift [n]
> +When this command is executed with in a function, it adjusts its positional

"within".

> +variables by one, by replacing first variable value with second variables
> +value, and so on.  Last positional variable looses its value and values for

"The last positional variable loses its value, and ...".

> +special variables @samp{$@@}, @samp{$*} and @samp{$#} are adjusted
> +accordingly.  Optional integer argument @code{n} specifies number of times
> +to perform shifting, and it defaults to one.
> +@end table

Would it be better to just use the bash(1) text for "break", "continue",
and "shift", with small adjustments (e.g. omitting mention of "select")?
It seems at least as clear, and it documents things like return values,
what happens if @code{n} is greater than the number of enclosing loops,
etc.


Something along these lines looks great, though.  Thanks for helping
with the documentation!

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

