Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aw4Nw-0008WP-JX
	for mharc-grub-devel@gnu.org; Fri, 29 Apr 2016 05:06:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34626)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1aw4Nt-0008Sp-NJ
	for grub-devel@gnu.org; Fri, 29 Apr 2016 05:06:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1aw4No-0005yc-Db
	for grub-devel@gnu.org; Fri, 29 Apr 2016 05:06:49 -0400
Received: from mail-lf0-x22f.google.com ([2a00:1450:4010:c07::22f]:35027)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1aw4No-0005y7-1C
	for grub-devel@gnu.org; Fri, 29 Apr 2016 05:06:44 -0400
Received: by mail-lf0-x22f.google.com with SMTP id c126so126611859lfb.2
	for <grub-devel@gnu.org>; Fri, 29 Apr 2016 02:06:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=q+P8fM1v7JyK0/lOD21W4gBrPP7AhW+mIhBRlIHp3iw=;
	b=FuK3zemkjVH3VN51g4LttXYt5E7wTjNwPACr3zgGyuYu57e3CcuYzG34R0kqIgN06R
	+/kPjRWHYjCOCz4MR6OhJ46wNJWv5WcxKntMbl2AJu9PGlA4QMprVF5xzi26fD+s1x9F
	z4KQZluDjEb3r/VKFCVrMEYStP0XG/U1ukBZiU1BGlj2gwKFPxBZZ8djUUDvbVrMhDqJ
	HUzufwf92aRG1iQpmhOrx4ZEg0GPb/O9wBJDsjDDladCslqW8NY7guEXaqucoeRV6S/m
	NKIzTEpCV6umovDLcBGi1ZeLScseZIovdF9kFbY+SiyOyMSwzab4G5fl5Pp2MPrPte9C
	AU+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=q+P8fM1v7JyK0/lOD21W4gBrPP7AhW+mIhBRlIHp3iw=;
	b=QDsMFUEq3Inv71gEMiA05HE/kk0pR/ADo5SlxHuSqJRHRANl+XyoG40mfjvZQwB7Th
	1ggqdp8vTgydiq91KSFVdb+/xBXu5tRVtqNtdgPDE2xut3qJN+ZwgZ8DebOaQLYXikPk
	rYg0Lz0CVzhPNFz0fJRNv2xj1S5f9TmhNQ5P5AzYYC673FJMkhp2H6X1+RNdUukbEg6Q
	GlnarFhbxDmq0tBJJe9+LQZHz6vUGxGyADGx5FPQYi7A7HWeDFOH0mG4CjGrbKvX5zpQ
	A1zx3fmsQ6lDfG225Al8e1sYl5DG8nMusfocBTRLg32X2Cl/F1P65uVKEytQe79VNW6H
	RkxQ==
X-Gm-Message-State: AOPr4FXNdjznTN0ZUb4osv5uHYioE9Q3M81QzHqC1ye2inkzbRrNrCRumAkN7Wc78PPihM0EkkqBpDfpW57caA==
MIME-Version: 1.0
X-Received: by 10.25.88.14 with SMTP id m14mr6928106lfb.156.1461920800576;
	Fri, 29 Apr 2016 02:06:40 -0700 (PDT)
Received: by 10.114.98.129 with HTTP; Fri, 29 Apr 2016 02:06:40 -0700 (PDT)
Received: by 10.114.98.129 with HTTP; Fri, 29 Apr 2016 02:06:40 -0700 (PDT)
In-Reply-To: <CAA91j0W+o-2RKPf5mMmAdku4CJ1+055hWri6x8hQmyw6GoqqfA@mail.gmail.com>
References: <CAKmxv4yy+KmOA_rOYNF3tF=VJtR6K=FPb3NUoCRYgf+HWGz5jw@mail.gmail.com>
	<CAA91j0W+o-2RKPf5mMmAdku4CJ1+055hWri6x8hQmyw6GoqqfA@mail.gmail.com>
Date: Fri, 29 Apr 2016 11:06:40 +0200
Message-ID: <CAAZ5spCPQzDkpsRo91U3DQh_=Ji6JYmAk8-0abq8gbaOjVreow@mail.gmail.com>
Subject: Re: talking grub?
From: Michel Hermier <michel.hermier@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Majid Hussain <mhussaincov93@gmail.com>
Content-Type: multipart/alternative; boundary=001a1140f262021ea705319bf6ea
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22f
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
X-List-Received-Date: Fri, 29 Apr 2016 09:06:51 -0000

--001a1140f262021ea705319bf6ea
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,
Considering the complexity of voice generation, maybe it would be more
simple to support braille displays which should be less complex to
implement. Not speaking that most blind people using computers should have
one I guess, since it sounds more productive to me.
My 2 cents to the subject.
Cheers,
   Michel
Le 29 avr. 2016 10:34, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cri=
t :

> Hi Majid,
>
> currently grub includes audio output driver that outputs morse codes
> for characters and digits using built-in PC speaker. I am not aware of
> anyone working on full scale speech synthesizer, but I forward your
> mail to grub-devel for attention.
>
> On Thu, Apr 28, 2016 at 9:06 PM, Majid Hussain <mhussaincov93@gmail.com>
> wrote:
> > hello there,
> > My name is majid hussain,
> > i'm blind.
> > would it be possable to have grub talk?
> > it would be very useful for me and the blind community who use linux
> > if this was possable.
> > it would make the boot menu accessible for instance :)
> >
> > i'm not sure how this could be done, but would be grateful if it could
> > be looked in to?
> > thank you for considdering my request and thank you for grub :)
> >
> > thank you for reading :)
> > Majid Hussain
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1140f262021ea705319bf6ea
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Hi,<br>
Considering the complexity of voice generation, maybe it would be more simp=
le to support braille displays which should be less complex to implement. N=
ot speaking that most blind people using computers should have one I guess,=
 since it sounds more productive to me.<br>
My 2 cents to the subject.<br>
Cheers,<br>
=C2=A0=C2=A0 Michel</p>
<div class=3D"gmail_quote">Le=C2=A029 avr. 2016 10:34, &quot;Andrei Borzenk=
ov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>=
&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">Hi Majid,<br>
<br>
currently grub includes audio output driver that outputs morse codes<br>
for characters and digits using built-in PC speaker. I am not aware of<br>
anyone working on full scale speech synthesizer, but I forward your<br>
mail to grub-devel for attention.<br>
<br>
On Thu, Apr 28, 2016 at 9:06 PM, Majid Hussain &lt;<a href=3D"mailto:mhussa=
incov93@gmail.com">mhussaincov93@gmail.com</a>&gt; wrote:<br>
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
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1140f262021ea705319bf6ea--

