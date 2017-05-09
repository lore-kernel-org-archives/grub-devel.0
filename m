Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d7zE7-0002yL-PF
	for mharc-grub-devel@gnu.org; Tue, 09 May 2017 03:06:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58331)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d7zE5-0002wm-3T
	for grub-devel@gnu.org; Tue, 09 May 2017 03:06:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d7zE4-0000Dr-0O
	for grub-devel@gnu.org; Tue, 09 May 2017 03:06:28 -0400
Received: from mail-yb0-x236.google.com ([2607:f8b0:4002:c09::236]:35070)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d7zE3-0000Dl-Sh
	for grub-devel@gnu.org; Tue, 09 May 2017 03:06:27 -0400
Received: by mail-yb0-x236.google.com with SMTP id p143so17147298yba.2
	for <grub-devel@gnu.org>; Tue, 09 May 2017 00:06:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=/Z/06FsuOU46NFjTFQMhc0W+yJEx1anuFUXeA9sfucY=;
	b=Nbuqhy0WNXqnMQnfcIs+GSqgWX7IQQlzamyOl1DNlgsimOlm636wl8oGVaF+Eq0z6Z
	mB0M5oEj/v9ncXMn/ZrsGZSkhnKdgPSw+g8rHwOWYF7S9X4Y9Tu8XyJKdNSXwG0t+nWp
	MAxShld99MqZxjYZmbfx9SEBepiCQSh1QumtsT4MS4UJRpaAIP7u9HSTzL+MvssTKVLh
	fAy7cQpQ/4oCqbgWoCc4nSB1I5Nca4rgu4oBjm9pk65DL965igXFAfKkCtLoQLt6oGI+
	lBrXAFUT+OwJcnKXOWDAbjmkdd6OPkhu/dxAqq9v6JMVvWKxlp8wBo7am9BZZ05a+L6t
	Yc/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=/Z/06FsuOU46NFjTFQMhc0W+yJEx1anuFUXeA9sfucY=;
	b=WbX68sKxY3onQ+mCSYZKea7KeOd91G/FjWatoSkuUYkLSR8V0i0E7WAuhU0zyE4Uup
	5eqPWtpKApQelTm1Lrrw4F7ykEL3H5qRmJGf4Kw6XzuIwZuK+p0340/sUW2kKyW8WlEK
	6WA22oGhCTIRIvVnKjuGM7xRMYoA/hmAxvj9kTZY27AJEkcpo0qY28GtrE31wbWuZpMz
	auMsR2gI1tXcxzGNUVu3QyendM8BRzbR+sUR4kQT7DXG7ddQt4vQklUT/iGoWnvVudXV
	u3Fl8Y2FKt1/fmXIKECA/93JRpA6GiEelCD7bdcWXPHFEJ0eHhl+iBSzE681eYWnA51p
	DQoA==
X-Gm-Message-State: AODbwcAJsocYUeuaggAPcntpR0MVb2oQUkQhssFWZ4NS2DZFrybMMqDE
	uJIpTrbN19r13/tJN0DoWenQEUNZj+zx
X-Received: by 10.37.5.209 with SMTP id 200mr13823294ybf.139.1494313587092;
	Tue, 09 May 2017 00:06:27 -0700 (PDT)
MIME-Version: 1.0
References: <CALtEHQYMHW3ycr6g4kP_A5GqyO7CSxAZpxVqYS5J2EB8XU+9Ag@mail.gmail.com>
In-Reply-To: <CALtEHQYMHW3ycr6g4kP_A5GqyO7CSxAZpxVqYS5J2EB8XU+9Ag@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 09 May 2017 07:06:16 +0000
Message-ID: <CAEaD8JM==w0w_opzcByDkjMEThWmhy2ht4_LjrtjtTp2QWT2OA@mail.gmail.com>
Subject: Re: (GRUB) 2.02~beta2_Add_Feature
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c06d768ab11c054f11fe7a
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::236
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
X-List-Received-Date: Tue, 09 May 2017 07:06:30 -0000

--001a11c06d768ab11c054f11fe7a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Wed, Apr 5, 2017 =C3=A0 3:59 PM, esmaeel ensanimehr <eensanimehr@gmail.c=
om> a
=C3=A9crit :

> Hi
>
> I suggests adding a  little feature to GRUB (GRUB) 2.02~beta2-36ubuntu3.8=
.
> (i am using UBUNTU 16.04 LTS)
>
> in boot up selection menu add circular loop that can change between optio=
ns
> in circular way.
>
This was requested several times and rejected for good reason: imagine that
you have no gfx output and trying to boot a second entry and don't know
what current choice is. With current code you can press up many times, one
down and enter. With circular, you're screwed

>
> for example
> 1.option1 (UBUNTU 16.04)
> 2. option2 (Win7)
> 3. option3 (DOS)
>
> if press 3 times down key, reach to first option UBUNTU
> and if press up key reach to option3 DOS (circular) as the default option
> is 1. UBUNTU
>
> with best wishes and regards
>
> Esmaeel E
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c06d768ab11c054f11fe7a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Wed, Apr 5, 2017 =C3=A0=C2=A03:59 PM, esmaeel ensanimehr &lt;<a href=3D"=
mailto:eensanimehr@gmail.com">eensanimehr@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div><div><di=
v><div><div><div><div><div>Hi <br><br></div>I suggests adding a=C2=A0 littl=
e feature to GRUB (GRUB) 2.02~beta2-36ubuntu3.8.<br></div><div>(i am using =
UBUNTU 16.04 LTS)<br><br></div>in boot up selection menu add circular loop =
that can change between options<br></div>in circular way.<br></div></div></=
div></div></div></div></blockquote><div>This was requested several times an=
d rejected for good reason: imagine that you have no gfx output and trying =
to boot a second entry and don&#39;t know what current choice is. With curr=
ent code you can press up many times, one down and enter. With circular, yo=
u&#39;re screwed=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"=
><div><div><div><div><div><br></div><div>for example<br></div>1.option1 (UB=
UNTU 16.04)<br></div>2. option2 (Win7)<br></div><div>3. option3 (DOS)<br><b=
r></div>if press 3 times down key, reach to first option UBUNTU<br></div>an=
d if press up key reach to option3 DOS (circular) as the default option is =
1. UBUNTU<br><br></div><div>with best wishes and regards <br><br></div>Esma=
eel E</div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a11c06d768ab11c054f11fe7a--

