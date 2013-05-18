Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UdiAW-0004uO-Iw
	for mharc-grub-devel@gnu.org; Sat, 18 May 2013 10:31:32 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55624)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UdiAP-0004mn-G5
	for grub-devel@gnu.org; Sat, 18 May 2013 10:31:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UdiAJ-00024r-KJ
	for grub-devel@gnu.org; Sat, 18 May 2013 10:31:25 -0400
Received: from mail-pd0-f171.google.com ([209.85.192.171]:33068)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1UdiAJ-00024Y-El
	for grub-devel@gnu.org; Sat, 18 May 2013 10:31:19 -0400
Received: by mail-pd0-f171.google.com with SMTP id t12so2456845pdi.16
	for <grub-devel@gnu.org>; Sat, 18 May 2013 07:31:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type:content-transfer-encoding;
	bh=ykIHEtcS2Lrd0PdtN9YPu7DRIJvcSENT4YJF+sb1vgY=;
	b=j3tx8beNW+NnSJwLqi6Nt1pntZnbkPJ6oOiJD1dPkJQjqUniAsRam1uDI1IcyOl4de
	PENRLvmDl6ntBjqcbX8HbTXJZEAWY6NdbB3zLG9BWFPEqM2P6ZjVbs3HS6ZlyIquQBmQ
	MQJFXiVmzrrcxg/a91UHPZyMldwi0yZFOE8nJn6H0SYJOpHt+kg3klR1xfdJdyvIPob3
	mgdDUQn1UPf9V0v0TByBDtmu8sLJ4bXEt4wz+myFTdrIl0JHj6PPOTX08wwzIZ2Uu5fz
	vcLShW/OUoCFxSXyNr5Xw69nEXt1euNUTlOUf+lPdHx6dd352g5kpgXfN1EJaVgJYcm0
	j/Zg==
MIME-Version: 1.0
X-Received: by 10.68.201.5 with SMTP id jw5mr2935951pbc.40.1368887478307; Sat,
	18 May 2013 07:31:18 -0700 (PDT)
Received: by 10.70.14.227 with HTTP; Sat, 18 May 2013 07:31:18 -0700 (PDT)
In-Reply-To: <5193AF4E.80101@gmail.com>
References: <CAG=dCO3baBCPAdu7HjkktVsJb3YsfTb16BR_erYGJP27osioMQ@mail.gmail.com>
	<515BF190.2010604@gmail.com>
	<CAG=dCO3U6WVuAxr+izuycWHQePK-gVcRN9AXvDfiR4eZ87Y3eg@mail.gmail.com>
	<5193AF4E.80101@gmail.com>
Date: Sat, 18 May 2013 16:31:18 +0200
Message-ID: <CAG=dCO2nW=S3qRtdRc58s-OWuH=SG-UP9H2s_7EXEj6-5yF5XQ@mail.gmail.com>
Subject: Re: [PATCH] Add DragonFly BSD disklabel64 support
From: =?UTF-8?Q?Rados=C5=82aw_Szymczyszyn?= <lavrin@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.192.171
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
X-List-Received-Date: Sat, 18 May 2013 14:31:31 -0000

2013/5/15 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Comitted after correcting several problems including the fact that image
> you provided contained bootloader.

Great to "hear" that!
I'm not sure about a bootloader right now (DragonFly's fdisk might
place one by default when creating a partition table), but the UFS
filesystem contained the Multiboot example kernel. I should've told
you about that in the first place, sorry.

