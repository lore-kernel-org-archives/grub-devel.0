Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIP4P-00009A-RV
	for mharc-grub-devel@gnu.org; Mon, 14 May 2018 21:48:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35400)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <intizarabe@gmail.com>) id 1fIMcP-00007b-C1
	for grub-devel@gnu.org; Mon, 14 May 2018 19:11:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <intizarabe@gmail.com>) id 1fIMcO-0001sU-L7
	for grub-devel@gnu.org; Mon, 14 May 2018 19:11:01 -0400
Received: from mail-yw0-x232.google.com ([2607:f8b0:4002:c05::232]:42799)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <intizarabe@gmail.com>)
	id 1fIMcO-0001qQ-Eh
	for grub-devel@gnu.org; Mon, 14 May 2018 19:11:00 -0400
Received: by mail-yw0-x232.google.com with SMTP id q7-v6so4107435ywd.9
	for <grub-devel@gnu.org>; Mon, 14 May 2018 16:11:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=kTipwEO163INDD6CGapAtgltkIEXCUAXft6+kjk1n2Q=;
	b=SMBc0z52Hsp1+VSWy864Iq4+I312q1kFKLpC0xXol1kSKuWN0AbkIsX38FGuakvwNP
	gqOe0otJLHcVVhnbrk1iBzArFnKxpWk5aA8COed758tBfBBJvsPxo4OuP5pB71JwGSWB
	vA303GG8dbCkFe/CDG6XERDaWGhUvZxq6SuwnKlckBFvM8VSAuAExIDYNj3C+ktgEQHT
	FIA4O8Ea2OQdOLziCOTtMR9qywf5L103FyRyPLjcx7xrvTX8M7/SaFTqD1HTXzrrsz2s
	nS6ToguWGEIKDLXmYjNPnPEeBru7elpAQP4Drq4T+MCuFojOeOagVSCVjiyyDvb9unbc
	Pu5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=kTipwEO163INDD6CGapAtgltkIEXCUAXft6+kjk1n2Q=;
	b=UmlnJeGy8fb5sSF0+CclrWMYAZJN02Vvs2OG4hPs3blBFgjqQSHeHvQKgeysbrXmgX
	KbMS1HFJ34KoK6fIvK2WAMhhwTklj/CFcPBwEQ0YS+6Ivam4cmStOvtif68JeLsGLB7c
	7rUp1HVd3d4vyu/vQkxHsuD8bEX5KwTN1tgGNQblaZUaYTCFPwoRj2WpqYPNMgXBxlC4
	EBEXFbfNPSiK4W3aexzhJf/G4c01CVEW4wVIhO/fyk4Taf2jUSHQfr62gT2fDxxd63bl
	6BphoUZq7hpfMqvFB3D3YQ4KWZLD/99z7jno2MOmSi4CBGyk4rGhlofOgqYACuQ5YLS8
	ZwMg==
X-Gm-Message-State: ALKqPwflprPWegpwa7YN3jvuICrNCiJqbi7PM4gpluJYHUwogJKN4o97
	T2Jl1Xk1bUpCMGThgAtOPsz1RPdkmrPoLp8BNhTuFQ==
X-Google-Smtp-Source: AB8JxZox2cOOtHxhv0dd2bS6joBrZDDoufuP4Qe0jw0e9UFz/qeU05yoMXBBtJjC3p5JsPdr/Qdu8BvEkF6MV6v5uT4=
X-Received: by 2002:a81:9c4a:: with SMTP id
	t71-v6mr5259948ywg.469.1526339459268; 
	Mon, 14 May 2018 16:10:59 -0700 (PDT)
MIME-Version: 1.0
From: Inzo Abe <intizarabe@gmail.com>
Date: Tue, 15 May 2018 05:10:40 +0600
Message-ID: <CAOwpLqj6REz0bUd5p7TqHo3fXhUndthUWVWRU4uZGG49dnTdqQ@mail.gmail.com>
Subject: Making TODO first
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="00000000000046c571056c32992a"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::232
X-Mailman-Approved-At: Mon, 14 May 2018 21:48:04 -0400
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
X-List-Received-Date: Mon, 14 May 2018 23:11:02 -0000

--00000000000046c571056c32992a
Content-Type: text/plain; charset="UTF-8"

Good day,
I am trying to improve grub.
Coukd you pls help me.

Thank you!

Serik
Almaty, KZ

--00000000000046c571056c32992a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Good day,<div dir=3D"auto">I am trying to improve grub.</=
div><div dir=3D"auto">Coukd you pls help me.</div><div dir=3D"auto"><br></d=
iv><div dir=3D"auto">Thank you!</div><div dir=3D"auto"><br></div><div dir=
=3D"auto">Serik=C2=A0</div><div dir=3D"auto">Almaty, KZ</div></div>

--00000000000046c571056c32992a--

