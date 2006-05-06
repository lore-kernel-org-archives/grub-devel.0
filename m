Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FcO1V-0002Gv-00
	for mharc-grub-devel@gnu.org; Sat, 06 May 2006 10:44:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FcO1S-0002FD-BB
	for grub-devel@gnu.org; Sat, 06 May 2006 10:44:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FcO1Q-0002EB-BR
	for grub-devel@gnu.org; Sat, 06 May 2006 10:44:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FcO1Q-0002E1-5N
	for grub-devel@gnu.org; Sat, 06 May 2006 10:44:40 -0400
Received: from [194.109.24.27] (helo=smtp-vbr7.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FcO1o-0005ux-Ch
	for grub-devel@gnu.org; Sat, 06 May 2006 10:45:04 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr7.xs4all.nl (8.13.6/8.13.6) with ESMTP id k46EiU0v081266
	for <grub-devel@gnu.org>; Sat, 6 May 2006 16:44:36 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <445CA646.7010704@imperial.ac.uk>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sat, 06 May 2006 16:46:38 +0200
In-Reply-To: <445CA646.7010704@imperial.ac.uk> (vincent guffens's message of
	"Sat, 06 May 2006 14:36:06 +0100")
Message-ID: <87ejz7b48h.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: pci support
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
X-List-Received-Date: Sat, 06 May 2006 14:44:43 -0000

vincent guffens <v.guffens@imperial.ac.uk> writes:

Hi Vincent,

> I was wondering if there was still an interest in pci support as
> discussed previously. That is a general interface exported by a module
> such as

Yes, that will make it possible to implement all kinds of drivers and
make something like lspci possible.

Sorry I still didn't start working on the networking stuff as planned.
Scripting and other stuff occupies me longer than I originally
expected. :)

--
Marco



