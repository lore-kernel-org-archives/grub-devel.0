Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bbCgk-0000vn-Bd
	for mharc-grub-devel@gnu.org; Sat, 20 Aug 2016 16:16:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47184)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bbCgi-0000vZ-8R
	for grub-devel@gnu.org; Sat, 20 Aug 2016 16:16:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bbCgf-0000pX-Te
	for grub-devel@gnu.org; Sat, 20 Aug 2016 16:16:15 -0400
Received: from mail-lf0-x22f.google.com ([2a00:1450:4010:c07::22f]:36523)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bbCgf-0000pT-LN
	for grub-devel@gnu.org; Sat, 20 Aug 2016 16:16:13 -0400
Received: by mail-lf0-x22f.google.com with SMTP id g62so53595343lfe.3
	for <grub-devel@gnu.org>; Sat, 20 Aug 2016 13:16:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=V5mhvxKyRukc9/6aIvCYTUmrV7BbDx22cic8mZIhkLc=;
	b=dTjM7SwS7IaaoOQeyYrXO4fsUzydbi4498gSbk+ZpIk1X8Ch/hw2fPCDwKrNUzRfsX
	EjZWf0VZE3nnoA6NDubDDwQLJ9cqR4BqSEbiWXwMlkItOaRo3fys2+Dqa2qipxlE4Ez4
	WBaZ8N2GogqywFkhCF2zvnibKUQSLHUAGovLAJXznHw++2N0xqziUB7Q587sDfy3AzZw
	4y/8uImwNb5saS6ocIJXYW4C81/IBT1NsryYNM9oW0gNXTXXRcLsZ+fCSFzuOgOGo8uI
	Jm0Ipf0dkcer+GeoG27pEk9bRhBWBnSwjc/7sZWYVufS7ePvlFF6yvBV2vP7nQI5Y7j1
	fmKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=V5mhvxKyRukc9/6aIvCYTUmrV7BbDx22cic8mZIhkLc=;
	b=eORrVtNL5kx7AAFvL7agYIufmjALgw4nT3qinI7HxLcrtZxxjXsXykjdSRj8YgUwBi
	EkqVd3gN3QILARig1Eufi8pQDOgsPg+e2SUmnqThvO0m/PCCiEDL4iOyIGapxMm0BVHx
	iMb+9QhnmQ4179ufY5clIjoDd/LHai/48xl3DOtj5xuLIpR/X2oSzVYnl4u7Ca7jwN2A
	D0Ump206QASAUJZuTgNqPNkH7kCjVF4q88g7YaRdRdZ05TfC/77pqwf7G/r7mXyrJrs4
	Jq+9nL869mBw0M/EtVz3KZA5LOb//ylUDyJx2viS0FidpDLyc+h7yg+U6x46eMHKU1E7
	/m+g==
X-Gm-Message-State: AEkoouvKacBO/FXZZ0zLr2f7Ld7N463TQGL2K5RhVzCoiRzjy38CwUg/D0TPu43ZykHYYZLdxMEggz332TMqug==
X-Received: by 10.46.32.198 with SMTP id g67mr3327132lji.31.1471724172275;
	Sat, 20 Aug 2016 13:16:12 -0700 (PDT)
MIME-Version: 1.0
References: <65a86559-e067-eba4-d784-2d91f859a350@ou.edu>
In-Reply-To: <65a86559-e067-eba4-d784-2d91f859a350@ou.edu>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 20 Aug 2016 20:16:01 +0000
Message-ID: <CAEaD8JObBxdf6vcb38cE4j=xOw7LVWYkBvgFks2DePEj3NTcQg@mail.gmail.com>
Subject: Re: New Maintainers and Release Plans?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1142c2e47ef251053a867c83
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22f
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
X-List-Received-Date: Sat, 20 Aug 2016 20:16:17 -0000

--001a1142c2e47ef251053a867c83
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

We're actively working on merging outstanding bug fixes.
We're specifically not adding any new features before release unless there
is a very good reason. The features can go into next branch but are not a
priority

Le sam. 20 ao=C3=BBt 2016 16:55, Steve Kenton <skenton@ou.edu> a =C3=A9crit=
 :

> Congratulations to the new maintainers!
>
> It's been 4 years since 2.0 was released and packages such as buildroot
> (which I use) generally include "official" releases which has me
> wondering about release plans.  And from a personal point of view
> whether my "add --partuuid to probe" patch would be considered for it
> :-) since Nick Vinson understandably wants to know if it is acceptable
> before possibly changing his "Add PARTUUID detection support to
> grub-probe" patch set to use it.
>
> So, Wazzup with that?
>
> Steve Kenton
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1142c2e47ef251053a867c83
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">We&#39;re actively working on merging outstanding bug fixes.=
<br>
We&#39;re specifically not adding any new features before release unless th=
ere is a very good reason. The features can go into next branch but are not=
 a priority</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le sam. 20 ao=C3=BBt 2016 1=
6:55, Steve Kenton &lt;<a href=3D"mailto:skenton@ou.edu">skenton@ou.edu</a>=
&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Congratu=
lations to the new maintainers!<br>
<br>
It&#39;s been 4 years since 2.0 was released and packages such as buildroot=
<br>
(which I use) generally include &quot;official&quot; releases which has me<=
br>
wondering about release plans.=C2=A0 And from a personal point of view<br>
whether my &quot;add --partuuid to probe&quot; patch would be considered fo=
r it<br>
:-) since Nick Vinson understandably wants to know if it is acceptable<br>
before possibly changing his &quot;Add PARTUUID detection support to<br>
grub-probe&quot; patch set to use it.<br>
<br>
So, Wazzup with that?<br>
<br>
Steve Kenton<br>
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

--001a1142c2e47ef251053a867c83--

