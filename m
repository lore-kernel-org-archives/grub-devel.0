Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NdT1r-00078L-3W
	for mharc-grub-devel@gnu.org; Fri, 05 Feb 2010 13:35:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NdT1p-00076q-EW
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:35:41 -0500
Received: from [199.232.76.173] (port=43494 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NdT1o-00076S-Tu
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:35:40 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <samuel.thibault@labri.fr>) id 1NdT1n-0004fi-PH
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:35:40 -0500
Received: from toccata.ens-lyon.fr ([140.77.166.68]:58516
	helo=toccata.ens-lyon.org) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <samuel.thibault@labri.fr>) id 1NdT1m-0004ey-9h
	for grub-devel@gnu.org; Fri, 05 Feb 2010 13:35:38 -0500
Received: from localhost (localhost [127.0.0.1])
	by toccata.ens-lyon.org (Postfix) with ESMTP id DAF9D8408B
	for <grub-devel@gnu.org>; Fri,  5 Feb 2010 19:35:36 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at toccata.ens-lyon.org
Received: from toccata.ens-lyon.org ([127.0.0.1])
	by localhost (toccata.ens-lyon.org [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id rNvezJO9X02u for <grub-devel@gnu.org>;
	Fri,  5 Feb 2010 19:35:36 +0100 (CET)
Received: from const.ipv6 (unknown [217.13.180.113])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by toccata.ens-lyon.org (Postfix) with ESMTPSA id AAFE684084
	for <grub-devel@gnu.org>; Fri,  5 Feb 2010 19:35:36 +0100 (CET)
Received: from samy by const.ipv6 with local (Exim 4.71)
	(envelope-from <samuel.thibault@labri.fr>) id 1NdT1j-0003aE-Sw
	for grub-devel@gnu.org; Fri, 05 Feb 2010 19:35:35 +0100
Date: Fri, 5 Feb 2010 19:35:35 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100205183535.GM5621@const.c.hospitality.swisscom.com>
References: <20100202130916.GH6401@const.bordeaux.inria.fr>
	<1265119787.2605.2.camel@fz.local>
	<20100202230043.GA7619@const.famille.thibault.fr>
	<4B6C4CB2.1040805@gmail.com>
	<20100205181118.GE5621@const.c.hospitality.swisscom.com>
	<4B6C635B.2080507@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4B6C635B.2080507@gmail.com>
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
X-List-Received-Date: Fri, 05 Feb 2010 18:35:41 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko, le Fri 05 Feb 2010 19:28:43 +=
0100, a =C3=A9crit :
> BTW in exp we have:
> menuentry "blah blah" --hotkey b {
>  ...
> }
> Then to boot "blah blah" one has just to press 'b'.

Good!

I'm wondering however how to integrate that into auto-generated menu
entries. Maybe automatically use the last digit of the kernel version?

Samuel


