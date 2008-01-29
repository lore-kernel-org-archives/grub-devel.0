Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJmEW-0007B1-6n
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 03:54:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJmEU-00079z-Gb
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:54:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJmET-00079C-84
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:54:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJmES-00078s-To
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:54:17 -0500
Received: from smtp-vbr17.xs4all.nl ([194.109.24.37])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JJmES-0007rz-Cs
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:54:16 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr17.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0T8sFWe077460
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 09:54:15 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080126232811.19279.49191.stgit@dv.roinet.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 29 Jan 2008 09:55:47 +0100
In-Reply-To: <20080126232811.19279.49191.stgit@dv.roinet.com> (Pavel Roskin's
	message of "Sat, 26 Jan 2008 18:28:12 -0500")
Message-ID: <87tzkxau3w.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH 1/3] Implement grub-mkrescue for PowerMac and CHRP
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
X-List-Received-Date: Tue, 29 Jan 2008 08:54:18 -0000

Pavel Roskin <proski@gnu.org> writes:

> * DISTLIST: Add util/powerpc/ieee1275/grub-mkrescue.in.
> * conf/powerpc-ieee1275.mk: Add grub-mkrescue support.

I guess you mean .rmk?  Please mention the changes you made.

> * conf/powerpc-ieee1275.mk: Regenerate.

No need to mention regenerated files.

> * util/powerpc/ieee1275/grub-mkrescue.in: Implement
> grub-mkrescue for PowerMac and CHRP.

This is a new file?  In that case please say that.

Can you please include a proper changelog entry including its header
and tabs?  It's important that you describe what you change, not what
it is supposed to do.

--
Marco



