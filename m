Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M37VS-00033E-De
	for mharc-grub-devel@gnu.org; Sun, 10 May 2009 07:47:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M37VQ-000339-Ej
	for grub-devel@gnu.org; Sun, 10 May 2009 07:47:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M37VL-00032x-Ub
	for grub-devel@gnu.org; Sun, 10 May 2009 07:47:43 -0400
Received: from [199.232.76.173] (port=51714 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M37VL-00032u-OX
	for grub-devel@gnu.org; Sun, 10 May 2009 07:47:39 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:52707)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M37VL-0001hL-3r
	for grub-devel@gnu.org; Sun, 10 May 2009 07:47:39 -0400
Received: by ewy6 with SMTP id 6so3005430ewy.42
	for <grub-devel@gnu.org>; Sun, 10 May 2009 04:47:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=PDrmaPr+KskgBUi3FFEgvGGI2N7XIWua0fuiioUpKuU=;
	b=aeVdkCrhZ1GT70Fd37ecJxaM60k01WIPfY7t6NWyXNoAbEDCX8dHXywOw3ELe1spLm
	LqHY9nmn2RlJGb3aBRyIp+F+SdKv1JuKuejKD6xYZYjiKa1Z8EhBdGuLQ9zgUeTjYThS
	s2E/qlGqT/ZA7zmd7Uy3BycvEJ/DHO+Dxkh1s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=DIzeiSUqCLSbRD9e5yg+vANr0ScUuLbqq0KljHuWDrIMAZWZazhUZjubd8XzDvx1Wi
	5C1o3KNI958xE6ZaMSFg/QsN646cXH1vZTrYh1MhqC1B/vqMNscoO1tpethzB5deBx9c
	6KqEZLi+O2tgQQ4cMDpekuME9IM96/KtAxPoE=
MIME-Version: 1.0
Received: by 10.210.63.2 with SMTP id l2mr7305863eba.67.1241956058279; Sun, 10 
	May 2009 04:47:38 -0700 (PDT)
In-Reply-To: <1241883761.22837.97.camel@accesodirecto.casa>
References: <49E3E0FB.1070907@verizon.net>
	<1241308934.4290.79.camel@accesodirecto.casa>
	<1241384352.2442.133.camel@ct>
	<1241393832.6586.35.camel@accesodirecto.casa>
	<1241409431.26483.33.camel@mj>
	<1241635288.4535.6.camel@accesodirecto.casa>
	<d7ead6de0905090217v4f25719dqb3adeec8a0e21e30@mail.gmail.com>
	<1241875621.22837.24.camel@accesodirecto.casa>
	<d7ead6de0905090704r6ecf8901xdd25ed6d22cab60c@mail.gmail.com>
	<1241883761.22837.97.camel@accesodirecto.casa>
Date: Sun, 10 May 2009 13:47:38 +0200
Message-ID: <d7ead6de0905100447w2cfe6c1ah2cecffba7dc61def@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c3e88ae2e5604698d6d0f
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 10 May 2009 11:47:44 -0000

--0015174c3e88ae2e5604698d6d0f
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. Sorry for the delay, I was kept busy by making grub2 compile with
apples compiler. It already works just needs some testing and cleanup and
then I'll post a patch

> I don't see the advantage, particularly taking into account that the
> current code is very happy to treat it as a black box that is taken from
> the IVT and not touch it. However, if you insist, I'll change it.
>
No, it was more a suggestion

> I guess you were trying to say that the casts are _not_ needed if I
> declared it as such. What I'm trying to say is that in its only _direct_
> use (in memcpy), its "const void" signature is perfectly fine for the
> callee. All other uses are hidden within a nasty macro "INT13_OFFSET",
> which would still be used with your proposed change. Thus, nothing is
> gained, but a way to modify the int13h handler code on memory opens,
> without requiring a cast. Thus, I think such a change would be for the
> worse.
>
I see your reasoning. I personally prefer char[] and considering grub2 works
with different compilers I prefer to avoid constructs which might be absent
in some C dialects. I think we need a third opinion on this

