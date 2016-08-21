Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bbaVb-0005vd-78
	for mharc-grub-devel@gnu.org; Sun, 21 Aug 2016 17:42:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37895)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bbaVY-0005vT-WB
	for grub-devel@gnu.org; Sun, 21 Aug 2016 17:42:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bbaVW-0004Nm-No
	for grub-devel@gnu.org; Sun, 21 Aug 2016 17:42:19 -0400
Received: from mail-lf0-x22b.google.com ([2a00:1450:4010:c07::22b]:36143)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bbaVW-0004Nh-Fd
	for grub-devel@gnu.org; Sun, 21 Aug 2016 17:42:18 -0400
Received: by mail-lf0-x22b.google.com with SMTP id g62so65248632lfe.3
	for <grub-devel@gnu.org>; Sun, 21 Aug 2016 14:42:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=cJuWuSRrPBrcTvKhV8/sS30A7TLaFwiITTv5Umgq2qk=;
	b=oFl29O9gO6eqaHfye4dz+1zhhClGV4D4NZyu5JpKsuVVbs4szEWAhgaq3vzabhR6x3
	6IdjnTDJHoDEUUUWl4kOTeiFxEmply1iW8r71W1T82aQZ2gJHULpTwbI1RFllpcE622M
	yv3i6TvGwk2vRSIZsTGq/QCqdN+Hv4NnoFxueDMEkV8WyyfdwA1nQzD8/TEprZ7paPEd
	CmgrYu0ukW0vA/I1/f1KbrPrk6zMVGme435pD683Oaexz3vSpkiiGMBSYXzOKRF8qrFQ
	JgwA9iiumFiHTgg9MfIeNzyJbtAuYRFtOVoW1TLzDzuLH4XLku8VV+UPjPPC2XzOfu7Y
	QK+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=cJuWuSRrPBrcTvKhV8/sS30A7TLaFwiITTv5Umgq2qk=;
	b=WJkYZH3LWcREhJaxO+cA1R5fw9Ns9PRoTrkYd+yN88qXxQh9qMVP8yNAJWFaBcFl8N
	u1G9LKHBaQ5NDSWCTKTyVdL9BNGyxllR2Ptc6CJr0pTMmHrd+xkwx0Pxuci6NoodFVRR
	DHErrL3P9i8eY39zzE5gn1WBcR1xzbDQJjW5gVZuPe3+QHOYfNGqqW/zTqesZhpoLYxk
	uArksONhgXn2OOXp3N7/5WoZpaia8C/0OnA3kcYFLdo7/sPC9ubQYThVzQk2Yb25393O
	e2rVU5zf6III+UnK6qBrfs/HREj41x5/qtSpugJnO2KZE/aYknCqbO3zDFJipN7fRzWL
	/2zA==
X-Gm-Message-State: AEkoouvKskA4J7kQHXzKarzeWLbs6ig51O3C2Rhh2VgR5VKHvfa7DfeF2MvfAg6UZPTEDRGv0mDvDzXn3p2RrQ==
X-Received: by 10.25.155.149 with SMTP id d143mr3678129lfe.121.1471815736863; 
	Sun, 21 Aug 2016 14:42:16 -0700 (PDT)
MIME-Version: 1.0
References: <34138a6c-c9cb-4313-f3fd-adf6ef967256@ou.edu>
In-Reply-To: <34138a6c-c9cb-4313-f3fd-adf6ef967256@ou.edu>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 21 Aug 2016 21:42:05 +0000
Message-ID: <CAEaD8JNt793EQZPp+e=TgGVBa6XjTaQ5iQOYNcZu51xXqcEUVw@mail.gmail.com>
Subject: Re: New Maintainers and Release Plans?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11401fba2bb2b1053a9bcef9
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22b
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
X-List-Received-Date: Sun, 21 Aug 2016 21:42:22 -0000

--001a11401fba2bb2b1053a9bcef9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Long release cycle is an accident, not a norm. We will discuss with 4
maintainers what's the target release cycle will be

Le dim. 21 ao=C3=BBt 2016 21:14, Steve Kenton <skenton@ou.edu> a =C3=A9crit=
 :

>  >>>We're actively working on merging outstanding bug fixes.
>
>  >>>We're specifically not adding any new features before release unless
> there is a very good reason
>
>  >>>The features can go into next branch but are not a priority
>
> <snip>
>
> OK, fair enough although I think It could be argued that with MBR fading
> away due to drives over 2TB and the corresponding increase in the use of
> GPT labels that something as small and self contained as probe command
> PARTUUID support might be "a good reason", especially given Grub's long
> release cycles.
>
> Your call of course,
>
> Steve Kenton
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11401fba2bb2b1053a9bcef9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Long release cycle is an accident, not a norm. We will discu=
ss with 4 maintainers what&#39;s the target release cycle will be</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le dim. 21 ao=C3=BBt 2016 2=
1:14, Steve Kenton &lt;<a href=3D"mailto:skenton@ou.edu">skenton@ou.edu</a>=
&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=C2=A0&g=
t;&gt;&gt;We&#39;re actively working on merging outstanding bug fixes.<br>
<br>
=C2=A0&gt;&gt;&gt;We&#39;re specifically not adding any new features before=
 release unless<br>
there is a very good reason<br>
<br>
=C2=A0&gt;&gt;&gt;The features can go into next branch but are not a priori=
ty<br>
<br>
&lt;snip&gt;<br>
<br>
OK, fair enough although I think It could be argued that with MBR fading<br=
>
away due to drives over 2TB and the corresponding increase in the use of<br=
>
GPT labels that something as small and self contained as probe command<br>
PARTUUID support might be &quot;a good reason&quot;, especially given Grub&=
#39;s long<br>
release cycles.<br>
<br>
Your call of course,<br>
<br>
Steve Kenton<br>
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

--001a11401fba2bb2b1053a9bcef9--

