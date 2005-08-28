Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E9NvU-0008Gg-3x
	for mharc-grub-devel@gnu.org; Sun, 28 Aug 2005 10:14:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E9NtD-0007YL-DP
	for grub-devel@gnu.org; Sun, 28 Aug 2005 10:12:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E9Nt2-0007UD-PE
	for grub-devel@gnu.org; Sun, 28 Aug 2005 10:11:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E9Nsz-0007Mz-IO
	for grub-devel@gnu.org; Sun, 28 Aug 2005 10:11:49 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E9NXY-0001db-3Q
	for grub-devel@gnu.org; Sun, 28 Aug 2005 09:49:40 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id E6075A057
	for <grub-devel@gnu.org>; Sun, 28 Aug 2005 15:47:37 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 29966-08 for <grub-devel@gnu.org>;
	Sun, 28 Aug 2005 15:47:35 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 47FA19DEF
	for <grub-devel@gnu.org>; Sun, 28 Aug 2005 15:47:35 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id F0537C047
	for <grub-devel@gnu.org>; Sun, 28 Aug 2005 15:47:34 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <430A4263.1020103@inma.ucl.ac.be>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 28 Aug 2005 15:47:35 +0200
In-Reply-To: <430A4263.1020103@inma.ucl.ac.be> (Vincent Guffens's message of
	"Mon, 22 Aug 2005 23:23:47 +0200")
Message-ID: <87ll2mrx54.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: backtrace support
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
X-List-Received-Date: Sun, 28 Aug 2005 14:14:22 -0000

Vincent Guffens <guffens@inma.ucl.ac.be> writes:

Hi Vincent,

> Here is a new version of the backtrace support. I have written the
> ChangeLog and modified the code according to your advices.

Thanks a lot!  Here are still some comments and questions about the
patch.

> To compile with the backtrace support use ./configure --with-debug and
> load grub2 with the kern_debug module. The kern module will be
> unloaded automatically after having registered all the kernel symbols
> in a linked list that also contains the module symbols. Any files that
> includes <grub/backtrace.h> can now call grub_backtrace().

I'm not too familiar with autoconf, but I had the idea that
--enable-debug would be more logical and that --with is to tell
configure where to find libraries.  According to the autoconf manual
it is to add external software like libraries.

I have the idea that another array for the symbols is not required.  I
think we can use one common table.  The symbol name and symbol address
are already in there.  The hard thing is would getting the size,
perhaps we could leave that open and fill it in with a function, or
can we use a ld/gcc feature to do that?  This will make the backtrace
code simpler and it saves memory.  Do you think that is somehow
possible?

> The functions that handle the linked list with the debug symbols are
> generic and are put in kern/backtrace.c. The function grub_backtrace()
> however is architecture dependant and is put in
> kern/i386/pc/backtrace.c.
>
> This is a problem because I would say that it breaks compilation for
> other architectures. I think that the other architectures should have
> a function grub_backtrace() that does nothing, or even better that
> really does print a backtrace(). However, I don't know how to do it
> and I can't test it anyway.

I can fix this for the PPC when it is applied, that's not a problem.

> I have also slightly modified the way genmk.rb generates the rule to
> create the modules. I hope this slight change does not do anything
> silly that I missed.

Hopefully Okuji can have a look at these changes.  I don't know ruby
and this code. :(

> I hope this backtrace will be usefull, but not too much !

It will be. :-)

> +	* conf/i386-pc.rmk : Added kern/backtrace.c, kern/i386/pc/backtrace.c 
> +	in the kernel dependancy list and backtrace.h in the header list. Added a
> +	new module kern_debug.mod.

Please be specific about to which variables they are added.  You can
see how we did that in the past in ChangeLog.
 +
> +	* grub2/configure.ac : Added a configure switch : --with-debug. 
> +	Turn the gcc optimization flag to -O0 and define a variable GRUB_DEBUG=1 
> +	in Makefile.in if this switch is used. 

Same here.

> +	* gendebugkern.sh : New file : shell script which generates the debug
> +	symbols for the kernel.

Just saying "New file." would be enough.  After that you can say
"Likewise." for every other new files that follows this line.  Please
make sure the ":" follows the filename directly without a space, and
start the sentence with a capital letter.

Same for the rest of the changelog and please tell which function is
changed.  Have a look at the ChangeLog for an example.



As for the sourcecode, I have seen a lot of incorrect indention, etc.
It does not yet comply with the GCS (which is the GNU Coding Style and
also describes the changelog format:
http://www.gnu.org/prep/standards/).  Can you please have a look at
this, a consistent coding style is very important for a big problem
like GRUB.  If you want me to help you or point you to some problems
in the code which you can't find after reading this, just ask me so I
can help you.

Thanks,
Marco



