Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVZ6r-0001Jr-2f
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 14:05:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVZ6p-0001Ie-7D
	for grub-devel@gnu.org; Tue, 10 May 2005 14:05:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVZ6n-0001IF-RV
	for grub-devel@gnu.org; Tue, 10 May 2005 14:05:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVZ6n-0001I1-OI
	for grub-devel@gnu.org; Tue, 10 May 2005 14:05:29 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVZBX-0003LF-N9
	for grub-devel@gnu.org; Tue, 10 May 2005 14:10:23 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 01D549F9B
	for <grub-devel@gnu.org>; Tue, 10 May 2005 20:03:57 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 17256-08 for <grub-devel@gnu.org>;
	Tue, 10 May 2005 20:03:56 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id E85CB9FAE
	for <grub-devel@gnu.org>; Tue, 10 May 2005 20:03:55 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id A8772C048
	for <grub-devel@gnu.org>; Tue, 10 May 2005 20:03:55 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <d456a1813c95294609881feade861238@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 10 May 2005 20:03:57 +0200
In-Reply-To: <d456a1813c95294609881feade861238@penguinppc.org> (Hollis
	Blanchard's message of "Sun, 8 May 2005 22:02:06 -0500")
Message-ID: <87y8anot4i.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: PPC executable name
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
X-List-Received-Date: Tue, 10 May 2005 18:05:32 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I'd like to rename the PPC executable from "grubof" to "grub". If
> nothing else, it will avoid the question "is it grubof.cfg or
> grub.cfg?". Thoughts?

What I would prefer is _grub or so.  To make clear it is not usable
just like this.  We don't want people loading this file directly.
Adding a "_" might make it clear this is a file that is weird in a way
and users should not use it directly.  The name `grubof' is not *that*
bad either.  People do not use it directly, right?

For any arch the config file should be called grub.cfg, IMO.

Thanks,
Marco



