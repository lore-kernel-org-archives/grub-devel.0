Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BtCse-0000Qq-Jj
	for mharc-grub-devel@gnu.org; Fri, 06 Aug 2004 18:08:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BtCsd-0000Qf-5Q
	for grub-devel@gnu.org; Fri, 06 Aug 2004 18:08:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BtCsb-0000QM-Gw
	for grub-devel@gnu.org; Fri, 06 Aug 2004 18:08:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BtCsb-0000QC-Dz
	for grub-devel@gnu.org; Fri, 06 Aug 2004 18:08:01 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BtCow-000465-T7
	for grub-devel@gnu.org; Fri, 06 Aug 2004 18:04:15 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 8F35D8B95
	for <grub-devel@gnu.org>; Fri,  6 Aug 2004 23:56:22 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 11262-09 for <grub-devel@gnu.org>;
	Fri,  6 Aug 2004 23:56:21 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 3CF9F80A5
	for <grub-devel@gnu.org>; Fri,  6 Aug 2004 23:56:21 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id D55E4C045
	for <grub-devel@gnu.org>; Fri,  6 Aug 2004 22:56:23 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1091828001.2633.15.camel@kars.perseus.home>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 06 Aug 2004 23:56:43 +0200
In-Reply-To: <1091828001.2633.15.camel@kars.perseus.home> (Kars de Jong's
	message of "Fri, 06 Aug 2004 23:33:21 +0200")
Message-ID: <87fz707wx0.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Compiler version requirement wrong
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
X-List-Received-Date: Fri, 06 Aug 2004 22:08:03 -0000

Kars de Jong <jongk@linux-m68k.org> writes:

> The problem lies at line 135. No idea how to solve it though, other
> than naming the union.

Ok, that would be my fault.  I will fix that real soon.

--
Marco



