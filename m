Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aw5dO-0003cn-5S
	for mharc-grub-devel@gnu.org; Fri, 29 Apr 2016 06:26:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46850)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aw5dF-0003OQ-QY
	for grub-devel@gnu.org; Fri, 29 Apr 2016 06:26:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aw5d3-000352-Uz
	for grub-devel@gnu.org; Fri, 29 Apr 2016 06:26:40 -0400
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:36710)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aw5d2-00031b-Is
	for grub-devel@gnu.org; Fri, 29 Apr 2016 06:26:33 -0400
Received: by mail-wm0-x22f.google.com with SMTP id n129so21796779wmn.1
	for <grub-devel@gnu.org>; Fri, 29 Apr 2016 03:26:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=6RJ9u1WiZTR7b4mU5J/fxpMxN8kFyP1IyB7SJ98QfcM=;
	b=rmQaqRe4su1NIz2wHFGNQY8/8gGaolNvnk0c6gi/NDpIt0QAJgN1t5Yh7b0RDJW11+
	cftq2Xwl/kt48rb019s++Tafjn38dk0QNUhAfJpGcTBa+nSXbWNFDvzOANRQ5Z0SiYi4
	aWdkAQ2gWnBJyEXIxt/ilqg5lmJP0yTiDGGflOEXzkHwG52hFbKrGL1Qinff5g4J9ylc
	puWLrOU8AjBz7DKupjesud2K1JyNxO4cOgy4j3sOv/j1fvQXKHEha90TJ8C7sXXm6c0M
	tDkxMn47ct1ZStGWP2wmpOUJcdH4jjRslkUEdfZ3WrHLlkIvQjBHRyaSrq+4KeDBEirj
	UV/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=6RJ9u1WiZTR7b4mU5J/fxpMxN8kFyP1IyB7SJ98QfcM=;
	b=GXzTTolWB9NRH41QM88cCTIXnOAVunREwZdGEJadPnjb9f/aPLXeVB6352HghUZad4
	kWV7Xcz/0S34RKhcOsOGQQChrABJpNncewqZ/4pz32GQJNFhIcNR+cPV4o0IZuWN/PQ/
	EcxGY/yCUDpuVQSnUH9WJuULIajEjU3DqvJqU6iPffPFuQga0w616FcO2S6EuLjqzENb
	/22RD9H3MLqs1N0X0pPerIIC9FyLdwvJangS3dApD9QHrnw83qjnYbjUF+rSjkBvvQ0c
	WYnA4RwIjcQW7JJpjMtYoyfc0pC5cOMIsh53sbthg4tnE+XEZGCTZExuPzRDjPj8Ak/C
	DhKA==
X-Gm-Message-State: AOPr4FWhpJ3Dvytav5jfdwH5Ml8f7vgya3JgIDTicamesN5kl7v6uJXLy8uKXidX4Zc9tK+R3KYnTMUXsqHJXQ==
X-Received: by 10.194.62.145 with SMTP id y17mr22095934wjr.109.1461922090103; 
	Fri, 29 Apr 2016 02:28:10 -0700 (PDT)
MIME-Version: 1.0
References: <CAKmxv4yy+KmOA_rOYNF3tF=VJtR6K=FPb3NUoCRYgf+HWGz5jw@mail.gmail.com>
	<CAA91j0W+o-2RKPf5mMmAdku4CJ1+055hWri6x8hQmyw6GoqqfA@mail.gmail.com>
	<CAAZ5spCPQzDkpsRo91U3DQh_=Ji6JYmAk8-0abq8gbaOjVreow@mail.gmail.com>
In-Reply-To: <CAAZ5spCPQzDkpsRo91U3DQh_=Ji6JYmAk8-0abq8gbaOjVreow@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 29 Apr 2016 09:28:00 +0000
Message-ID: <CAEaD8JPJhBkD051t2jpquPK2dH9NGqeP+AW2GuVCZYWX-i==MA@mail.gmail.com>
Subject: Re: talking grub?
To: The development of GRUB 2 <grub-devel@gnu.org>
Cc: mhussaincov93@gmail.com, samuel.thibault@ens-lyon.org
Content-Type: multipart/alternative; boundary=047d7bacc81edebbc505319c4299
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22f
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
X-List-Received-Date: Fri, 29 Apr 2016 10:26:52 -0000

--047d7bacc81edebbc505319c4299
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I have a WIP port of brltty but little time to finish it. If someone is
willing to take over, it's in a separate git branch.
As for audio, is not as difficult as it sounds. Morse was actually a
prototype for it. We don't need full synthesis. We can prerecord common
sentences and just tell letter by letter  when we don't have it
prerecorded. It's not optimal but good enough to solve most of the cases

Le ven. 29 avr. 2016 21:07, Michel Hermier <michel.hermier@gmail.com> a
=C3=A9crit :

> Hi,
> Considering the complexity of voice generation, maybe it would be more
> simple to support braille displays which should be less complex to
> implement. Not speaking that most blind people using computers should hav=
e
> one I guess, since it sounds more productive to me.
> My 2 cents to the subject.
> Cheers,
>    Michel
> Le 29 avr. 2016 10:34, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9c=
rit :
>
>> Hi Majid,
>>
>> currently grub includes audio output driver that outputs morse codes
>> for characters and digits using built-in PC speaker. I am not aware of
>> anyone working on full scale speech synthesizer, but I forward your
>> mail to grub-devel for attention.
>>
>> On Thu, Apr 28, 2016 at 9:06 PM, Majid Hussain <mhussaincov93@gmail.com>
>> wrote:
>> > hello there,
>> > My name is majid hussain,
>> > i'm blind.
>> > would it be possable to have grub talk?
>> > it would be very useful for me and the blind community who use linux
>> > if this was possable.
>> > it would make the boot menu accessible for instance :)
>> >
>> > i'm not sure how this could be done, but would be grateful if it could
>> > be looked in to?
>> > thank you for considdering my request and thank you for grub :)
>> >
>> > thank you for reading :)
>> > Majid Hussain
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bacc81edebbc505319c4299
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I have a WIP port of brltty but little time to finish it. =
If someone is willing to take over, it&#39;s in a separate git branch. <br>
As for audio, is not as difficult as it sounds. Morse was actually a protot=
ype for it. We don&#39;t need full synthesis. We can prerecord common sente=
nces and just tell letter by letter=C2=A0 when we don&#39;t have it prereco=
rded. It&#39;s not optimal but good enough to solve most of the cases<br>
</div><span>
</span><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le ven. 29 avr. 2016=
 21:07, Michel Hermier &lt;<a href=3D"mailto:michel.hermier@gmail.com">mich=
el.hermier@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><p dir=3D"ltr">Hi,<br>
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

--047d7bacc81edebbc505319c4299--

