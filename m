Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XcrIo-0002Yb-UG
	for mharc-grub-devel@gnu.org; Sat, 11 Oct 2014 03:41:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38623)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1XcrIm-0002YH-TO
	for grub-devel@gnu.org; Sat, 11 Oct 2014 03:41:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1XcrIl-0001rO-W8
	for grub-devel@gnu.org; Sat, 11 Oct 2014 03:41:20 -0400
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:65017)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1XcrIl-0001rC-Q5
	for grub-devel@gnu.org; Sat, 11 Oct 2014 03:41:19 -0400
Received: by mail-wi0-f173.google.com with SMTP id fb4so3839029wid.6
	for <grub-devel@gnu.org>; Sat, 11 Oct 2014 00:41:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=QGBJMBGW3pXvvkFwKpFxzzoAFROKGGP14IKdBHTq+nU=;
	b=Eq+/RxLsu+xZ3HljyUD9smPmxOYuyeXNdshvKWEpaJemngIv37htfI5Mtf71T/9CKu
	k86MAtN+LT6CsrJwgtbvFxGkXmt44AtpD7VGLXKeRrHfuqUiejoeATSQTjt+tcVvBW4d
	dIsDUzZehwyIn83S5bqOWBd1IDYPajuatbnN2kMNe5m3lS8+d/jXa38hzhpIBRCOrmZE
	CtQUQXx0qsU/+3Yvttjd1nOs4RRZvpv7BxyCZajbzINNM602XzY1rJs2PkWU0LkKpWld
	2UOJWzbTnKptoIemqCRIco86nv2uDOtjSNPYHOPCEKIA6v5As4VqhxpAaemzZtGBzyzI
	a65w==
MIME-Version: 1.0
X-Received: by 10.194.134.100 with SMTP id pj4mr9690535wjb.72.1413013278410;
	Sat, 11 Oct 2014 00:41:18 -0700 (PDT)
Received: by 10.194.192.132 with HTTP; Sat, 11 Oct 2014 00:41:18 -0700 (PDT)
In-Reply-To: <20141010212345.GA23552@riva.ucam.org>
References: <1695065850.111988.1412959479763.JavaMail.yahoo@jws100192.mail.ne1.yahoo.com>
	<20141010212345.GA23552@riva.ucam.org>
Date: Sat, 11 Oct 2014 09:41:18 +0200
Message-ID: <CAN9vWDJoZZmz-Wq_zD178rb4P4n9FWaGyTBGOsfGLWhZXOPPYA@mail.gmail.com>
Subject: Re: How can I submit patch for bug #42944 ?
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0118295285cf7c050520ca2a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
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
X-List-Received-Date: Sat, 11 Oct 2014 07:41:22 -0000

--089e0118295285cf7c050520ca2a
Content-Type: text/plain; charset=UTF-8

@Colin I dunno if it's worth it for GRUB but did u ever think about a
gerrit instance?
It simplifies review a lot.

On Fri, Oct 10, 2014 at 11:23 PM, Colin Watson <cjwatson@ubuntu.com> wrote:

> On Fri, Oct 10, 2014 at 04:44:39PM +0000, Rigoberto Corujo wrote:
> > I attached a patch to bug #42944 and would like to know how I would go
> about getting it committed to the source tree?
> > https://savannah.gnu.org/bugs/?42944
>
> I'd suggest attaching the patch to a mail here (not encased in a zip
> file).  It's usually easier to get public review that way.
>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0118295285cf7c050520ca2a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">@Colin I dunno if it&#39;s worth it for GRUB but did u eve=
r think about a gerrit instance?<div>It simplifies review a lot.</div></div=
><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Oct 10, =
2014 at 11:23 PM, Colin Watson <span dir=3D"ltr">&lt;<a href=3D"mailto:cjwa=
tson@ubuntu.com" target=3D"_blank">cjwatson@ubuntu.com</a>&gt;</span> wrote=
:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex"><span class=3D"">On Fri, Oct 10, 2014 a=
t 04:44:39PM +0000, Rigoberto Corujo wrote:<br>
&gt; I attached a patch to bug #42944 and would like to know how I would go=
 about getting it committed to the source tree?<br>
&gt; <a href=3D"https://savannah.gnu.org/bugs/?42944" target=3D"_blank">htt=
ps://savannah.gnu.org/bugs/?42944</a><br>
<br>
</span>I&#39;d suggest attaching the patch to a mail here (not encased in a=
 zip<br>
file).=C2=A0 It&#39;s usually easier to get public review that way.<br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
--<br>
Colin Watson=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0[<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>]<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></span></blockquote></div><br></div>

--089e0118295285cf7c050520ca2a--

