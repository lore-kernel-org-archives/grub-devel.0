Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FVSuD-0008AV-72
	for mharc-grub-devel@gnu.org; Mon, 17 Apr 2006 08:32:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FVSuC-0008AA-8t
	for grub-devel@gnu.org; Mon, 17 Apr 2006 08:32:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FVSuB-00089N-1U
	for grub-devel@gnu.org; Mon, 17 Apr 2006 08:32:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FVSuA-00089J-Rx
	for grub-devel@gnu.org; Mon, 17 Apr 2006 08:32:34 -0400
Received: from [194.109.24.37] (helo=smtp-vbr17.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FVSup-0002Uh-1b
	for grub-devel@gnu.org; Mon, 17 Apr 2006 08:33:15 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr17.xs4all.nl (8.13.6/8.13.6) with ESMTP id k3HCWX8N041797
	for <grub-devel@gnu.org>; Mon, 17 Apr 2006 14:32:33 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <623c45de0604162126v3b12257cl37c3ca7fb317039e@mail.gmail.com>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Mon, 17 Apr 2006 14:33:38 +0200
In-Reply-To: <623c45de0604162126v3b12257cl37c3ca7fb317039e@mail.gmail.com>
	(Glen Coates's message of "Mon, 17 Apr 2006 14:26:39 +1000")
Message-ID: <87acak755p.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: USB driver integration into GRUB2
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
X-List-Received-Date: Mon, 17 Apr 2006 12:32:36 -0000

"Glen Coates" <glen.coates@gmail.com> writes:

Hi,

> I have a laptop that does not support USB-booting from the BIOS and
> would very much like to see USB support in grub for getting around
> this restriction.  I am a developer myself, although I have little
> OS/driver experience, but could contribute here myself if the
> development effort has not gone ahead thus far.

It certainly is not easy to write USB support.  From what I have
heard, it is one of the hardest thing to support when it comes to
device drivers.

I do not know who suggested Linux drivers, but that won't be easy and
I doubt if it is possible.  For example, GRUB does not have the
required functions the drivers want to call and GRUB does not support
interrupts (neither can it, AFAIK).

So if you want to start working on USB, I suggest picking the simplest
host controller and start writing a polling driver for it.

--
Marco



