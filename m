Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CgMPA-0007Cu-DG
	for mharc-grub-devel@gnu.org; Mon, 20 Dec 2004 07:12:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CgMOz-0007B7-Mw
	for grub-devel@gnu.org; Mon, 20 Dec 2004 07:12:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CgMOy-0007AQ-Fq
	for grub-devel@gnu.org; Mon, 20 Dec 2004 07:12:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CgMOy-0007A7-1Z
	for grub-devel@gnu.org; Mon, 20 Dec 2004 07:12:36 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CgMEL-0005CL-HG
	for grub-devel@gnu.org; Mon, 20 Dec 2004 07:01:37 -0500
Received: from vscan-ca.han.nl (mars.han.nl [145.74.129.116])
	by mail-cn.han.nl (Postfix) with ESMTP id D9B0D8C61
	for <grub-devel@gnu.org>; Mon, 20 Dec 2004 12:57:36 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.51])
	by vscan-ca.han.nl (mars.han.nl [145.74.129.116]) (amavisd-new,
	port 10024) with LMTP id 14816-06-83 for <grub-devel@gnu.org>;
	Mon, 20 Dec 2004 12:57:34 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id E5BFB955D
	for <grub-devel@gnu.org>; Mon, 20 Dec 2004 12:57:33 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 7E12FC045
	for <grub-devel@gnu.org>; Mon, 20 Dec 2004 12:57:33 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <32F2CB56169B424CA93DE8003B9D89AB1D50CB@EX4.d.ethz.ch>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 20 Dec 2004 11:56:43 +0000
In-Reply-To: <32F2CB56169B424CA93DE8003B9D89AB1D50CB@EX4.d.ethz.ch> (Thomas
	Bettler's message of "Mon, 20 Dec 2004 11:36:32 +0100")
Message-ID: <87652xgp38.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-ca.han.nl
Subject: Re: AW: Boot isoimages from HD?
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
X-List-Received-Date: Mon, 20 Dec 2004 12:12:37 -0000

"Bettler, Thomas" <bettlert@student.ethz.ch> writes:

> Or would it work maybe to write the ISOimage raw to a partition instead?
> Like this the kernel could be accessed via loopback or elsewhere, and my next question:
> - Is the Linux kernel able to detect and mount a HDpartition as iso9660?

For GRUB that should already work, I think.  No loopback required, it
is a normal "device".  As for linux, I think you just have to try
it...

> For this solution I only need a 700MB partition reserved for raw ISOimages.

Right.

--
Marco



