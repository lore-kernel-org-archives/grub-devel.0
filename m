Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Crdou-0004fF-Cd
	for mharc-grub-devel@gnu.org; Thu, 20 Jan 2005 10:02:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Crdor-0004dS-IS
	for grub-devel@gnu.org; Thu, 20 Jan 2005 10:01:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CrdoJ-0004EP-1U
	for grub-devel@gnu.org; Thu, 20 Jan 2005 10:01:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CrdoI-00043H-B5
	for grub-devel@gnu.org; Thu, 20 Jan 2005 10:01:22 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CrdS7-0004Cf-9B
	for grub-devel@gnu.org; Thu, 20 Jan 2005 09:38:27 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 5699A9DA5
	for <grub-devel@gnu.org>; Thu, 20 Jan 2005 15:36:21 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 19550-07 for <grub-devel@gnu.org>;
	Thu, 20 Jan 2005 15:36:19 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 635C99D70
	for <grub-devel@gnu.org>; Thu, 20 Jan 2005 15:36:19 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 2B78AC048
	for <grub-devel@gnu.org>; Thu, 20 Jan 2005 15:36:19 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <41BEC01B.9020709@yahoo.fr> <200412191622.00337.okuji@enbug.org>
	<41C5F65C.4080809@yahoo.fr> <41C5F963.8010908@yahoo.fr>
	<41DFFB5A.4080909@yahoo.fr>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 20 Jan 2005 14:36:05 +0000
In-Reply-To: <41DFFB5A.4080909@yahoo.fr> (Vincent Pelletier's message of
	"Sat, 08 Jan 2005 16:25:14 +0100")
Message-ID: <878y6ouq0a.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [PATCH v2] grub2 menu : freeze while initial drawing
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
X-List-Received-Date: Thu, 20 Jan 2005 15:01:58 -0000

Vincent Pelletier <subdino2004@yahoo.fr> writes:

> Updated Changelog entry:
> 2005-01-08  Vincent Pelletier  <subdino2004@yahoo.fr>
>
> ~    * normal/menu.c: Corrected TERM_TOP_BORDER_Y.
> ~    (draw_border): Replaced "while" loop by "for" loop. Number of lines
> ~    in rectangle consistent with number of lines displayed in
> ~    print_entries. Added a margin below the rectangle.
> ~    (print_entry): Entry fits the rectangle client width.
> ~    (print_entries): Scroll arrows displayed next to right border.
>
> I'm not sure about how the scroll arrows should look like (whether they
> should stick to the right border of the rectangle, be on the border or
> or have an empty char between the border and the arrow). Please correct
> my patch if I'm wrong - I've chosen the first.

It all looks fine to me.  Okuji, can you please comment on this patch
if it is wrong?  Otherwise I will check it in on Wednesday.

Thanks,
Marco



