Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBHcC-0004Fj-VK
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2016 03:48:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56658)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cBHcB-0004El-2f
	for grub-devel@gnu.org; Mon, 28 Nov 2016 03:48:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cBHcA-0007Pf-8Z
	for grub-devel@gnu.org; Mon, 28 Nov 2016 03:48:43 -0500
Received: from mail-wm0-x230.google.com ([2a00:1450:400c:c09::230]:35707)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bjorn.forsman@gmail.com>)
	id 1cBHcA-0007PJ-1b
	for grub-devel@gnu.org; Mon, 28 Nov 2016 03:48:42 -0500
Received: by mail-wm0-x230.google.com with SMTP id a197so197764623wmd.0
	for <grub-devel@gnu.org>; Mon, 28 Nov 2016 00:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=WuNmTPPk/Zt7EV3ExZ/aZ2JMZ6XwRFWMWAtQq5jO3b0=;
	b=w8athkZKFCfLqxDqOgqB5IKV1kSvaPV1nD9E+VKdsg/8M2x7B3A97TkxyFEAYt5KI+
	wt2I5N8r3QJlh4zmgQUzn6CBFY+9PmC++1OSyYoxUAoJRygtFMriE+x3dMjUruy6r7NY
	oN6rXSXHFcugGxPv8MJpG9bxynIVfmAqv5Yxzs5Azj8gRHKVNLkkOM38IML80iJN01eG
	wRdAwKw3ZiddWUTB5fa3TmTLqg4itvSQiQIT7EC2CnVN+AdqaxvUluquOKysL7G1KZrl
	1YvPZ/dO8qt5O6yVZyBqzx2+QaPKO77CHfMnvkyMaJ0GVYG2TjT726pUhgbNQk1EXTYY
	P1iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=WuNmTPPk/Zt7EV3ExZ/aZ2JMZ6XwRFWMWAtQq5jO3b0=;
	b=lJPiRKpQjpuD4DDczAF1IXvCNvtHFRRWpelTtCxS5gLb3lKppk6EIxRKGqfwrzR1w1
	0Bw89OsWVhE9qCh5Bf2jyGDf6xEuvW1OchpB/6mq8rZSJbKycb77c5lrdMHpdyUItLz6
	Dp6uEfAPqcYYztiQWl8bhOEtLSC3gPUHq7uvNZo3MAjwN4QEm96PIQpg4Ngv7ZR4lWtb
	u/szNWE1tYxnjYmEcIt/kpKzn+wIMOZpIRheBNvo/N8ytHvjs2Jz7tPKP+5Ua6xS5U4V
	4qIbiyZBrsWuRvxC55pdZb5fRs6EI/PGQYQEbYLkEiH22LjVg9FGogVaRzdFTQtEo5sQ
	Gs/g==
X-Gm-Message-State: AKaTC00vKDJ+76qqo1jlOUB0abqpYQw9LaOmHEOGcM/CC1k4tM0mI6lzp+Q4u6zaJlGjq/wXEBLacEFhJsBKHg==
X-Received: by 10.28.133.144 with SMTP id h138mr19430976wmd.12.1480322920647; 
	Mon, 28 Nov 2016 00:48:40 -0800 (PST)
MIME-Version: 1.0
Received: by 10.80.174.155 with HTTP; Mon, 28 Nov 2016 00:48:40 -0800 (PST)
In-Reply-To: <2832b6d2-cf7f-b8fe-340b-7dacb4b0dc98@gmail.com>
References: <CAEYzJUG9ExzfAqaRCh0RDqSD89t0iJ0YyKKcUB=dZX3kzDXBOQ@mail.gmail.com>
	<2832b6d2-cf7f-b8fe-340b-7dacb4b0dc98@gmail.com>
From: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Date: Mon, 28 Nov 2016 09:48:40 +0100
Message-ID: <CAEYzJUEiy6=cM==H4bVKxHY==_1AxaJqCkDeCpLO8icMCQHZ7Q@mail.gmail.com>
Subject: Re: xHCI driver
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::230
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
X-List-Received-Date: Mon, 28 Nov 2016 08:48:44 -0000

On 26 November 2016 at 10:29, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> 25.11.2016 15:43, Bj=C3=B8rn Forsman =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> Hi GRUB developers,
>>
>> My name is Bj=C3=B8rn Forsman, first time poster. I've been tasked to ma=
ke
>> an xHCI driver for GRUB at my $dayjob. The end goal is to have smart
>> card (CCID) reader functionality. We already have a working CCID
>> driver on top of EHCI. I have no prior experience with xHCI (nor EHCI
>> for that matter), so this is quite the learning experience :-)
>
> What platforms do you target?

i386 PC platform.

> Note that on most platforms grub relies on
> firmware services to access devices, so those direct hardware access
> drivers simply are not used.

You mean like (USB) disk access? Yes, I recently found out about that.
I wondered how GRUB was able to boot a Linux system on my USB 3.0
ports without xhci drivers, but then I learned about 1) all the stuff
that BIOS does and 2) how GRUB uses the BIOS to access disks
(${grub_src}/grub-core/disk/i386/pc/biosdisk.c).

For our project, smartcard reader over USB 3.0, we have to implement
that ourself. BIOS has support for that (AFAICT). (On the other hand,
looks like UEFI might have something.)

Best regards,
Bj=C3=B8rn Forsman

