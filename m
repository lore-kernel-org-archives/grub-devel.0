Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hIIGF-0002ad-62
	for mharc-grub-devel@gnu.org; Sun, 21 Apr 2019 15:36:23 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54522)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1hIIGD-0002ZA-FR
	for grub-devel@gnu.org; Sun, 21 Apr 2019 15:36:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1hII7I-0005l7-O6
	for grub-devel@gnu.org; Sun, 21 Apr 2019 15:27:09 -0400
Received: from mout.gmx.net ([212.227.17.20]:38729)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <scdbackup@gmx.net>) id 1hII7I-0005kE-FZ
	for grub-devel@gnu.org; Sun, 21 Apr 2019 15:27:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
	s=badeba3b8450; t=1555874826;
	bh=iyRn6rRigEdVvBNV8cv6I24TCIxf2eWQfJqa2LzrjYo=;
	h=X-UI-Sender-Class:Date:From:To:Subject:Cc:References:In-Reply-To;
	b=XdoBqj3zQDJZy8exXHrcJoO2Q3twFgRgld9WnKRABgfl79WWD+FrsE0voTHd6/YWG
	RBfnB2BQTYcTwr9Q8evu7OQJAT+45RCfJ9mI6I1YfL2f31U9CumzIoeN8lx9DM8fLy
	8ULGQNvq874+o3ncQwCqIkEL8CrY1l/xVcu93EuU=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from scdbackup.webframe.org ([79.222.46.132]) by mail.gmx.com
	(mrgmx101 [212.227.17.168]) with ESMTPSA (Nemesis) id
	0M04uG-1gxBva0fbo-00uJEj; Sun, 21 Apr 2019 21:27:06 +0200
Date: Sun, 21 Apr 2019 21:29:24 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Cc: <pelzflorian@pelzflorian.de>
References: <CAEaD8JN1KMeWmOvxLmM4CEx-6AU8uKJ5gBJxVRUAYPGrJdW2xQ@mail.gmail.com>
In-Reply-To: <CAEaD8JN1KMeWmOvxLmM4CEx-6AU8uKJ5gBJxVRUAYPGrJdW2xQ@mail.gmail.com>
Message-Id: <15598672788392328937@scdbackup.webframe.org>
X-Provags-ID: V03:K1:DVp3aye7bLCWceMH7qIkUE/Oe6MQr/eZxm9t2z35heQaUr+g0tx
	8RZ2mKQRowXpoCZZeAEchC3sulMDH1czH5Vi3WL2QONAg7glZSj4U/7aofYCj0u/e6dEYDc
	ppAjztWdRfP8vNOPPymuhZI3kMleYiQvVwkLqiMZzhOatFfmhBJlgu5iMrSWVxAGNnW8nY5
	+DjM1jER0WgEn7ed9lx3g==
X-UI-Out-Filterresults: notjunk:1;V03:K0:jR5cpUlJwGc=:kzEkXkJVnp+vW8A0m41lYX
	R7tERUZiytO0TPRdtRCz1IpFNZMW8ji6Vh3YPsfkEPYjNwSFU7uX//JBO6dWw2mSuFrlfO1su
	GFoUsMsorDVapa4CfU/NQmmqJ5eyVCThQRPgTlisitx3IbvJRxggQ3rfESoFmvuUztWdyQT9S
	ykhkALeinuHueQr701wFWcRNq8Wn7TvA/dj0Kbr0q9wK/6c8r3jIL8xEmHZXWhA7rGt3F8G3r
	if6NYkbo/AZkbF5VXNM2i1H/H1jX7LPY0mIxRK6A0PGch8m4JrZo1LTOwD+twG9GpnSq+joE1
	pRZr4hbyoQkBdeeKSYkaoBSlMbDSSEMBno9k2zHb9RCuRkLpdj6tVPY9piops/WaJpBGNcBGn
	HoHJMv1JIoZbQ6a9/MokjiD9UeHPyiQOPmFWF9BFuilAOs+HrxP7cugCZ93IYy5QBtLYjQVLJ
	JXyhM4EYu9mV+qur4Kf+nBQE0TPu8ErJ5pfdoKTUXOojSb86KxUAQm4BqEb560xv3etRtL+xC
	fW5GL3SDmYXI/JxbE/TG9q//Qho6CJ0fbdkNuF0zEF32glnwLoi4c22WxE6HeOUHsdAS8r8xx
	fgZSAZJakCBsTzmQa+0wzXt25eO7glR1sB0/aKE1PHZZNm4i9/cAWbO6hRi2Z3eYXljUDtec7
	k8tlVbDM+nmszwV3YCBH7AqtiT0AJNINnmYJEaAgxwbA67QHIDNCYKWa3nQww75zo1C+yKCJ+
	i29NrRsWoj0aMMpjdecsFfemKBxWvBp82w0WyT5QqDfalnSktVu2pLalzZTiIPYfJHolb6Cum
	AuPZKfLQgVJeK6sKujhuYs8IIZZsJ3OOfXcDqf6n/e5h8j+ROlEAIzoKo7QuVwoL737Ie8SSJ
	QZ+9CKPVTOM4T+flzGCE+BQzwb2M/lT7QsGJGqgE+VnBpzaDqdU2xKJ6zIH6xPtYrG/Xv3QKd
	wpqWCmBVysA==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.20
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Apr 2019 19:36:22 -0000

Hi,

i wrote:
> > 1: Is there any use for the partition entry in the EFI partition of a
> > =C2=A0grub-mkrescue ISO ?

Vladimir Serbinenko wrote:
> Nope. An artefact of mformat that we don't really want. I just didn't kn=
ow
> about -k (or maybe it didn't exist back then)

> > 2: Is there any use for the information which mformat does not insert
> >    if option -k is set ?

> Probably no

So how about adding "-k" to

  http://git.savannah.gnu.org/cgit/grub.git/tree/util/grub-mkrescue.c#n812

  rv =3D grub_util_exec ((const char * []) { "mformat", "-C", "-f", "2880"=
, "-L", "16", "-i",
        efiimgfat, "::", NULL });

and waiting for some EFI that will take offense ?
(Then at least we know why we need more than what -k gives.)

For now we have one old Macbook firmware which likes it.


Have a nice day :)

Thomas


