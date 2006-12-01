Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gq9WQ-0002ly-Ot
	for mharc-grub-devel@gnu.org; Fri, 01 Dec 2006 09:37:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gq9WO-0002hq-Jy
	for grub-devel@gnu.org; Fri, 01 Dec 2006 09:37:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gq9WL-0002cQ-QZ
	for grub-devel@gnu.org; Fri, 01 Dec 2006 09:37:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gq9WL-0002cK-NT
	for grub-devel@gnu.org; Fri, 01 Dec 2006 09:37:45 -0500
Received: from [212.27.42.29] (helo=smtp3-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gq9WL-0003Gm-MX
	for grub-devel@gnu.org; Fri, 01 Dec 2006 09:37:45 -0500
Received: from imp3-g19.free.fr (imp3-g19.free.fr [212.27.42.3])
	by smtp3-g19.free.fr (Postfix) with ESMTP id 442B849FA8
	for <grub-devel@gnu.org>; Fri,  1 Dec 2006 15:37:44 +0100 (CET)
Received: by imp3-g19.free.fr (Postfix, from userid 33)
	id 389639D60; Fri,  1 Dec 2006 16:05:35 +0100 (CET)
Received: from APuteaux-151-1-19-135.w82-124.abo.wanadoo.fr
	(APuteaux-151-1-19-135.w82-124.abo.wanadoo.fr [82.124.98.135]) 
	by imp3-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Fri, 01 Dec 2006 16:05:35 +0100
Message-ID: <1164985535.457044bf15985@imp3-g19.free.fr>
Date: Fri, 01 Dec 2006 16:05:35 +0100
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1164913211.4067.46.camel@diesel>
In-Reply-To: <1164913211.4067.46.camel@diesel>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 82.124.98.135
Content-Transfer-Encoding: quoted-printable
Subject: Re: grub2 accessibility: beeps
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
X-List-Received-Date: Fri, 01 Dec 2006 14:37:49 -0000

Quoting Hollis Blanchard <hollis@penguinppc.org>:

> One topic that I've heard a lot about in the past few weeks is
> accessibility in grub2. Blind users, who otherwise have various devices
> like screen readers and brail TTYs, need to be able to interact with th=
e
> bootloader.
Yes and yes.
[...]
> But wouldn't it be better to have something more general? Something lik=
e
>         menuentry {
>         	title "foo"
>         	beep pitch duration
>         }
>         {
>         	linux foo
>         }
I like this one.
I also plan to add a logo/picture attribute.

Tristan.


