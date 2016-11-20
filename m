Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c8IAu-0003CJ-Q5
	for mharc-grub-devel@gnu.org; Sat, 19 Nov 2016 21:48:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59102)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c8IAn-0003Bo-T0
	for grub-devel@gnu.org; Sat, 19 Nov 2016 21:48:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c8IAi-0000ID-J0
	for grub-devel@gnu.org; Sat, 19 Nov 2016 21:48:05 -0500
Received: from mail-oi0-x22d.google.com ([2607:f8b0:4003:c06::22d]:33264)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1c8IAi-0000I4-DU
	for grub-devel@gnu.org; Sat, 19 Nov 2016 21:48:00 -0500
Received: by mail-oi0-x22d.google.com with SMTP id 128so128136977oih.0
	for <grub-devel@gnu.org>; Sat, 19 Nov 2016 18:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=DI5b69PRoWF0eL3et+pAzqvgo4/n4jeFadX2rSKj24s=;
	b=E2LIboHkd79OKXXYc960EcSHGSqoVdbIljumxYId26l1XkL9l9HJYFfCN+LxXxhpTV
	BxpmzLIVLSaU562IJP09TGYdBfr9yS3/uCC+b9Qk0uGsVu7dAPnxZNJhzQNS2o/XKdX/
	8eUksJignuEaSK4aIilH7D8PqraJRoR2t8WUFjN8lteG75cdsgu0UzHt4qhWQ/q0Zye2
	mZqU8CwKbWoYPJdEO8y1GkfOuUPn3gHxu/2NLRBRgu5Ekuw/dVcQumOS9oRL7sXxCfNQ
	aMa6jYDgkl0E0ORLh4fEnGiJFZ9NbeAV/gJqAnbzlEGTL3qg2IET5mUo9H91wAz7dk/L
	gvzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=DI5b69PRoWF0eL3et+pAzqvgo4/n4jeFadX2rSKj24s=;
	b=JR46NrnFQdjK1sZltxuYEPJPKOBON2n9ZB1yTiH4Ji62v2sBOnqzTDkkKRC1GieDvY
	ryCMDC20nYNE+GYUdE/EPNhZ731u1fj4i08a1MdsTfMGvW4ZrAAdsMBzO04cB9JjWPPl
	0PMfI7gi49rPodudJ91U54J1oEejRvZiahUj6kREVpiMcugBVAvf6mN+RLhZtHtM3HqR
	32GEbugbsfVGYlbjTyBhakyqJ6Gl48JmNs5ETFNIAvuy68jWSQAHkqkr/P0j1gU7Z91U
	rwbFnWTvAlGr9oCme0pxLoE7Gc3fV7IBTAfJh2SLEXuir0GWc2a0PCLm7YBatnyx/Kvk
	zVKw==
X-Gm-Message-State: AKaTC00rbsN0lwZ2VkZilqgSn9ytAhVdqndYsZeBeGfqUrvQYMzzDFuIOEEr+33n3lhMWQ2tR6g0bZLfi734Lg==
X-Received: by 10.202.223.137 with SMTP id w131mr4087025oig.150.1479610079316; 
	Sat, 19 Nov 2016 18:47:59 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.135.163 with HTTP; Sat, 19 Nov 2016 18:47:58 -0800 (PST)
X-Originating-IP: [66.87.126.189]
Received: by 10.182.135.163 with HTTP; Sat, 19 Nov 2016 18:47:58 -0800 (PST)
In-Reply-To: <6805a023-9bd3-3e09-fddb-dd7095e73295@gmail.com>
References: <20161117200907.18342-1-robert@leblancnet.us>
	<d84c54f4-0199-37d9-15c2-4442aac9c89d@gmail.com>
	<CAANLjFp2L+8sHS5cDWT-wMb9wfqqit_qdEr82xvZHZaTiVoHRA@mail.gmail.com>
	<3d20e6ef-8c14-fea3-84a7-96b28c648fef@gmail.com>
	<CAANLjFpLuJVttcK+ZYr_6NS3KvH2=Vd1zbw06JBe_Z=TPc6DGQ@mail.gmail.com>
	<d76994da-21f3-c2cb-b824-1041a1153e73@gmail.com>
	<CAANLjFq9LTUDNU+cHofAgRmMovKg1bWusoXTogoatzXmW9JqDg@mail.gmail.com>
	<a12638d9-965b-76d8-9b48-9e5f985ddbb4@gmail.com>
	<CAANLjFqpNO2o4uKQyRq2R=XV5s=9r_iXyruXi3-9+3tHv99qWA@mail.gmail.com>
	<2473dccf-4466-3cab-3fef-76f6366fe28a@gmail.com>
	<CAANLjFovjy5-JEjM6SLKgLvn5hDJQHaxVWwoQTXi8FM12w=6GQ@mail.gmail.com>
	<6805a023-9bd3-3e09-fddb-dd7095e73295@gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Sat, 19 Nov 2016 19:47:58 -0700
Message-ID: <CAANLjFoSp-7-eSVUSgZ-xd=MzyQNNDtw+F+zjNh4AOrjezd9rQ@mail.gmail.com>
Subject: Re: [PATCH] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113d4cf22f1f9a0541b291eb
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::22d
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
X-List-Received-Date: Sun, 20 Nov 2016 02:48:10 -0000

--001a113d4cf22f1f9a0541b291eb
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

This is on super micro and KVM. You can replicate it on a VM.

Sent from a mobile device, please excuse any typos.

On Nov 19, 2016 11:40 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:

> 19.11.2016 20:57, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > On Sat, Nov 19, 2016 at 1:59 AM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
> >> biosdisk mdraid1x
> >
> > Here is the screenshot of the output.
> >
>
>
> So it does not even mask LBA to 32 bit, it really returns 2TB. What
> system (motherboard) is it? What is disk controller? How drives are
> connected (directly to motherboard or some external adapter)?
>

--001a113d4cf22f1f9a0541b291eb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">This is on super micro and KVM. You can replicate it on a VM=
.</p>
<p dir=3D"ltr">Sent from a mobile device, please excuse any typos.</p>
<div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Nov 19, 2016 1=
1:40 AM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail=
.com">arvidjaar@gmail.com</a>&gt; wrote:<br type=3D"attribution"><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">19.11.2016 20:57, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:<br>
&gt; On Sat, Nov 19, 2016 at 1:59 AM, Andrei Borzenkov &lt;<a href=3D"mailt=
o:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt;&gt; biosdisk mdraid1x<br>
&gt;<br>
&gt; Here is the screenshot of the output.<br>
&gt;<br>
<br>
<br>
So it does not even mask LBA to 32 bit, it really returns 2TB. What<br>
system (motherboard) is it? What is disk controller? How drives are<br>
connected (directly to motherboard or some external adapter)?<br>
</blockquote></div></div>

--001a113d4cf22f1f9a0541b291eb--

