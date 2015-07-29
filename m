Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZKWoQ-0004tC-7x
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2015 15:14:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36874)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZKWoN-0004sg-Rp
	for grub-devel@gnu.org; Wed, 29 Jul 2015 15:14:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZKWoM-0002ns-HO
	for grub-devel@gnu.org; Wed, 29 Jul 2015 15:14:43 -0400
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:37959)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZKWoM-0002no-6M
	for grub-devel@gnu.org; Wed, 29 Jul 2015 15:14:42 -0400
Received: by wibxm9 with SMTP id xm9so39757442wib.1
	for <grub-devel@gnu.org>; Wed, 29 Jul 2015 12:14:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=6ocs5YZ9ewriiAjkotVSESvlpwGqLtCOi44AVvUilL4=;
	b=wl1J9XTEaPlpMaeJt2TflB/fcwwQ+SubpWyHKm6RGj0nFWjVZrNjkyfD/5siqAVTc7
	VN/KZKuMOk5jeLv03dtq0lGOkWbmhJHWYShGAdbOmk2jNZCQMHbFllCkgxHlb2v/2oaf
	tbnxS3VEOv1/qT6xJN5igosxwk+c/bbHZBJIZhNPaQVf48M9gNnVDRkGoCCpii+wnL1N
	GSOJEY6grwIOMszvylRr+HIMF0y+hlU2z4RoExS1t1XQ4HXjw+SELaexyLWQN5Ix0wEj
	o91g1i0YhB3cJYvMkc/V/JbCOWzQFkWtLD6npGAcy9ON1/eSjKcib8RVuJjZTQZDej30
	xoDQ==
MIME-Version: 1.0
X-Received: by 10.194.187.51 with SMTP id fp19mr76334506wjc.67.1438197281619; 
	Wed, 29 Jul 2015 12:14:41 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Wed, 29 Jul 2015 12:14:40 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Wed, 29 Jul 2015 12:14:40 -0700 (PDT)
In-Reply-To: <55B9231A.2070105@gmail.com>
References: <20150720182245.GC14894@redhat.com>
	<CAEaD8JMfjzfO6KkWc7qwFn+tm8r=w+k1XZFETa6BnSbbnHypjg@mail.gmail.com>
	<55B00C76.5060808@gmail.com> <55B9231A.2070105@gmail.com>
Date: Wed, 29 Jul 2015 21:14:40 +0200
Message-ID: <CAEaD8JP0OJi5-ndsQ0ONJ=Jxke8VuXC5NGz8cC7_R8h3VXHvBg@mail.gmail.com>
Subject: Re: GRUB release schedule?
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bb03dce168465051c08664f
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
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
X-List-Received-Date: Wed, 29 Jul 2015 19:14:45 -0000

--047d7bb03dce168465051c08664f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

i386-ieee1275 and some other ports still fail the tests
Le 29 juil. 2015 9:09 PM, "Bruce Dubbs" <bruce.dubbs@gmail.com> a =C3=A9cri=
t :

> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>
>> On 20.07.2015 21:25, Vladimir 'phcoder' Serbinenko wrote:
>>
>>> I'll do next beta tomorrow and will assess current open bugs to see how
>>> far we're from release
>>>
>>>  Fixing tests takes longer than expected. I'll continue tomorrow.
>>
>
> Any more on this?
>
>  Le 20 juil. 2015 20:23, "Peter Jones" <pjones@redhat.com
>>> <mailto:pjones@redhat.com>> a =C3=A9crit :
>>>
>>>      Hi everyone,
>>>      Is there a plan for when upcoming GNU GRUB releases will happen?
>>>
>>>      As far as I can tell, the last official release on
>>>      ftp://ftp.gnu.org/gnu/grub/ was 2.00 on 28-Jun-2012, and the last
>>> beta
>>>      on http://alpha.gnu.org/pub/gnu/grub/ for the next version was
>>>      2.02~beta2 on 24-Dec-2013 .  There are (give or take) 471 patches
>>>      committed since that beta 18 months ago.
>>>
>>>      In the mean time, nearly every Linux distro is shipping a package
>>>      derived from the 2.02~beta2 release plus some number of patches,
>>>      some from the upstream repo and some not, and it's cumbersome to
>>> rectify
>>>      which ones aren't upstream vs which ones have been fixed upstream
>>> with
>>>      /nearly/ the same patch, etc., with all the noise of so many patch=
es
>>>      since the release.
>>>
>>>      I suspect this would be better for a lot of GRUB users if releases
>>>      happened on a regular schedule, or if, relatively often (say once =
or
>>>      twice per year), a release schedule that spans several weeks and
>>>      organized some kind of alpha->beta->release progression were decid=
ed
>>>      upon and followed.
>>>
>>
> I agree.
>
>   -- Bruce Dubbs
>      linuxfromscratch.org
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bb03dce168465051c08664f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">i386-ieee1275 and some other ports still fail the tests</p>
<div class=3D"gmail_quote">Le=C2=A029 juil. 2015 9:09 PM, &quot;Bruce Dubbs=
&quot; &lt;<a href=3D"mailto:bruce.dubbs@gmail.com">bruce.dubbs@gmail.com</=
a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
On 20.07.2015 21:25, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
I&#39;ll do next beta tomorrow and will assess current open bugs to see how=
<br>
far we&#39;re from release<br>
<br>
</blockquote>
Fixing tests takes longer than expected. I&#39;ll continue tomorrow.<br>
</blockquote>
<br>
Any more on this?<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
Le 20 juil. 2015 20:23, &quot;Peter Jones&quot; &lt;<a href=3D"mailto:pjone=
s@redhat.com" target=3D"_blank">pjones@redhat.com</a><br>
&lt;mailto:<a href=3D"mailto:pjones@redhat.com" target=3D"_blank">pjones@re=
dhat.com</a>&gt;&gt; a =C3=A9crit :<br>
<br>
=C2=A0 =C2=A0 =C2=A0Hi everyone,<br>
=C2=A0 =C2=A0 =C2=A0Is there a plan for when upcoming GNU GRUB releases wil=
l happen?<br>
<br>
=C2=A0 =C2=A0 =C2=A0As far as I can tell, the last official release on<br>
=C2=A0 =C2=A0 =C2=A0<a href=3D"ftp://ftp.gnu.org/gnu/grub/" rel=3D"noreferr=
er" target=3D"_blank">ftp://ftp.gnu.org/gnu/grub/</a> was 2.00 on 28-Jun-20=
12, and the last beta<br>
=C2=A0 =C2=A0 =C2=A0on <a href=3D"http://alpha.gnu.org/pub/gnu/grub/" rel=
=3D"noreferrer" target=3D"_blank">http://alpha.gnu.org/pub/gnu/grub/</a> fo=
r the next version was<br>
=C2=A0 =C2=A0 =C2=A02.02~beta2 on 24-Dec-2013 .=C2=A0 There are (give or ta=
ke) 471 patches<br>
=C2=A0 =C2=A0 =C2=A0committed since that beta 18 months ago.<br>
<br>
=C2=A0 =C2=A0 =C2=A0In the mean time, nearly every Linux distro is shipping=
 a package<br>
=C2=A0 =C2=A0 =C2=A0derived from the 2.02~beta2 release plus some number of=
 patches,<br>
=C2=A0 =C2=A0 =C2=A0some from the upstream repo and some not, and it&#39;s =
cumbersome to rectify<br>
=C2=A0 =C2=A0 =C2=A0which ones aren&#39;t upstream vs which ones have been =
fixed upstream with<br>
=C2=A0 =C2=A0 =C2=A0/nearly/ the same patch, etc., with all the noise of so=
 many patches<br>
=C2=A0 =C2=A0 =C2=A0since the release.<br>
<br>
=C2=A0 =C2=A0 =C2=A0I suspect this would be better for a lot of GRUB users =
if releases<br>
=C2=A0 =C2=A0 =C2=A0happened on a regular schedule, or if, relatively often=
 (say once or<br>
=C2=A0 =C2=A0 =C2=A0twice per year), a release schedule that spans several =
weeks and<br>
=C2=A0 =C2=A0 =C2=A0organized some kind of alpha-&gt;beta-&gt;release progr=
ession were decided<br>
=C2=A0 =C2=A0 =C2=A0upon and followed.<br>
</blockquote></blockquote>
<br>
I agree.<br>
<br>
=C2=A0 -- Bruce Dubbs<br>
=C2=A0 =C2=A0 =C2=A0<a href=3D"http://linuxfromscratch.org" rel=3D"noreferr=
er" target=3D"_blank">linuxfromscratch.org</a><br>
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

--047d7bb03dce168465051c08664f--