> AfaIr, most operating systems only implement very basic support for BIOS
> disks (because they switch to their own drivers as soon as possible).
> Many, among them Linux iIrc, just probe them sequentially and stop when
> they find the first non-existant drive, while others probe hd0 thru hd7
> and ignore the rest of them. In the first kind of OSes, mapping hd0=hd6
> when you have no hd6 will make hd1 disappear along with hd0, which may
> be very confusing to the user. Also, making a BIOS disk disappear will
> not banish it from being detected by the OS normal drivers, so the
> utility of this is pretty much restricted to DOS-like systems.
>
Of course it's not much additional benefit however I don't see any real
reason not to let the user do it

>
> Well, I don't like to put things like this, but then biosdisk and ata
> should be fixed to avoid these kind of bugs.
>
It's more difficult then this. The bugs can be in BIOS. Again I think we
need a third opinion

>
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174c3e88ae2e5604698d6d0f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello. Sorry for the delay, I was kept busy by making grub2 compile with ap=
ples compiler. It already works just needs some testing and cleanup and the=
n I&#39;ll post a patch<br><div class=3D"gmail_quote"><blockquote class=3D"=
gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0p=
t 0pt 0pt 0.8ex; padding-left: 1ex;">
I don&#39;t see the advantage, particularly taking into account that the<br=
>
current code is very happy to treat it as a black box that is taken from<br=
>
the IVT and not touch it. However, if you insist, I&#39;ll change it.<br>
<div><div></div><div class=3D"h5"></div></div></blockquote><div>No, it was =
more a suggestion <br></div><blockquote class=3D"gmail_quote" style=3D"bord=
er-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-l=
eft: 1ex;">
I guess you were trying to say that the casts are _not_ needed if I<br>
declared it as such. What I&#39;m trying to say is that in its only _direct=
_<br>
use (in memcpy), its &quot;const void&quot; signature is perfectly fine for=
 the<br>
callee. All other uses are hidden within a nasty macro &quot;INT13_OFFSET&q=
uot;,<br>
which would still be used with your proposed change. Thus, nothing is<br>
gained, but a way to modify the int13h handler code on memory opens,<br>
without requiring a cast. Thus, I think such a change would be for the<br>
worse.<br>
<div><div></div><div class=3D"h5"></div></div></blockquote><div>I see your =
reasoning. I personally prefer char[] and considering grub2 works with diff=
erent compilers I prefer to avoid constructs which might be absent in some =
C dialects. I think we need a third opinion on this<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">AfaIr, most=
 operating systems only implement very basic support for BIOS<br>
disks (because they switch to their own drivers as soon as possible).<br>
Many, among them Linux iIrc, just probe them sequentially and stop when<br>
they find the first non-existant drive, while others probe hd0 thru hd7<br>
and ignore the rest of them. In the first kind of OSes, mapping hd0=3Dhd6<b=
r>
when you have no hd6 will make hd1 disappear along with hd0, which may<br>
be very confusing to the user. Also, making a BIOS disk disappear will<br>
not banish it from being detected by the OS normal drivers, so the<br>
utility of this is pretty much restricted to DOS-like systems.<br>
<div class=3D"im"></div></blockquote><div>Of course it&#39;s not much addit=
ional benefit however I don&#39;t see any real reason not to let the user d=
o it <br></div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px =
solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im"><br>
</div>Well, I don&#39;t like to put things like this, but then biosdisk and=
 ata<br>
should be fixed to avoid these kind of bugs.<br>
<div class=3D"im"></div></blockquote><div>It&#39;s more difficult then this=
. The bugs can be in BIOS. Again I think we need a third opinion <br></div>=
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir=
 &#39;phcoder&#39; Serbinenko<br>

--0015174c3e88ae2e5604698d6d0f--


