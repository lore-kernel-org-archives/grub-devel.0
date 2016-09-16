Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bl20s-0007Ib-LZ
	for mharc-grub-devel@gnu.org; Fri, 16 Sep 2016 18:53:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40045)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1bl20q-0007HL-Gp
	for grub-devel@gnu.org; Fri, 16 Sep 2016 18:53:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1bl20p-00028e-Qz
	for grub-devel@gnu.org; Fri, 16 Sep 2016 18:53:40 -0400
Received: from mail-it0-x233.google.com ([2607:f8b0:4001:c0b::233]:34988)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1bl20p-00027k-LA
	for grub-devel@gnu.org; Fri, 16 Sep 2016 18:53:39 -0400
Received: by mail-it0-x233.google.com with SMTP id r192so27223947ita.0
	for <grub-devel@gnu.org>; Fri, 16 Sep 2016 15:53:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to;
	bh=gIlW+dLqoSuiVQHfHlRn90WGLKurJgEv5PVjPhuIvQQ=;
	b=r3WGvtgiDkgB0hz03uDKcdZVBs31fyM3iqOdJqYSPKbU7XC34rbsZlnakNgZfXDTnP
	4OgEiydxNUsuJe4uxKdNiyzCE6Y9ILFyeXRfw2KIz4sgY+PZ5AnRmQ047AvjD12WzXZk
	XCGX9hxokj77imzx/FvhmvnWMRv35igAtOiCmHP7DxoLKdTmaMlbu9oLz3JNVzwOUOEG
	mF70e6ZA6cvb9ESx3mZlcN5OLFhsLDztxfTKHwcr3cPnKjIEXaE33vQEvI+NaH7Dqega
	DWMcfbgDbbf7fWlgWSeC6cC4fl+klr24dAE5oHJzam7DSjn9FK2zuJv9nhRYBtJJpy8w
	9Gyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=gIlW+dLqoSuiVQHfHlRn90WGLKurJgEv5PVjPhuIvQQ=;
	b=CaWZOzWefYBmGG9XAi7FX+AHXhmVIGuyqgekioWqOJSWCqX96zMCHYqhZx9ylWQ5hy
	1OKxexiwREsiiAqqBvnqhM9B2mXp2Yyi7/7rJ4l6vrdQp276rs/GENnu4CMc0FwK2yza
	PxiAkQqT76n/cMbu1JOExhahIKIHgmrKcG15V8KNE+rPxXahKt0fpia1nWUMiQfUCkiF
	KT8VJx4i+BDIAzh19yRRLH3J54b0+QrnrYQqyYm5O+OKoT5inNi45DTGw9rBlQj58uj6
	/PYQjnT9nJxB5eKi9MEoi83qUDrvN9RpXdKHIgRgBWXurjiFud663zliha8YdP3lAEp+
	6Lbg==
X-Gm-Message-State: AE9vXwN2wfT2OwUWjXyXF8gmNJ3kPJkx5soZWEoF4t0eohdwpp703mE2z5BAMM5gqSh0tKFLwyjlOPDeHkD5eQ==
X-Received: by 10.36.127.87 with SMTP id r84mr7998715itc.4.1474066418760; Fri,
	16 Sep 2016 15:53:38 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.36.31.202 with HTTP; Fri, 16 Sep 2016 15:53:38 -0700 (PDT)
From: Mat Troi <mattroisang@gmail.com>
Date: Fri, 16 Sep 2016 15:53:38 -0700
Message-ID: <CAA0a8nVrmw3RUe7rMZZ44S9_BbrxJ1SDn9jUZ65QZ0xb+7GWAg@mail.gmail.com>
Subject: How to use grub regex?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1147c756440230053ca7d5e8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c0b::233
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
X-List-Received-Date: Fri, 16 Sep 2016 22:53:41 -0000

--001a1147c756440230053ca7d5e8
Content-Type: text/plain; charset=UTF-8

Hi,

I want to find out if a string contain certain word in grub.  I am thinking
about using grub regex.

Problem:
set string = (hd0,gpt1)/blah/blah
I want to find if cd is in string, how do I do that?


I tried "regex --set=foo 'cd' $string
echo $foo

There isn't anything in foo, so I guess my regex is not correct.

Thanks,
MT

--001a1147c756440230053ca7d5e8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div>Hi,<br><br></div>I want to find out if a string =
contain certain word in grub.=C2=A0 I am thinking about using grub regex.<b=
r><br></div><div>Problem:<br></div><div>set string =3D (hd0,gpt1)/blah/blah=
<br></div><div>I want to find if cd is in string, how do I do that?<br></di=
v><div><br><br></div><div>I tried &quot;regex --set=3Dfoo &#39;cd&#39; $str=
ing<br></div><div>echo $foo<br><br></div><div>There isn&#39;t anything in f=
oo, so I guess my regex is not correct.<br><br></div><div>Thanks,<br></div>=
<div>MT<br></div></div>

--001a1147c756440230053ca7d5e8--

