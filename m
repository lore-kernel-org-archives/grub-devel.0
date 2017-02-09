Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cbuxb-0003Xd-Fg
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2017 15:04:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47648)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andx7072@gmail.com>) id 1cbrrp-0003SH-B4
	for grub-devel@gnu.org; Thu, 09 Feb 2017 11:46:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <andx7072@gmail.com>) id 1cbrro-0002qt-JQ
	for grub-devel@gnu.org; Thu, 09 Feb 2017 11:46:45 -0500
Received: from mail-io0-x235.google.com ([2607:f8b0:4001:c06::235]:33744)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <andx7072@gmail.com>) id 1cbrro-0002q5-F9
	for grub-devel@gnu.org; Thu, 09 Feb 2017 11:46:44 -0500
Received: by mail-io0-x235.google.com with SMTP id v96so21467469ioi.0
	for <grub-devel@gnu.org>; Thu, 09 Feb 2017 08:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=youQSbDITKQEa1gS6nqyeVz5VaTaeQskZbMaGveY3mY=;
	b=Agja1z8aewEIKV5PHfHamJab4Y22sUh48V6S7tmDrzB2sd5a7KmvCvorDJzVKw/Cs5
	Axb0vpZ8wTyhr5Re8+eho78PStPaDnG8gBLMNCw7iTOm7qskvKs3Ai2eUybN5vxrp3jP
	1OaDdTxuR2J7J/e+DbwilrUDTKUR1+10P0asUGqcv/nmfUbRB1oeo06aWIJKCjQFSWDM
	c1mSS//sfxAC54brCVYvdU3NBKmi13sqlljUas3QqNUuxszBAtcQGV0aNZyZ3nn+PBjF
	u5tDlMUSo/3dy+f/RVbhKlPUhKShfkB7nkayZAEr1k57KdzsFu3MwlEn8GwCUmjycRbz
	brhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=youQSbDITKQEa1gS6nqyeVz5VaTaeQskZbMaGveY3mY=;
	b=LjcUw/okb5IMlk11rPkObLzRRcHJu3d7CqgXOnUpZ+//dmnNT5WYudGZyE4MIMmsiN
	swkumjx/xijtldo4ra3enaGt3U3WgBE1qYIR9Ns0JyvQYcCZYXlYiw9c2YTMMRwafpeh
	0KnWmasWPj8aB9OIR5W+9h8NpKCpr0vHAjXvOpo//8HrMoA0M/FLSBsKgWDDCc8iNiCI
	uTsKcRvh7E/U2jI9N9RiEuwdKiftOj3k6N9pAnXgWSetUTDOQ2xNUgzaE5i4X5o2AZ+I
	HvPQF2YXICoDS9KNj82gykkaDTcFMHNGIKpjBEUNKodu+eQ03tdoN6sNpwq4Tt+vbQ/m
	2pEQ==
X-Gm-Message-State: AMke39mXzHCVWL0NDJZS06Ut/zGgxpkViIEdSRfQonlYDe7cdwHkMZrW9N1RhmiXkAwEgOf4ksAd8ETcQsabuA==
X-Received: by 10.107.134.36 with SMTP id i36mr4096333iod.168.1486658802122;
	Thu, 09 Feb 2017 08:46:42 -0800 (PST)
MIME-Version: 1.0
Received: by 10.107.174.67 with HTTP; Thu, 9 Feb 2017 08:46:41 -0800 (PST)
From: Andre Bigijani <andx7072@gmail.com>
Date: Thu, 9 Feb 2017 20:16:41 +0330
Message-ID: <CAGjSRkgreqa+ao2ySFaVXNT1pg5AbzTFWVJYgLP_Y7mFxb4Tiw@mail.gmail.com>
Subject: Quation about build grub source code
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a113ece48cd901e05481bb96d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::235
X-Mailman-Approved-At: Thu, 09 Feb 2017 15:04:54 -0500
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
X-List-Received-Date: Thu, 09 Feb 2017 16:46:46 -0000

--001a113ece48cd901e05481bb96d
Content-Type: text/plain; charset=UTF-8

hi,
I'm develop my own simple os and for boot it i wants to use grub
how can i compile grub source code with cygwin64 in windows for get
loader.o file?

thank you.

-- 
-- 
Best Regards,
Andre Bigijani

Email: andx7072@gmail.com <andx7072@yahoo.com>

--001a113ece48cd901e05481bb96d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">hi,<div>I&#39;m develop my own simple os and for boot it i=
 wants to use grub</div><div>how can i compile grub source code with cygwin=
64 in windows for get loader.o file?</div><div><br></div><div>thank you.<br=
 clear=3D"all"><div><br></div>-- <br><div class=3D"gmail_signature" data-sm=
artmail=3D"gmail_signature"><div dir=3D"ltr">-- <br>Best Regards,<br>Andre =
Bigijani<br><br>Email: <a href=3D"mailto:andx7072@yahoo.com" target=3D"_bla=
nk">andx7072@gmail.com</a></div></div>
</div></div>

--001a113ece48cd901e05481bb96d--

