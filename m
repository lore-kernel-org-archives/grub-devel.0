Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP8OL-0000b3-Tk
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 12:29:02 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43362)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1hP8OK-0000Zf-D5
	for grub-devel@gnu.org; Fri, 10 May 2019 12:29:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1hP8OJ-0003VQ-I4
	for grub-devel@gnu.org; Fri, 10 May 2019 12:29:00 -0400
Received: from mout.gmx.net ([212.227.15.15]:44385)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <scdbackup@gmx.net>) id 1hP8OJ-0003Ui-7P
	for grub-devel@gnu.org; Fri, 10 May 2019 12:28:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
	s=badeba3b8450; t=1557505737;
	bh=1O5rI6D0Kn21kIvVy0WJfptFEY+x+Hgbod7ZmmhiUyg=;
	h=X-UI-Sender-Class:Date:From:To:Subject:References:In-Reply-To;
	b=kNLOV22gumk39hxwgJtd5Rr6PUePtzYWJjRcAA3g/GwoZ/4svD9AqXjFCqrxlHTWl
	eaYeXa4k3vYF4ZztKRJwWvvpBZtjorNFl503hVqSlZlfI9uDmfSWL1ol1QJ1qw/1P9
	KIjiBtAyjGYb0Gc5JC8wRbL6nlfLeP71SpP2WPDw=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from scdbackup.webframe.org ([79.222.46.132]) by mail.gmx.com
	(mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
	1MTiPv-1hHCQW115x-00U1Ob for <grub-devel@gnu.org>;
	Fri, 10 May 2019 18:28:57 +0200
Date: Fri, 10 May 2019 18:27:17 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Content-Type: text/plain; charset="utf-8"
References: <20190510161208.njs55mwqmgaaguqm@pelzflorian.localdomain>
In-Reply-To: <20190510161208.njs55mwqmgaaguqm@pelzflorian.localdomain>
Message-Id: <8500678464857229488@scdbackup.webframe.org>
X-Provags-ID: V03:K1:Lzt0n5C5jfpXzJJMEF8qiZGBtfcly3V93xXAtV21M8f/07oj6nK
	JX8gis7OvRskc+FEguSRIDdDHC0vE62V8zV1JUVfFMxCErOSGHtoiwh21S1q9wOnjP1F/A8
	GUMAO7+GDoEgKmAy+FEu94BvaA4uCOyhFN/L3/Kevby2FXkUYySisqf7wM0yfV3L+D05+LH
	hmQw02DVL82UFc3+bePRw==
X-UI-Out-Filterresults: notjunk:1;V03:K0:umtraRaPlb4=:py5a5JmQQVXtI6ef5xzkze
	K1/p9mNK7vnvCTgHZqeS4MLIM51Py8wNq1FsJaoP/2WuFz3RXgRwVcy6rfam7NH00mW5GACCK
	wYOd45XouOStmYlQMNFRvFtZljiJ46oGJyrJUg3C20Nc7AoDW2m/6jXnZYb2yZL5IBb1Fhxac
	jN2mDWv2NhdZ+TR59S0G835Za8VJwe/rTkYFch2yuEtd2FRnH/o5ysx0eohgfQW3fheTCcM4r
	Bg7yweLkRWi2FpF0bJ+E9z6o4Qic8c7s8wPLn8SDwZ3galsAGleRfLQ22zRgEYLpdTSzIhJMN
	WhcoPNqkjx5ZPThKEXRchP0+fhrYcc5Rbge4Eq1NeFvEm/r2Ybph8I6YPegqzHOIjgLLfCkke
	hSqs4DNO0kHaviTgpdD8A6F36y+uwKPVXw+Se84Y56Y7CEu2aQy0w4Q8Z1tcrC9wj1ftTNGJ1
	AxMQ39tbR8TL8OSnuJzuIzjsCYRw80NSS3UVTb9i4iOi8FVzOoXV3ei6gOnuChNT0MtRx4BPD
	635qxRHhiDXgmKEcp1+yxou6r8OlntMEI5JhctYffrzMMMbJ8l1AMh7oSyewS/pufb4xL0G2Z
	tXmdsyYOvcVGmeSRM3vTqgmyhQzHHMo937c5iHeNaUYADHPbiM3q2cHDIzhdMauj4FiTmClrr
	PSM+F74Yh2WXN7z22xusTXSJ+SiOPPgPeIRAOoD10W5eTOt1Zn6JwNUfbGxtwpeo5T44jjBxX
	HGXXRqc/R4o9/uacmS3y+hhlA6ZSthU4IZyCNVRpFqvUleazB1SvQXV9CR4e4t09bs5T4kiib
	6Kk9G65DQ0CVngzAT6bH7ddcUz4e/BwSbnmnJHj623uMEaz3ScpdYzbsoJIW1TjcMQvPqAbLh
	mWr4KAPZeuolTNLKiB0Z4JGvJrAsW8CDi/sAIQhctttKnzWFe6nhJBmJfEZ+xIpwgR38i2JJY
	UvYiWZcWeGg==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.15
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
X-List-Received-Date: Fri, 10 May 2019 16:29:01 -0000

Hi,

Florian Pelz wrote:
> This is not an install ISO but a USB install medium.  The USB drive
> was written by the Windows Media Creation Tool.  Copying instead a
> Windows ISO created by the Windows Media Creation Tool to a USB drive
> does *not* yield a bootable USB drive; it does not even boot on other
> computers.

This would bring the MS-World back in sync with my understanding of UEFI
specs and other info sources.

But there are substantial rumors that the ISO boots from USB stick.
Microsoft is said to advertise it for DVD+R DL and USB stick.
(I could not get my hands on ISO or advertising yet ...)


Whatever, if your USB stick has an EFI partition, then you could try to
spoil it for your Macbook by writing the partition slot or the whole
partition table. The byte offsets like 446 or 454 are counted from the
start of the EFI partition.


Have a nice day :)

Thomas


