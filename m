Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1ClEkj-0007e1-I2
	for mharc-grub-devel@gnu.org; Sun, 02 Jan 2005 18:03:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1ClEkf-0007bz-LS
	for grub-devel@gnu.org; Sun, 02 Jan 2005 18:03:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1ClEke-0007Zz-36
	for grub-devel@gnu.org; Sun, 02 Jan 2005 18:03:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1ClEkd-0007ZL-QY
	for grub-devel@gnu.org; Sun, 02 Jan 2005 18:03:07 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ClEYL-0000pJ-Qu
	for grub-devel@gnu.org; Sun, 02 Jan 2005 17:50:26 -0500
Received: from vscan-ca.han.nl (mars.han.nl [145.74.129.116])
	by mail-cn.han.nl (Postfix) with ESMTP id AE4989570
	for <grub-devel@gnu.org>; Sun,  2 Jan 2005 23:46:31 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.51])
	by vscan-ca.han.nl (mars.han.nl [145.74.129.116]) (amavisd-new,
	port 10024) with LMTP id 07138-01-3 for <grub-devel@gnu.org>;
	Sun,  2 Jan 2005 23:46:28 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id BAB9C92B6
	for <grub-devel@gnu.org>; Sun,  2 Jan 2005 23:46:28 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 86F73C057
	for <grub-devel@gnu.org>; Sun,  2 Jan 2005 23:46:28 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050102190204.GA27325@miracle> <87ekh3r17y.fsf@marco.marco-g.com>
	<F584CEB0-5D0C-11D9-96F9-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 02 Jan 2005 22:45:57 +0000
In-Reply-To: <F584CEB0-5D0C-11D9-96F9-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Sun, 2 Jan 2005 16:23:42 -0600")
Message-ID: <87acrrqwka.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-ca.han.nl
Subject: Re: grub-mkimage and module loading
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
X-List-Received-Date: Sun, 02 Jan 2005 23:03:10 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I suggested the same thing. But I'd really rather have someone who
> understands the PC side to make such changes. I don't have the
> equipment or the interest to rework the PC code. This patch has almost
> no impact on the PC side; sharing the code will be more invasive.

Ok. I can do that, no problem.  In that case, please don't move the
function out of kern/main.c but just write the PPC parts.  In that
case breaking the PC port is not a problem because I will immediately
start fixing.  I can apply the patches short after each other so there
will not be any problem.

>> Anyway, I'd prefer this to work the same on every machine and this
>> code to be shared.
>
> I understand. I will see what I can do.

Leave that to me as well if that is more comfortable for you.

>> I assume you will make a changelog entry when the patch is more or
>> less ok?  It's easier to review a patch using a changelog entry.
>
> Yes, but there was no sense in me making a changelog description when
> the patch was just going to be ripped apart anyways. :)

LOL!

Thanks,
Marco



