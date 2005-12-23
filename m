Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EpiNV-0005GJ-I0
	for mharc-grub-devel@gnu.org; Fri, 23 Dec 2005 03:34:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EpiNS-0005Fp-Ur
	for grub-devel@gnu.org; Fri, 23 Dec 2005 03:34:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EpiNQ-0005FI-Ca
	for grub-devel@gnu.org; Fri, 23 Dec 2005 03:34:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EpiNQ-0005FE-8b
	for grub-devel@gnu.org; Fri, 23 Dec 2005 03:34:12 -0500
Received: from [194.109.24.31] (helo=smtp-vbr11.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EpiMg-0006dG-El
	for grub-devel@gnu.org; Fri, 23 Dec 2005 03:33:26 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr11.xs4all.nl (8.13.3/8.13.3) with ESMTP id jBN8X3qf029274
	for <grub-devel@gnu.org>; Fri, 23 Dec 2005 09:33:03 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <14954CF8-129C-4272-BAA4-762807DE765D@speakeasy.net>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 23 Dec 2005 09:33:03 +0100
In-Reply-To: <14954CF8-129C-4272-BAA4-762807DE765D@speakeasy.net> (Andre
	Smith's message of "Thu, 22 Dec 2005 21:53:14 -0500")
Message-ID: <87aces8b7k.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Nested Function Patches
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
X-List-Received-Date: Fri, 23 Dec 2005 08:34:15 -0000

Andre Smith <andre-smith@speakeasy.net> writes:

> As I mentioned before, Apple has disabled nested function support for
> GRUB2. Would the group be willing to accept patches addressing this
> issue? I would like to see GRUB2 on Mac OS X. I do have a very simple
> patch for help.c, and I would like continue the work with the groups
> blessing.

You can better send a patch to the apple folks, they broke nested
functions.  See the previous discussion about this on the mailinglist.

--
Marco



