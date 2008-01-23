Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHbZa-0003n0-Bk
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 04:07:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHbZX-0003kU-IO
	for grub-devel@gnu.org; Wed, 23 Jan 2008 04:07:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHbZV-0003i2-Ax
	for grub-devel@gnu.org; Wed, 23 Jan 2008 04:07:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHbZU-0003hP-KQ
	for grub-devel@gnu.org; Wed, 23 Jan 2008 04:07:00 -0500
Received: from smtp-vbr1.xs4all.nl ([194.109.24.21])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JHbZS-0005jy-S5
	for grub-devel@gnu.org; Wed, 23 Jan 2008 04:07:00 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr1.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0N96qub023671;
	Wed, 23 Jan 2008 10:06:57 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080121013836.GA8887@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 23 Jan 2008 10:08:08 +0100
In-Reply-To: <20080121013836.GA8887@thorin> (Robert Millan's message of "Mon, 
	21 Jan 2008 02:38:36 +0100")
Message-ID: <87lk6gsydj.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Cc: Torsten Duwe <duwe@lst.de>
Subject: Re: [PATCH] enable multiboot2 loader on i386-ieee1275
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
X-List-Received-Date: Wed, 23 Jan 2008 09:07:04 -0000

Robert Millan <rmh@aybabtu.com> writes:

> This makes multiboot2 work on i386-ieee1275.  Tested both with elf32 and
> elf64 images.

It looks ok to me.

> In case of elf32 OFW images, they won't work because EAX is used for multiboot
> information and can't hold the needed pointer to OFW callback interface.  See
> the comment I added to the draft:
>
>   http://grub.enbug.org/MultibootDraft#head-84d7c3521d0235f08f7fffaf35e2d06ced2f0a68

Can't you use a tag for the pointer?

--
Marco



