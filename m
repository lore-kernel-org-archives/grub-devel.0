Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BaKhB-00025i-3W
	for mharc-grub-devel@gnu.org; Tue, 15 Jun 2004 16:38:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BaKh9-000240-Qf
	for grub-devel@gnu.org; Tue, 15 Jun 2004 16:38:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BaKh8-00021x-Ae
	for grub-devel@gnu.org; Tue, 15 Jun 2004 16:38:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BaKh7-00021q-Pv
	for grub-devel@gnu.org; Tue, 15 Jun 2004 16:38:10 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BaKg0-0000NN-RR
	for grub-devel@gnu.org; Tue, 15 Jun 2004 16:37:01 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 520DE86FB
	for <grub-devel@gnu.org>; Tue, 15 Jun 2004 22:36:50 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 01017-01 for <grub-devel@gnu.org>;
	Tue, 15 Jun 2004 22:36:49 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id E62398437
	for <grub-devel@gnu.org>; Tue, 15 Jun 2004 22:36:48 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 5F0F8C050
	for <grub-devel@gnu.org>; Tue, 15 Jun 2004 21:36:47 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040615113103.GA4639@artax.karlin.mff.cuni.cz>
	<20040615113923.GA5398@artax.karlin.mff.cuni.cz>
	<20040615134517.GA19541@artax.karlin.mff.cuni.cz>
	<87r7sgvrd1.fsf@marco.marco-g.com>
	<20040615162213.GA1760@artax.karlin.mff.cuni.cz>
	<20040615180341.GA11591@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 15 Jun 2004 22:36:48 +0200
In-Reply-To: <20040615180341.GA11591@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Tue, 15 Jun 2004 20:03:41 +0200")
Message-ID: <87brjkh82n.fsf@marco.marco-g.com>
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
X-List-Received-Date: Tue, 15 Jun 2004 20:38:12 -0000

ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr) writes:

> Oh sorry, another bug found. I will wait at least one hour before
> submitting any patch, so I won't post too many messages.

[...]

The patch looks ok to me.  Unfortunately I can't apply it, patch
rejects the patch.

Perhaps this is a problem with my mailclient, or Thomas' mailclient
screwed things up... Can someone else test this?

Okuji, is it ok for you to apply this patch (and the other bugfixes
Tomas sent in)?

--
Marco



