Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D0Pt6-000826-6L
	for mharc-grub-devel@gnu.org; Sun, 13 Feb 2005 14:58:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D0PrK-0007rS-Ve
	for grub-devel@gnu.org; Sun, 13 Feb 2005 14:56:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D0Pqt-0007gW-Qf
	for grub-devel@gnu.org; Sun, 13 Feb 2005 14:56:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D0Pqt-0007gM-OR
	for grub-devel@gnu.org; Sun, 13 Feb 2005 14:56:19 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D0Pbu-0003wg-SW
	for grub-devel@gnu.org; Sun, 13 Feb 2005 14:40:51 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 607B39902
	for <grub-devel@gnu.org>; Sun, 13 Feb 2005 20:40:50 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 08153-07 for <grub-devel@gnu.org>;
	Sun, 13 Feb 2005 20:40:48 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 885BD8FC0
	for <grub-devel@gnu.org>; Sun, 13 Feb 2005 20:40:48 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 52F83C046
	for <grub-devel@gnu.org>; Sun, 13 Feb 2005 20:40:48 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050213151851.GA4056@miracle> <87r7jktkhv.fsf@marco.marco-g.com>
	<200502131949.54146.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 13 Feb 2005 19:41:01 +0000
In-Reply-To: <200502131949.54146.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 13 Feb 2005 19:49:53 +0100")
Message-ID: <87acq8tfhu.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [patch] configfile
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
X-List-Received-Date: Sun, 13 Feb 2005 19:58:34 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Sunday 13 February 2005 18:53, Marco Gerards wrote:
>> This is the main reason I have not implemented this command yet.  To
>> me it would seem better to update the data in the already running
>> normal mode.
>
> Why? Are you afraid of memory exhaustion?

It just seems it a bit awkward to me.  I have no idea how big the
stack is on the PC and if it will cause problems.

If you think it is ok, fine for me.

Thanks,
Marco



