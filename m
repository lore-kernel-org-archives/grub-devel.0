Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJqSi-0002Tc-M5
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 06:11:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJqSc-0002LG-CD
	for grub-devel@gnu.org; Fri, 08 Apr 2005 06:11:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJqSV-0002IT-Qc
	for grub-devel@gnu.org; Fri, 08 Apr 2005 06:11:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJqSU-0001zu-GP
	for grub-devel@gnu.org; Fri, 08 Apr 2005 06:11:27 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DJqiJ-0001zA-9I
	for grub-devel@gnu.org; Fri, 08 Apr 2005 06:27:47 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id BF35F8F76
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 12:21:59 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 10434-01 for <grub-devel@gnu.org>;
	Fri,  8 Apr 2005 12:21:57 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id D6C488C66
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 12:21:57 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id A1D2DC047
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 12:21:57 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050407214610.GF5211@schottelius.org>
	<a17d9b7003484414a0e52fc2e84f847f@penguinppc.org>
	<20050408100102.GC23464@schottelius.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 08 Apr 2005 12:21:58 +0200
In-Reply-To: <20050408100102.GC23464@schottelius.org>
	(nico-linux-grub@schottelius.org's
	message of "Fri, 8 Apr 2005 12:01:02 +0200")
Message-ID: <87k6ndo9fd.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [BUG+Experiences] grub2 on ppc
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
X-List-Received-Date: Fri, 08 Apr 2005 10:11:38 -0000

Nico -telmich- Schottelius <nico-linux-grub@schottelius.org> writes:

> But what you describe is different from what I mean:
> I simply mean grub does _not_ cleanup the screen before it prints,
> so partly the old message from yaboot's first stage is still there.

This is only the case when using rescue mode, right?  IIRC normal code
clears the screen before showing the welcome message.

--
Marco



