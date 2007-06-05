Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HvdqX-00006L-0v
	for mharc-grub-devel@gnu.org; Tue, 05 Jun 2007 14:33:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HvdqV-00006G-SY
	for grub-devel@gnu.org; Tue, 05 Jun 2007 14:33:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HvdqU-000064-E3
	for grub-devel@gnu.org; Tue, 05 Jun 2007 14:33:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HvdqU-000061-8g
	for grub-devel@gnu.org; Tue, 05 Jun 2007 14:33:30 -0400
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1HvdqT-0001IH-O5
	for grub-devel@gnu.org; Tue, 05 Jun 2007 14:33:30 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id l55IXRfC071201
	for <grub-devel@gnu.org>; Tue, 5 Jun 2007 20:33:28 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <466A582E.2010408@raulete.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 05 Jun 2007 20:39:32 +0200
In-Reply-To: <466A582E.2010408@raulete.net> (adrian15@raulete.net's message of
	"Sat, 09 Jun 2007 09:35:10 +0200")
Message-ID: <87lkey5jq3.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: grub2 miscelanea questions (2/2)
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
X-List-Received-Date: Tue, 05 Jun 2007 18:33:32 -0000

adrian15 <adrian15@raulete.net> writes:

> Comes from grub2 miscelanea questions (1/2)
>
>
> 14) help linux
> =================
> Usage: linux FILE [ARGS...]
> Load a linux kernel.
>
> I think that a message telling the user that the ARGS are arguments for
> the linux kernel instead of arguments for the grub's linux command would
> be a good idea.

The loader itself also has arguments.  Perhaps the documentation can
be improved.

> 15) lsmod
> ==============
>
> As long as I am unable to run a pager can anyone tell me what the three
> columns mean?
>
> cat	1	normal,gzio
> gzio	6	
> boot 	1	normal

The number of references to the command and the modules it refers to

> 16) help play
> ===================
>
> Usage: play FILE
> Play a tune
>
> What is the FILE format? Is it an AIFF, an AU, a WAV, or is it an ASCII
> file that has tones?
>
> I should not go to the source code for knowing it.

ASCII IIRC.  Vicent has some tunes somewhere :-).  Perhaps they are
already included somewhere.

[...]

> 18) source, . , and configfile
> =================================
>
> If both source and '.' commands say that:
> Load another config file without changing context.
> Then the configfile command should say:
> Load another config file (with a new context)
> instead of saying:
> Load another config file.

Right, they are not the same.

> 19) rescue and exit failure on qemu
> ==============================
> I think that booting from my computer does not give this error.
> If I boot from QEMU and type:
>
> grub> rescue
> and then :
> grub rescue> exit
>
> it says: FATAL: INT18: BOOT FAILURE

Weird.  Can you debug this?

> 20) grub rescue help
> ========================
>
> help : Types the commands and a minimal explanation: OK
> help any_command : Types the commands and a minimal explanation: NOT OK
> help not_a_command : Types the commands and a minimal explanation: NOT OK

huh?

> 21) grub rescue exit help
> ===========================
> When you are in grub rescue mode and you type help the exit line it's
> the following one:
>
> exit	exit from GRUB
>
> Should it not prompt ?
>
> exit	exit from GRUB rescue

The exit command terminates GRUB and continues the boot process, IIRC.

> 22) copyright message missing
> ================================
> Why isn't there (when Grub is running) any message about the GRUB
> Copyright and the GPL license and that you should have received and this
> and that?

Why should there be such message?

> Is it a memory problem? (In grub legacy there was not any message like
> this either)

No, memory is not an issue.

> Maybe we should implement an 'about' command and run it when booting :) ?

Perhaps, but I don't see the added value.

> 23) set read only variables
> ==============================
> unset prefix lets me "delete" the prefix variable.
> unset root does not let me the "root" variable.
>
> I remember that bash has an option to set read only variables.
> Maybe the root variable is a read only variable?

You can easily modify the code.  But I do not like making such
variables read-only.

> 24) 'Command' commands
> ==========================
> Is there any special reason why the
> rescue, set, unset, export, insmod, rmmod, lsmod commands are in a
> single file called: normal/command.c
> instead of being in separate files in commands/ folder ?

Yes, there is.  First of all the commands are quite trivial.  Besides
that, these commands are really the core of GRUB 2.  The same commands
are hardcoded into rescue mode as well.

--
Marco



