Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DtrmW-0007um-D2
	for mharc-grub-devel@gnu.org; Sat, 16 Jul 2005 14:53:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DtrmH-0007pc-Rk
	for grub-devel@gnu.org; Sat, 16 Jul 2005 14:52:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dtrm0-0007e2-7q
	for grub-devel@gnu.org; Sat, 16 Jul 2005 14:52:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dtrlz-0007cJ-Rw
	for grub-devel@gnu.org; Sat, 16 Jul 2005 14:52:27 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dtrnu-00054T-AV
	for grub-devel@gnu.org; Sat, 16 Jul 2005 14:54:26 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id A0CE189B8
	for <grub-devel@gnu.org>; Sat, 16 Jul 2005 20:45:35 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 19795-01 for <grub-devel@gnu.org>;
	Sat, 16 Jul 2005 19:52:32 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id BDA958782
	for <grub-devel@gnu.org>; Sat, 16 Jul 2005 20:45:33 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 865BAC045
	for <grub-devel@gnu.org>; Sat, 16 Jul 2005 20:45:33 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr> <200507121258.40668.okuji@enbug.org>
	<42D3B827.4090103@yahoo.fr> <87hdf0p4jy.fsf@student.han.nl>
	<42D3C877.3040607@yahoo.fr>
	<5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>
	<877jfwowlo.fsf@student.han.nl> <42D41013.4040601@yahoo.fr>
	<d27594e0ba2eaadbd0015b792c7a1bc5@penguinppc.org>
	<87k6juadlg.fsf@student.han.nl>
	<7f2f3597952c64ba8bb70f54ca34379f@penguinppc.org>
	<87u0ix7lv1.fsf@student.han.nl>
	<c1cdc484351ac3077d73fd20e075dee8@penguinppc.org>
	<42D6ED25.4030101@yahoo.fr>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 16 Jul 2005 20:45:42 +0200
In-Reply-To: <42D6ED25.4030101@yahoo.fr> (Vincent Pelletier's message of
	"Fri, 15 Jul 2005 00:54:29 +0200")
Message-ID: <87vf3aegix.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: common ieee1275 code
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
X-List-Received-Date: Sat, 16 Jul 2005 18:52:59 -0000

Vincent Pelletier <subdino2004@yahoo.fr> writes:

> Reboot is "reset-all" too, and shutdown is "power-off" (from OB v3
> documentation). Tested on U1, U10, Sun blade 150.
> Maybe could these be set with #define.

It should be detected run-time, I think.  For example there are
multiple Open Firmware implementations for the PPC.  One binary should
be usable on multiple implementations.  So a flag or so would be
better.

Thanks,
Marco



