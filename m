Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Cbj0G-0003VF-Qm
	for mharc-grub-devel@gnu.org; Tue, 07 Dec 2004 12:19:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Cbj0F-0003Us-5k
	for grub-devel@gnu.org; Tue, 07 Dec 2004 12:19:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Cbj0E-0003Ug-Nx
	for grub-devel@gnu.org; Tue, 07 Dec 2004 12:19:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Cbj0E-0003Ud-LQ
	for grub-devel@gnu.org; Tue, 07 Dec 2004 12:19:54 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Cbips-0001kv-Bx
	for grub-devel@gnu.org; Tue, 07 Dec 2004 12:09:12 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id E43BF9D7F
	for <grub-devel@gnu.org>; Tue,  7 Dec 2004 17:24:15 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 19882-04 for <grub-devel@gnu.org>;
	Tue,  7 Dec 2004 17:24:13 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 3E7079185
	for <grub-devel@gnu.org>; Tue,  7 Dec 2004 15:52:21 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id D1904C046
	for <grub-devel@gnu.org>; Tue,  7 Dec 2004 15:52:20 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87sm6iqs9s.fsf@night.trouble.net>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 07 Dec 2004 14:51:17 +0000
In-Reply-To: <87sm6iqs9s.fsf@night.trouble.net> (Johan Rydberg's message of
	"Tue, 07 Dec 2004 12:09:19 +0100")
Message-ID: <87acsqp3fe.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: multiboot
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
X-List-Received-Date: Tue, 07 Dec 2004 17:19:55 -0000

Johan Rydberg <jrydberg@night.trouble.net> writes:

> What's the status of the multiboot module in GRUB2?  Has anyone
> (Jeroen?) tried to boot for example the Hurd (or Hurd/L4)?

AFAIK it can be used to boot GNU/Hurd.  IIRC I used that.  But there
were some problems with the multiboot scripts as they are used.  The
variables are parsed by GRUB 2 as well so you have to escape them.

Just have a look at my script to create boot floppies, IIRC that one
worked for booting GNU/Hurd.

I did not test :4 Hurd yet.

--
Marco



