Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7FHT-00054E-Sh
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 11:31:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7FHS-00053n-1Z
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:31:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7FHQ-00053b-IU
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:31:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7FHQ-00053Y-Gd
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:31:40 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7FBf-000465-2Q
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:25:43 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 679BC9A1C
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:22:01 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 03726-08 for <grub-devel@gnu.org>;
	Tue, 14 Sep 2004 17:21:59 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id D449A9A18
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:21:59 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 95EFAC048
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:21:59 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <29337B5F-05EB-11D9-8F77-000A95A0560C@penguinppc.org>
	<200409141104.09818.okuji@enbug.org>
	<1095162633.4146db09ac148@webmail.han.nl>
	<200409141454.25590.okuji@enbug.org>
	<A838B122-065F-11D9-981C-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 14 Sep 2004 15:22:01 +0000
In-Reply-To: <A838B122-065F-11D9-981C-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 14 Sep 2004 10:06:29 -0500")
Message-ID: <873c1kri3q.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] add "enter" command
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
X-List-Received-Date: Tue, 14 Sep 2004 15:31:42 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> "reboot" and "halt" will also be implemented as commands that call
> Open Firmware, but since the user wouldn't see that I think it would
> be ok to name the "enter" command "openfirmware".
>
> On the other hand is such a thing possible under e.g. EFI firmware?
> Perhaps we should name it a more generic "firmware", just as "reboot"
> can be expected to work across architectures (if we were naming things
> OF-style we would call that "reset-all").

How about just suspend like I said?  That does not imply we are really
using firmware?  It could be possible GRUB is just a program on some
systems.  What I want to say is that we do not know the environments
that would be used and make it really generic.

Thanks,
Marco



