Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1asWe0-0006UI-Oj
	for mharc-grub-devel@gnu.org; Tue, 19 Apr 2016 10:28:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40715)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.andrew.lewis@gmail.com>) id 1asWUr-00083s-Vh
	for grub-devel@gnu.org; Tue, 19 Apr 2016 10:19:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.andrew.lewis@gmail.com>) id 1asWUi-0004ae-6b
	for grub-devel@gnu.org; Tue, 19 Apr 2016 10:19:21 -0400
Received: from mail-io0-x235.google.com ([2607:f8b0:4001:c06::235]:33382)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.andrew.lewis@gmail.com>) id 1asWUi-0004aa-1c
	for grub-devel@gnu.org; Tue, 19 Apr 2016 10:19:12 -0400
Received: by mail-io0-x235.google.com with SMTP id f89so9979356ioi.0
	for <grub-devel@gnu.org>; Tue, 19 Apr 2016 07:19:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=Aoonr+uee39KF/PStszBzbdVBTByNiZw5I7pTBo9+cE=;
	b=digE8YtKX8I9dT4vmXtXiLDG8CDroh9NCinhbF51ltXrAtwij4eZH6UFLFn72qD8pO
	obNGyGEqBzs0r8nDjlLBBz0BXOy4rlkP1SHsM7VipBNy8564L5gFcA8LV225Ahk3uT1H
	byiiDeeyjYAfq1GypVgz/JOKYgW3lIqWFjutyCTNdDJiwFz+UOWUYhV4ZihhJdCkwu1h
	4J6R9av0DnukO9FSWhR7DO2q/q+U1ATUS/k5Gip7mXCoGN4fki75Wh0clQhrOHYGkSQF
	ySuU+hv5JTkG27eZ7Q35mzDl259nBJnq7zY7GL+ysSNg4YHY7iwF9S6Nkkc56WtEXs/M
	+YNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=Aoonr+uee39KF/PStszBzbdVBTByNiZw5I7pTBo9+cE=;
	b=E7EEPXLxQMONgLicoTeTjEKol7DG/8pkoYAn4iUbpPdWYyPCeaoIcRwGnhDUFfx9Bt
	uUOKjlawlv3BMBffvOp62x8wSYlEoD4vts2EBcLeOzRzdzCkVUpyBG2wBhWpBi8lUQYK
	AX5pMJdibRlcRsV0hC+xHIo7zKmbPOGWGB5LWB16FDEgG4sW08zrCRtnC649s+t/gErJ
	S2e5vs3QBWBRZswDfnXQarMAa9FtIhuN1UT72cCgMW0WBmS6OCG4Dc+C318eUz2AglJM
	sURY7vKRfflLOxKMxLl6TpW0je+mW9XJDlx/Xg8qwHhvDgDF71hdUMoJVrPOB5L29eVd
	Kx0A==
X-Gm-Message-State: AOPr4FUFykyaESYu56nwPRmx/mQzpxwUeo81ySswMznV1SiJsTRq5QI96JWiF+1UWFvqkjS5eh3sONvzh8KoxQ==
X-Received: by 10.107.26.201 with SMTP id a192mr4156707ioa.13.1461075551421;
	Tue, 19 Apr 2016 07:19:11 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.36.254.202 with HTTP; Tue, 19 Apr 2016 07:18:32 -0700 (PDT)
In-Reply-To: <5715A73F.3070404@gmail.com>
References: <CAMi+fE=8sj9KLmT6WxaaZ8bA+yk_Q4Sa7+-ukiqJEk1PWPXfNA@mail.gmail.com>
	<5715A73F.3070404@gmail.com>
From: Eric Andrew Lewis <eric.andrew.lewis@gmail.com>
Date: Tue, 19 Apr 2016 10:18:32 -0400
Message-ID: <CAMi+fEmDQLof-btpn+GQSJxiiPr98SP8Um+iLMPA4ZjRjiyTAw@mail.gmail.com>
Subject: Re: Is objconv a requirement for building Grub?
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113ff0bc3b8c390530d7290f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::235
X-Mailman-Approved-At: Tue, 19 Apr 2016 10:28:46 -0400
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
X-List-Received-Date: Tue, 19 Apr 2016 14:19:23 -0000

--001a113ff0bc3b8c390530d7290f
Content-Type: text/plain; charset=UTF-8

On Mon, Apr 18, 2016 at 11:34 PM, Andrei Borzenkov <arvidjaar@gmail.com>
 wrote:
> If you installed all requirements, you should also
> have binutils which includes GNU ld and GCC. In this case any reason you
> do not use them?

I did install binutils and proceeded with the instructions in the INSTALL
file. Should I have done differently?

--001a113ff0bc3b8c390530d7290f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>On Mon, Apr 18, 2016 at 11:34 PM, Andrei Borzenkov=C2=
=A0<span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_=
blank">arvidjaar@gmail.com</a>&gt;</span>=C2=A0wrote:<br></div>&gt;<span st=
yle=3D"font-size:12.8px">=C2=A0If you installed all requirements, you shoul=
d also</span><br style=3D"font-size:12.8px"><span style=3D"font-size:12.8px=
">&gt; have binutils which includes GNU ld and GCC. In this case any reason=
 you</span><br style=3D"font-size:12.8px"><span style=3D"font-size:12.8px">=
&gt; do not use them?</span><div><br></div><div>I did install binutils and =
proceeded with the instructions in the INSTALL file. Should I have done dif=
ferently?</div></div>

--001a113ff0bc3b8c390530d7290f--

