Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BVYMG-0005G3-Of
	for mharc-grub-devel@gnu.org; Wed, 02 Jun 2004 12:12:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BVYMF-0005Fy-2P
	for grub-devel@gnu.org; Wed, 02 Jun 2004 12:12:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BVYMD-0005Fm-IW
	for grub-devel@gnu.org; Wed, 02 Jun 2004 12:12:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BVYMD-0005Fj-FS
	for grub-devel@gnu.org; Wed, 02 Jun 2004 12:12:49 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BVYLU-0000HG-1Y
	for grub-devel@gnu.org; Wed, 02 Jun 2004 12:12:05 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 633369205
	for <grub-devel@gnu.org>; Wed,  2 Jun 2004 18:07:43 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 28156-05 for <grub-devel@gnu.org>;
	Wed,  2 Jun 2004 18:07:39 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C84F791F5
	for <grub-devel@gnu.org>; Wed,  2 Jun 2004 18:07:39 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id A845DC045
	for <grub-devel@gnu.org>; Wed,  2 Jun 2004 17:07:38 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: grub-devel@gnu.org
References: <20040601121704.GA4680@artax.karlin.mff.cuni.cz>
	<20040601201320.GA10705@artax.karlin.mff.cuni.cz>
	<87oeo3t38x.fsf@marco.marco-g.com>
	<20040602100915.GA1629@artax.karlin.mff.cuni.cz>
	<1086176188.40bdbbbc4d86d@webmail.han.nl>
	<20040602144303.GA2376@artax.karlin.mff.cuni.cz>
	<20040602151116.GA6309@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 02 Jun 2004 18:10:22 +0200
In-Reply-To: <20040602151116.GA6309@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Wed, 2 Jun 2004 17:11:16 +0200")
Message-ID: <871xky2b69.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: normal vs. rescue mode commands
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
X-List-Received-Date: Wed, 02 Jun 2004 16:12:51 -0000

ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr) writes:

>     - lazy - patch normal mode searching and executing command
> 	(I prefer this way)

That's the same as what I had in mind.  Personally I prefer this
solution.

Okuji, you told me a while ago that you wanted to think about this.
What is your opinion?

Thanks,
Marco



