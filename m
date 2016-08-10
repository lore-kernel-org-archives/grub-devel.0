Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bXW3w-0003j0-Gq
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2016 12:09:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55349)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXW3u-0003iN-2E
	for grub-devel@gnu.org; Wed, 10 Aug 2016 12:08:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXW3r-0002eI-Oj
	for grub-devel@gnu.org; Wed, 10 Aug 2016 12:08:56 -0400
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:37847)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXW3r-0002e5-GZ
	for grub-devel@gnu.org; Wed, 10 Aug 2016 12:08:55 -0400
Received: by mail-wm0-x22f.google.com with SMTP id i5so114514274wmg.0
	for <grub-devel@gnu.org>; Wed, 10 Aug 2016 09:08:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=Wx/BA2USYUxOA9j+zzxQZmsZUT/xmC1fOdIs9iMKQDk=;
	b=jKLNKg5vvvQunPwGRu6CElpBsn79MIlsPYR6gT6jdCI3Ku9/xeedYXKFyRrp2vBzVQ
	m8kyEHqgt8lvr52STzJ/6pgIwiygGsV8WwKj6f0Y27jSwOkGN3PHtzBbW7Dtce4cSS02
	HrGJgPu+Kt5kPxEHA11HPXt9V2fyNOx+3ItoPf6yxmwcjUj1pjvnnF8bYf4HA9iwcAJX
	GjXzMvfMiGIVM2RW4ReZPzHsOL4eR6eQOhvenovKbA8IUayHydlBsWA9OL4x3ljnJS3r
	IBJxTb4O4jpZW+fWbweoLjzflJAhVNhDWEXRqhBc2C7OMiH1Thx69+/SmE3upOBVf3ZN
	CzMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=Wx/BA2USYUxOA9j+zzxQZmsZUT/xmC1fOdIs9iMKQDk=;
	b=iHFREdHA7Tpvh1GQSFKBr78HqO6QDTy7F8zBCoWLmSjgLTXcBJaRxvwl6+UD+7AHOo
	rpbvYbaI51BNXTWuDKqDzM9OQPrgbURv2tXYdvE522sTcf8Ud6sT/D6quj5BjyGGMaiC
	+pmq9QV3meZ2A1RwX/ZVSz9olzv9ZER/93MOSA2P76/8KnIz4YCT/nQez7YJjTGM8Hg+
	L8Y2Ora0mXufNpvhgxK+sB8zf0Lm6NZRseLV//QhnMc9v1RELePxJqZsmY4x0hfWTOC3
	liKH1D+llWBsmYxcG+pqe+eITXpqBovKnfXjL/VrwyF7EBEch0qVhwwGIM78ihsT2W/q
	q+yA==
X-Gm-Message-State: AEkoousCNuu+3EWjB5M4VYgrlbJJRa8dxUEnyYlEzvst9OZnOwpTqvMOgfGYMzVUZw/bd3R1LWMvo38QON2x0A==
X-Received: by 10.194.47.100 with SMTP id c4mr4689743wjn.34.1470845334627;
	Wed, 10 Aug 2016 09:08:54 -0700 (PDT)
MIME-Version: 1.0
References: <CAA91j0Wrxjm=jgjCzKVK-1HqW_Gs7HQXk9JdEicMzzjaJrWEvA@mail.gmail.com>
In-Reply-To: <CAA91j0Wrxjm=jgjCzKVK-1HqW_Gs7HQXk9JdEicMzzjaJrWEvA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 10 Aug 2016 16:08:44 +0000
Message-ID: <CAEaD8JPdb_aUXWgEyoUFuAyXUiTuBnSyYC27xN91Sa1NQCr0FA@mail.gmail.com>
Subject: Re: soft-float test fails on gcc 4.4
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b86ebecb0ef6a0539b9dd8f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22f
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
X-List-Received-Date: Wed, 10 Aug 2016 16:08:59 -0000

--047d7b86ebecb0ef6a0539b9dd8f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

This is really weird. GCC says unrecognized option and yet returns a 0.
Does it just ignore the option? What happens if you try to compile?

Le Thu, Mar 17, 2016 =C3=A0 12:52 PM, Andrei Borzenkov <arvidjaar@gmail.com=
> a
=C3=A9crit :

> I noticed on CentOS
>
> [root@catsp-cent ~]# gcc --version
> gcc (GCC) 4.4.6 20120305 (Red Hat 4.4.6-4)
> Copyright (C) 2010 Free Software Foundation, Inc.
> This is free software; see the source for copying conditions.  There is N=
O
> warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOS=
E.
>
>
> gcc: unrecognized option '-Xclang'
> gcc: unrecognized option '-Xclang'
> gcc: unrecognized option '-no-implicit-float'
> configure:25075: $? =3D 0
> configure:25082: result: -msoft-float -Xclang -msoft-float -Xclang
> -no-implicit-float
>
> Which adds this string to compiler options. Not have idea how to fix
> it right now.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b86ebecb0ef6a0539b9dd8f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">This is really weird. GCC says unrecognized option and yet=
 returns a 0. Does it just ignore the option? What happens if you try to co=
mpile?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0Thu, Ma=
r 17, 2016 =C3=A0=C2=A012:52 PM, Andrei Borzenkov &lt;<a href=3D"mailto:arv=
idjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">I noticed on CentOS<br>
<br>
[root@catsp-cent ~]# gcc --version<br>
gcc (GCC) 4.4.6 20120305 (Red Hat 4.4.6-4)<br>
Copyright (C) 2010 Free Software Foundation, Inc.<br>
This is free software; see the source for copying conditions.=C2=A0 There i=
s NO<br>
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=
<br>
<br>
<br>
gcc: unrecognized option &#39;-Xclang&#39;<br>
gcc: unrecognized option &#39;-Xclang&#39;<br>
gcc: unrecognized option &#39;-no-implicit-float&#39;<br>
configure:25075: $? =3D 0<br>
configure:25082: result: -msoft-float -Xclang -msoft-float -Xclang<br>
-no-implicit-float<br>
<br>
Which adds this string to compiler options. Not have idea how to fix<br>
it right now.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--047d7b86ebecb0ef6a0539b9dd8f--

