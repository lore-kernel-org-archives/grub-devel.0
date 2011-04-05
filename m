Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7642-0007Ba-4E
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2011 09:12:58 -0400
Received: from [140.186.70.92] (port=58334 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7640-000776-Bu
	for grub-devel@gnu.org; Tue, 05 Apr 2011 09:12:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <erlend.hoel@gmail.com>) id 1Q763z-00023R-Eo
	for grub-devel@gnu.org; Tue, 05 Apr 2011 09:12:56 -0400
Received: from mail-yw0-f41.google.com ([209.85.213.41]:44989)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <erlend.hoel@gmail.com>) id 1Q763z-00023G-CB
	for grub-devel@gnu.org; Tue, 05 Apr 2011 09:12:55 -0400
Received: by yws5 with SMTP id 5so142972yws.0
	for <grub-devel@gnu.org>; Tue, 05 Apr 2011 06:12:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=Rt+s1D4bYHjAStm/5V3WJ7735wXOte+vZnDpOE7bIV0=;
	b=egGQkzwuSWz9bI7Q9++BpvoOwDWX5ElY5f97exeXRSWZ15SPc5s7TfLbdbobro698e
	QVwae90S++ZFJCMyfj6buU0qY7rFEpjMjKzYYunjbM664tSyGNOPzh7rCOoSgt0G6Wlb
	OSg4TvJursZe0tr1+Ps1WxGL2OsXJ5CN79Rmo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=I/7cT95v35i85EtWjNyW3XAOFYKPFbuYkLlN9yfu5j4nDJ3Wr2dJAuHCOYFwW3VQkh
	yP0NzDaKpwXNJWwT9edPlJRlg7eOmaKQUbOeufPyxO9w4XrOhSl03AUFnaRJfbEsDia8
	gRm6ydToHRXQGdcHoXrer+jxRj3KoSGbFFwt4=
MIME-Version: 1.0
Received: by 10.150.235.2 with SMTP id i2mr489176ybh.366.1302009174086; Tue,
	05 Apr 2011 06:12:54 -0700 (PDT)
Received: by 10.100.243.36 with HTTP; Tue, 5 Apr 2011 06:12:54 -0700 (PDT)
In-Reply-To: <4D7A1329.6060909@gmail.com>
References: <AANLkTi=OW219tTY=Lg++4=4MXfjjtx3=Q_XR9=4=2A6r@mail.gmail.com>
	<4D7A1329.6060909@gmail.com>
Date: Tue, 5 Apr 2011 15:12:54 +0200
Message-ID: <BANLkTinaK38d_Q7hebNEi5w9yJznNrkDqg@mail.gmail.com>
From: Erlend Hoel <erlend.hoel@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd23e1250d58704a02ba29e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.213.41
Subject: Re: Hybrid MBR support in GRUB2!
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 05 Apr 2011 13:12:57 -0000

--000e0cd23e1250d58704a02ba29e
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Hi!  I just realised nearly a month had passed and I never actually posted =
a
reply to this, although I meant to.

In short:  This solved all my problems.  Thanks for the help!


2011/3/11 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>

>
> > Is something like this already possible today, in ways I haven't
> > discovered?
> Have a look at gptsync command in GRUB.
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--000e0cd23e1250d58704a02ba29e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi!=C2=A0 I just realised nearly a month had passed and I never actually po=
sted a reply to this, although I meant to.<br><br>In short:=C2=A0 This solv=
ed all my problems.=C2=A0 Thanks for the help!<br><br><br><div class=3D"gma=
il_quote">2011/3/11 Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko <spa=
n dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a=
>&gt;</span><br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;"><div class=3D"im"><br>
&gt; Is something like this already possible today, in ways I haven&#39;t<b=
r>
&gt; discovered?<br>
</div>Have a look at gptsync command in GRUB.<br>
<br>
--<br>
Regards<br>
<font color=3D"#888888">Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<=
br>
<br>
<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--000e0cd23e1250d58704a02ba29e--

