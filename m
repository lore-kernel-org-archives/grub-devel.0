Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CxkZj-00074K-0F
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2005 06:27:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CxkY3-0006MY-96
	for grub-devel@gnu.org; Sun, 06 Feb 2005 06:25:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CxkXu-0006In-2F
	for grub-devel@gnu.org; Sun, 06 Feb 2005 06:25:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CxkXt-00064K-Rj
	for grub-devel@gnu.org; Sun, 06 Feb 2005 06:25:41 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CxkBK-0001DE-Np
	for grub-devel@gnu.org; Sun, 06 Feb 2005 06:02:22 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 40098959C
	for <grub-devel@gnu.org>; Sun,  6 Feb 2005 12:02:22 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 06258-07 for <grub-devel@gnu.org>;
	Sun,  6 Feb 2005 12:02:20 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 3FF1F9141
	for <grub-devel@gnu.org>; Sun,  6 Feb 2005 12:02:20 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id EB9ACC047
	for <grub-devel@gnu.org>; Sun,  6 Feb 2005 12:02:19 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050201044708.GB3969@zulo.hadrons.org>
	<87brb03qv4.fsf@marco.marco-g.com>
	<20050205224537.GA17984@zulo.hadrons.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 06 Feb 2005 11:02:24 +0000
In-Reply-To: <20050205224537.GA17984@zulo.hadrons.org> (Guillem Jover's
	message of "Sat, 5 Feb 2005 23:45:37 +0100")
Message-ID: <878y62hry7.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: consolidate ELF header checks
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
X-List-Received-Date: Sun, 06 Feb 2005 11:27:32 -0000

Guillem Jover <guillem@hadrons.org> writes:

>> As far as I am concerned there are no other issues with this patch.
>> If someone else has problems with this patch, please tell me.
>> Otherwise I will commit it soon, if Guillem can fix these issues... :)
>
> I've fixed the error messages, the missing & and the unused size
> variable warnings.

Great!

Did you fix that warning I told you about on IRC?  Otherwise I'll do
that before I commit the patch.  Same for a few small things that need
to be fixed.

If there are no problems with this patch I will commit it on Tuesday.

Thanks,
Marco



