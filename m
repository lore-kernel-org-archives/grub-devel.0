Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CE2dx-0001Mp-EO
	for mharc-grub-devel@gnu.org; Sun, 03 Oct 2004 05:27:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CE2dv-0001Mj-Sj
	for grub-devel@gnu.org; Sun, 03 Oct 2004 05:27:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CE2dv-0001MW-77
	for grub-devel@gnu.org; Sun, 03 Oct 2004 05:26:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CE2dv-0001MT-02
	for grub-devel@gnu.org; Sun, 03 Oct 2004 05:26:59 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CE2XL-0007Km-GJ
	for grub-devel@gnu.org; Sun, 03 Oct 2004 05:20:11 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 5C42C8D64
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 11:19:25 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 14794-06 for <grub-devel@gnu.org>;
	Sun,  3 Oct 2004 11:19:24 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id EDA458D1D
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 11:19:23 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id AFAE6C045
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 11:19:23 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <EC0C498B-0727-11D9-9BF3-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 03 Oct 2004 09:19:35 +0000
In-Reply-To: <EC0C498B-0727-11D9-9BF3-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Wed, 15 Sep 2004 10:00:02 -0500")
Message-ID: <87sm8wf9aw.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] claim/release prototypes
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
X-List-Received-Date: Sun, 03 Oct 2004 09:27:00 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I noticed that all the callers of grub_ieee1275_claim/release had to
> unnaturally cast arguments to void *. The arguments in fact are not
> void *; they are addresses.

Committed.

--
Marco



