Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4Mpf-00089r-Ai
	for mharc-grub-devel@gnu.org; Sun, 04 Mar 2012 20:35:23 -0500
Received: from eggs.gnu.org ([208.118.235.92]:37771)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1S4Mpc-00088l-AM
	for grub-devel@gnu.org; Sun, 04 Mar 2012 20:35:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1S4MpZ-0004BT-P9
	for grub-devel@gnu.org; Sun, 04 Mar 2012 20:35:19 -0500
Received: from solo.fdn.fr ([80.67.169.19]:42334)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1S4MpZ-00047Q-Ii
	for grub-devel@gnu.org; Sun, 04 Mar 2012 20:35:17 -0500
Received: from type.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTPS id 61AFF441CD;
	Mon,  5 Mar 2012 02:35:05 +0100 (CET)
Received: from samy by type.ipv6 with local (Exim 4.77)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1S4MpM-0003Ot-8j; Mon, 05 Mar 2012 02:35:04 +0100
Date: Mon, 5 Mar 2012 02:35:04 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Ideas for the future
Message-ID: <20120305013504.GW4285@type.famille.thibault.fr>
References: <4F541349.7070704@anvo-it.de>
 <4F541723.6030105@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F541723.6030105@gmail.com>
User-Agent: Mutt/1.5.21+34 (58baf7c9f32f) (2010-12-30)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 80.67.169.19
Cc: Andreas Vogel <Andreas.Vogel@anvo-it.de>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 05 Mar 2012 01:35:22 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko, le Mon 05 Mar 2012 02:30:11 +=
0100, a =C3=A9crit :
> >6) menuentry --enabled 0|1
> >It's a good practice to show menuentries even if they are not applicab=
le
> >in different situations (that's common for all major menu systems). If=
 a
> >menu entry is disabled, it is shown but it is not operable. E.g. one
> >might have a general grub config file which supports booting a bunch o=
f
> >ISO images. When an ISO image is not found and instead of not showing =
a
> >menuentry for that, those menuentry could be shown as disabled.
> This seems like just cluttering the view. Remember that in some applica=
tions
> (e.g. braille) menu has to be very concise. We support even the tiny (4=
0x1)
> terminal geometries.

Actually, 40x1 is relatively large for a braille device. A lot of them
are 20x1.

Samuel

