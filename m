Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DrENV-0003tD-2S
	for mharc-grub-devel@gnu.org; Sat, 09 Jul 2005 08:24:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DrENJ-0003nt-Ua
	for grub-devel@gnu.org; Sat, 09 Jul 2005 08:24:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DrENA-0003jU-GB
	for grub-devel@gnu.org; Sat, 09 Jul 2005 08:24:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DrEN9-0003cW-Ls
	for grub-devel@gnu.org; Sat, 09 Jul 2005 08:23:55 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DrEGU-0001Ez-7Y
	for grub-devel@gnu.org; Sat, 09 Jul 2005 08:17:02 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 4EFF7882F
	for <grub-devel@gnu.org>; Sat,  9 Jul 2005 14:09:53 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 01019-02 for <grub-devel@gnu.org>;
	Sat,  9 Jul 2005 13:15:49 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 6F897875E
	for <grub-devel@gnu.org>; Sat,  9 Jul 2005 14:09:51 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 3AE46C045
	for <grub-devel@gnu.org>; Sat,  9 Jul 2005 14:09:51 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42CBEB1C.4030609@nic.fi> <42CFB08A.2000800@nic.fi>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 09 Jul 2005 14:09:51 +0200
In-Reply-To: <42CFB08A.2000800@nic.fi> (
	=?iso-8859-1?q?Vesa_J=E4=E4skel=E4inen's_message_of?= "Sat, 09 Jul 2005
	14:10:02 +0300")
Message-ID: <87hdf4i3jk.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Some issues with VBE support.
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
X-List-Received-Date: Sat, 09 Jul 2005 12:24:11 -0000

Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:

> Does anyone know better solution than making floppies and booting on
> other computer?

Booting using PXE?  I think this is supported already.  The other
solution would be using bochs or qemu, perhaps one of those work
correctly.

--
Marco



