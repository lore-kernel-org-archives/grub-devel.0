Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXOBo-00064Z-GX
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2005 14:22:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXOBn-00064U-7v
	for grub-devel@gnu.org; Wed, 02 Nov 2005 14:22:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXOBm-00064I-J9
	for grub-devel@gnu.org; Wed, 02 Nov 2005 14:22:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXOBm-00064F-GJ
	for grub-devel@gnu.org; Wed, 02 Nov 2005 14:22:26 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EXOBm-0006Mz-Dn
	for grub-devel@gnu.org; Wed, 02 Nov 2005 14:22:26 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id DBDA58AB4
	for <grub-devel@gnu.org>; Wed,  2 Nov 2005 20:22:24 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 31451-06 for <grub-devel@gnu.org>;
	Wed,  2 Nov 2005 20:22:24 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 334148958
	for <grub-devel@gnu.org>; Wed,  2 Nov 2005 20:22:24 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id E769AC046
	for <grub-devel@gnu.org>; Wed,  2 Nov 2005 20:22:23 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87acgmhpp1.fsf@student.han.nl>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 02 Nov 2005 20:22:28 +0100
In-Reply-To: <87acgmhpp1.fsf@student.han.nl> (Marco Gerards's message of "Wed,
	02 Nov 2005 19:25:46 +0100")
Message-ID: <873bmehn2j.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Bison error handling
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
X-List-Received-Date: Wed, 02 Nov 2005 19:22:27 -0000

Marco Gerards <metgerards@student.han.nl> writes:

> The main problem is in case of a syntax error.  In that case all of
> the state should be released (free all memory structures).  But I have
> no idea how to do that;  yyparse just returns an error.  I need a way
> to make bison return a valid structure so I can check if parsing
> failed and release all of the memory.

Because the bash people were not able to solve this problem (bash
leaks memory when a syntax error occurs!), I think I should assume I
can't either.  So I just use my other solution for now. :-)

--
Marco



