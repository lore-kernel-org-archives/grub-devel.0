Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BaEm0-00012q-8X
	for mharc-grub-devel@gnu.org; Tue, 15 Jun 2004 10:18:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BaElu-0000z2-S8
	for grub-devel@gnu.org; Tue, 15 Jun 2004 10:18:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BaElq-0000sm-Im
	for grub-devel@gnu.org; Tue, 15 Jun 2004 10:18:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BaElq-0000re-4J
	for grub-devel@gnu.org; Tue, 15 Jun 2004 10:18:38 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BaEkJ-00043m-1U
	for grub-devel@gnu.org; Tue, 15 Jun 2004 10:17:03 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 4B0B28FCF
	for <grub-devel@gnu.org>; Tue, 15 Jun 2004 16:17:02 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 12488-03 for <grub-devel@gnu.org>;
	Tue, 15 Jun 2004 16:16:58 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 3FE93905D
	for <grub-devel@gnu.org>; Tue, 15 Jun 2004 16:16:25 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 98FF2C045
	for <grub-devel@gnu.org>; Tue, 15 Jun 2004 15:16:23 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: grub-devel@gnu.org
References: <20040615113103.GA4639@artax.karlin.mff.cuni.cz>
	<20040615113923.GA5398@artax.karlin.mff.cuni.cz>
	<20040615134517.GA19541@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 15 Jun 2004 16:16:26 +0200
In-Reply-To: <20040615134517.GA19541@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Tue, 15 Jun 2004 15:45:17 +0200")
Message-ID: <87r7sgvrd1.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: normal/cmdline bug & patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Tue, 15 Jun 2004 14:18:44 -0000

ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr) writes:

> I missed there, that hist_end is _not_ the last entry, but it is by one
> after it. So here is final version of patch:

Thanks a lot for your patch.

Hopefully I can have a look at all new patches this evening.  Same for
the filesystem work we talked about.

Can you please write a changelog entry for your patch next time?  You
can find some information on how to do that on:

http://www.gnu.org/prep/standards_40.html#SEC40

Thanks,
Marco



