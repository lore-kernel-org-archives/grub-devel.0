Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4U8h-0003Xx-AI
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2012 04:23:31 -0500
Received: from eggs.gnu.org ([208.118.235.92]:41622)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1S4U8a-0003GC-3B
	for grub-devel@gnu.org; Mon, 05 Mar 2012 04:23:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1S4U8X-0005LY-Q4
	for grub-devel@gnu.org; Mon, 05 Mar 2012 04:23:23 -0500
Received: from solo.fdn.fr ([80.67.169.19]:33478)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1S4U8X-0005LM-KR
	for grub-devel@gnu.org; Mon, 05 Mar 2012 04:23:21 -0500
Received: from type.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTPS id 392AA44770;
	Mon,  5 Mar 2012 10:23:20 +0100 (CET)
Received: from samy by type.ipv6 with local (Exim 4.77)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1S4U8V-0004iE-7W; Mon, 05 Mar 2012 10:23:19 +0100
Date: Mon, 5 Mar 2012 10:23:19 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Ideas for the future
Message-ID: <20120305092319.GU4285@type.famille.thibault.fr>
References: <4F541349.7070704@anvo-it.de> <4F541723.6030105@gmail.com>
	<20120305013504.GW4285@type.famille.thibault.fr>
	<4F5419A9.1080300@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F5419A9.1080300@gmail.com>
User-Agent: Mutt/1.5.21+34 (58baf7c9f32f) (2010-12-30)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 80.67.169.19
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Andreas Vogel <Andreas.Vogel@anvo-it.de>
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
X-List-Received-Date: Mon, 05 Mar 2012 09:23:29 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko, le Mon 05 Mar 2012 02:40:57 +=
0100, a =C3=A9crit :
> On 05.03.2012 02:35, Samuel Thibault wrote:
> >Vladimir '=CF=86-coder/phcoder' Serbinenko, le Mon 05 Mar 2012 02:30:1=
1 +0100, a =C3=A9crit :
> >>>6) menuentry --enabled 0|1
> >>>It's a good practice to show menuentries even if they are not applic=
able
> >>>in different situations (that's common for all major menu systems). =
If a
> >>>menu entry is disabled, it is shown but it is not operable. E.g. one
> >>>might have a general grub config file which supports booting a bunch=
 of
> >>>ISO images. When an ISO image is not found and instead of not showin=
g a
> >>>menuentry for that, those menuentry could be shown as disabled.
> >>This seems like just cluttering the view. Remember that in some appli=
cations
> >>(e.g. braille) menu has to be very concise. We support even the tiny =
(40x1)
> >>terminal geometries.
> >Actually, 40x1 is relatively large for a braille device. A lot of them
> >are 20x1.
> 20x1 works as well. The bare minimum is 5x1 (we need 4 positions to ind=
icate
> that there are more entries or more chars in the entry).
> For less than 20x1  4 special positions become wasteful and the code sh=
ould
> probably check those explicitly.
> Is less than 20x1 common?

No.

Samuel

