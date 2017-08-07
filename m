Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deixj-0005Hi-4N
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:24:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38670)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deixg-0005G6-MN
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:24:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deixf-00079R-5I
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:24:52 -0400
Received: from mail-yw0-x22a.google.com ([2607:f8b0:4002:c05::22a]:35711)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1deixe-000799-Vf
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:24:51 -0400
Received: by mail-yw0-x22a.google.com with SMTP id l82so3620131ywc.2
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:24:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=WMpY/+aYYYU1rvNqEPzs5CEhfu6Og0oG3deNwovF1Dw=;
	b=hzmTnqe5laiFMEsfkfjfqOXxFlZYUL4jLxGtaJ4WzcLhmnrY41WrGy5+6lfQahHNZ8
	qvD0EJw0jKCUmW4x4HcSG4Y7xddpES7dx8A/JmdVtFZI2T/x2OoWydGA5QBbzBsABnKH
	rYI+UoVQBJ6G745fwbBn1GRI5jQHnRD8Ok75IIV58vCUN7g26qI1047/Hk1i0AKpV9NP
	hv3k7A2a8nVM0/PG1wE8NwVHNTGAq4jedHD4SzoZaTtPcrdX51+x2AlQdurUtRwieMv9
	YDMSwKXK5+ppfymJjnltj/+cVIEZsUuBgm2snulYPFahn4Vx+hti2mU9dfWIa4E9JVga
	6hmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=WMpY/+aYYYU1rvNqEPzs5CEhfu6Og0oG3deNwovF1Dw=;
	b=Od2KgFm3N00pvUYuYKMi+Kz5beW8DtyxAKvZHAA27qI3r/mwfFCtEfnFMw/hTk0xzW
	L0zhzx9PFKV5teroUkM9rayc2CzkJh2tXW4IoYXT5zuDo2WkuY+VS7Jl0zWfT2bQDaMv
	D/iLqJlBNNZ1NuvCXveHNI4yJg33l1jDRlfpfESKJYSUWvft8DliEI7qSyQXrLiK+60U
	aC/aL7W9nbyXr87AATtWcwXf5oXnVFqEFYxcq0UPyOtmZmVnLzDN3G5PiP9pMKP1HAbF
	gL2QmC/H8lcZr9U2v1FQnnRy3A0HWjKn1jSwC9VQO0VOMlX4i+2A+r2n3CV7B+lHvidr
	LOUQ==
X-Gm-Message-State: AHYfb5hwOU3IXL+PQAd09OSxbfxRyprdoT3Obn4/5cKD9hbJUIZfNT6t
	nL24BfxqBmDBLT9lCQ7yEhro58NyqdVW
X-Received: by 10.129.177.4 with SMTP id p4mr610904ywh.23.1502115890048; Mon,
	07 Aug 2017 07:24:50 -0700 (PDT)
MIME-Version: 1.0
References: <8547b92e-8df0-63a5-25bb-29a85921f418@akeo.ie>
In-Reply-To: <8547b92e-8df0-63a5-25bb-29a85921f418@akeo.ie>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 14:24:39 +0000
Message-ID: <CAEaD8JMNcTotU=W5CUohuQt6oSR4yxpoVUs65fJmkeMkE0q1_w@mail.gmail.com>
Subject: Re: [PATCH 2/3] crypto: switch nonstandard escape sequence to its hex
	value
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c145a5809b76c05562a9c2b"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22a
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
X-List-Received-Date: Mon, 07 Aug 2017 14:24:54 -0000

--94eb2c145a5809b76c05562a9c2b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please change this place to rather use GRUB_TERM_ESC and then
change GRUB_TERM_ESC definition

Le Thu, Aug 3, 2017 =C3=A0 6:13 PM, Pete Batard <pete@akeo.ie> a =C3=A9crit=
 :

> Regards,
>
> /Pete
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c145a5809b76c05562a9c2b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Please change this place to rather use=C2=A0GRUB_TERM_ESC =
and then change=C2=A0GRUB_TERM_ESC definition</div><br><div class=3D"gmail_=
quote"><div dir=3D"ltr">Le=C2=A0Thu, Aug 3, 2017 =C3=A0=C2=A06:13 PM, Pete =
Batard &lt;<a href=3D"mailto:pete@akeo.ie">pete@akeo.ie</a>&gt; a =C3=A9cri=
t=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">Regards,<br>
<br>
/Pete<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c145a5809b76c05562a9c2b--

