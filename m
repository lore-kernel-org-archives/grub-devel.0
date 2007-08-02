Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IGe1h-0002rI-0r
	for mharc-grub-devel@gnu.org; Thu, 02 Aug 2007 12:59:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IGe1e-0002qt-U2
	for grub-devel@gnu.org; Thu, 02 Aug 2007 12:59:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IGe1d-0002qh-OF
	for grub-devel@gnu.org; Thu, 02 Aug 2007 12:59:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IGe1d-0002qe-JZ
	for grub-devel@gnu.org; Thu, 02 Aug 2007 12:59:49 -0400
Received: from smtp-vbr9.xs4all.nl ([194.109.24.29])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1IGe1d-0006RQ-2c
	for grub-devel@gnu.org; Thu, 02 Aug 2007 12:59:49 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr9.xs4all.nl (8.13.8/8.13.8) with ESMTP id l72Gxiqp076969
	for <grub-devel@gnu.org>; Thu, 2 Aug 2007 18:59:45 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980707311310k402a851ew9e5aac020a473ee3@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 02 Aug 2007 19:01:47 +0200
In-Reply-To: <ca0f59980707311310k402a851ew9e5aac020a473ee3@mail.gmail.com>
	(bean123ch@gmail.com's message of "Wed, 1 Aug 2007 04:10:44 +0800")
Message-ID: <871welan0k.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-Detected-Kernel: FreeBSD 4.6-4.9
Subject: Re: NTFS file system driver (update 4)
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
X-List-Received-Date: Thu, 02 Aug 2007 16:59:51 -0000

Bean <bean123ch@gmail.com> writes:

Hi,

> I improve the driver a little bit. Now it uses grub_fshelp_read_file
> to read uncompressed files. I also disable the hook when reading
> compressed files, because disk layout doesn't make much sense for
> compressed data.

You didn't fix some issues I mentioned in my first review:

- You use u16at, etc. Can you please replace those by the matching
  functions like grub_le_to_cpu16, etc?
- You have unclear errors like "B2". Can you improve those so I know
  what went wrong if I get such error?
- Clean up the list of include files

Please send in attachments inline, that will make it easier to look at
and comment.

Other than these issues I see no reason why this patch can't be
committed.  Can you please take care of this?  Especially in the vague
error case I have no idea how I can improve this.

--
Marco




