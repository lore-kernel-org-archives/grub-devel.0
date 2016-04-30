Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1awZUe-0001LJ-7r
	for mharc-grub-devel@gnu.org; Sat, 30 Apr 2016 14:19:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40156)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1awZUW-000158-Bd
	for grub-devel@gnu.org; Sat, 30 Apr 2016 14:19:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1awZUK-0001VP-7j
	for grub-devel@gnu.org; Sat, 30 Apr 2016 14:19:38 -0400
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:35200)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1awZUI-0001Pj-PT
	for grub-devel@gnu.org; Sat, 30 Apr 2016 14:19:32 -0400
Received: by mail-wm0-x233.google.com with SMTP id e201so62790041wme.0
	for <grub-devel@gnu.org>; Sat, 30 Apr 2016 11:19:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=+JCsfoFukVSk9BlbWS73jxztevIhBpMOWzEGyxT21BE=;
	b=Pb1v0Dz8WYdkwhy1qIuL6Qbj5fIFUA9xbMT1X9SCPFHcystqtHbFRFQLqqPsLJ2p6J
	UdYfuI88lDFLWiGNVfzILsLYrU0V7crIoU8p0EQD57jBGYl3z1SWIebzG8nqnevI50X6
	PLyib0sV/U2MbTlhELKTY42obAIGKfns2g/eb2x3KjAeZa3WS5tbQQ174T+leajBhf6X
	5l43URFK6Taf/RX9CEVOs0AonZ/P/Ow7ehmz3poDhHSrDWwlGCpBYvsD2hXdFa+v7+rG
	YefPjMykpteVZVIBJWaxEMyRzteVIomB0X7gn6EVDqWTpJcU5hNx94KxnaYFR264jfCp
	0L4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=+JCsfoFukVSk9BlbWS73jxztevIhBpMOWzEGyxT21BE=;
	b=YjWRuYSXOn3kDWMEWdZE8smoUuJRVG62Wh2xl12ySEw9mjQm9Gp2HDvkxy3RHNa5d9
	73rs3+GejT7wiaU6+1ENxWVbM6OazRZmQcvzU5hHJCzsSX+znto+pruT+ZM0+y7P2wkb
	+mj4vdvRJCY87Ft/10V8FX9HSl3xXh2WhZ4p8aQNWCRiGRKSNPU0t0fY2hEnoio4r1sg
	luyc/EAAGYVf2bJBtqR/SOX5u1b4+5fjKmI+G2XLLy4leOZzgEezWPegk7dql+GuqQcJ
	QW7zN0/ZM0TMqJb9eV9dGG5aUNkRIUwqfj9dTktElXEaLbWFs9DpRGdN1HJC8gdgxqzo
	YNCQ==
X-Gm-Message-State: AOPr4FUwJ08gx/FMBC4rqGZICVOfoFHk9/pZXj7SEL4MIli7CFDnoaNcOiGMq3DxBA8JKAPP0XWX2REl5NxPcA==
MIME-Version: 1.0
X-Received: by 10.28.230.137 with SMTP id e9mr11251874wmi.0.1462040352742;
	Sat, 30 Apr 2016 11:19:12 -0700 (PDT)
Received: by 10.28.210.213 with HTTP; Sat, 30 Apr 2016 11:19:12 -0700 (PDT)
In-Reply-To: <CAEaD8JPJhBkD051t2jpquPK2dH9NGqeP+AW2GuVCZYWX-i==MA@mail.gmail.com>
References: <CAKmxv4yy+KmOA_rOYNF3tF=VJtR6K=FPb3NUoCRYgf+HWGz5jw@mail.gmail.com>
	<CAA91j0W+o-2RKPf5mMmAdku4CJ1+055hWri6x8hQmyw6GoqqfA@mail.gmail.com>
	<CAAZ5spCPQzDkpsRo91U3DQh_=Ji6JYmAk8-0abq8gbaOjVreow@mail.gmail.com>
	<CAEaD8JPJhBkD051t2jpquPK2dH9NGqeP+AW2GuVCZYWX-i==MA@mail.gmail.com>
Date: Sat, 30 Apr 2016 20:19:12 +0200
Message-ID: <CAN9vWDL4r0Tij9g+U3ycjHsip28f_wbvhtN4Skmcoq1c4zmx9A@mail.gmail.com>
Subject: Re: talking grub?
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: samuel.thibault@ens-lyon.org, mhussaincov93@gmail.com
Content-Type: multipart/alternative; boundary=001a1147bd6adf63e60531b7cb5e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Sat, 30 Apr 2016 18:19:51 -0000

--001a1147bd6adf63e60531b7cb5e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

> audio, is not as difficult as it sounds
thx for this sentence :P
but now back on topic, accessibility sounds like an important feature.

