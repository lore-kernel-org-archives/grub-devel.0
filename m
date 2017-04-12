Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cyOXW-0000gO-V8
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2017 16:06:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54760)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cyOXU-0000eq-E9
	for grub-devel@gnu.org; Wed, 12 Apr 2017 16:06:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cyOXT-0003AJ-0Q
	for grub-devel@gnu.org; Wed, 12 Apr 2017 16:06:52 -0400
Received: from mail-yw0-x236.google.com ([2607:f8b0:4002:c05::236]:36573)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cyOXS-0003AB-RM
	for grub-devel@gnu.org; Wed, 12 Apr 2017 16:06:50 -0400
Received: by mail-yw0-x236.google.com with SMTP id j9so16914890ywj.3
	for <grub-devel@gnu.org>; Wed, 12 Apr 2017 13:06:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=5y9I4m2ckUKJy9vmSRSdv5/vPOFKL5m9HodXDiXRF7U=;
	b=VXN0/IKVHD49Tp4o3DEszDXPxpj1cxO6EcSg/0BI56D29Fezn1YhuXppsONiX4sYJ4
	HiJ1herPmuT84cTywYKJC2MLmOybEBHsM1Lh/aevTMKmYU+G2eoRziF6lc2pWdv3Cc8o
	ZXsVZtNpkp+1zgG6z1q24RzIw/X0fLGZY91dUT3NhBmUIYnfgENVh8QrR0/+ANVLAXeX
	Q1QQR9zinoRtOeJC490wjy4WUNVmgchKA5jJ2KKxH+cMiFINB3ltLCfs548e5nDu2O8J
	26OjiLnt9qxNrRtIPK4IhAfTwrZEKeWlERt2EWMZL7ik7hPs9d2fcja8pDgh7PbJi8md
	6yBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=5y9I4m2ckUKJy9vmSRSdv5/vPOFKL5m9HodXDiXRF7U=;
	b=GEwcT9AIvCj3Ey32VQqOjQu/B33QYxr6IWmwH1IlgK+rrf7fXVl6Oc2TkDOFYUHy+Z
	upnjv3GaiGNgFtiDIyLUaFMUilB6q9A8/x4FSYqgZNgfwfUW+Ea28TVZfHmyqsjhcbHm
	7lNsuPwnsrMNFvzgtm00E6aNmIz2ilC6bxx5BsBRQ2p4yo/GVluA6mC9s2bsYmsqIp1P
	xMf5/KP1COhsB7m7hoARE73RUo34JAm0NXA6//A6hQrjpRUa0Fq+wHLPAk64X/RWw4F0
	lTRM19ZYuMnAV3n9poGt134eKiC+Y+JAp5WObSwQAODO8ZanTdG9jeqyfdsfESqfmtq8
	qwrQ==
X-Gm-Message-State: AN3rC/5sFJkFTTQcH92F8TBKrf7qrEd7i+Aninob22HPSlIzf5ucFTo9m7xpz8/eOOK07QrspaOJdFe/GQ0Z+g==
X-Received: by 10.129.85.75 with SMTP id j72mr19451527ywb.283.1492027610020;
	Wed, 12 Apr 2017 13:06:50 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.37.1492012806.25481.grub-devel@gnu.org>
	<b69464f7-b8a3-2b33-735d-8e99a5c9043b@gmail.com>
	<10449361a2c5c6bfb1ed413f5bde09b6@xenhideout.nl>
In-Reply-To: <10449361a2c5c6bfb1ed413f5bde09b6@xenhideout.nl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 12 Apr 2017 20:06:39 +0000
Message-ID: <CAEaD8JNRALS=rEgfB-XtZ=5cJDH+3ut8DgVVd_O4ebyLvxsnMw@mail.gmail.com>
Subject: Re: Contribution
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113f1ae2b0bec7054cfdbf76
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::236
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
X-List-Received-Date: Wed, 12 Apr 2017 20:06:53 -0000

--001a113f1ae2b0bec7054cfdbf76
Content-Type: text/plain; charset=UTF-8

On Thu, Apr 13, 2017, 03:04 Xen <list@xenhideout.nl> wrote:

> Nicole schreef op 12-04-2017 18:51:
> > Thank you for your kind reply, Vladimir. I failed to find the probe
> > command - I promise - I spent quite a few hours digging through the
> > source. As for the $((...)) and $[...] - I'll look into it.
> >
> > It seems that my paltry contributions are not needed, after all.
>
> Bash syntax will not have the min/max behaviour though unless you use a
> kind of modulo which will make it complex.
>
There is a $[a>b?a:b] syntax

>
> ie. normally you would do that with: x = (x + 1) mod 4, or x = (x - 1 +
> 4) mod 4.
>
> although I'm not sure a standard "round robin" function like that would
> be meaningful but who knows.
>
> so the " arithmetic --set fred --min 2 -- max 10 "1" "+" "2" "
>
> will come down to
>
> fred=$(( (((fred-2) + 1) % 8) + 2 )) -- I assume. Or if you still had
> those min/max functions it'd come down to ?
>
> arithmetic --set fred --min 2 --max 10 $(( fred + 1 ))     ?
>
> Regards.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113f1ae2b0bec7054cfdbf76
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Apr 13, 2017, 0=
3:04 Xen &lt;<a href=3D"mailto:list@xenhideout.nl">list@xenhideout.nl</a>&g=
t; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">Nicole schreef op 12-04-2=
017 18:51:<br class=3D"gmail_msg">
&gt; Thank you for your kind reply, Vladimir. I failed to find the probe<br=
 class=3D"gmail_msg">
&gt; command - I promise - I spent quite a few hours digging through the<br=
 class=3D"gmail_msg">
&gt; source. As for the $((...)) and $[...] - I&#39;ll look into it.<br cla=
ss=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; It seems that my paltry contributions are not needed, after all.<br cl=
ass=3D"gmail_msg">
<br class=3D"gmail_msg">
Bash syntax will not have the min/max behaviour though unless you use a<br =
class=3D"gmail_msg">
kind of modulo which will make it complex.<br class=3D"gmail_msg"></blockqu=
ote></div><div>There is a $[a&gt;b?a:b] syntax</div><div class=3D"gmail_quo=
te"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
ie. normally you would do that with: x =3D (x + 1) mod 4, or x =3D (x - 1 +=
<br class=3D"gmail_msg">
4) mod 4.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
although I&#39;m not sure a standard &quot;round robin&quot; function like =
that would<br class=3D"gmail_msg">
be meaningful but who knows.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
so the &quot; arithmetic --set fred --min 2 -- max 10 &quot;1&quot; &quot;+=
&quot; &quot;2&quot; &quot;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
will come down to<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
fred=3D$(( (((fred-2) + 1) % 8) + 2 )) -- I assume. Or if you still had<br =
class=3D"gmail_msg">
those min/max functions it&#39;d come down to ?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
arithmetic --set fred --min 2 --max 10 $(( fred + 1 ))=C2=A0 =C2=A0 =C2=A0?=
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Regards.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a113f1ae2b0bec7054cfdbf76--

