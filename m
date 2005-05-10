Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVZYz-00078Z-5K
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 14:34:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVZSb-0004g7-4v
	for grub-devel@gnu.org; Tue, 10 May 2005 14:28:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVZSR-0004dQ-Qw
	for grub-devel@gnu.org; Tue, 10 May 2005 14:27:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVZSP-0004SB-DS
	for grub-devel@gnu.org; Tue, 10 May 2005 14:27:49 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVZQG-0005lt-So
	for grub-devel@gnu.org; Tue, 10 May 2005 14:25:37 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 3A5D5A2DA
	for <grub-devel@gnu.org>; Tue, 10 May 2005 20:16:19 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 17893-07 for <grub-devel@gnu.org>;
	Tue, 10 May 2005 20:16:18 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id AF954A059
	for <grub-devel@gnu.org>; Tue, 10 May 2005 20:16:12 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 820FFC048
	for <grub-devel@gnu.org>; Tue, 10 May 2005 20:16:12 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050509050526.GA18510@miracle>
	<1115748344.3528.22.camel@enki.eridu>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 10 May 2005 20:16:13 +0200
In-Reply-To: <1115748344.3528.22.camel@enki.eridu> (Paul Nasrat's message of
	"Tue, 10 May 2005 14:05:44 -0400")
Message-ID: <87psvzosk2.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: non boot-device was Re: [ppc] [patch] set environment from
 commandline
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
X-List-Received-Date: Tue, 10 May 2005 18:34:35 -0000

Paul Nasrat <pnasrat@redhat.com> writes:

> 0 > boot hd:2,\grubof.modules load-size=2e220 adler32=e04b6e6d

What are load-size and adler32 used for?  Don't you need a `;' here?

> Loading ELF
> method <color!> not found; ihandle=ffbc6f80 phandle=ff848300 method
> <color!> not found; ihandle=ffbc6f80 phandle=ff848300 method <color!>
> not found; ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> ihandle=ffbc6f80 phandle=ff848300
> Welcome to GRUB!

What kind of box are you using?  Which modules are added to
grub.modules?

Thanks,
Marco



