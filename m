Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gbHJc-0000NW-Nu
	for mharc-grub-devel@gnu.org; Sun, 23 Dec 2018 22:54:04 -0500
Received: from eggs.gnu.org ([208.118.235.92]:35588)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <levibradford1@gmail.com>) id 1gbHJb-0000Ld-0v
	for grub-devel@gnu.org; Sun, 23 Dec 2018 22:54:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <levibradford1@gmail.com>) id 1gbHJX-0000tp-Js
	for grub-devel@gnu.org; Sun, 23 Dec 2018 22:54:02 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635]:36432)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <levibradford1@gmail.com>)
	id 1gbHJX-0000tL-Ed
	for grub-devel@gnu.org; Sun, 23 Dec 2018 22:53:59 -0500
Received: by mail-pl1-x635.google.com with SMTP id g9so5114678plo.3
	for <grub-devel@gnu.org>; Sun, 23 Dec 2018 19:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:content-transfer-encoding:mime-version:date:subject:message-id
	:to; bh=eUQo1mXfQPOSciSf2jgKL+VoM5dueBWRRtvRBStj9jk=;
	b=DVfKOnX1SYzhCpBDnQO4WL7oZBw8ENFSl3N3JwWCrVm/0E2CnehG6rk5PjM3LAynCK
	2zgrs0rmh5T+aT7I6kKd7lhtMgun70Kbx9Dq1jxA7worJfnSnBXY8c+geM3fmi7C1jTi
	xf6eaqA21dDsWATZrxlP6WHPMZy52fNvLvcMBhyRe8F6xPu/Ti7suWmfQC7dtkVagGiQ
	GOXUDG5KAcX68VmUS1D/lXfxCuOUpqu00Rw/9JacB7+hzqCddC64mYV41W1bh2AyUSxJ
	W8NbG/SOh94Rz4hqShoWyZz/CXPOGBu939NfuNmCQjDE1DBaZ0Dzw0vzGoCqzsRfGWI5
	41tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:content-transfer-encoding:mime-version:date
	:subject:message-id:to;
	bh=eUQo1mXfQPOSciSf2jgKL+VoM5dueBWRRtvRBStj9jk=;
	b=f7BDhL7TizGV+CRE1+gxfFK2oFs6cZ1Do8XzuMbuqnBjHVsgvS/DvqVcA1EzmQGsZZ
	0GHiN+OTA9rHokIgauSvgTOSJwd1xnX7uk9k0OUFx8GPt4HAp6hdhQ9c10eo0LXp2+QF
	luGyYaCbjgNWjTpWprPOt81vHJo7jfdQx6oNj6e7KpU6CREAUsTE8sh0mFRs8w5rfBBq
	ijSo8tq7yMMj7oBeIN/piLdtJAoim4tnl7pY9wSykJryuPE8DTPKRb1Mup6eMTcVjT36
	d/AoZxHCWDLUmXS8iGTD9W5Uh+gbeCq4AO9McZ7R4OsEPOxZSEzX9RepTKzsY+fXvKjr
	J0VA==
X-Gm-Message-State: AJcUukcfAmMeBshFR5SIXb7SBa94H5zeVMGUHJzmswl0wA5teUQPJDer
	pOqZBd0gRcykVk+WwHbz/p+JUmUp
X-Google-Smtp-Source: ALg8bN63Yn2H1FaOZlGVz/XUimf+5+Y/AvUJ81ip6vO18R3hJCc5szwTB+wd3p/NrQyZNG4mS6J4nA==
X-Received: by 2002:a17:902:4523:: with SMTP id
	m32mr11664252pld.53.1545623638229; 
	Sun, 23 Dec 2018 19:53:58 -0800 (PST)
Received: from [25.34.209.83] ([207.228.78.83])
	by smtp.gmail.com with ESMTPSA id
	y71sm56566627pfi.123.2018.12.23.19.53.57 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 23 Dec 2018 19:53:57 -0800 (PST)
From: Levi Bradford <levibradford1@gmail.com>
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
Date: Sun, 23 Dec 2018 20:53:56 -0700
Subject: Current Projects
Message-Id: <48AD8F13-CF1C-4B07-B05C-5F6422BCAEB8@gmail.com>
To: grub-devel@gnu.org
X-Mailer: iPhone Mail (16B92)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::635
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
X-List-Received-Date: Mon, 24 Dec 2018 03:54:03 -0000

Hello!

As a longtime user of GRUB, I find myself owing to those who helped make thi=
s excellent system. In return for your usefulness, I want to aid in developm=
ent. I haven=E2=80=99t been able to find any current =E2=80=9Cproject lists.=
=E2=80=9D I am making myself familiar with the code, but after that, I would=
 love to help the developer team.=20

Is there any chance someone could point me in that direction? I have moderat=
e C and ASM experience. Are there any menial tasks that need completing? I=E2=
=80=99m sorry if this question is out of place.=20

Thanks!
      -Levi Bradford=

