Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CsmwW-0005wo-M5
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2005 13:58:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CsmwU-0005w9-KQ
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:58:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsmwS-0005vS-Tx
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:58:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsmwS-0005up-Q5
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:58:32 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Csmip-0002vD-HB
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:44:27 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 450E1A100
	for <grub-devel@gnu.org>; Sun, 23 Jan 2005 19:39:23 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 16965-05 for <grub-devel@gnu.org>;
	Sun, 23 Jan 2005 19:39:21 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 5D93CA0F7
	for <grub-devel@gnu.org>; Sun, 23 Jan 2005 19:39:21 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 14593C046
	for <grub-devel@gnu.org>; Sun, 23 Jan 2005 19:39:21 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <195A45C3-6D6A-11D9-A7B9-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 23 Jan 2005 18:39:11 +0000
In-Reply-To: <195A45C3-6D6A-11D9-A7B9-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Sun, 23 Jan 2005 12:10:44 -0600")
Message-ID: <871xcc56sw.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: debug prints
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
X-List-Received-Date: Sun, 23 Jan 2005 18:58:35 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Then grub_debug can be set at runtime to enable debugging messages,
> which could be quite helpful. If we wanted to get fancy, we could turn
> grub_debug into a set of flags (e.g. FILESYSTEM, PARTITION, DISK,
> LINUX, MEMORY) to selectively debug specific systems.

I would like this.  Especially if it is specific to a part of GRUB.
But I think if there was such facility it should be possible to turn
it on or off at configure time.  When it is turned off It should not
occupy any space in the binary.  And by default this should be turned
off.

What do you think?

--
Marco



