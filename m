Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XYexy-00060c-4D
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2014 13:42:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50882)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XYex9-0005vF-5C
	for grub-devel@gnu.org; Mon, 29 Sep 2014 13:42:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XYewE-0000jC-HH
	for grub-devel@gnu.org; Mon, 29 Sep 2014 13:41:39 -0400
Received: from mail-la0-x235.google.com ([2a00:1450:4010:c03::235]:37131)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XYewD-0000c4-Lj
	for grub-devel@gnu.org; Mon, 29 Sep 2014 13:40:42 -0400
Received: by mail-la0-f53.google.com with SMTP id gq15so833231lab.12
	for <grub-devel@gnu.org>; Mon, 29 Sep 2014 10:40:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=NtCd+B9sKxAQtxwy1CqIWhV4Y56vDFWC+mkAryAzy88=;
	b=OV9JFkLnoreDxI8Ppn0xUvpgi858uIOfukqVNRgXTwqOKaAHaHXgPOCpZjHRUEFeNn
	f4LHebSJXYm3C3g1C9CAVAxqwlX98oaLAh3fIHlZ8Ztfa1jfoFe/KrFpF7vlgfCg+rdg
	2xT4pU2HTxknUDY9rJVEOyCPcJE5BFl+4h4Z4Voy5IJomtpY5zPjsYTRgMbvjxJ9jS83
	K8GnI2xCuggGP9guHVavlM578JmKak4m0elIB636DJ9qBknbjstoEp5CpVO12Zu+ZVGN
	sunqqDjmrESJJXV9zOZPVORshpb/vu9VcPDWMMQkE0q6rHNBTikTRBTvF/70+zUzI0AV
	SqNg==
X-Received: by 10.112.156.129 with SMTP id we1mr1232794lbb.88.1412012435095;
	Mon, 29 Sep 2014 10:40:35 -0700 (PDT)
Received: from opensuse.site (ppp94-29-94-89.pppoe.spdop.ru. [94.29.94.89])
	by mx.google.com with ESMTPSA id
	ll12sm5090505lac.45.2014.09.29.10.40.33 for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 29 Sep 2014 10:40:34 -0700 (PDT)
Date: Mon, 29 Sep 2014 21:40:32 +0400
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: get partition by name
Message-ID: <20140929214032.5364e8f8@opensuse.site>
In-Reply-To: <CAN9vWD+VbyKV_Qi609W+0QZ_aXS6p55xeHJ+uEq011Aaht5LSQ@mail.gmail.com>
References: <CAN9vWD+Trv9D3VAQzBUPo-6XqmQEY5==+y2hZ64BgfXyB4UT0A@mail.gmail.com>
	<20140929110401.GA10711@riva.ucam.org>
	<CAN9vWD+VbyKV_Qi609W+0QZ_aXS6p55xeHJ+uEq011Aaht5LSQ@mail.gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.23; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::235
Cc: sigmaepsilon92@gmail.com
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
X-List-Received-Date: Mon, 29 Sep 2014 17:42:28 -0000

=D0=92 Mon, 29 Sep 2014 19:20:07 +0200
Michael Zimmermann <sigmaepsilon92@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:

> as it seems this commands looks for some filesystem specific label only.
> What I need is the partition name set in the GPT/MBR partition table.

Please explain where name is set in MBR partition table.

>=20
> On Mon, Sep 29, 2014 at 1:04 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
>=20
> > On Mon, Sep 29, 2014 at 10:25:51AM +0200, Michael Zimmermann wrote:
> > > currently GRUB allows selecting partitions by the partition number on=
ly -
> > > like (hd0,11).
> > > Sometimes - especially for embedded systems it would be useful to be =
able
> > > to select them by the name define in the partition table. like:
> > (hd0,boot)
> > > or (hd0,rootfs).
> > >
> > > Are they any plans(or existing features which I missed) for this?
> >
> > Use the "search" command.
> >
> >   https://www.gnu.org/software/grub/manual/grub.html#search
> >
> > --
> > Colin Watson                                       [cjwatson@ubuntu.com]
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >


