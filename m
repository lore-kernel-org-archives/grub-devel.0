Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJCDs-0002mS-AG
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2005 11:13:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJCDe-0002dt-80
	for grub-devel@gnu.org; Wed, 06 Apr 2005 11:13:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJCDe-0002dj-4z
	for grub-devel@gnu.org; Wed, 06 Apr 2005 11:13:26 -0400
Received: from [213.228.0.44] (helo=postfix3-1.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DJCgk-0002f5-Bf
	for grub-devel@gnu.org; Wed, 06 Apr 2005 11:43:30 -0400
Received: from imp1-q.free.fr (imp1-q.free.fr [212.27.42.1])
	by postfix3-1.free.fr (Postfix) with ESMTP id 460E31734A8
	for <grub-devel@gnu.org>; Wed,  6 Apr 2005 17:43:02 +0200 (CEST)
Received: by imp1-q.free.fr (Postfix, from userid 33)
	id 06EFB3A157; Wed,  6 Apr 2005 17:43:01 +0200 (MEST)
Received: from possep008396-gw.clients.easynet.fr
	(possep008396-gw.clients.easynet.fr [195.114.86.225]) 
	by imp1-q.free.fr (IMP) with HTTP 
	for <antoine.terrienne@imap.free.fr>; Wed,  6 Apr 2005 17:43:01 +0200
Message-ID: <1112802181.42540385e191c@imp1-q.free.fr>
Date: Wed,  6 Apr 2005 17:43:01 +0200
From: Antoine Terrienne <antoine.terrienne@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
	<200504050741.17929.okuji@enbug.org>
	<586cd7c33d0accab0a0305828b8a41fb@penguinppc.org>
	<87oectxjd3.fsf@student.han.nl>
	<91c22e6070f38158827c1d28b16e13d9@penguinppc.org>
	<87u0mkbek0.fsf@student.han.nl>
	<baf8e15921c5a4ffcb07c911907cfe1a@penguinppc.org>
In-Reply-To: <baf8e15921c5a4ffcb07c911907cfe1a@penguinppc.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 195.114.86.225
Content-Transfer-Encoding: quoted-printable
Subject: Re: partition layouts - "root"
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
X-List-Received-Date: Wed, 06 Apr 2005 15:13:32 -0000

Selon Hollis Blanchard <hollis@penguinppc.org>:

>
> Okuji? Hmm, what about "device"?
> 	title foo
> 		set device=3Dbar
> 		multiboot /kernel root=3Dbaz
>
> I would like to avoid this:
> 	title foo
> 		set root=3Dbar
> 		multiboot /kernel root=3Dbaz
> ... because here we are specifying two unrelated "root" variables.
>
> -Hollis
>

The first root variable is a Grub variable but se second is a Linux kerne=
l
argument. I think changing the Grub notation just beacause it can confuse=
 with
the kernel argument is not that good. Linux uses "root" but we cannot gar=
anteed
that a another system (*BSD, L4, Mac OS, AmigaOS, etc...) will not use "d=
evice".
So whaterver the name we use for the Grub variables/function we cannot be=
 sure
it will not be used by the system we boot.
I think keeping "root" is a good choice as the user is supposed to know t=
he
arguments of the kernel he wants to boot and how to invoque it.

--
--
  ____
 /    \  / antoine.terrienne@free.fr
|  o o | - http://antoine.terrienne.free.fr
|   o  | \ #153026466
\  V V /
 \_/\_/

