Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ck74M-0006iO-Tl
	for mharc-grub-devel@gnu.org; Sat, 04 Mar 2017 05:37:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34994)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ck74K-0006ht-Gf
	for grub-devel@gnu.org; Sat, 04 Mar 2017 05:37:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ck74H-00021n-EB
	for grub-devel@gnu.org; Sat, 04 Mar 2017 05:37:44 -0500
Received: from mail-lf0-x22a.google.com ([2a00:1450:4010:c07::22a]:34618)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1ck74H-00021f-6x
	for grub-devel@gnu.org; Sat, 04 Mar 2017 05:37:41 -0500
Received: by mail-lf0-x22a.google.com with SMTP id k202so56395232lfe.1
	for <grub-devel@gnu.org>; Sat, 04 Mar 2017 02:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:content-transfer-encoding:mime-version:date:subject:message-id
	:references:in-reply-to:to;
	bh=+IBe13oy3eC5vtRQu97VynpGyTIxyJEiDtUAz2fr2yI=;
	b=evr65TBY4gAr0papaNlmeVJo2bEy3k8N659LqyX1NnE5vZY5mcVdmrZ9X0NhD0e6O6
	k5teeR57gd5+Voz/X9hIaxBXaYdZv+11B3rgrTZyshK1cLZKBr3+KnI0wz1DqseBtYTg
	l8UL9lrOtrfGQNgzRoZOwbWAh+0BZgWDP0iSr6G5/iAzDtaUK4uZgCZ8rGw30LOtHt0z
	pwDFBA+oZZ3XQF0LwZA1oglo1o1R9oTRvvXKqGQ3ZMqJYDSpe9hmRqz+s5xXFmZXEnxc
	hNX6Os1toWlG8TlWGdxuVuJ3PY6Qp0M7xNaYkwHvfxdewUDmJNibIpQzJgTi0Vzc6hjW
	8yHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:content-transfer-encoding:mime-version:date
	:subject:message-id:references:in-reply-to:to;
	bh=+IBe13oy3eC5vtRQu97VynpGyTIxyJEiDtUAz2fr2yI=;
	b=XpPmnaiieoBkUYouh3EbDFZavI7qDbCbW/QQXMEs9UZI41Iw51gtM5tZxNAncErQ26
	VewFViJLD8jlXNpBd2GcOdiVhLII3SI/SiM3retMjjeDDBkgD8fc4calX75ojS3Q0opt
	7hKDG2J1iD78nz40dtTOJmjCBMFKlJt4CzKl02vljP8OcwroavYrj98I+D+VVprIMVD0
	UR0Aw6R4hNJ79A0/aqqQwR6KXBFv6GYifmP6pSM/GYWHT9wC6g04teJyvPFc0U7+wsM2
	bqiLQ4ebLpxKoyjTyyVInn7jIAKFqK0EMJgPWmPF4xrvoidH2SqcB1v+H1vSAxbixpCA
	8liQ==
X-Gm-Message-State: AMke39n4xwSi8zwwaBjiolfnKVOFSDPR1J1Tx0STCHiO1Ni4mRxJwTnQJTjCWI2vfrv2aA==
X-Received: by 10.25.24.193 with SMTP id 62mr2304549lfy.12.1488623858162;
	Sat, 04 Mar 2017 02:37:38 -0800 (PST)
Received: from [10.167.116.84] ([213.87.139.209])
	by smtp.gmail.com with ESMTPSA id s81sm742175lfi.41.2017.03.04.02.37.36
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 04 Mar 2017 02:37:37 -0800 (PST)
From: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain;
	charset=koi8-r
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
Date: Sat, 4 Mar 2017 13:37:35 +0300
Subject: Re: Menu for booting BTRFS snapshots
Message-Id: <49509A0C-8978-43EE-A64C-820DBC854A9B@gmail.com>
References: <CAANLjFoVbytniNFJeiA-ujcVdh2+=BbFrZ_ZL7127YiR=Padkg@mail.gmail.com>
	<CAHh2SOT14+cs7=UwNQSuo2Jk3XX3fCNgPLPtVRM9Ux2bjYX8wg@mail.gmail.com>
	<CAANLjFqCD0dN1MX08b7w2SvtMwLPC6dWBV2jXFbWFKrUforX2g@mail.gmail.com>
In-Reply-To: <CAANLjFqCD0dN1MX08b7w2SvtMwLPC6dWBV2jXFbWFKrUforX2g@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (14D27)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22a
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
X-List-Received-Date: Sat, 04 Mar 2017 10:37:45 -0000



=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =D3 iPhone

> 4 =CD=C1=D2=D4=C1 2017 =C7., =D7 4:02, Robert LeBlanc <robert@leblancnet.u=
s> =CE=C1=D0=C9=D3=C1=CC(=C1):
>=20
>=20
> menuentry 'RXE Snapshot' {
>       load_env -f /snaps/rxe-boot/grub2/grubenv
>       configfile /snaps/rxe-boot/grub2/grub.cfg
> }
>=20

Grub.cfg as created by grub-mkconfig loads $prefix/grubenv which overrides w=
hatever you got from your other grubenv. $prefix does not change when you ru=
n different config.

It is not the first time I see similar issue. I think grubenv should be sear=
ched relative to current $config_directory, it is not as much property of lo=
aded binary, as property of current configuration.

Could you try to change your snapshot grub.cfg this way and see if it helps?=
 You can then remove explicit grubenv load.


>=20
> # cat /mnt/btrfs/boot/grub2/grubenv
> # GRUB Environment Block
> saved_entry=3DRXE Snapshot
> ###########################

Grub-editenv list would be enough.



