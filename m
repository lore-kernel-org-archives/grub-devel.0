Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HvES9-0003B4-NR
	for mharc-grub-devel@gnu.org; Mon, 04 Jun 2007 11:26:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HvES8-0003Ah-M0
	for grub-devel@gnu.org; Mon, 04 Jun 2007 11:26:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HvES6-0003A8-8E
	for grub-devel@gnu.org; Mon, 04 Jun 2007 11:26:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HvES6-0003A4-5V
	for grub-devel@gnu.org; Mon, 04 Jun 2007 11:26:38 -0400
Received: from smtp-vbr5.xs4all.nl ([194.109.24.25])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1HvES5-0007BC-LQ
	for grub-devel@gnu.org; Mon, 04 Jun 2007 11:26:37 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr5.xs4all.nl (8.13.8/8.13.8) with ESMTP id l54FQZqc059844
	for <grub-devel@gnu.org>; Mon, 4 Jun 2007 17:26:36 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4665F505.3050703@raulete.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 04 Jun 2007 17:32:36 +0200
In-Reply-To: <4665F505.3050703@raulete.net> (adrian15@raulete.net's message of
	"Wed, 06 Jun 2007 01:43:01 +0200")
Message-ID: <87bqfv7n1n.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: gcs doubt #1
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
X-List-Received-Date: Mon, 04 Jun 2007 15:26:40 -0000

adrian15 <adrian15@raulete.net> writes:

> Please put a comment on each function saying what the function does,
> what sorts of arguments it gets, and what the possible values of
> arguments mean and are used for.
>
> Is it ok that the search.c and test.c (commands/ folder) do not have any
> of these comments at all?

The currect test.c is a dummy so the `if' expression can be
used/tested.

If you can provide a patch for sourcecode to improve or add comments
in a sane way, I am willing to commit those patches.  Just please
don't make the mistake to add useless comments.

--
Marco



