Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CegUX-0002Yv-1i
	for mharc-grub-devel@gnu.org; Wed, 15 Dec 2004 16:15:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CegUQ-0002R7-Fv
	for grub-devel@gnu.org; Wed, 15 Dec 2004 16:15:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CegUO-0002OT-OO
	for grub-devel@gnu.org; Wed, 15 Dec 2004 16:15:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CegUO-0002O5-6Y
	for grub-devel@gnu.org; Wed, 15 Dec 2004 16:15:16 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CegGT-0008L4-Kq
	for grub-devel@gnu.org; Wed, 15 Dec 2004 16:00:53 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 009FFA010
	for <grub-devel@gnu.org>; Wed, 15 Dec 2004 21:57:22 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 14376-09 for <grub-devel@gnu.org>;
	Wed, 15 Dec 2004 21:57:20 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 6BA639FD4
	for <grub-devel@gnu.org>; Wed, 15 Dec 2004 21:57:20 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 33BF2C05D
	for <grub-devel@gnu.org>; Wed, 15 Dec 2004 21:57:20 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <41C09555.80701@cisco.com> <87mzwf9uq0.fsf@marco.marco-g.com>
	<41C0A3D4.6090008@cisco.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 15 Dec 2004 20:56:25 +0000
In-Reply-To: <41C0A3D4.6090008@cisco.com> (Joseph Swaminathan's message of
	"Wed, 15 Dec 2004 12:51:32 -0800")
Message-ID: <87fz279t6u.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Newbie Questions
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
X-List-Received-Date: Wed, 15 Dec 2004 21:15:20 -0000

Joseph Swaminathan <jswamina@cisco.com> writes:

Hi Joseph,

>      Thanks very much for the reply. By FC HBA I
> meant Fiber Chanel Host Bus Adapter. Since you
> mentioned no networking support, I assume FC HBA
> is also ruled out.

Right.

If it is important for you, you could add support to GRUB Legacy.  It
has networking support.  The disadvantage of doing that is that new
features are not accepted for GRUB Legacy.  Another disadvantage is
that it will become obsolete someday.

If you are interested in working on networking support for GRUB 2,
that would be great...

--
Marco



