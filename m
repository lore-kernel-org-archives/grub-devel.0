Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IhKqJ-00039C-RT
	for mharc-grub-devel@gnu.org; Mon, 15 Oct 2007 03:58:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IhKqH-00036z-9C
	for grub-devel@gnu.org; Mon, 15 Oct 2007 03:58:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IhKqF-00035P-Cm
	for grub-devel@gnu.org; Mon, 15 Oct 2007 03:58:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IhKqF-00035K-5h
	for grub-devel@gnu.org; Mon, 15 Oct 2007 03:58:23 -0400
Received: from smtp-vbr14.xs4all.nl ([194.109.24.34])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1IhKqE-0004x3-J7
	for grub-devel@gnu.org; Mon, 15 Oct 2007 03:58:22 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr14.xs4all.nl (8.13.8/8.13.8) with ESMTP id l9F7wI23086638
	for <grub-devel@gnu.org>; Mon, 15 Oct 2007 09:58:18 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20071005095948.GA27825@thorin> <20071005123008.GA3916@thorin>
	<20071006201644.GA8454@thorin> <20071014154911.GA23357@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 15 Oct 2007 09:59:19 +0200
In-Reply-To: <20071014154911.GA23357@thorin> (Robert Millan's message of "Sun, 
	14 Oct 2007 17:49:11 +0200")
Message-ID: <878x64u7u0.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] do not require that device is a partition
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
X-List-Received-Date: Mon, 15 Oct 2007 07:58:25 -0000

Robert Millan <rmh@aybabtu.com> writes:

> New patch after IRC discussion with Marco.  code + ChangeLog should be
> self-explanatory.
>
> -- 
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call, if you are unable to speak?
> (as seen on /.)
>
> 2007-10-14  Robert Millan  <rmh@aybabtu.com>
>
> 	* normal/misc.c (grub_normal_print_device_info): Do not probe for
> 	filesystem when dev->disk is unset.
> 	Do probe for filesystem even when dev->disk->has_partitions is set.
> 	In case a filesystem is found, always report it.
> 	In case it isn't, if dev->disk->has_partitions is set, report that
> 	a partition table was found instead of reporting that no filesystem
> 	could be identified.


"Do not probe for filesystem when dev->disk is unset."

This was already the case, right?  So perhaps this line should be removed?

Feel free to commit it.

--
Marco



