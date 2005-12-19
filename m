Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EoGXe-0001fF-3T
	for mharc-grub-devel@gnu.org; Mon, 19 Dec 2005 03:38:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EoGXT-0001bp-It
	for grub-devel@gnu.org; Mon, 19 Dec 2005 03:38:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EoGXQ-0001ai-0s
	for grub-devel@gnu.org; Mon, 19 Dec 2005 03:38:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EoGXP-0001aA-0H
	for grub-devel@gnu.org; Mon, 19 Dec 2005 03:38:31 -0500
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EoGaJ-0007lv-OA
	for grub-devel@gnu.org; Mon, 19 Dec 2005 03:41:31 -0500
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 8427F181
	for <grub-devel@gnu.org>; Mon, 19 Dec 2005 09:37:36 +0100 (CET)
Received: from 62.240.162.34 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Mon, 19 Dec 2005 09:37:36 +0100 (CET)
Message-ID: <1067.62.240.162.34.1134981456.squirrel@drak.ucw.cz>
In-Reply-To: <43A49C6B.1080408@nic.fi>
References: <4399FE01.7010402@nic.fi>	<87mzj9q4z7.fsf@xs4all.nl>	<439AA87B.9050607@nic.fi>	<200512101411.11612.okuji@enbug.org>	<439B369D.7020909@nic.fi>
	<43A44DA4.5090601@nic.fi>
	<1652.62.240.162.34.1134860376.squirrel@drak.ucw.cz>
	<43A49C6B.1080408@nic.fi>
Date: Mon, 19 Dec 2005 09:37:36 +0100 (CET)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: problem in usage of grub_errno...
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
X-List-Received-Date: Mon, 19 Dec 2005 08:38:36 -0000

> Error stack is statically allocated and it is protected so that it
> cannot overflow. Error stack is defined as being static to file
> kern/err.c so there is no direct access possible to error stack.
>
> Error stack is emptied in grub_print_error function. (And this is calle=
d
> before prompt is printed to screen)
>
> Idea of the error stack is to record all error messages before they are
> printed.
>
> Or did I miss your idea with the "unwanted stack overflow" ?

Okay. There is only minor issue then, that some loop over same
error pushing function may fill up the stack. But it is not problem
if first error (in the stack) and last error (in grub_errno) is printed
(at prompt time).

>
> Thanks,
> Vesa J=E4=E4skel=E4inen

--=20
                                            Tomas 'Ebi' Ebenlendr
                                            http://get.to/ebik