On Fri, Apr 29, 2016 at 11:28 AM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> I have a WIP port of brltty but little time to finish it. If someone is
> willing to take over, it's in a separate git branch.
> As for audio, is not as difficult as it sounds. Morse was actually a
> prototype for it. We don't need full synthesis. We can prerecord common
> sentences and just tell letter by letter  when we don't have it
> prerecorded. It's not optimal but good enough to solve most of the cases
>
> Le ven. 29 avr. 2016 21:07, Michel Hermier <michel.hermier@gmail.com> a
> =C3=A9crit :
>
>> Hi,
>> Considering the complexity of voice generation, maybe it would be more
>> simple to support braille displays which should be less complex to
>> implement. Not speaking that most blind people using computers should ha=
ve
>> one I guess, since it sounds more productive to me.
>> My 2 cents to the subject.
>> Cheers,
>>    Michel
>> Le 29 avr. 2016 10:34, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9=
crit :
>>
>>> Hi Majid,
>>>
>>> currently grub includes audio output driver that outputs morse codes
>>> for characters and digits using built-in PC speaker. I am not aware of
>>> anyone working on full scale speech synthesizer, but I forward your
>>> mail to grub-devel for attention.
>>>
>>> On Thu, Apr 28, 2016 at 9:06 PM, Majid Hussain <mhussaincov93@gmail.com=
>
>>> wrote:
>>> > hello there,
>>> > My name is majid hussain,
>>> > i'm blind.
>>> > would it be possable to have grub talk?
>>> > it would be very useful for me and the blind community who use linux
>>> > if this was possable.
>>> > it would make the boot menu accessible for instance :)
>>> >
>>> > i'm not sure how this could be done, but would be grateful if it coul=
d
>>> > be looked in to?
>>> > thank you for considdering my request and thank you for grub :)
>>> >
>>> > thank you for reading :)
>>> > Majid Hussain
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a1147bd6adf63e60531b7cb5e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">&gt;=C2=A0<span style=3D"font-size:12.8px">audio, is not a=
s difficult as it sounds</span><div><span style=3D"font-size:12.8px">thx fo=
r this sentence :P</span></div><div><span style=3D"font-size:12.8px">but no=
w back on topic,=C2=A0accessibility sounds like an important feature.=C2=A0=
</span></div></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote=
">On Fri, Apr 29, 2016 at 11:28 AM, Vladimir &#39;phcoder&#39; Serbinenko <=
span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank"=
>phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=
<div dir=3D"ltr">I have a WIP port of brltty but little time to finish it. =
If someone is willing to take over, it&#39;s in a separate git branch. <br>
As for audio, is not as difficult as it sounds. Morse was actually a protot=
ype for it. We don&#39;t need full synthesis. We can prerecord common sente=
nces and just tell letter by letter=C2=A0 when we don&#39;t have it prereco=
rded. It&#39;s not optimal but good enough to solve most of the cases<br>
</div><div class=3D"HOEnZb"><div class=3D"h5"><span>
</span><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le ven. 29 avr. 2016=
 21:07, Michel Hermier &lt;<a href=3D"mailto:michel.hermier@gmail.com" targ=
et=3D"_blank">michel.hermier@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex"><p dir=3D"ltr">Hi,<br>
Considering the complexity of voice generation, maybe it would be more simp=
le to support braille displays which should be less complex to implement. N=
ot speaking that most blind people using computers should have one I guess,=
 since it sounds more productive to me.<br>
My 2 cents to the subject.<br>
Cheers,<br>
=C2=A0=C2=A0 Michel</p>
<div class=3D"gmail_quote">Le=C2=A029 avr. 2016 10:34, &quot;Andrei Borzenk=
ov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvid=
jaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc s=
olid;padding-left:1ex">Hi Majid,<br>
<br>
currently grub includes audio output driver that outputs morse codes<br>
for characters and digits using built-in PC speaker. I am not aware of<br>
anyone working on full scale speech synthesizer, but I forward your<br>
mail to grub-devel for attention.<br>
<br>
On Thu, Apr 28, 2016 at 9:06 PM, Majid Hussain &lt;<a href=3D"mailto:mhussa=
incov93@gmail.com" target=3D"_blank">mhussaincov93@gmail.com</a>&gt; wrote:=
<br>
&gt; hello there,<br>
&gt; My name is majid hussain,<br>
&gt; i&#39;m blind.<br>
&gt; would it be possable to have grub talk?<br>
&gt; it would be very useful for me and the blind community who use linux<b=
r>
&gt; if this was possable.<br>
&gt; it would make the boot menu accessible for instance :)<br>
&gt;<br>
&gt; i&#39;m not sure how this could be done, but would be grateful if it c=
ould<br>
&gt; be looked in to?<br>
&gt; thank you for considdering my request and thank you for grub :)<br>
&gt;<br>
&gt; thank you for reading :)<br>
&gt; Majid Hussain<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br></blockquote></div><br></div>

--001a1147bd6adf63e60531b7cb5e--

