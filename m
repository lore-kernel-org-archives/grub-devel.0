Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cuxwP-0004sW-S6
	for mharc-grub-devel@gnu.org; Mon, 03 Apr 2017 05:06:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57074)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cuxwK-0004sN-Cc
	for grub-devel@gnu.org; Mon, 03 Apr 2017 05:06:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cuxwJ-0000Ch-2a
	for grub-devel@gnu.org; Mon, 03 Apr 2017 05:06:20 -0400
Received: from mail-yb0-x232.google.com ([2607:f8b0:4002:c09::232]:33732)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cuxwI-0000C9-Rq
	for grub-devel@gnu.org; Mon, 03 Apr 2017 05:06:19 -0400
Received: by mail-yb0-x232.google.com with SMTP id l201so19083822ybf.0
	for <grub-devel@gnu.org>; Mon, 03 Apr 2017 02:06:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=2r7WbvWhZQzsHeubfPH51kWsNnAW/nnK8EHaXOiKPdk=;
	b=Xsr9T50i0Ae4zWlddr2ZsvMu7tDsDZbnUAAaC4vda1fV1AN6x4ulfaEmOkofFlFNxK
	dNMiWLU3MaP584r4m+BAdWU7ZzTUtSb2kRyUYTK4VxsjRYIJBt5aEgrX6ggzAzoG+xug
	g1nnaMXZV9NLzRG10YB/nsP0jdwyVvwyHEtELm3+Aw9Yb3hsp93XSlsRR8pr2CSEBvVA
	eQ+pUhdg9N8Mg0LH00pt2etPPX/y45dSF6diVyNpUfdacx9/UUxOuxrJoYiBIldBB0Sy
	cC3o+Kci2LY5v8tYUyyjUuGbk2RcRIvoO4ZpdsYQOquvNIag58qAp/YOGYoS+rQNi0tT
	q6bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=2r7WbvWhZQzsHeubfPH51kWsNnAW/nnK8EHaXOiKPdk=;
	b=qz8PE8HaQ1ewV8m1mIDZ2JV+G2/Z9VoYQ55YxnAA7Z4oUczbRMCIjAqD9U2lyNfzIp
	QWo6L1qPRt4QmNcu3xWbYKGVH3VCpjzerjo871ussulOn/5t+Y6UPfImZLYcSg853vOW
	k1+uELttsa3Q50gr8qAOMfuBqzJW9ZYJbC8AK29Aoe+W5pkbXjO8SslHhDegPGoe8egH
	Q2sPdBaCoVyYYS9+6mECLtqUMQ3FQU3tyIgR59YJxF5a5nE+iHRqe2S8C3e1xa8YabaL
	aUj9yefPQ1mx8CgUuCrY0bS7zq1aPgiOWD4Hzs3UTz1S6L7Fzn85JNmWmjn/CRapRlYd
	ETig==
X-Gm-Message-State: AFeK/H0FSLISQ+Mbb8X0x6kt4vp0aKiz80AUkxvLL+W5tzSKU40PeVzoDQhY2Qu/fruDsmNxr572KFEDj8CyxQ==
X-Received: by 10.13.221.19 with SMTP id g19mr11293750ywe.21.1491210377964;
	Mon, 03 Apr 2017 02:06:17 -0700 (PDT)
MIME-Version: 1.0
References: <2a54ef89-067e-1138-74ac-3c0ebceeba9b@optusnet.com.au>
	<CAN9vWDLpS_YRpz=sA8XWW4Q5eRDB=nhM0=V_4_R2xAkMHAy+aA@mail.gmail.com>
In-Reply-To: <CAN9vWDLpS_YRpz=sA8XWW4Q5eRDB=nhM0=V_4_R2xAkMHAy+aA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 03 Apr 2017 09:06:07 +0000
Message-ID: <CAEaD8JOzeRYcvmpdHw5p8=M8wRsPRHKHK=hNwAhicVYSgQSLEA@mail.gmail.com>
Subject: Re: Please add better line editing
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c064ed2dd301f054c3f78f7
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::232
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
X-List-Received-Date: Mon, 03 Apr 2017 09:06:24 -0000

