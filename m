Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NdSv2-0000J8-Jb
	for mharc-grub-devel@gnu.org; Fri, 05 Feb 2010 13:28:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NdSv0-0000IH-JP
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:28:38 -0500
Received: from [199.232.76.173] (port=50198 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NdSv0-0000I2-8d
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:28:38 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <samuel.thibault@labri.fr>) id 1NdSuz-0001z0-5c
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:28:38 -0500
Received: from toccata.ens-lyon.org ([140.77.166.68]:36811)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <samuel.thibault@labri.fr>) id 1NdSuy-0001yo-PU
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:28:37 -0500
Received: from localhost (localhost [127.0.0.1])
	by toccata.ens-lyon.org (Postfix) with ESMTP id A698584084
	for <grub-devel@gnu.org>; Fri,  5 Feb 2010 19:28:35 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at toccata.ens-lyon.org
Received: from toccata.ens-lyon.org ([127.0.0.1])
	by localhost (toccata.ens-lyon.org [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 4BhA0IOIj3kf for <grub-devel@gnu.org>;
	Fri,  5 Feb 2010 19:28:35 +0100 (CET)
Received: from const.ipv6 (unknown [217.13.180.113])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by toccata.ens-lyon.org (Postfix) with ESMTPSA id 74C3684081
	for <grub-devel@gnu.org>; Fri,  5 Feb 2010 19:28:35 +0100 (CET)
Received: from samy by const.ipv6 with local (Exim 4.71)
	(envelope-from <samuel.thibault@labri.fr>) id 1NdSuw-0003VW-Tp
	for grub-devel@gnu.org; Fri, 05 Feb 2010 19:28:34 +0100
Date: Fri, 5 Feb 2010 19:28:34 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100205182834.GK5621@const.c.hospitality.swisscom.com>
References: <20100202130916.GH6401@const.bordeaux.inria.fr>
	<1265119787.2605.2.camel@fz.local>
	<20100202230043.GA7619@const.famille.thibault.fr>
	<4B6C4CB2.1040805@gmail.com>
	<20100205181118.GE5621@const.c.hospitality.swisscom.com>
	<4B6C6277.7090600@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4B6C6277.7090600@gmail.com>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: beep support?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 05 Feb 2010 18:28:38 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko, le Fri 05 Feb 2010 19:24:55 +=
0100, a =C3=A9crit :
> What do you think about a syntax like this:
> menuentry "blah bla" {
>  ...
> } onselect {
>    play abcd
> }

Looks fine!

Samuel


