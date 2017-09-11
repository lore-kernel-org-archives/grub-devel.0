Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1drCBV-0008J2-A8
	for mharc-grub-devel@gnu.org; Sun, 10 Sep 2017 20:02:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54174)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1drCBT-0008Is-ES
	for grub-devel@gnu.org; Sun, 10 Sep 2017 20:02:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1drCBO-0006TG-QG
	for grub-devel@gnu.org; Sun, 10 Sep 2017 20:02:39 -0400
Received: from mail-qt0-x236.google.com ([2607:f8b0:400d:c0d::236]:37425)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sevenbitstech@gmail.com>)
	id 1drCBO-0006SK-Lm
	for grub-devel@gnu.org; Sun, 10 Sep 2017 20:02:34 -0400
Received: by mail-qt0-x236.google.com with SMTP id b1so6473085qtc.4
	for <grub-devel@gnu.org>; Sun, 10 Sep 2017 17:02:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:content-transfer-encoding:mime-version:subject:date:references
	:to:in-reply-to:message-id;
	bh=vVgWJb9ze2vOnimnyBNHaHZ+rkLgQ1VJKUI24Zh0L+U=;
	b=JAh/zx/0+p0W9nCHt4Gy6wze0a11PYENsbfl2dRlttfN+qq/tT7ztH/Q6Fm+kWOQyb
	wG0JFyj5TeB1JTnqMK/RDOnr8bYMhwnQnuGJzp7tmtQeXrXqJMpqH0i6I2v/0FCosfMS
	wrObxAwnfSUBBoKQxivLUcnYWEV2QhdbauHVxkV1wa41AYs2yW4R0HAmWnXYZjE50k2n
	xD4rivLUhnZJhhTo+FgHXHQm4Ghb0juZu/CK4L1lMxRtD2xak+sY2dh8kFGTJyHS+fhB
	MaaqGymaI0tXdbZ099fuAtdadmuji96/1c4CVMpuyW3q3gKlOnz+yNbzZ8dpvV/vop5D
	M+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:content-transfer-encoding:mime-version
	:subject:date:references:to:in-reply-to:message-id;
	bh=vVgWJb9ze2vOnimnyBNHaHZ+rkLgQ1VJKUI24Zh0L+U=;
	b=TEOA/LP6t9ThxyVYx8CCgb3DHIk7xzcWPIAYsrfhIhwwNfFCAwyAFBxrkmx4J8a0vZ
	palxEK1shLJNjeeuRkaCZ8RRSPVEY1CUprCXgyCA7WoJc0yADh/stpKg+ev4RaPe5e/Z
	Dc+N8BWONJy1jZtAP2ihz2QD3qJSFcp4470kle3ZpVEn7iX7lU80IGz2b0VAyuFzjMVT
	garLkve7fxvBhIJzXBGTIdHKf2PMa3W+cmTGOfkCkwWLlO9+K7l7eHZO6zE0wFfQLKO7
	wMwmTG6Ei0guDRg99RwJGN2z3g91e5lsqScZBh0MQZIgx4bokVuqhBDg9fqAKJ09LT/W
	ekzg==
X-Gm-Message-State: AHPjjUiO7BtStvRfUtvP9nwKmgoXtrjnUyWLqFvLB433GpbNGGbU03nQ
	q+wWLRQL35FmcvOnZqc=
X-Google-Smtp-Source: AOwi7QAHGwfUoeX0IqthlIqxvJXecDVCUj9IORXwPLXV0ntSEnwwfkNi4NsS/cDF1PH33eXdFsNH6A==
X-Received: by 10.200.55.234 with SMTP id e39mr13410798qtc.73.1505088152554;
	Sun, 10 Sep 2017 17:02:32 -0700 (PDT)
Received: from [10.21.174.129] (nt-238-85.w4.unh.edu. [132.177.238.85])
	by smtp.gmail.com with ESMTPSA id n1sm4871519qkf.50.2017.09.10.17.02.30
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 10 Sep 2017 17:02:31 -0700 (PDT)
From: SevenBits Tech <sevenbitstech@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: What GPL requirements are implied by publishing an ISO with GRUB
	binaries ?
Date: Sun, 10 Sep 2017 20:02:49 -0400
References: <26009756064461301102@scdbackup.webframe.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <26009756064461301102@scdbackup.webframe.org>
Message-Id: <608D971D-176D-4830-A0FA-4BFEA9AC8F2F@gmail.com>
X-Mailer: Apple Mail (2.3273)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::236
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
X-List-Received-Date: Mon, 11 Sep 2017 00:02:40 -0000

While I don't have specific quotes from the GPL to share in regards to =
this situation, it is my understanding that, yes, you are required to =
provide the source code used to build the compiled binary. This is =
because every person who receives the software has the right to the =
source used to build it.

I believe there is an exception for commonly used libraries and tools =
needed to build the code (e.g., if GCC is needed to build the code, you =
do not need to include the source to GCC as it is a common package). =
However, this most assuredly does not apply in this circumstance.

Where are you distributing your ISO? Perhaps you could just put the code =
on a public FTP site, and include its link in the Readme. Or, I believe =
you could charge a small fee to mail the software to the user on a disc, =
but no more than is absolutely necessary to comply with the source =
distribution requirement.

Hope this helps.

> On Sep 10, 2017, at 3:01 PM, Thomas Schmitt <scdbackup@gmx.net> wrote:
>=20
> Hi,
>=20
> i read on
>  http://wiki.osdev.org/Bare_Bones#Building_a_bootable_cdrom_image
> a cumbersome interpretation of GRUB's GPL for the case of publishing =
an ISO
> with GRUB boot equipment. (See quote below.)
>=20
> Is it really necessary to keep and publish the source package of the
> binary distro package if the ISO contains such distro binaries ?
> Is it really necessary to make and publish a GRUB release if binaries
> stem from source versions from git repo ?
>=20
> Is there no easier way to comply to GPL by giving a sufficient id =
string
> of the used GRUB version ?
> (Can GRUB binaries inside the ISO tell their exact git version ?
> Would the GRUB project consider GPLv3 fulfilled for an unmodified =
version
> from git by just pointing to the newest (thus better) git version ?)
>=20
> If a publisher of grub-mkrescue made ISOs needs to actively fulfill =
GPL
> demands, then this should be mentioned well visibly in
>  =
https://www.gnu.org/software/grub/manual/grub/html_node/Making-a-GRUB-boot=
able-CD_002dROM.html#Making-a-GRUB-bootable-CD_002dROM
>=20
>=20
> Quote from wiki.osdev.org
> ------------------------------------------------------------------
> Warning:
> [...]
> The GPL requires you publish the source code corresponding to the =
bootloader.
>=20
> You need to get the exact source package corresponding to the GRUB =
package
> you have installed from your distribution, at the time grub-mkrescue =
is
> invoked (as distro packages are occasionally updated). You then need =
to
> publish that source code along with your ISO to satisfy the GPL.
>=20
> Alternative, you can build GRUB from source code yourself. Clone the =
latest
> GRUB git from savannah (do not use their last release from 2012, it's
> severely out of date). Run autogen.sh, ./configure and make dist. =
[...]
> ensure its grub-mkrescue program is used to produce your iso. Then =
publish
> the GRUB tarball of your own making [...].
> ------------------------------------------------------------------
> End of quote.
>=20
> In general i'd be interested in correction proposals. Some statements
> are obviously outdated or wrong, like the one about the youngest =
release.
> Something more future-proof should be stated instead.
>=20
>=20
> Have a nice day :)
>=20
> Thomas
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


