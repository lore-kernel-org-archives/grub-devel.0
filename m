Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bl9LU-0006rV-0n
	for mharc-grub-devel@gnu.org; Sat, 17 Sep 2016 02:43:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46992)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruno.doutriaux@gmail.com>) id 1bl9LR-0006rO-CT
	for grub-devel@gnu.org; Sat, 17 Sep 2016 02:43:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruno.doutriaux@gmail.com>) id 1bl9LM-0000vQ-02
	for grub-devel@gnu.org; Sat, 17 Sep 2016 02:43:24 -0400
Received: from mail-wm0-f46.google.com ([74.125.82.46]:33167)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruno.doutriaux@gmail.com>) id 1bl9LL-0000vE-OS
	for grub-devel@gnu.org; Sat, 17 Sep 2016 02:43:19 -0400
Received: by mail-wm0-f46.google.com with SMTP id b187so14664100wme.0
	for <grub-devel@gnu.org>; Fri, 16 Sep 2016 23:43:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=MlP3poKDJsedb6nt/e6LoFO2bfXYJNpnnUSvZi1Vb78=;
	b=OKkPW8ZZvlNspvOBc55v4ScYfruEH/GIhrDRuDnXK6HwB+q1tQiu+iTPCOV4EX1TNw
	xIuucgSU9suyKi+cbYouxKD9pE00dp+RAwQsbDAcjNMlKYNgev3tyYVwy1Rgm9gOs+JI
	cGGNUYXIvkWZNqpCNb2bzNdiWt9xYI18xQPzlh1pNvbovPjPVXV6TCp32vxwkA1DrE5N
	j9cwj+NI9vdjZ/rEmSCg4lUAANmqZz+NiJ9JvtdO8Dbq8D2d+mPpGdAGD2RHb5zLg/re
	sPiTG4kB56vtKxpSZdHhxWWY7Gw58aeHmAn9ENu9JxueBx2RbFPQcCeDaBzxDkvEflqY
	/Q5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=MlP3poKDJsedb6nt/e6LoFO2bfXYJNpnnUSvZi1Vb78=;
	b=XZAbPUlo5zqxj5p7Mcgz1Co/RnNHx0xdQG4+2vnxaBZBbuX5WgUX62o+Lyb41fP08L
	GnqsnwbRW3qNQZJf6Ch7HFk4+kM5UKdpvpzG3VOY/zuwisdDdvHp6OwY7b7JQ2akkN+G
	+0hkh3lQQlKR6Haw9JU8QP9lyuBD1j9Qelndnk25A8E4CPjw5eDx3R7Uk6XZNjp2FKNk
	DxkpTHoGCm0QQRAcYdtVCtJ7FgqKuBiVsKfy/CLgZ2X6r7oSbIzVs5zWEKB8UprFMEtR
	3s8PK9YI5t94x28ZAb6S7X+zAvOJFbnJsjR+2YIuTWVRTxReNxGuAhYdtVGJT3M0jlUL
	ZzsQ==
X-Gm-Message-State: AE9vXwNnVLbPbbpBxDxpjTB/T6ZtCsu9KBVuGbio8atUu3KjanQb15bzOZpJSfCjnszklzF5JgjNxyeU28zYWA==
X-Received: by 10.194.201.230 with SMTP id kd6mr15286413wjc.167.1474094538538; 
	Fri, 16 Sep 2016 23:42:18 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.28.144.75 with HTTP; Fri, 16 Sep 2016 23:42:17 -0700 (PDT)
In-Reply-To: <CAA0a8nVrmw3RUe7rMZZ44S9_BbrxJ1SDn9jUZ65QZ0xb+7GWAg@mail.gmail.com>
References: <CAA0a8nVrmw3RUe7rMZZ44S9_BbrxJ1SDn9jUZ65QZ0xb+7GWAg@mail.gmail.com>
From: Bruno Doutriaux - ABCD Informatique <bruno.doutriaux@gmail.com>
Date: Sat, 17 Sep 2016 08:42:17 +0200
Message-ID: <CAA1V=fF+Fhc7FSNFqBvSmjA9bmFD8P0pJvX-1ryQ5DJapD6w0w@mail.gmail.com>
Subject: Re: How to use grub regex?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b87371c55c52f053cae6113
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.46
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
X-List-Received-Date: Sat, 17 Sep 2016 06:43:26 -0000

--047d7b87371c55c52f053cae6113
Content-Type: text/plain; charset=UTF-8

Hello,

what kind of behaviour do you search for in grub ? changing of directory or
what ?

Cordialement,
-----------------------------
Bruno DOUTRIAUX
03 27 40 22 66
06 58 60 39 53

<http://depannages-informatique.herobo.com>

2016-09-17 0:53 GMT+02:00 Mat Troi <mattroisang@gmail.com>:

> Hi,
>
> I want to find out if a string contain certain word in grub.  I am
> thinking about using grub regex.
>
> Problem:
> set string = (hd0,gpt1)/blah/blah
> I want to find if cd is in string, how do I do that?
>
>
> I tried "regex --set=foo 'cd' $string
> echo $foo
>
> There isn't anything in foo, so I guess my regex is not correct.
>
> Thanks,
> MT
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--047d7b87371c55c52f053cae6113
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello,<br><br></div>what kind of behaviour do you sea=
rch for in grub ? changing of directory or what ?<br></div><div class=3D"gm=
ail_extra"><br clear=3D"all"><div><div class=3D"gmail_signature" data-smart=
mail=3D"gmail_signature"><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div d=
ir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr=
"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div><div><div dir=3D"lt=
r"><div><div dir=3D"ltr">Cordialement,<br>-----------------------------<br>=
Bruno DOUTRIAUX<br>03 27 40 22 66<br>06 58 60 39 53<br><br></div></div></di=
v></div></div>
<a href=3D"http://depannages-informatique.herobo.com" target=3D"_blank"></a=
></div></div></div></div></div></div></div></div></div></div></div></div></=
div></div></div></div></div></div>
<br><div class=3D"gmail_quote">2016-09-17 0:53 GMT+02:00 Mat Troi <span dir=
=3D"ltr">&lt;<a href=3D"mailto:mattroisang@gmail.com" target=3D"_blank">mat=
troisang@gmail.com</a>&gt;</span>:<br><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div d=
ir=3D"ltr"><div><div>Hi,<br><br></div>I want to find out if a string contai=
n certain word in grub.=C2=A0 I am thinking about using grub regex.<br><br>=
</div><div>Problem:<br></div><div>set string =3D (hd0,gpt1)/blah/blah<br></=
div><div>I want to find if cd is in string, how do I do that?<br></div><div=
><br><br></div><div>I tried &quot;regex --set=3Dfoo &#39;cd&#39; $string<br=
></div><div>echo $foo<br><br></div><div>There isn&#39;t anything in foo, so=
 I guess my regex is not correct.<br><br></div><div>Thanks,<br></div><div>M=
T<br></div></div>
<br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div>

--047d7b87371c55c52f053cae6113--

