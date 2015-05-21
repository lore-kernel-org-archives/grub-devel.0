Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YvYmp-0006TV-NG
	for mharc-grub-devel@gnu.org; Thu, 21 May 2015 18:17:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37879)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YvYmm-0006Sd-Vo
	for grub-devel@gnu.org; Thu, 21 May 2015 18:17:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YvYml-0006Sc-NJ
	for grub-devel@gnu.org; Thu, 21 May 2015 18:17:52 -0400
Received: from mail-wg0-x230.google.com ([2a00:1450:400c:c00::230]:34090)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YvYml-0006SW-Ce
	for grub-devel@gnu.org; Thu, 21 May 2015 18:17:51 -0400
Received: by wghq2 with SMTP id q2so1113393wgh.1
	for <grub-devel@gnu.org>; Thu, 21 May 2015 15:17:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=HPQG5v1T19Dc3d/6N3d3JWpf2LH48TWysk6Me91HjsA=;
	b=xqJpmyRXSZOnQD8ccT144DH3+Jq+fCSvI69wsHzyewNZbLOqt60NG3DIeoc1ld4dhu
	FabUAsYKB98hfOG79c/kVKCmwfGz//Cg51jyXIMbQSwo/tnRhhESYA3AQRWesGNdUYza
	9h1KWq5tMZH/rJH7YaNuiyTBLUSEDlTdPznX5iVEymI8PwR0e3KVZv6HxKFAVG6KGjO5
	jHpjP98nMGBtzkhljKP+ocnU2qgqxXPIxmfWuKE9Qp++Pu4iL9FiHfxvRBobbCc5LLOD
	OkP8yos34G5EPB9JQ2tmD+QnSoV73fj37tLZwJ0fH5/Y2eBLxat4kpVNDQSnwfjsgRWj
	rcDg==
MIME-Version: 1.0
X-Received: by 10.194.82.38 with SMTP id f6mr8798864wjy.16.1432246670834; Thu,
	21 May 2015 15:17:50 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Thu, 21 May 2015 15:17:50 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Thu, 21 May 2015 15:17:50 -0700 (PDT)
In-Reply-To: <555E5295.7010504@pipping.org>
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
	<CAEaD8JNNB5=v8V3-UpVqOCy0a6CjmX8JLiZ6zurUkUuYjwrDQQ@mail.gmail.com>
	<555E5295.7010504@pipping.org>
Date: Fri, 22 May 2015 00:17:50 +0200
Message-ID: <CAEaD8JN+wvk+a823CpLfxWpW2OAfyjPLP5wqXh=kT=6Wr4Osdw@mail.gmail.com>
Subject: Re: Future of installing GRUB to LVM volumes (and loop devices)
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bf0bfc20bc60305169eea07
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::230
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
X-List-Received-Date: Thu, 21 May 2015 22:17:54 -0000

--047d7bf0bfc20bc60305169eea07
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 21 mai 2015 23:48, "Sebastian Pipping" <sebastian@pipping.org> a =C3=A9c=
rit :
>
> There is not device map and there was no need for one previously.
> I'm happy to add that to the ticket, give me a second.
>
It worked only by lack of support for devmapper, not because it was
designed so or because it's reasonable to. It was just a bug which happened
to do what you wanted
>
> On 21.05.2015 23:44, Vladimir 'phcoder' Serbinenko wrote:
> > The bug as filed is invalid. This is WAI as you didn't supply device.ma=
p
> >
> > Le 21 mai 2015 23:42, "Sebastian Pipping" <sebastian@pipping.org
> > <mailto:sebastian@pipping.org>> a =C3=A9crit :
> >
> >     On 17.05.2015 10:14, Andrei Borzenkov wrote:
> >     > Anyway, Sebastian, thanks for report; could you open bug report s=
o
> >     it is
> >     > not lost?
> >
> >     I opened a ticket at https://savannah.gnu.org/bugs/?45163 now.
> >
> >     Best,
> >
> >
> >
> >     Sebastian
> >
> >
> >     _______________________________________________
> >     Grub-devel mailing list
> >     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bf0bfc20bc60305169eea07
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A021 mai 2015 23:48, &quot;Sebastian Pipping&quot; &lt;<a href=3D"mai=
lto:sebastian@pipping.org">sebastian@pipping.org</a>&gt; a =C3=A9crit=C2=A0=
:<br>
&gt;<br>
&gt; There is not device map and there was no need for one previously.<br>
&gt; I&#39;m happy to add that to the ticket, give me a second.<br>
&gt;<br>
It worked only by lack of support for devmapper, not because it was designe=
d so or because it&#39;s reasonable to. It was just a bug which happened to=
 do what you wanted<br>
&gt;<br>
&gt; On 21.05.2015 23:44, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; &gt; The bug as filed is invalid. This is WAI as you didn&#39;t supply=
 device.map<br>
&gt; &gt;<br>
&gt; &gt; Le 21 mai 2015 23:42, &quot;Sebastian Pipping&quot; &lt;<a href=
=3D"mailto:sebastian@pipping.org">sebastian@pipping.org</a><br>
&gt; &gt; &lt;mailto:<a href=3D"mailto:sebastian@pipping.org">sebastian@pip=
ping.org</a>&gt;&gt; a =C3=A9crit :<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0On 17.05.2015 10:14, Andrei Borzenkov wrote:<b=
r>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0&gt; Anyway, Sebastian, thanks for report; cou=
ld you open bug report so<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0it is<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0&gt; not lost?<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0I opened a ticket at <a href=3D"https://savann=
ah.gnu.org/bugs/?45163">https://savannah.gnu.org/bugs/?45163</a> now.<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0Best,<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0Sebastian<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0______________________________________________=
_<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0Grub-devel mailing list<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"mailto:Grub-devel@gnu.org">Grub-dev=
el@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@=
gnu.org</a>&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"https://lists.gnu.org/mailman/listi=
nfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">htt=
ps://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bf0bfc20bc60305169eea07--

