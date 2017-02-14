Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cdS0Q-0000ed-NR
	for mharc-grub-devel@gnu.org; Mon, 13 Feb 2017 20:34:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50812)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1cdS0O-0000eL-DW
	for grub-devel@gnu.org; Mon, 13 Feb 2017 20:34:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <r@hev.cc>) id 1cdS0K-0003b7-CL
	for grub-devel@gnu.org; Mon, 13 Feb 2017 20:34:08 -0500
Received: from mail-ot0-x244.google.com ([2607:f8b0:4003:c0f::244]:34624)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <r@hev.cc>) id 1cdS0K-0003aw-7l
	for grub-devel@gnu.org; Mon, 13 Feb 2017 20:34:04 -0500
Received: by mail-ot0-x244.google.com with SMTP id 73so14400508otj.1
	for <grub-devel@gnu.org>; Mon, 13 Feb 2017 17:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hev-cc.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=+eLOHyaj2Ujdf18oduPTBQUxjnwmSJU5G1GSxvE2qQo=;
	b=1n9MgQVlKI/r3z+BNOS/k1VaBIgAWdMLCWzxa36Eab4txPxlWLqBpG3DBMN8MeIAQz
	eCciGhPnQWfivug/9as5tAUdOTQIS6X9KK2dsX0PD+XPgCmzt3fYU1oRwBg4FDmXxCI5
	9Ntd6/2VjOwWoagLfsQZe210uCELglcAhIt3kk4mbATpyWJmfuISd9h8hn1gqp3L8r0V
	QGHem9NWd4PlXAH66zsHfVWCG/IyhU1D6dRDE8Xd7xkcPSom5qLz1CEo+ilncDI49mgJ
	gh2gbVcOJHVb2dBXwfU/grRi9/espJAnOF2fK8xXFEt9VfHiw3ox4oBmJ2L/rTzZY/92
	An+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=+eLOHyaj2Ujdf18oduPTBQUxjnwmSJU5G1GSxvE2qQo=;
	b=D9QU3/XUxXIDsQOGWsiE45TgvZ5joe0jynGPT+u/QFQn3NkkS3qwz9a38fGYDs5KlU
	F06BV/aiZqiNC4w7PxdF17WaTjwrNqILmJDQAu0/cKyTpudHuHY5wSYgtQV0ikTklUM4
	CQbNTbP8Pj33ZfTsjFi3VjxQUlDPqGHgpQCBOyQDVkc6L3G7nvuVuaYTmEfcXc7N7UZa
	OCcqtzM28wymEVM/0uvO4O631qMvQk5rAyVBxSanPenCTImu9X2EAOiG80K5c4SIruSL
	4HTxio1uk4PereXX26EAkY4nrOswpUXj/TWfC2N2pkLA917qc5sXQl51vUPg3Ou5mOsF
	2+Cw==
X-Gm-Message-State: AMke39kI7LMWRZeqs8scoQl2qvgN2wgNxXmdUEFQ5xLk9n7ZKlTRWDBNW5FemJMCdW5cZBX02nVAE5FYixLdDA==
X-Received: by 10.157.33.88 with SMTP id l24mr16053418otd.217.1487036043586;
	Mon, 13 Feb 2017 17:34:03 -0800 (PST)
MIME-Version: 1.0
Received: by 10.157.61.3 with HTTP; Mon, 13 Feb 2017 17:34:03 -0800 (PST)
X-Originating-IP: [198.176.58.11]
In-Reply-To: <CAEaD8JPMEEQrNAKZ5iPzO_EtTW7VU7J7rUBQXh9dGWYMRdK8hg@mail.gmail.com>
References: <20170213155750.25852-1-wangr@lemote.com>
	<ec2de9f4-a1dc-103c-6408-a564799427d9@gmail.com>
	<CAEaD8JPMEEQrNAKZ5iPzO_EtTW7VU7J7rUBQXh9dGWYMRdK8hg@mail.gmail.com>
From: Heiher <r@hev.cc>
Date: Tue, 14 Feb 2017 09:34:03 +0800
Message-ID: <CAHirt9jCO4J6EF0h0FQ_6gx4+ed7FzGF-ptvUVEpQWVxHwpd4A@mail.gmail.com>
Subject: Re: [PATCH v2] mips64: Add support for 64-bit MIPS.
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c0f::244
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
X-List-Received-Date: Tue, 14 Feb 2017 01:34:10 -0000

On Tue, Feb 14, 2017 at 3:29 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> On Mon, 13 Feb 2017, 20:05 Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>
>> 13.02.2017 18:57, wangr@lemote.com =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> > From: Heiher <r@hev.cc>
>> >
>>
>> Before going in more depth for review, could you give more details which
>> platforms are using it, what ABI is targeted (n64? something else?) Is
>> MIPS going to be included in official UEFI spec?
>
> Also it seems that it targets yeeloong's and fuloong's we already support=
.
> I'd like a good justification for this port over existing ones as it will
> surely need maintenance, so we need a benefit to justify maintenance.

The yeeloong and fuloong are based on Loongson-2 cpu platforms, They have
been discontinued. In future, The new products will switch to full
64-bit softwares
(from firmware to operating system).

The exist mips port is mips o32 ABI and for non UEFI platforms in
GRUB, This port is
for MIPS n64 ABI and UEFI platform. I think using a new cpu type
mips64 is better.
The code is clear for maintenance. ;)

>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Best regards!
Heiher
http://hev.cc

