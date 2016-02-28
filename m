Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aa2Uo-0005hM-SL
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2016 09:38:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56601)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aa2Um-0005h5-Dv
	for grub-devel@gnu.org; Sun, 28 Feb 2016 09:38:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aa2Ul-0007lM-89
	for grub-devel@gnu.org; Sun, 28 Feb 2016 09:38:52 -0500
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:33069)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aa2Uk-0007l9-Tg
	for grub-devel@gnu.org; Sun, 28 Feb 2016 09:38:51 -0500
Received: by mail-wm0-x229.google.com with SMTP id l68so6676423wml.0
	for <grub-devel@gnu.org>; Sun, 28 Feb 2016 06:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=PwqvvTD8DspW7stO6DzBUG1SRb0wATgT4Yyp36wU5c0=;
	b=qbNs3CHvdx9CN5FU2qcv6Yoz5qOWP+/r0e1Av++9k44ZRvPZ0pcVtW2el2oPgdU882
	tK9uaPQE2eLMN3ifl2uuWk8W4IAQYCjpld9nP3cb9l8NW2GA7jQRHHRsGzRoGb43W5UM
	NRVaqgoEpsEXKrw8mXT+ycV/TLx1rqsdzPpNylih5uSWz6ara3SEPMAPEkNnoP1hihN7
	pYg1b2TNJtP6ltrzVpo6NaxwgSUCWDHI8JcK0Wof5ka085cAWW8Q7qgc977o9RdPRLTL
	59L5Iz47wnObhsJ230lMNTb6S3jkUZO5sfn++FWSS7DnaCkfhrUOEDuvOZFFVmkJmsHz
	IDCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=PwqvvTD8DspW7stO6DzBUG1SRb0wATgT4Yyp36wU5c0=;
	b=KrU1znri3nMzcA9YO45GLMkb+Ic7gpIzABTtossP2nDgUXeDsH9hyQZrSmh9Tw1Rz7
	9QzncIr0jzbVqZnccZmr2u6bsEch/cObHmk1GR1xMURcYvKlZlH8rvgVrzg9aDumvpfg
	LLzzqDZVAGCpHrDRmztoGzabXhUoJQ5X9kEIo/2t1K2PpyQJBTu+7AB+Y3iZMYVlqxaU
	+9behce/0OyoEPGIdVLU/SHregofc0o9phSNOQ491aimvj9K4mBK6Dy8Z2RuYI7/0AaE
	Uyw69GB7/3V7nSUVwEUlga2C5noRSvLDDUuzeJ99iz8kSS1tOyqH1toiHU3XypZKfXm1
	MpDA==
X-Gm-Message-State: AD7BkJKgdZ5fw74oNU31jCfqPrNQK/ZEuOQ1msvUw/T9GVCk4QqfvDLeqGMbv32Jt2TdOWwvatBGawzVpB5BPA==
X-Received: by 10.28.95.86 with SMTP id t83mr3087185wmb.86.1456670330144; Sun,
	28 Feb 2016 06:38:50 -0800 (PST)
MIME-Version: 1.0
References: <56D30278.1090204@gmail.com>
	<69F8B321-BD42-4DCC-A170-65B18D701734@gmail.com>
In-Reply-To: <69F8B321-BD42-4DCC-A170-65B18D701734@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 28 Feb 2016 14:38:40 +0000
Message-ID: <CAEaD8JP0KVqrhzmA8UBigLUfvgQ_L=VOVWkRm8-xbRcFpu04BA@mail.gmail.com>
Subject: Re: 2.02~beta3 release
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1148dfbe954c81052cd57d59
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Sun, 28 Feb 2016 14:38:53 -0000

--001a1148dfbe954c81052cd57d59
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le dim. 28 f=C3=A9vr. 2016 15:32, Andrei Borzenkov <arvidjaar@gmail.com> a
=C3=A9crit :

>
>
> =D0=9E=D1=82=D0=BF=D1=80=D0=B0=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81 iPhon=
e
>
> > 28 =D1=84=D0=B5=D0=B2=D1=80. 2016 =D0=B3., =D0=B2 17:21, Vladimir '=CF=
=86-coder/phcoder' Serbinenko <
> phcoder@gmail.com> =D0=BD=D0=B0=D0=BF=D0=B8=D1=81=D0=B0=D0=BB(=D0=B0):
> >
> > Hello, all. I've just released 2.02~beta3. The goal of this release is
> > to chase bugs so that we can move to 2.02 release. So from now on if yo=
u
> > think that your patch should be included in 2.02 rather than in 2.03,
> > please add [2.02] to the beginning of your email subject
> >
> > The tarball is available at
> > http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> > and signature at
> > http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
> >
> > Signed with following fingerprint:
> > E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
> >
> > It's also available as a signed tag grub-2.02-beta3 in official git
> > repository.
> >
> > If you don't have xz support alternatively you may consider files
> > http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> > and signature at
> > http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
> >
> >
>
>
>
> You mean gz, right?
>
Gz and Xz, not twice xz right.

> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1148dfbe954c81052cd57d59
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le dim. 28 f=C3=A9vr. 2=
016 15:32, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvi=
djaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex"><br>
<br>
=D0=9E=D1=82=D0=BF=D1=80=D0=B0=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81 iPhone<=
br>
<br>
&gt; 28 =D1=84=D0=B5=D0=B2=D1=80. 2016 =D0=B3., =D0=B2 17:21, Vladimir &#39=
;=CF=86-coder/phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.c=
om" target=3D"_blank">phcoder@gmail.com</a>&gt; =D0=BD=D0=B0=D0=BF=D0=B8=D1=
=81=D0=B0=D0=BB(=D0=B0):<br>
&gt;<br>
&gt; Hello, all. I&#39;ve just released 2.02~beta3. The goal of this releas=
e is<br>
&gt; to chase bugs so that we can move to 2.02 release. So from now on if y=
ou<br>
&gt; think that your patch should be included in 2.02 rather than in 2.03,<=
br>
&gt; please add [2.02] to the beginning of your email subject<br>
&gt;<br>
&gt; The tarball is available at<br>
&gt; <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz" rel=
=3D"noreferrer" target=3D"_blank">http://alpha.gnu.org/gnu/grub/grub-2.02~b=
eta3.tar.xz</a><br>
&gt; and signature at<br>
&gt; <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig" r=
el=3D"noreferrer" target=3D"_blank">http://alpha.gnu.org/gnu/grub/grub-2.02=
~beta3.tar.xz.sig</a><br>
&gt;<br>
&gt; Signed with following fingerprint:<br>
&gt; E53D 497F 3FA4 2AD8 C9B4=C2=A0 D1E8 35A9 3B74 E82E 4209<br>
&gt;<br>
&gt; It&#39;s also available as a signed tag grub-2.02-beta3 in official gi=
t<br>
&gt; repository.<br>
&gt;<br>
&gt; If you don&#39;t have xz support alternatively you may consider files<=
br>
&gt; <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz" rel=
=3D"noreferrer" target=3D"_blank">http://alpha.gnu.org/gnu/grub/grub-2.02~b=
eta3.tar.xz</a><br>
&gt; and signature at<br>
&gt; <a href=3D"http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig" r=
el=3D"noreferrer" target=3D"_blank">http://alpha.gnu.org/gnu/grub/grub-2.02=
~beta3.tar.xz.sig</a><br>
&gt;<br>
&gt;<br>
<br>
<br>
<br>
You mean gz, right?<br></blockquote></div><div>Gz and Xz, not twice xz righ=
t.</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1148dfbe954c81052cd57d59--

