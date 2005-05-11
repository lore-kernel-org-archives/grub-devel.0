Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVkmi-00040O-3T
	for mharc-grub-devel@gnu.org; Wed, 11 May 2005 02:33:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVkmb-0003zR-SS
	for grub-devel@gnu.org; Wed, 11 May 2005 02:33:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVkmZ-0003yp-Ij
	for grub-devel@gnu.org; Wed, 11 May 2005 02:33:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVkmY-0003xt-Ox
	for grub-devel@gnu.org; Wed, 11 May 2005 02:33:23 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVkpu-0004Mt-Jh
	for grub-devel@gnu.org; Wed, 11 May 2005 02:36:50 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 1C0309F2C
	for <grub-devel@gnu.org>; Wed, 11 May 2005 08:27:00 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 10212-10 for <grub-devel@gnu.org>;
	Wed, 11 May 2005 08:26:58 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 24EED9F27
	for <grub-devel@gnu.org>; Wed, 11 May 2005 08:26:58 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id D3F1BC046
	for <grub-devel@gnu.org>; Wed, 11 May 2005 08:26:57 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050509050526.GA18510@miracle>
	<1115748344.3528.22.camel@enki.eridu> <87psvzosk2.fsf@student.han.nl>
	<1115755157.3528.40.camel@enki.eridu>
	<f435519ed79fd7210a5f895a7ddfc5c2@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 11 May 2005 08:26:57 +0200
In-Reply-To: <f435519ed79fd7210a5f895a7ddfc5c2@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 10 May 2005 18:10:22 -0500")
Message-ID: <878y2me0r2.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: console colors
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
X-List-Received-Date: Wed, 11 May 2005 06:33:28 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Actually it's funny, I didn't even realize we were using the color
> code... because I have seen no colors anywhere. Marco, does that do
> anything for you?

Colors are supported and used to draw the menu.  One of the first
things GRUB does is printing an inverted welcome text.  I assume this
triggers this problem.  It seems we need to check if colors are
supported or not.

Thanks,
Marco



