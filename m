Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CgJlN-000384-FS
	for mharc-grub-devel@gnu.org; Mon, 20 Dec 2004 04:23:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CgJlJ-000367-Qi
	for grub-devel@gnu.org; Mon, 20 Dec 2004 04:23:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CgJlG-000348-Q6
	for grub-devel@gnu.org; Mon, 20 Dec 2004 04:23:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CgJlG-00033j-6o
	for grub-devel@gnu.org; Mon, 20 Dec 2004 04:23:26 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CgJaa-0007ND-Ae
	for grub-devel@gnu.org; Mon, 20 Dec 2004 04:12:24 -0500
Received: from vscan-ca.han.nl (mars.han.nl [145.74.129.116])
	by mail-cn.han.nl (Postfix) with ESMTP id 24C5E96BA
	for <grub-devel@gnu.org>; Mon, 20 Dec 2004 10:05:59 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.51])
	by vscan-ca.han.nl (mars.han.nl [145.74.129.116]) (amavisd-new,
	port 10024) with LMTP id 25752-03-37 for <grub-devel@gnu.org>;
	Mon, 20 Dec 2004 10:05:55 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 8E8DAA06E
	for <grub-devel@gnu.org>; Mon, 20 Dec 2004 10:04:45 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 4807DC053
	for <grub-devel@gnu.org>; Mon, 20 Dec 2004 10:04:45 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200412200051.35012.bettlert@student.ethz.ch>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 20 Dec 2004 09:03:55 +0000
In-Reply-To: <200412200051.35012.bettlert@student.ethz.ch> (Thomas Bettler's
	message of "Mon, 20 Dec 2004 00:51:34 +0100")
Message-ID: <87r7ll5ojo.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-ca.han.nl
Subject: Re: Boot isoimages from HD?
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
X-List-Received-Date: Mon, 20 Dec 2004 09:23:31 -0000

Thomas Bettler <bettlert@student.ethz.ch> writes:

> Will it be possible to boot isoimages from HD with grub2?
> This would be a really crazy feature!

Crazy indeed. ;)

The problem would be that you would have to load the entire image into
memory or a blocklist, which can be huge as well, depending on the
fragmentation.

After that el torito emulation is required.  In that case all
operating systems that can deal with it will be able to boot from this
image.  But most sane operating systems will just access the hardware
directly, GNU/Linux for example.  In that case it will just ignore the
emulated CDROM drive.

So the best thing we can do is writing some "loopback" support for GRUB
2.  This is on my long term todo list already.  Using this "loopback"
support you can load files like kernels, etc. from a CDROM image.  But
this does not make it possible to boot from a CDROM image, just to
load a kernel or so from there.

So basically, the answer is no unless someone else has a good idea how
to implement this.

--
Marco



