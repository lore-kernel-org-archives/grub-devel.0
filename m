Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E3gar-0005ep-JN
	for mharc-grub-devel@gnu.org; Fri, 12 Aug 2005 16:57:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E3gao-0005dC-43
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:57:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E3gam-0005cL-Ot
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:57:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E3gam-0005cH-M6
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:57:28 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E3giP-00017P-Ax
	for grub-devel@gnu.org; Fri, 12 Aug 2005 17:05:21 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 6BA2E8AD6
	for <grub-devel@gnu.org>; Fri, 12 Aug 2005 22:50:11 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 04763-01 for <grub-devel@gnu.org>;
	Fri, 12 Aug 2005 22:50:09 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 13FA48925
	for <grub-devel@gnu.org>; Fri, 12 Aug 2005 22:50:09 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id CC0E9C045
	for <grub-devel@gnu.org>; Fri, 12 Aug 2005 22:50:08 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200508122225.56819.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 12 Aug 2005 22:50:10 +0200
In-Reply-To: <200508122225.56819.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 12 Aug 2005 22:25:56 +0200")
Message-ID: <87r7cyj2wt.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: pipe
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
X-List-Received-Date: Fri, 12 Aug 2005 20:57:31 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> Just an idea: Do you think it is useful to implement pipe in GRUB? Since GRUB 
> is a single task environment, all the output must be stored in memory 
> temporarily.

Can you give an example of a good use for a pipe?

--
Marco



