Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agpRg-0007td-IN
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 04:07:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57590)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1agpRa-0007rT-6b
	for grub-devel@gnu.org; Fri, 18 Mar 2016 04:07:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1agpRZ-00036v-60
	for grub-devel@gnu.org; Fri, 18 Mar 2016 04:07:38 -0400
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:34976)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1agpRY-00036p-UX
	for grub-devel@gnu.org; Fri, 18 Mar 2016 04:07:37 -0400
Received: by mail-wm0-x22e.google.com with SMTP id l68so21297373wml.0
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 01:07:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=R7OG2QX3895P242qmKdnuiZM7a/bO/9QEct9PznjsC0=;
	b=onrb8NddJymp/MNHKza4ys7GkvLYb3K6J9Q+QJ8GEwm4QwltVH2HHgfS+NlSYUhEWr
	h6rcmcy60qQNub9y57F55Bpb8ARdKNFMPK6yhkBe68NiyRSuruFYZDUXbp5wzwhbIaxW
	2tgEkPnZWlXHjyhc/EzWrS0e5Ye6Q9lErDda+RVu/jU0G3qKvfM8kqvpFvXhSxMXhh0+
	4u4ZQaq2RPH0cJ6DwPIdJyTcWJ3T5bYWjqyuPrAvCns2nFG3RJI2/nHaoNKuJuvzufaT
	mauaJEWp1OeHUzc7N4NiKXRSyNlwuzTJgryOzMJhH9uUld6+65ksRX1d3dB6ZEP5xFBx
	/TEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=R7OG2QX3895P242qmKdnuiZM7a/bO/9QEct9PznjsC0=;
	b=boQuQ3eWMkyHVnCpVaWc2VcyWzioKffodsQk/yHPQ77S/8PV0f8vWwSbtwWN5rFi1A
	ES8IUJnoBpH4fkrDx47yJkbesmufTxe0sgb7YmVYvWjptvPz53DaMw5TdSOX3UuT07TS
	L6zn/xA2GpeuDEJZnc3+zytDsorWjSVwPDQILJu5CiehJVGBOcQ/LKK7ciXs9O5/xyws
	u8c66H5xZsZokw2cTJ0/kBtmiFyzdTXasXUvv9K+qpwCV9WkZOsthrv2VtkRvBoHy79O
	Yv23n76tI4jv6FfPd0RPo0B5UsrY2LKtVfBnnpWKzOKck7+Mene8B9dleegSz4B/aMxK
	e+Ig==
X-Gm-Message-State: AD7BkJKoP1W1EvjIXfWX51L0emPfFfz/eym25REKl0fZvh6UogIqG6Nka1eOw2Ii3SOBP6R1q7CkVtOkGTv9+g==
X-Received: by 10.28.170.137 with SMTP id t131mr16002982wme.32.1458288456204; 
	Fri, 18 Mar 2016 01:07:36 -0700 (PDT)
MIME-Version: 1.0
References: <CAA91j0UDbSvAcgdNGPw==cptWuQkhb63RtGB7v2mXbLpgy1aLQ@mail.gmail.com>
In-Reply-To: <CAA91j0UDbSvAcgdNGPw==cptWuQkhb63RtGB7v2mXbLpgy1aLQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 18 Mar 2016 08:07:26 +0000
Message-ID: <CAEaD8JO33mKRn0NA-JgrLS6g7_oP9DnVvt-BV9_w8+Dei8XXfw@mail.gmail.com>
Subject: Re: sparc64 network autoconfiguration
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1144250e69855f052e4e3d3c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 Mar 2016 08:07:43 -0000

--001a1144250e69855f052e4e3d3c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le ven. 18 mars 2016 08:30, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=A9=
crit :

> Documentation says
>
> On sparc64 GRUB is unable to determine which server it was booted from.
>
> Could someone clarify what it means here? sparc64 is ieee1275 that
> supports auto configuration for network boot - at least, it has code
> to do it. So far the only platform where it is not possible seems to
> be uboot (which is also missing from Platform limitations section).
>
AFAIR sparc 64 doesn't provide fields code for ieee1275 depends on.
Moreover sparc64 doesn't support booting via dhcp and works thorough rarp
instead

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1144250e69855f052e4e3d3c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le ven. 18 mars 2016 08=
:30, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">Documentation says<br>
<br>
On sparc64 GRUB is unable to determine which server it was booted from.<br>
<br>
Could someone clarify what it means here? sparc64 is ieee1275 that<br>
supports auto configuration for network boot - at least, it has code<br>
to do it. So far the only platform where it is not possible seems to<br>
be uboot (which is also missing from Platform limitations section).<br></bl=
ockquote></div><div>AFAIR sparc 64 doesn&#39;t provide fields code for ieee=
1275 depends on. Moreover sparc64 doesn&#39;t support booting via dhcp and =
works thorough rarp instead</div><div class=3D"gmail_quote"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1144250e69855f052e4e3d3c--

