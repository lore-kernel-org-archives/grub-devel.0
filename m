Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FAnbB-0005jb-DX
	for mharc-grub-devel@gnu.org; Sun, 19 Feb 2006 07:23:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FAnb7-0005ip-VF
	for grub-devel@gnu.org; Sun, 19 Feb 2006 07:23:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FAnb5-0005i9-5C
	for grub-devel@gnu.org; Sun, 19 Feb 2006 07:23:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FAnb3-0005hg-Fq
	for grub-devel@gnu.org; Sun, 19 Feb 2006 07:23:25 -0500
Received: from [194.109.24.37] (helo=smtp-vbr17.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FAngq-0000An-Vn
	for grub-devel@gnu.org; Sun, 19 Feb 2006 07:29:25 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr17.xs4all.nl (8.13.3/8.13.3) with ESMTP id k1JCNN3k026820
	for <grub-devel@gnu.org>; Sun, 19 Feb 2006 13:23:24 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <43F7C9BB.5020109@internode.on.net>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sun, 19 Feb 2006 13:23:30 +0100
In-Reply-To: <43F7C9BB.5020109@internode.on.net> (philbert@internode.on.net's
	message of "Sun, 19 Feb 2006 11:58:27 +1030")
Message-ID: <874q2vwn99.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Boot an ISO on an external/internal HD partition.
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
X-List-Received-Date: Sun, 19 Feb 2006 12:23:31 -0000

Phil <philbert@internode.on.net> writes:

> Hi all,  my name's phil and i'm not a programmer - other than writing
> perl scripts to make my working day easier - but i haven't joined this
> list as a coding member.  I had an idea that i thought should go
> public to see if it was possible to do.  In short my idea is this:
>
> Have a Fat32 partition that can have a bootable ISO stored on it -
> Fat32 for Win/Linux compatibility - that can itself be booted.
> eliminating the need to burn disks and eliminating the possibility of
> read errors through dust, finger prints or misuse.

Sorry, but this unfortunately possible in a general way.  The only
thing that is possible is loading files from an ISO 9660 filesystem
that is stored in another filesystem (the situation like you
described).  But loading a file is not enough to boot an OS, the OS
just does not understand what is going on.

So if you want an OS stored on a ISO 9660 image to understand such
setup, the only option is modifying the OS.  In the case of GNU/Linux,
you might have a look at using a loopback filesystem as the root
filesystem.  How to make this possible is not in the scope of this
list.  When the kernel supports it, you can use the GRUB 2 `loopback'
command.

But because you are not a developer (as it seems) who is interested in
hacking kernels, you just have to know it is not possible.

--
Marco




