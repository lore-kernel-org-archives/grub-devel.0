Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CsLuV-0000aS-RB
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2005 09:06:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CsLuT-0000Zw-F4
	for grub-devel@gnu.org; Sat, 22 Jan 2005 09:06:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsLuS-0000ZQ-Ba
	for grub-devel@gnu.org; Sat, 22 Jan 2005 09:06:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsLuS-0000Z4-8p
	for grub-devel@gnu.org; Sat, 22 Jan 2005 09:06:40 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsLgz-0003C1-7P
	for grub-devel@gnu.org; Sat, 22 Jan 2005 08:52:45 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 567FBA0F1
	for <grub-devel@gnu.org>; Sat, 22 Jan 2005 14:48:30 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 12261-09 for <grub-devel@gnu.org>;
	Sat, 22 Jan 2005 14:48:28 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 61EF1A06E
	for <grub-devel@gnu.org>; Sat, 22 Jan 2005 14:48:28 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 24D75C048
	for <grub-devel@gnu.org>; Sat, 22 Jan 2005 14:48:28 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1106327030.15199.3.camel@localhost.localdomain>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 22 Jan 2005 13:48:16 +0000
In-Reply-To: <1106327030.15199.3.camel@localhost.localdomain> (Scott
	Saccone's message of "Fri, 21 Jan 2005 11:03:50 -0600")
Message-ID: <877jm57exr.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: RAM detection problem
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
X-List-Received-Date: Sat, 22 Jan 2005 14:06:41 -0000

Scott Saccone <ssaccone@link.wustl.edu> writes:

> I'm having a problem with GRUB 0.94 and was wondering if it is fixed in
> GRUB2. FC2/x86_64 (2.6.5-1.358smp) ran fine with 2GB RAM, but after
> installing another 2GB it only detects 3GB. GRUB 0.94 also only detects
> 3GB. I noticed in the source code that GRUB is using int to store
> certain quantities related to RAM. There is also a bug report at
> http://savannah.gnu.org/bugs/?func=detailitem&item_id=9954 related to
> this. Could this my problem? If GRUB has a bug, would this affect linux?
> Can I fix this by simply updating to GRUB2?

Unfortunately I don't have that much RAM to test this.  But it would
be really nice if you could test it for us and help us fixing it if it
does not work.

Thanks,
Marco



