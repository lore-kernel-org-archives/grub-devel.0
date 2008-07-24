Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KM4C1-0005t8-UZ
	for mharc-grub-devel@gnu.org; Thu, 24 Jul 2008 13:01:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KM4Bz-0005rH-RJ
	for grub-devel@gnu.org; Thu, 24 Jul 2008 13:01:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KM4Bx-0005r0-Aj
	for grub-devel@gnu.org; Thu, 24 Jul 2008 13:01:26 -0400
Received: from [199.232.76.173] (port=36929 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KM4Bx-0005qw-5i
	for grub-devel@gnu.org; Thu, 24 Jul 2008 13:01:25 -0400
Received: from smtp-vbr11.xs4all.nl ([194.109.24.31]:1335)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KM4Bw-0000Ah-Pd
	for grub-devel@gnu.org; Thu, 24 Jul 2008 13:01:25 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr11.xs4all.nl (8.13.8/8.13.8) with ESMTP id m6OH1KVX042608
	for <grub-devel@gnu.org>; Thu, 24 Jul 2008 19:01:21 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1216040584.9995.52.camel@dv>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 24 Jul 2008 19:02:37 +0200
In-Reply-To: <1216040584.9995.52.camel@dv> (Pavel Roskin's message of "Mon, 14
	Jul 2008 09:03:04 -0400")
Message-ID: <871w1jrz9u.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: Next release?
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
X-List-Received-Date: Thu, 24 Jul 2008 17:01:28 -0000

Hi,

Pavel Roskin <proski@gnu.org> writes:

> Now that we have lzma compression, we should probably consider making
> another release in a week or two.
>
> Before it happens, I'd like to add a configure test for working target
> compiler, so that users of pure x86_64 machines are not surprised by a
> message that "start" and "_start" are not found.
>
> By the way, that check could be generalized to allow more symbols, such
> as "Ltext0" on Cygwin.  It would be great if GRUB 1.97 compiled on
> Cygwin out-of-box.  Cygwin lacked some lzo development files, but we
> don't need them anymore.
>
> All warnings for i386-pc have been fixed, but perhaps I'll look at other
> targets if I have time.  Also, Valgrind finds some memory leaks, that we
> may want to fix now.

Did all this happen?  Is NEWS and distlist and whatever is required
for a release up-to-date?  In that case, Okuji, do you object to a
release?

Bean suggested we release before we continue with his ideas regarding
the modularity of the code.  Okuji (and others), can you please review
the patch I sent in for handlers in the thread related to the
elimination of normal mode?

--
Marco



