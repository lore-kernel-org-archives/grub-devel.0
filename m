Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C1ozB-0002hM-Ng
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2004 12:26:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C1oz9-0002gZ-Dz
	for grub-devel@gnu.org; Mon, 30 Aug 2004 12:26:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C1oz7-0002f1-3j
	for grub-devel@gnu.org; Mon, 30 Aug 2004 12:26:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C1oz6-0002eZ-Qd
	for grub-devel@gnu.org; Mon, 30 Aug 2004 12:26:20 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C1ou9-0002Wh-Lo
	for grub-devel@gnu.org; Mon, 30 Aug 2004 12:21:13 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP
	id E3402880C; Mon, 30 Aug 2004 18:17:32 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 03858-02; Mon, 30 Aug 2004 18:17:31 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 180108BAA; Mon, 30 Aug 2004 18:17:31 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id 83FA5C047; Mon, 30 Aug 2004 18:17:30 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: Hollis Blanchard <hollis@penguinppc.org>
References: <842B9E25-FA16-11D8-A0F6-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 30 Aug 2004 16:17:23 +0000
In-Reply-To: <842B9E25-FA16-11D8-A0F6-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Sun, 29 Aug 2004 18:52:42 -0500")
Message-ID: <87llfwwqgc.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Cc: grub-devel@gnu.org
Subject: Re: patch for PPC Old World Macintosh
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
X-List-Received-Date: Mon, 30 Aug 2004 16:26:24 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Seeing that Marco did the hard work of porting grub2 to New World
> Power Mac, I though I'd try to support Old World (i.e. Macs with sucky
> Open Firmware).

This is really great!

Did you had the chance to test your code on a new world mac?  If not,
I will do so.

I see that you are claiming all memory available.  This is really nice
but we need to consider two things when doing this.

1) It all needs to be freed.  Currently I did not free the claimed
   memory (shame on me).
2) The linux loader claims some memory and want it to be mapped on the
   address on which the kernel was linked.  If all memory is claimed
   already this will not work.

Do you have any ideas how this can be resolved?

Thanks,
Marco



