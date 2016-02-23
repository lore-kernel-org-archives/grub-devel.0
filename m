Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYJGs-0000vI-40
	for mharc-grub-devel@gnu.org; Tue, 23 Feb 2016 15:09:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aYJGp-0000v9-Rk
	for grub-devel@gnu.org; Tue, 23 Feb 2016 15:09:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aYJGo-0002AM-OG
	for grub-devel@gnu.org; Tue, 23 Feb 2016 15:09:19 -0500
Received: from mail-wm0-x230.google.com ([2a00:1450:400c:c09::230]:33810)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aYJGo-0002AB-Hh
	for grub-devel@gnu.org; Tue, 23 Feb 2016 15:09:18 -0500
Received: by mail-wm0-x230.google.com with SMTP id b205so7809865wmb.1
	for <grub-devel@gnu.org>; Tue, 23 Feb 2016 12:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=G7QPfxXUoBgB1HS386d8iUjIE/l1cVudh/L2DlfB+Lc=;
	b=zLIyw/J8FDmeVLwkrojdk0Te0ASSM0cxMyLRX86YB2vn9K2qNxyji5XX4pHR39kt8N
	TpbGpOBXB8LNLqNvTOJE0iQTDnHMIxm7p1SUr2ccwxlSIEE+ZFdonvJcGKPV4nIdSH6w
	2GH8TrXvn9I5sJKpf6E3EEqr0XJKYjZK9dRuporU+jpjWYr9cV0VcAmGPneeQfXY0Nyz
	/sA1jQHl59FZ7q5Hwpmu0ArnB38KOgJy9TfL294smt+HhxHNLpsYWXnRL3xkZouDyu84
	BRES9kAG363IHoFBghj/PD5wWaGfouYAqp3Vl6KAYxq0nmVcuXuGeUsI3aC1doGePccy
	Ub5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=G7QPfxXUoBgB1HS386d8iUjIE/l1cVudh/L2DlfB+Lc=;
	b=ijYykCt9oBFD/RY/UVcOUxGB1WQfnYdAm5uIqrfEm4BvE6G+d7QqJIqWFab2mhqgdR
	iZHKhinS10F/V7lXjkkJEu4lu3YBddRGPfsJVlZ7xALTSDN/KUFwg3bL5LYFrPHdMKmi
	s/Vq2Nzva0gDjoVTPUEitW4lVVMHzpjK26zOksDGKFN4Vv6c498Y9VkQErUnBCQVdZyT
	R6orQPO41B3JTUB+dq4J/AUoU8HuDTfkggQDAp3huXChjc6F4c98Ye1BFNg567/9x5cc
	Sh9n/f0NMZqola4vo3Ycm4FjFxJ5le3OvcnjqPsw9wcMQsFkBA8OzgIB+SIcqGXMsP35
	EjgA==
X-Gm-Message-State: AG10YORml5YJkNjzFegZyI3ys0c0IQHI/aXPwcvfJaMe39dKw6F50cS4ANziYYmZhfTdvnVk6uomTseTrLWsjg==
MIME-Version: 1.0
X-Received: by 10.194.121.136 with SMTP id lk8mr39858972wjb.92.1456258156326; 
	Tue, 23 Feb 2016 12:09:16 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Tue, 23 Feb 2016 12:09:15 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Tue, 23 Feb 2016 12:09:15 -0800 (PST)
In-Reply-To: <56CC97E4.6090100@gmail.com>
References: <56CC35D6.4010108@gmail.com>
	<56CC97E4.6090100@gmail.com>
Date: Tue, 23 Feb 2016 21:09:15 +0100
Message-ID: <CAEaD8JNMEEt3nCRBMg0tJhKxuGacFoGDQPgRAzeWiCYzf=-eHg@mail.gmail.com>
Subject: Re: [PATCH] U-Boot self-relocatable images
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e01227f421bf5e4052c7586d5
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::230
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
X-List-Received-Date: Tue, 23 Feb 2016 20:09:21 -0000

--089e01227f421bf5e4052c7586d5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 23 f=C3=A9vr. 2016 18:33, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=
=A9crit :
>
> 23.02.2016 13:35, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
> > Currently to compile arm-uboot port for a different platform you need t=
o
> > relink it at new address with modifying source code. This set of patche=
s
> > changes to U-boot in-place loading and images that relocate themselves.
> > I'd be interested in opinion of ARM guys
> >
> >
>
> Does http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/arm
> contain the same set of patches?
>
Not exactly. The branch goes further and adds arm-coreboot port. In local
copy of that branch it supports veyron Chromebooks but I pushed only
qemu-vexpress  part.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e01227f421bf5e4052c7586d5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A023 f=C3=A9vr. 2016 18:33, &quot;Andrei Borzenkov&quot; &lt;<a href=
=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br>
&gt;<br>
&gt; 23.02.2016 13:35, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt; Currently to compile arm-uboot port for a different platform you =
need to<br>
&gt; &gt; relink it at new address with modifying source code. This set of =
patches<br>
&gt; &gt; changes to U-boot in-place loading and images that relocate thems=
elves.<br>
&gt; &gt; I&#39;d be interested in opinion of ARM guys<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt;<br>
&gt; Does <a href=3D"http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphc=
oder/arm">http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/arm</a=
><br>
&gt; contain the same set of patches?<br>
&gt;<br>
Not exactly. The branch goes further and adds arm-coreboot port. In local c=
opy of that branch it supports veyron Chromebooks but I pushed only qemu-ve=
xpress=C2=A0 part.<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
</p>

--089e01227f421bf5e4052c7586d5--

