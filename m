Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GVRhQ-0006yO-FS
	for mharc-grub-devel@gnu.org; Thu, 05 Oct 2006 07:47:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GVRhP-0006y0-Sz
	for grub-devel@gnu.org; Thu, 05 Oct 2006 07:47:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GVRhN-0006we-Us
	for grub-devel@gnu.org; Thu, 05 Oct 2006 07:47:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GVRhN-0006wU-NO
	for grub-devel@gnu.org; Thu, 05 Oct 2006 07:47:33 -0400
Received: from [194.109.24.30] (helo=smtp-vbr10.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GVRo1-00066Y-GH
	for grub-devel@gnu.org; Thu, 05 Oct 2006 07:54:25 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr10.xs4all.nl (8.13.8/8.13.8) with ESMTP id k95BlLBH091757
	for <grub-devel@gnu.org>; Thu, 5 Oct 2006 13:47:22 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4523A766.5010808@raulete.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 05 Oct 2006 13:55:33 +0200
In-Reply-To: <4523A766.5010808@raulete.net> (adrian15@raulete.net's message of
	"Wed, 04 Oct 2006 14:21:58 +0200")
Message-ID: <87k63frn7u.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: grub2 file browser draft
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
X-List-Received-Date: Thu, 05 Oct 2006 11:47:36 -0000

adrian15 <adrian15@raulete.net> writes:

Hi Adrian,

> Marco Gerards you asked me the other day about scripting. If there was
> something missing or any other thing that he could do.
>
> This draft about a grub2 file draft can help him thinking about how
> powerful is his scripting or not.

Some of these things are possible (like using variables, etc).  Other
things are not possible yet.  One of the most import (at least for
you!) missing constructs is the `for' which can be used to iterate
over files in bash.

I noticed you mention hda1 here, which is a Linux device name.  I have
explained you before it is technically not possible to translate GRUB
device names to Linux device names.  I wish it was possible, but
unfortunately it currently isn't because the BIOS is used to access
harddisks.

Here are some things I would like to work on:

- Error handling.  It should become very clear how errors are dealt
  with from scripts.

- The `for' loop.  This is useful in some cases, for example to
  automatically include files, to generate menu entries, etc, etc.

- Generating menu entries.  My plan is to make it possible to create
  templates over which you can iterate.  I will explain this another
  time in detail.

- Completing/rewriting the test command (which I almost finished, btw).

- Documentation.  This is the most important thing that is currently
  lacking.  I will soon write a document that describes the current
  functionality and the functionality I plan to implement.  This is
  important for people who like to test all this, but more
  importantly: it gives fellow developers the chance to influence what
  I am doing, criticize it and to take part in the discussion about
  the syntax.

- Adding random features and bug fixing.

The documentation will come within a few weeks (or days, who
knows...).  It's important to me and other people that these features
can and will be discussed.

--
Marco



