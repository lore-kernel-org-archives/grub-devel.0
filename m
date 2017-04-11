Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cy5DR-0004Mh-B8
	for mharc-grub-devel@gnu.org; Tue, 11 Apr 2017 19:28:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51417)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cy5DO-0004MX-3s
	for grub-devel@gnu.org; Tue, 11 Apr 2017 19:28:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cy5DM-0000ad-OD
	for grub-devel@gnu.org; Tue, 11 Apr 2017 19:28:50 -0400
Received: from mail-yw0-x229.google.com ([2607:f8b0:4002:c05::229]:35272)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cy5DM-0000a0-Ip
	for grub-devel@gnu.org; Tue, 11 Apr 2017 19:28:48 -0400
Received: by mail-yw0-x229.google.com with SMTP id r128so5291635ywg.2
	for <grub-devel@gnu.org>; Tue, 11 Apr 2017 16:28:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=pu+dARbjb9MGw8TTfJsFTRKbHW8VS+iVa3IsB5aGl8I=;
	b=dPyDkq/0ILQXJJtvZrsC52NGBo8y2h2dYwhtbczvFcD10R6FtxnxvUf5+H4U8us68/
	1gYgScHbI7yjHWPrqBRNzXi/9/GcLsPkTg1CI6Hms/iMurDgaSTLklEdLFABlyRISCFw
	E0yQ1VKY73oRXnzFy3/5xpQK/rQYYl+TXt1piPEQLSex8mqIG/i5IX5k8BSbEQnlYzge
	Uyx8f4aZ72x/mo9uS0nGEs4h7U0B6M8jxEL2xTkXxt2o7pRg9IYGAirHpNlwKHrUAB3v
	q4QYh7/kNn4HxvthLEo2f0jEtZ53oP2bavxWWN5E5SNmCc25cdNg55XC9FhAREpodnYC
	Ax8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=pu+dARbjb9MGw8TTfJsFTRKbHW8VS+iVa3IsB5aGl8I=;
	b=jT0N3IPIjj/WVETxHJszgkgdUklos1SHUE1Fnw/HtsUOL5jm+Tu4xVBd2AtdabDFkB
	Ys8i5CS/6pMiSr4Bj2Wx34KA8Y7q9Ezp3LkrG6O7D9Rh/FYyLYXUUeI3rVWL6ookSFja
	kWxl5Reqq039br076R4zK4pWRWaHOf45iBNDCe766WW7e8Qg76Pll4eqZsnR8JtXsd0z
	NoKB5ezKtj19+9W503qEfGr1daUmk+5JctZacmO5PSvqdh5jC5U1PLlVxS/K0+VBxpI9
	ogVN8TNyl7EyrbGoLxHN7OgB/VJfWIn+prjUS1hRlcVpunUQLBKNxyLxbsWiUxHb/qi/
	ReeA==
X-Gm-Message-State: AN3rC/7bRmXCOGt/Whg4SFGYteNm+C9uBWMELx8tx7CJPXUyNwjhlwaaSRsyewC2JeiLCO7PDjz8nF8EBcyj5g==
X-Received: by 10.129.173.23 with SMTP id l23mr6028727ywh.28.1491953326151;
	Tue, 11 Apr 2017 16:28:46 -0700 (PDT)
MIME-Version: 1.0
References: <1491947516.31748.4.camel@gmail.com>
In-Reply-To: <1491947516.31748.4.camel@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 11 Apr 2017 23:28:35 +0000
Message-ID: <CAEaD8JNcgJzTt5+5Fcg7aF8tTq8wtVPMXtY11PGpRjj=9RLDsA@mail.gmail.com>
Subject: Re: Grub2, can the following be done
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045f6e4206db53054cec7462
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::229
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
X-List-Received-Date: Tue, 11 Apr 2017 23:28:51 -0000

--f403045f6e4206db53054cec7462
Content-Type: text/plain; charset=UTF-8

I documented this in the manual. See "standalone multi-OS setup"

On Wed, Apr 12, 2017, 09:27 Leslie Satenstein <leslie.satenstein@gmail.com>
wrote:

> Current-Setup
> =============
> SYSTEM-A Grub2 >-----+ Points to A,B,C,D,E
>                      +-->SYSTEM-B Grub2 Points to B,A,C,D,E
>                      +-->SYSTEM-C Grub2 Points to C,A,B,D,E
>                      +-->SYSTEM-D Grub2 Points to D,A,B,C,E
>                      +-->SYSTEM-E Grub2 Points to E,A,B,C,D
>
> Problem
> =======
> any update to A,B.C.D.E needs a recreation of grub.cfg for each (all)
> the others
>
>
> Is it possible to do the following?
>
> SYSTEM-A Grub2 >-----+A,[MASTER=Grub2]
>                      +-->SYSTEM-B Grub2 Points to B,[MASTER=Grub2]
>                      +-->SYSTEM-C Grub2 Points to C,[MASTER=Grub2]
>                      +-->SYSTEM-D Grub2 Points to D,[MASTER=Grub2]
>                      +-->SYSTEM-E Grub2 Points to E,[MASTER=Grub2]
>
> [Master-Grub2]
>      Copy of all Grub.cfgs, neatly organized?
>
> Any update of any system must also update MASTER-GRUB2
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f403045f6e4206db53054cec7462
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I documented this in the manual. See &quot;standalone multi-OS setup&quot;<=
br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, Apr 12, 2017, 09=
:27 Leslie Satenstein &lt;<a href=3D"mailto:leslie.satenstein@gmail.com">le=
slie.satenstein@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">Current-Setup<br class=3D"gmail_msg">
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br class=3D"gmail_msg">
SYSTEM-A Grub2 &gt;-----+ Points to A,B,C,D,E=C2=A0<br class=3D"gmail_msg">
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0+--&gt;SYSTEM-B Grub2 Po=
ints to B,A,C,D,E<br class=3D"gmail_msg">
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0+--&gt;SYSTEM-C Grub2 Po=
ints to C,A,B,D,E<br class=3D"gmail_msg">
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0+--&gt;SYSTEM-D Grub2 Po=
ints to D,A,B,C,E<br class=3D"gmail_msg">
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0+--&gt;SYSTEM-E Grub2 Po=
ints to E,A,B,C,D<br class=3D"gmail_msg">
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0<br class=3D"gmail_msg">
Problem<br class=3D"gmail_msg">
=3D=3D=3D=3D=3D=3D=3D<br class=3D"gmail_msg">
any update to A,B.C.D.E needs a recreation of grub.cfg for each (all)<br cl=
ass=3D"gmail_msg">
the others<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Is it possible to do the following?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
SYSTEM-A Grub2 &gt;-----+A,[MASTER=3DGrub2]=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0<b=
r class=3D"gmail_msg">
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0+--&gt;SYSTEM-B Grub2 Po=
ints to B,[MASTER=3DGrub2]<br class=3D"gmail_msg">
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0+--&gt;SYSTEM-C Grub2 Po=
ints to C,[MASTER=3DGrub2]<br class=3D"gmail_msg">
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0+--&gt;SYSTEM-D Grub2 Po=
ints to D,[MASTER=3DGrub2]<br class=3D"gmail_msg">
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0+--&gt;SYSTEM-E Grub2 Po=
ints to E,[MASTER=3DGrub2]<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
[Master-Grub2]<br class=3D"gmail_msg">
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0Copy of all Grub.cfgs, neatly organized?<br c=
lass=3D"gmail_msg">
<br class=3D"gmail_msg">
Any update of any system must also update MASTER-GRUB2<br class=3D"gmail_ms=
g">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--f403045f6e4206db53054cec7462--

