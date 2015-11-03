Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZtgZj-00074F-JK
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2015 13:44:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48571)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtgZh-00073z-Nq
	for grub-devel@gnu.org; Tue, 03 Nov 2015 13:44:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtgZg-0005v6-Kg
	for grub-devel@gnu.org; Tue, 03 Nov 2015 13:44:53 -0500
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:34197)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZtgZg-0005um-ES
	for grub-devel@gnu.org; Tue, 03 Nov 2015 13:44:52 -0500
Received: by wmff134 with SMTP id f134so91979666wmf.1
	for <grub-devel@gnu.org>; Tue, 03 Nov 2015 10:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=g6myB5qyJDwi5/uCgnD3yfg0S5aHiaPPXUl5cdVmvWs=;
	b=c9wqLLbNMtp3pJjxzzwv9hISfCMsCIeEQFXbWkY/+Bs8nc1QQ6qhIKX6LTmrFtCivY
	yzPt2ojhUoNaBq7gWGzsgDl91n1R6JKSBU1iq4CfIzK72TptGWr3RCwUrmykfJvDIdl2
	o4kI4HkY+jXWUwilTz+oQK98Dm2b7Ut4+2VI2Z62tdHjCSkn7qQDOPoKIBNlP/qJGsUq
	aflSSMbGuCj4VBg8nVGbdXnLcixJ5GbI1jEftJ+5uuk7HSq44ogZiW8vyCRMJ2n+3lsj
	Ql2a2J2VtttkAwB/pWrKchrF+V6oOGseE2PBbzdTgqtg9SGlOzX/F4LPkzsEQadPSiCM
	axKw==
MIME-Version: 1.0
X-Received: by 10.28.23.206 with SMTP id 197mr22891089wmx.88.1446576291785;
	Tue, 03 Nov 2015 10:44:51 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Tue, 3 Nov 2015 10:44:51 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Tue, 3 Nov 2015 10:44:51 -0800 (PST)
In-Reply-To: <5637AFDE.7080807@gmail.com>
References: <5637AFDE.7080807@gmail.com>
Date: Tue, 3 Nov 2015 19:44:51 +0100
Message-ID: <CAEaD8JNesYkMd6u2XcrWarLN4BjFu7bftL9y0RfscNiw19GwiQ@mail.gmail.com>
Subject: Re: C.UTF-8 may not be present resulting in failed build
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1146e1240333d60523a74aa5
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22f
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
X-List-Received-Date: Tue, 03 Nov 2015 18:44:54 -0000

--001a1146e1240333d60523a74aa5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 2 nov. 2015 7:48 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cr=
it :
>
> Extra catalogs added in da0d5b3f explicitly require C.UTF-8 locale. This
locale may not be present (e.g. openSUSE does not have it).
>
> Upstream gettext (and hence en@quot rules) does not use it. Is forcing
this locale really needed?
>
>
We use them in tests as an easy alternative to real translations. But we
can generate them without this locale. We could replace y sed command with
bunch of s and use pain C locale
_______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a1146e1240333d60523a74aa5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A02 nov. 2015 7:48 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"ma=
ilto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<b=
r>
&gt;<br>
&gt; Extra catalogs added in da0d5b3f explicitly require C.UTF-8 locale. Th=
is locale may not be present (e.g. openSUSE does not have it).<br>
&gt;<br>
&gt; Upstream gettext (and hence en@quot rules) does not use it. Is forcing=
 this locale really needed?<br>
&gt;<br>
&gt;<br>
We use them in tests as an easy alternative to real translations. But we ca=
n generate them without this locale. We could replace y sed command with bu=
nch of s and use pain C locale ____________________________________________=
___<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a1146e1240333d60523a74aa5--

