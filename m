Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D9ozj-0004hS-Ox
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2005 13:36:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D9ozi-0004hF-1a
	for grub-devel@gnu.org; Fri, 11 Mar 2005 13:36:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D9ozg-0004gr-C7
	for grub-devel@gnu.org; Fri, 11 Mar 2005 13:36:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D9ozg-0004gX-8T
	for grub-devel@gnu.org; Fri, 11 Mar 2005 13:36:16 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D9okp-0005UC-An
	for grub-devel@gnu.org; Fri, 11 Mar 2005 13:20:55 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 6B1BC9904
	for <grub-devel@gnu.org>; Fri, 11 Mar 2005 19:20:53 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 09882-09 for <grub-devel@gnu.org>;
	Fri, 11 Mar 2005 19:20:49 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id BBD4299A1
	for <grub-devel@gnu.org>; Fri, 11 Mar 2005 19:20:49 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id AE2FCC04B
	for <grub-devel@gnu.org>; Fri, 11 Mar 2005 19:20:43 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200503101935.08626.tobias.wollgam@materna.de>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 11 Mar 2005 19:20:34 +0100
In-Reply-To: <200503101935.08626.tobias.wollgam@materna.de> (Tobias
	Wollgam's message of "Thu, 10 Mar 2005 19:35:08 +0100")
Message-ID: <8764zyqc25.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Questions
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
X-List-Received-Date: Fri, 11 Mar 2005 18:36:18 -0000

Tobias Wollgam <tobias.wollgam@materna.de> writes:

> Hi.
>
> If I google for grub2 I find some places where it seams that grub2 is 
> used in distributions like Fedora and SuSE. Could this be true?

It sounds like someone is really confused or just called the hacked
GRUB they distribute GRUB 2.

> If I build the current cvs version of grub2 I got some pxe stuff. Does 
> it work? How can I test it?

It can be used to load the core image using pxe.  If your BIOS is
capable of PXE you should be able to use this coreimage as it is
described in the README I think by using pxeboot.img instead of
boot.img.

--
Marco



