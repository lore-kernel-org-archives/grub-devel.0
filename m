Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F7Zte-0002P4-8D
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2006 10:09:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F7Zta-0002Oh-Ex
	for grub-devel@gnu.org; Fri, 10 Feb 2006 10:09:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F7ZtX-0002OF-UE
	for grub-devel@gnu.org; Fri, 10 Feb 2006 10:09:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F7ZtX-0002OC-9Q
	for grub-devel@gnu.org; Fri, 10 Feb 2006 10:09:11 -0500
Received: from [194.109.24.23] (helo=smtp-vbr3.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F7ZxK-0002an-97
	for grub-devel@gnu.org; Fri, 10 Feb 2006 10:13:06 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr3.xs4all.nl (8.13.3/8.13.3) with ESMTP id k1AF979x046415
	for <grub-devel@gnu.org>; Fri, 10 Feb 2006 16:09:07 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <7f45d9390602091448m58887886s505584aa64e58d1d@mail.gmail.com>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 10 Feb 2006 16:09:10 +0100
In-Reply-To: <7f45d9390602091448m58887886s505584aa64e58d1d@mail.gmail.com>
	(Shaun Jackman's message of "Thu, 9 Feb 2006 15:48:19 -0700")
Message-ID: <87ek2bcktl.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Using RPL to load grub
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
X-List-Received-Date: Fri, 10 Feb 2006 15:09:15 -0000

Shaun Jackman <sjackman@gmail.com> writes:

Hi Shaun,

> I have a touchscreen computer that has a RPL (remote program load)
> network boot ROM built into it. I was able to use the open source rpld
> program to load grub/stage2 and reached a grub command prompt. I was
> then able to use grub's DHCP and TFTP support to load an NFS root
> Linux kernel and net booted my touch panel with the stock network boot
> ROM. All is good.
>
> Except, I'd rather like to eliminate the interactive step at grub's
> command line, which is necessary because grub doesn't have a config
> file. So, rpld let's one place an arbitrary file into an arbitrary
> location in memory. If I were able to place the grub configuration
> file somehwere in memory where grub new to look for it, life would be
> happy indeed. Is there such a magical place?

This mailinglist is about the development of GRUB 2.  The appropriate
mailinglist for questions about GRUB Legacy is bug-grub@gnu.org.

--
Marco



