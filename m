Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cXEna-000205-Gf
	for mharc-grub-devel@gnu.org; Fri, 27 Jan 2017 17:15:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43584)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXEnX-0001za-Nh
	for grub-devel@gnu.org; Fri, 27 Jan 2017 17:15:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXEnW-0005Zl-L4
	for grub-devel@gnu.org; Fri, 27 Jan 2017 17:15:11 -0500
Received: from mail-ua0-x22d.google.com ([2607:f8b0:400c:c08::22d]:34793)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cXEnW-0005ZS-GV
	for grub-devel@gnu.org; Fri, 27 Jan 2017 17:15:10 -0500
Received: by mail-ua0-x22d.google.com with SMTP id 35so215206427uak.1
	for <grub-devel@gnu.org>; Fri, 27 Jan 2017 14:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=2Ch2RyneFUfa+7j2GXVP2HBBN+NlKYPx6idkkiCK2dM=;
	b=OicDTcU4xj8D6o4ROzXyoubLHmF6/9eRO3Dfoi9KKatCLSUXd+FiSCXMx6VBGUCfGl
	liaR6mLmxs7Y1KnIgyiHM1auUHZXzpBvj3YtQ0sWe17RApx0fajk7TvqnJnCgPpoToDF
	DNvy7M9ywGp/e1Cd+nfQwQrvVf0qWK1aH/HD4y6qqQZgMqoMs0D0UwCmqo+GWIkSBj4i
	pHHnOAAkgf7eBvCm2jfFExQLEPrp+gkjiok5SGAqoHTRvvoeFjuLd3Z4zoFqdXjUiN+z
	n7nkknbsf18tSDry2+zX5gh56iy4qGx+ySE75PY1mjIwZYyeHNLySc+07ftn1Zy0ri0M
	wcww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=2Ch2RyneFUfa+7j2GXVP2HBBN+NlKYPx6idkkiCK2dM=;
	b=C/jY9sNLfg5meOtI2pwh/2tKa3g2iRKuCZZU6GZ0QZLRDBMbCNxObgiLSji/N8Sgel
	j7UNQZSP3Ao3s/1FpI67WBEbQX32QQo87OFcCkbggO0quHFnRc/r1FIovM6xKEWuK/t1
	Pgpe0MJAxsqelZ2BH/DhU9LPw4gP89Pa4Ewk/9hbgZ8NjIzZ1vDiblvIBui5w79cRWCQ
	9InFBycNMNmny6mLwNd0WzJsCnyQB7Jrby9VLm6hAMnAh1XMWo7TSiLE3BA/Uzw8i7ux
	vX9mBRUQmY7F7i7pyoPqVS6QRjICdcGqueymJLEg1/PgyWKg7ldLEnmO38vDjVTr4/Rp
	2tcw==
X-Gm-Message-State: AIkVDXKr8S5Br8t0A/yCyfRSkiVPdhP4xoHaVhIZweFzq9YZgpGFzBud7NAKN4TpBaKHfLlaOx92KWqwea0y4Q==
X-Received: by 10.176.81.234 with SMTP id h39mr5858325uaa.83.1485555309907;
	Fri, 27 Jan 2017 14:15:09 -0800 (PST)
MIME-Version: 1.0
References: <CAN9vWDLM7pSmijHAFpgAZRGOVX3BdhESRnrWvx80Btt3teuOEA@mail.gmail.com>
In-Reply-To: <CAN9vWDLM7pSmijHAFpgAZRGOVX3BdhESRnrWvx80Btt3teuOEA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 27 Jan 2017 22:14:59 +0000
Message-ID: <CAEaD8JPYJGdJWqqN5eMVSGisoJmT_JfdP=EnTnh8xkFLFbBfQg@mail.gmail.com>
Subject: Re: safety of save_env
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c19204c8a94b805471accbf
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22d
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
X-List-Received-Date: Fri, 27 Jan 2017 22:15:12 -0000

--94eb2c19204c8a94b805471accbf
Content-Type: text/plain; charset=UTF-8

Why do you need to write 100 MiB? Is GRUB the right place for it? Please
describe your end goal.

On Tue, 23 Aug 2016, 21:53 Michael Zimmermann <sigmaepsilon92@gmail.com>
wrote:

> Hi,
>
> how safe is the usage of save_env? I'm considering writing like 100MB to a
> loop file using the technique used by this command.
>
> Thanks
> Michael
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c19204c8a94b805471accbf
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Why do you need to write 100 MiB? Is GRUB the right place for it? Please de=
scribe your end goal.<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On=
 Tue, 23 Aug 2016, 21:53 Michael Zimmermann &lt;<a href=3D"mailto:sigmaepsi=
lon92@gmail.com">sigmaepsilon92@gmail.com</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex"><div dir=3D"ltr" class=3D"gmail_msg">Hi,<div class=3D=
"gmail_msg"><br class=3D"gmail_msg"></div><div class=3D"gmail_msg">how safe=
 is the usage of save_env? I&#39;m considering writing like 100MB to a loop=
 file using the technique used by this command.</div><div class=3D"gmail_ms=
g"><br class=3D"gmail_msg"></div><div class=3D"gmail_msg">Thanks<br class=
=3D"gmail_msg">Michael</div></div>
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c19204c8a94b805471accbf--

