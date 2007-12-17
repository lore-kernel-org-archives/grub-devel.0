Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J4INU-0004h3-Ih
	for mharc-grub-devel@gnu.org; Mon, 17 Dec 2007 10:59:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J4INT-0004gM-0X
	for grub-devel@gnu.org; Mon, 17 Dec 2007 10:59:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J4INQ-0004fI-Ad
	for grub-devel@gnu.org; Mon, 17 Dec 2007 10:59:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J4INQ-0004f6-0f
	for grub-devel@gnu.org; Mon, 17 Dec 2007 10:59:32 -0500
Received: from smtp-vbr10.xs4all.nl ([194.109.24.30])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1J4INP-0002WT-B4
	for grub-devel@gnu.org; Mon, 17 Dec 2007 10:59:31 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr10.xs4all.nl (8.13.8/8.13.8) with ESMTP id lBHFxSxF001186
	for <grub-devel@gnu.org>; Mon, 17 Dec 2007 16:59:29 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20071216153046.GA11912@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 17 Dec 2007 17:01:42 +0100
In-Reply-To: <20071216153046.GA11912@thorin> (Robert Millan's message of "Sun, 
	16 Dec 2007 16:30:46 +0100")
Message-ID: <87prx5nwd5.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: moving ata initialisation to a command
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
X-List-Received-Date: Mon, 17 Dec 2007 15:59:35 -0000

Robert Millan <rmh@aybabtu.com> writes:

> I'd like to move ata.mod initialisation away from its _init routine and into
> a separate command.  This way it isn't a nuissance when it gets included in
> monolithic builds (such as the ones made by grub-mkrescue) and disables biosdisk
> completely.
>
> Does that sound fine?

No.  What if you put ata.mod in core.img?  You would expect your disks
will be detected and that grub.cfg will be loaded immediately.  The
user doesn't want to run a command to enable ata.mod and afterwards
load the grub.cfg manually.

A better solution, IMO, would be changing grub-mkrescue so it doesn't
load all modules.

--
Marco