--94eb2c064ed2dd301f054c3f78f7
Content-Type: text/plain; charset=UTF-8

On Sun, Apr 2, 2017, 19:48 Michael Zimmermann <sigmaepsilon92@gmail.com>
wrote:

> are you booting grub in BIOS or UEFI mode? GRUB in BIOS mode is
> usually pretty slow because it constantly has to switch between real
> and protected mode.

Not an issue.

> In UEFI, GRUB is running at full speed.
>
Doesn't matter.
Most common reason for slowness is high graphics resolution.

>
> Ofc, that doesn't help you if you need to boot in BIOS mode, but it's
> a hint at where the slowness may come from.
>
> Thanks
> Michael
>
> On Mon, Mar 27, 2017 at 9:43 AM, gobnat <gobnat@optusnet.com.au> wrote:
> > Hi
> >
> > I've had trouble with booting my system recently and have had to edit the
> > parameters during boot. I have a long boot line (kernel text + 115 chars
> of
> > optional params) and getting to the right place (about char 80) is very
> > tedious. The key repeat seems to be very slow. It also buffers the key
> > repeats. I release the key and the cursor continues moving for several
> > seconds. I need to press the arrow key, hold it down and guess when it's
> > going to get where I want it.
> >
> > Also nice to have would be ctrl+left/right to navigate one "word" at a
> time.
> >
> > Thanks
> >
> > Brendan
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

--94eb2c064ed2dd301f054c3f78f7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sun, Apr 2, 2017, 19=
:48 Michael Zimmermann &lt;<a href=3D"mailto:sigmaepsilon92@gmail.com">sigm=
aepsilon92@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>are you booting grub in BIOS or UEFI mode? GRUB in BIOS mode is<br class=
=3D"gmail_msg">
usually pretty slow because it constantly has to switch between real<br cla=
ss=3D"gmail_msg">
and protected mode.</blockquote></div><div>Not an issue.=C2=A0</div><div cl=
ass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex"> In UEFI, GRUB is runnin=
g at full speed.<br class=3D"gmail_msg"></blockquote></div><div>Doesn&#39;t=
 matter.</div><div>Most common reason for slowness is high graphics resolut=
ion.</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
Ofc, that doesn&#39;t help you if you need to boot in BIOS mode, but it&#39=
;s<br class=3D"gmail_msg">
a hint at where the slowness may come from.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Thanks<br class=3D"gmail_msg">
Michael<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
On Mon, Mar 27, 2017 at 9:43 AM, gobnat &lt;<a href=3D"mailto:gobnat@optusn=
et.com.au" class=3D"gmail_msg" target=3D"_blank">gobnat@optusnet.com.au</a>=
&gt; wrote:<br class=3D"gmail_msg">
&gt; Hi<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; I&#39;ve had trouble with booting my system recently and have had to e=
dit the<br class=3D"gmail_msg">
&gt; parameters during boot. I have a long boot line (kernel text + 115 cha=
rs of<br class=3D"gmail_msg">
&gt; optional params) and getting to the right place (about char 80) is ver=
y<br class=3D"gmail_msg">
&gt; tedious. The key repeat seems to be very slow. It also buffers the key=
<br class=3D"gmail_msg">
&gt; repeats. I release the key and the cursor continues moving for several=
<br class=3D"gmail_msg">
&gt; seconds. I need to press the arrow key, hold it down and guess when it=
&#39;s<br class=3D"gmail_msg">
&gt; going to get where I want it.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Also nice to have would be ctrl+left/right to navigate one &quot;word&=
quot; at a time.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Thanks<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Brendan<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; _______________________________________________<br class=3D"gmail_msg"=
>
&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_b=
lank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mail=
man/listinfo/grub-devel</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c064ed2dd301f054c3f78f7--

