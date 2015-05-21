Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YvYHZ-0006bj-8o
	for mharc-grub-devel@gnu.org; Thu, 21 May 2015 17:45:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59177)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YvYHX-0006ba-A7
	for grub-devel@gnu.org; Thu, 21 May 2015 17:45:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YvYHW-0002jV-6x
	for grub-devel@gnu.org; Thu, 21 May 2015 17:45:35 -0400
Received: from mail-wg0-x22f.google.com ([2a00:1450:400c:c00::22f]:34756)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YvYHV-0002jN-Nu
	for grub-devel@gnu.org; Thu, 21 May 2015 17:45:33 -0400
Received: by wghq2 with SMTP id q2so499217wgh.1
	for <grub-devel@gnu.org>; Thu, 21 May 2015 14:45:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=JFlxQ+q6rPV2ZU9L0f0wB5iSPySgWQRmAuklnvdFVu4=;
	b=Bg9kpAPX4JHaX9VEO3tTRDKVsHtb3+AxekPi1lzhUme4m/cBMGjxBC8/ZzcMI1u3r7
	vu4i2BSBy6oTdRUs942pR3p2E/qxtReSc8vQMAQdaMYiqICTauY2Dne/fM2lBE2vqIC1
	1vfh/rDNVJoD2qO1tSDoVLHujxOslMa7i1asnMsvOA+uX4iE2pV05trAehKXTdDD8ifl
	4LqkFjNAwu0NYYEMbJ4UATFNw+5qvJHgv7qw7HFilmULi3o6fq8VWL0rmtX/MrXz6WFm
	vYcOsZkWe63YMK62n64FncaUyj2e5A948PxlahbU2PFWerovD/fNXdhtVNTjjwg31nn+
	GDCw==
MIME-Version: 1.0
X-Received: by 10.194.78.14 with SMTP id x14mr1514725wjw.48.1432244693058;
	Thu, 21 May 2015 14:44:53 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Thu, 21 May 2015 14:44:52 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Thu, 21 May 2015 14:44:52 -0700 (PDT)
In-Reply-To: <555E511C.6020202@pipping.org>
References: <5548F5AB.4080305@pipping.org>
	<20150505203836.30e66cbc@opensuse.site>
	<554A0948.9050301@pipping.org>
	<20150506201645.492f1743@opensuse.site>
	<5551D8CF.8080905@pipping.org>
	<20150512144143.6f4713d0@opensuse.site>
	<5555BC53.9030308@pipping.org>
	<CAA91j0VWd5Jm2jbvHFWUS5TLoj4gXxb9NS-aK=F9rKVRimiTwg@mail.gmail.com>
	<5555CD85.4050804@pipping.org>
	<20150517111440.3d550ffd@opensuse.site>
	<555E511C.6020202@pipping.org>
Date: Thu, 21 May 2015 23:44:52 +0200
Message-ID: <CAEaD8JNNB5=v8V3-UpVqOCy0a6CjmX8JLiZ6zurUkUuYjwrDQQ@mail.gmail.com>
Subject: Re: Future of installing GRUB to LVM volumes (and loop devices)
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfd05b4294c0705169e7499
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22f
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
X-List-Received-Date: Thu, 21 May 2015 21:45:36 -0000

--047d7bfd05b4294c0705169e7499
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The bug as filed is invalid. This is WAI as you didn't supply device.map
Le 21 mai 2015 23:42, "Sebastian Pipping" <sebastian@pipping.org> a =C3=A9c=
rit :

> On 17.05.2015 10:14, Andrei Borzenkov wrote:
> > Anyway, Sebastian, thanks for report; could you open bug report so it i=
s
> > not lost?
>
> I opened a ticket at https://savannah.gnu.org/bugs/?45163 now.
>
> Best,
>
>
>
> Sebastian
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bfd05b4294c0705169e7499
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">The bug as filed is invalid. This is WAI as you didn&#39;t s=
upply device.map</p>
<div class=3D"gmail_quote">Le=C2=A021 mai 2015 23:42, &quot;Sebastian Pippi=
ng&quot; &lt;<a href=3D"mailto:sebastian@pipping.org">sebastian@pipping.org=
</a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">On 17.05.2015 10:14, Andrei Borzenkov wrote:<br>
&gt; Anyway, Sebastian, thanks for report; could you open bug report so it =
is<br>
&gt; not lost?<br>
<br>
I opened a ticket at <a href=3D"https://savannah.gnu.org/bugs/?45163" targe=
t=3D"_blank">https://savannah.gnu.org/bugs/?45163</a> now.<br>
<br>
Best,<br>
<br>
<br>
<br>
Sebastian<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bfd05b4294c0705169e7499--

