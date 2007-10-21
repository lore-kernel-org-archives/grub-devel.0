Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IjYVd-0006cw-B8
	for mharc-grub-devel@gnu.org; Sun, 21 Oct 2007 06:58:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IjYVb-0006bK-9O
	for grub-devel@gnu.org; Sun, 21 Oct 2007 06:58:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IjYVZ-0006YL-8a
	for grub-devel@gnu.org; Sun, 21 Oct 2007 06:58:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IjYVY-0006Xu-U9
	for grub-devel@gnu.org; Sun, 21 Oct 2007 06:58:12 -0400
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1IjXzo-0001XU-Ip
	for grub-devel@gnu.org; Sun, 21 Oct 2007 06:25:25 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id l9LAPNuC001773
	for <grub-devel@gnu.org>; Sun, 21 Oct 2007 12:25:23 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20071019223533.GA29164@thorin> <4719B02C.8080405@nic.fi>
	<20071020192608.GA6128@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 21 Oct 2007 12:26:40 +0200
In-Reply-To: <20071020192608.GA6128@thorin> (Robert Millan's message of "Sat, 
	20 Oct 2007 21:26:08 +0200")
Message-ID: <876410rcf3.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: status of VGA terminal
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
X-List-Received-Date: Sun, 21 Oct 2007 10:58:15 -0000

Robert Millan <rmh@aybabtu.com> writes:

[...]

> Ok, when I have some time I'll try making it a video driver then.
>
> In the meantime, should we remove it from CVS ?  It will have to be removed
> anyway since video drivers don't belong in term/.

Please do not remove it before the video driver has been committed.

--
Marco



