Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZHGhR-0000pD-CI
	for mharc-grub-devel@gnu.org; Mon, 20 Jul 2015 15:26:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51402)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZHGhO-0000op-Jr
	for grub-devel@gnu.org; Mon, 20 Jul 2015 15:26:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZHGhK-0007jo-Cz
	for grub-devel@gnu.org; Mon, 20 Jul 2015 15:26:02 -0400
Received: from mail-wg0-x233.google.com ([2a00:1450:400c:c00::233]:34101)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZHGhK-0007ja-2e
	for grub-devel@gnu.org; Mon, 20 Jul 2015 15:25:58 -0400
Received: by wgkl9 with SMTP id l9so138207989wgk.1
	for <grub-devel@gnu.org>; Mon, 20 Jul 2015 12:25:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=7Yz1ngDMZbcv+TvV8Fj2qufq7Kcur6Zc62nUWV5FgNU=;
	b=jWrt6njmQ7T0hB8FXiJ8362NQ2Iqy1ohQUZD2Nc3pMqd1Gfa+naC34z7SRFuO44yyp
	8guzrZUoOmjBy+wkHinwBQWxWTw+NGeGBASzrouZvrZK740lPZ4h0OTfj0sODJYuJMfA
	g3z3X5UyeVc0P6HqJFEqFXQAeARb3B0ge4Aw4GnTLiJfBudyhxtysDCl0NpJxrlq6h/n
	Dc7vE8U2Wz+YwsAhBWex0HuimFemRvHykxvippizLyFml4iMNoT/Goy52YkD9pxaBAAt
	J8EntYnW6r7WVkgOCnLUU4iFf71IMRGRqaGMrGN6MRUn7CrT6k52bphdes80UxNt2Kw1
	y9rQ==
MIME-Version: 1.0
X-Received: by 10.180.82.98 with SMTP id h2mr15937269wiy.37.1437420356690;
	Mon, 20 Jul 2015 12:25:56 -0700 (PDT)
Received: by 10.27.175.106 with HTTP; Mon, 20 Jul 2015 12:25:56 -0700 (PDT)
Received: by 10.27.175.106 with HTTP; Mon, 20 Jul 2015 12:25:56 -0700 (PDT)
In-Reply-To: <20150720182245.GC14894@redhat.com>
References: <20150720182245.GC14894@redhat.com>
Date: Mon, 20 Jul 2015 21:25:56 +0200
Message-ID: <CAEaD8JMfjzfO6KkWc7qwFn+tm8r=w+k1XZFETa6BnSbbnHypjg@mail.gmail.com>
Subject: Re: GRUB release schedule?
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d044283ecc0e851051b5381ba
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::233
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
X-List-Received-Date: Mon, 20 Jul 2015 19:26:04 -0000

--f46d044283ecc0e851051b5381ba
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I'll do next beta tomorrow and will assess current open bugs to see how far
we're from release
Le 20 juil. 2015 20:23, "Peter Jones" <pjones@redhat.com> a =C3=A9crit :

> Hi everyone,
> Is there a plan for when upcoming GNU GRUB releases will happen?
>
> As far as I can tell, the last official release on
> ftp://ftp.gnu.org/gnu/grub/ was 2.00 on 28-Jun-2012, and the last beta
> on http://alpha.gnu.org/pub/gnu/grub/ for the next version was
> 2.02~beta2 on 24-Dec-2013 .  There are (give or take) 471 patches
> committed since that beta 18 months ago.
>
> In the mean time, nearly every Linux distro is shipping a package
> derived from the 2.02~beta2 release plus some number of patches,
> some from the upstream repo and some not, and it's cumbersome to rectify
> which ones aren't upstream vs which ones have been fixed upstream with
> /nearly/ the same patch, etc., with all the noise of so many patches
> since the release.
>
> I suspect this would be better for a lot of GRUB users if releases
> happened on a regular schedule, or if, relatively often (say once or
> twice per year), a release schedule that spans several weeks and
> organized some kind of alpha->beta->release progression were decided
> upon and followed.
>
> So, can we make a release process that happens according to some regular
> cadence?  What needs to be done to make regular releases happen?  Going
> for years with the patch volume GRUB sees without doing a release is
> really not good for anybody.
>
> --
>         Peter
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f46d044283ecc0e851051b5381ba
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">I&#39;ll do next beta tomorrow and will assess current open =
bugs to see how far we&#39;re from release</p>
<div class=3D"gmail_quote">Le=C2=A020 juil. 2015 20:23, &quot;Peter Jones&q=
uot; &lt;<a href=3D"mailto:pjones@redhat.com">pjones@redhat.com</a>&gt; a =
=C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi=
 everyone,<br>
Is there a plan for when upcoming GNU GRUB releases will happen?<br>
<br>
As far as I can tell, the last official release on<br>
<a href=3D"ftp://ftp.gnu.org/gnu/grub/" rel=3D"noreferrer" target=3D"_blank=
">ftp://ftp.gnu.org/gnu/grub/</a> was 2.00 on 28-Jun-2012, and the last bet=
a<br>
on <a href=3D"http://alpha.gnu.org/pub/gnu/grub/" rel=3D"noreferrer" target=
=3D"_blank">http://alpha.gnu.org/pub/gnu/grub/</a> for the next version was=
<br>
2.02~beta2 on 24-Dec-2013 .=C2=A0 There are (give or take) 471 patches<br>
committed since that beta 18 months ago.<br>
<br>
In the mean time, nearly every Linux distro is shipping a package<br>
derived from the 2.02~beta2 release plus some number of patches,<br>
some from the upstream repo and some not, and it&#39;s cumbersome to rectif=
y<br>
which ones aren&#39;t upstream vs which ones have been fixed upstream with<=
br>
/nearly/ the same patch, etc., with all the noise of so many patches<br>
since the release.<br>
<br>
I suspect this would be better for a lot of GRUB users if releases<br>
happened on a regular schedule, or if, relatively often (say once or<br>
twice per year), a release schedule that spans several weeks and<br>
organized some kind of alpha-&gt;beta-&gt;release progression were decided<=
br>
upon and followed.<br>
<br>
So, can we make a release process that happens according to some regular<br=
>
cadence?=C2=A0 What needs to be done to make regular releases happen?=C2=A0=
 Going<br>
for years with the patch volume GRUB sees without doing a release is<br>
really not good for anybody.<br>
<br>
--<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Peter<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--f46d044283ecc0e851051b5381ba--

