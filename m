Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQJSi-0004Nq-M4
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 06:08:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQJSh-0004MD-Ev
	for grub-devel@gnu.org; Tue, 05 Aug 2008 06:08:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQJSe-0004Hu-Qj
	for grub-devel@gnu.org; Tue, 05 Aug 2008 06:08:15 -0400
Received: from [199.232.76.173] (port=46558 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQJSe-0004Hj-NH
	for grub-devel@gnu.org; Tue, 05 Aug 2008 06:08:12 -0400
Received: from smtp-vbr9.xs4all.nl ([194.109.24.29]:3704)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KQJSe-0003bz-Br
	for grub-devel@gnu.org; Tue, 05 Aug 2008 06:08:12 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr9.xs4all.nl (8.13.8/8.13.8) with ESMTP id m75A8Ai1002103
	for <grub-devel@gnu.org>; Tue, 5 Aug 2008 12:08:11 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080803210435.GA24267@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 05 Aug 2008 12:10:49 +0200
In-Reply-To: <20080803210435.GA24267@thorin> (Robert Millan's message of "Sun, 
	3 Aug 2008 23:04:35 +0200")
Message-ID: <87sktjhivq.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] grub-mkelfimage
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
X-List-Received-Date: Tue, 05 Aug 2008 10:08:15 -0000

Robert Millan <rmh@aybabtu.com> writes:

> The elf version of grub-mkimage is multiplatform, so it makes no sense to
> keep it as arch-specific in the build system IMHO.
>
> This patch renames it to grub-mkelfimage, and arranges the build system &
> headers so that its build parameters are shared between i386-ieee1275 and
> i386-coreboot (and in the future, among powerpc-* platforms).
>
> Aside from making life easier for distributors (less duplicated space), the
> big advantage in doing this is that one can now install grub-coreboot at
> the same time as grub-pc without causing a file conflict.

Good idea.  Can you send in a changelog entry?

--
Marco



