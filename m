Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as25Z-0002Ww-Fg
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 01:51:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36050)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as25X-0002S1-HE
	for grub-devel@gnu.org; Mon, 18 Apr 2016 01:51:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as25W-000430-D1
	for grub-devel@gnu.org; Mon, 18 Apr 2016 01:51:11 -0400
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:37380)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1as25W-00042w-2u
	for grub-devel@gnu.org; Mon, 18 Apr 2016 01:51:10 -0400
Received: by mail-wm0-x229.google.com with SMTP id n3so107368216wmn.0
	for <grub-devel@gnu.org>; Sun, 17 Apr 2016 22:51:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=DCb0hymft3Hr8bH/oVJJhJXkWHLEhzyYtm3lzriSZU4=;
	b=d+0jsFoG5MTpCuY2HUPst73YqEUDdNJg2uYJsPlD/McqGgD+wyqkOuyisuN/3j0Zlw
	LOruqM562yanbRthNWxfvsORQfwhbYKpjR7QH6P2tBCJi/vxfYOoNgjk8PUW5KqOIWdm
	+gGUbsrVtmKvVgR8cs9OWhhx19YmVCmJEYedaiwkFvanpT5Un0bFk0DVoaQY6UtRnB36
	AELFG/AlHEJVroa+7c8/WbyM5hXsBgOP1dL7pkkzuG34sJ1dyGG6c2AHa4er1asjFsCl
	QGUhjkrMEYwZpt/dwGUfOamcDNWvvbdsQxQyOY85uCr1OL9Kae6MR4i/D0+kjENazfUw
	qAhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=DCb0hymft3Hr8bH/oVJJhJXkWHLEhzyYtm3lzriSZU4=;
	b=Wo5DSvjR3r0pOzpOUgDs7+2Y2kI2+iCrOZ0+wtcj2clx/29QB5x6zfzdKsiU6badmr
	r7OusvzvtziuUrfPBrCo0owlGNY2ZNdEXQcHjZ7j75Z9dCtWizL9udmBhpxg5/XEEZPa
	zgnd703VVvEOgRNXRTLaaVamXsRDD7qOSjjWqR0Hl0AbbJCk72IOMJvLptsSS+9rUdHp
	OjhMZDeGupY+yPZb01uu//3oESQeFYGCcoYOg4AdZKEV6WylQyrOGCRZ0qkJzTUmSq+m
	uvYQ0Yo3YCgjn/TiDR1D2XcOdoOpMRvV/z5PwzS7L5t5oo6XqJKhV/Az0eEXQP7rfQ3b
	DuCA==
X-Gm-Message-State: AOPr4FW1ZpER3y01QHUlMs1grZ/vhJwo3L1cjPNVZfv9GzXkdecU3k4HHz6SssJXVrFI3g3ALTMtDo7yKhNGGQ==
X-Received: by 10.194.21.65 with SMTP id t1mr34070942wje.12.1460958669398;
	Sun, 17 Apr 2016 22:51:09 -0700 (PDT)
MIME-Version: 1.0
References: <570A5AB8.7040901@akeo.ie>
	<CAEaD8JNm61wut+sFkc104FP0pj-Y8FVa_dzpjEgGbRikxZ6vZw@mail.gmail.com>
	<570A7632.1060209@akeo.ie>
In-Reply-To: <570A7632.1060209@akeo.ie>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 18 Apr 2016 05:50:59 +0000
Message-ID: <CAEaD8JO2Yp3RTfNjjqReiHoi=eWxMzWG7qg9=7yBa+Ts0RtTJQ@mail.gmail.com>
Subject: Re: [PATCH] fs: remove implicit compiler calls to memset/memcpy
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b4504e48569e40530bbf283
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Mon, 18 Apr 2016 05:51:12 -0000

--047d7b4504e48569e40530bbf283
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

You can use asm to get around msvc limitations. Sth like

.global memcpy
memcpy:
      jmp grub_memcpy

Where implicit memcpy is inserted is pretty much unpredictable and we're
not going to maintain memcpy-free environment because of this

Le Mon, Apr 11, 2016 =C3=A0 1:50 AM, Pete Batard <pete@akeo.ie> a =C3=A9cri=
t :

> On 2016.04.10 16:30, Vladimir 'phcoder' Serbinenko wrote:
> > Why is the same solution not suitable for you?
>
> That's the first thing I attempted, but the MSVC compiler is uncooperativ=
e.
>
> If you try to redefine memset/memcpy, you get the following compiler erro=
r:
>
> error C2169: '_memcpy' : Intrinsic function, cannot be defined
>
> And of course, this means that you then have to link with the standard
> Windows MSVC libraries, which creates issues when building UEFI drivers..=
.
>
> Apparently, there used to be a way to disable intrinsic functions with
> older versions of Visual Studio (using a pragma), but this capability
> was removed in the latest versions. Either that, or Microsoft does not
> consider memcpy and friends as belonging to the general "intrinsic"
> category that the compiler can disable.
>
> This means that, right now, the only option available is to patch the
> GRUB source.
>
> Regards,
>
> /Pete
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b4504e48569e40530bbf283
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">You can use asm to get around msvc limitations. Sth like<d=
iv><br></div><div>.global memcpy</div><div>memcpy:</div><div>=C2=A0 =C2=A0 =
=C2=A0 jmp grub_memcpy</div><div><br></div><div>Where implicit memcpy is in=
serted is pretty much unpredictable and we&#39;re not going to maintain mem=
cpy-free environment because of this</div></div><br><div class=3D"gmail_quo=
te"><div dir=3D"ltr">Le=C2=A0Mon, Apr 11, 2016 =C3=A0=C2=A01:50 AM, Pete Ba=
tard &lt;<a href=3D"mailto:pete@akeo.ie">pete@akeo.ie</a>&gt; a =C3=A9crit=
=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">On 2016.04.10 16:30, Vladim=
ir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; Why is the same solution not suitable for you?<br>
<br>
That&#39;s the first thing I attempted, but the MSVC compiler is uncooperat=
ive.<br>
<br>
If you try to redefine memset/memcpy, you get the following compiler error:=
<br>
<br>
error C2169: &#39;_memcpy&#39; : Intrinsic function, cannot be defined<br>
<br>
And of course, this means that you then have to link with the standard<br>
Windows MSVC libraries, which creates issues when building UEFI drivers...<=
br>
<br>
Apparently, there used to be a way to disable intrinsic functions with<br>
older versions of Visual Studio (using a pragma), but this capability<br>
was removed in the latest versions. Either that, or Microsoft does not<br>
consider memcpy and friends as belonging to the general &quot;intrinsic&quo=
t;<br>
category that the compiler can disable.<br>
<br>
This means that, right now, the only option available is to patch the<br>
GRUB source.<br>
<br>
Regards,<br>
<br>
/Pete<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--047d7b4504e48569e40530bbf283--

