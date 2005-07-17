Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DuFiu-0001gz-9p
	for mharc-grub-devel@gnu.org; Sun, 17 Jul 2005 16:26:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DuFio-0001e5-Rh
	for grub-devel@gnu.org; Sun, 17 Jul 2005 16:26:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DuFih-0001aJ-Si
	for grub-devel@gnu.org; Sun, 17 Jul 2005 16:26:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DuFih-0001a1-HA
	for grub-devel@gnu.org; Sun, 17 Jul 2005 16:26:39 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DuFoU-00070o-3w
	for grub-devel@gnu.org; Sun, 17 Jul 2005 16:32:38 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 90CEC843E
	for <grub-devel@gnu.org>; Sun, 17 Jul 2005 22:23:31 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 23614-06 for <grub-devel@gnu.org>;
	Sun, 17 Jul 2005 21:30:34 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 4F5C183BB
	for <grub-devel@gnu.org>; Sun, 17 Jul 2005 22:23:27 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 1DD99C045
	for <grub-devel@gnu.org>; Sun, 17 Jul 2005 22:23:27 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200507171739.31922.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 17 Jul 2005 22:23:38 +0200
In-Reply-To: <200507171739.31922.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 17 Jul 2005 17:39:31 +0200")
Message-ID: <87d5phdvw5.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: release planning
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
X-List-Received-Date: Sun, 17 Jul 2005 20:26:49 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

Hi Okuji,

> If there is no objection, I'd like to release the first version of GRUB 2 for 
> developers at the beginning of August, whatever status it is in. At the 
> moment, I'm devoting myself into bugfixes and incorporation of workarounds 
> from GRUB Legacy. I'm also going to implement a simple installer for 
> GNU/Linux within this month.

It's very nice that you are working this hard now.  It is really nice
to see someone is working on the PC specific code again.  I am looking
forwards to the release.  It would be nice if we could get a
kerneltrap article, it could attract more developers. :)

> After that, I'd like to keep releasing new versions constantly. Hopefully, one 
> per two or three months. The version numbers will be 1.9x, until we make GRUB 
> 2 stable enough on PC.

Ok, fine for me.

> Currently, I believe that PC support is the priority, because people just 
> stick to GRUB Legacy, and do not take part in GRUB 2. I won't push my opinion 
> to others, but I wish others attach importance to the PC support and/or the 
> generic part as well.

Right.  I assume things remain like they are?  For me PC support is
very important, although I work more on PPC support.  Please tell us
when you think there is a problem for the PC support caused by another
port.

> As I guess contributors in GRUB do not like to be specified what they should 
> do, I'm not going to specify milestones for release management.

No, that would not be wise.  But having a good prioritized TODO list
is important and people pick up the TODO items quite well.

Thanks,
Marco



