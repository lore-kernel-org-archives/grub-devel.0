Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9Y30-0005nG-Ft
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 03:30:02 -0400
Received: from eggs.gnu.org ([140.186.70.92]:51152)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonu.itbhu@googlemail.com>) id 1Q9Y2y-0005mx-Ck
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:30:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sonu.itbhu@googlemail.com>) id 1Q9Y2x-0004EY-35
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:30:00 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:40618)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonu.itbhu@googlemail.com>) id 1Q9Y2w-0004EI-Vu
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:29:59 -0400
Received: by qwa26 with SMTP id 26so4825436qwa.0
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 00:29:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:in-reply-to:references:from
	:date:x-google-sender-auth:message-id:subject:to:content-type;
	bh=RYa3odQZ9AxNf35AaVwo8OXgYrLsgaV2iYqQaMn7aJ0=;
	b=Vl5tPB6flwoxo/Hz5GNKPHjfZfBpm3AGKCR/em4gdSIBIwLXhZRipq49iP9INUF+tL
	WfPIURBY4B1K1DbGxcTGJ13fKvTRodpLB+ngTqRSUMR9HVnyaLfUhemzBLPhy9XpVYPP
	yFOFtCUj2XQICMUY6gxjTceFrMi7NG129CySg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	b=ZhNjKo6oc4JOIUbcsOEHxfRF1fVpjI3liQhZHv1Y3Ac/fNnd4LeBcRJvEsnIFbH1iJ
	oHasBtHQTMC8VKcabGQcBglIsyXLn+Onna6wsMk8CFgs+EeKXyybPTbYAg4O8zmSVZ/A
	dRKx9z2KPBKcVhoVEB6VOlrIA2Wa3macrynBg=
Received: by 10.229.107.38 with SMTP id z38mr1565149qco.158.1302593396226;
	Tue, 12 Apr 2011 00:29:56 -0700 (PDT)
MIME-Version: 1.0
Sender: sonu.itbhu@googlemail.com
Received: by 10.229.101.199 with HTTP; Tue, 12 Apr 2011 00:29:36 -0700 (PDT)
In-Reply-To: <4DA3FB00.7040706@gmail.com>
References: <BANLkTikRZbvY6BNWGj=gT=qPQUP9ywu+dw@mail.gmail.com>
	<4DA3FB00.7040706@gmail.com>
From: Harshit Jain <hjain.itbhu@gmail.com>
Date: Tue, 12 Apr 2011 12:59:36 +0530
X-Google-Sender-Auth: 4WkNvYJLtsqqgtdaOEJTsFk8KOE
Message-ID: <BANLkTikotuu6zU_ebxSg-4TWeZn0gzD4kA@mail.gmail.com>
Subject: Re: Issues with grub.cfg
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=002354470f88ab396a04a0b3a8eb
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Apr 2011 07:30:01 -0000

--002354470f88ab396a04a0b3a8eb
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

/dev/sdb1:/dev/sdb1:GNU/Linux, with Linux
2.6.35-22-generic:/boot/vmlinuz-2.6.35-22-generic:/boot/initrd.img-2.6.35-2=
2-generic:root=3DUUID=3D9170712c-b76f-4363-b993-76c90d50b997
ro
/dev/sdb1:/dev/sdb1:GNU/Linux, with Linux 2.6.35-22-generic (recovery
mode):/boot/vmlinuz-2.6.35-22-generic:/boot/initrd.img-2.6.35-22-generic:ro=
ot=3DUUID=3D9170712c-b76f-4363-b993-76c90d50b997
ro single

2011/4/12 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>

> On 12.04.2011 08:48, Harshit Jain wrote:
> > 2) I used 'grub-mkconfig' to create grub.cfg. In menuentry "GNU/Linux,
> > with Linux 2.6.35-22-generic (on /dev/sdb1)'', there is bug in line
> > using 'linux' command (line no. 122) where the
> > UUID=3D9170712c-b76f-4363-b993-76c90d50b997 (installed on internal HD)
> > is used instead of UUID=3D67af37cd-7a2d-4472-99f9-4ecdd8f0e591
> > (installed on external HD).  Imho, there is some in grub-mkconfig scrip=
t.
> What's the output of linux-boot-prober /dev/sdb1 ?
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


--=20
Harshit Jain,
B.Tech Part IV,
Computer Science and Engineering,
IT-BHU, Varanasi.
Work Email: harshit.jain.cse07@itbhu.ac.in

--002354470f88ab396a04a0b3a8eb
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

/dev/sdb1:/dev/sdb1:GNU/Linux, with Linux 2.6.35-22-generic:/boot/vmlinuz-2=
.6.35-22-generic:/boot/initrd.img-2.6.35-22-generic:root=3DUUID=3D9170712c-=
b76f-4363-b993-76c90d50b997 ro<br>/dev/sdb1:/dev/sdb1:GNU/Linux, with Linux=
 2.6.35-22-generic (recovery mode):/boot/vmlinuz-2.6.35-22-generic:/boot/in=
itrd.img-2.6.35-22-generic:root=3DUUID=3D9170712c-b76f-4363-b993-76c90d50b9=
97 ro single<br>

<br><div class=3D"gmail_quote">2011/4/12 Vladimir &#39;=F6-coder/phcoder&#3=
9; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">ph=
coder@gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=
=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px solid rgb(204, 204, 204); p=
adding-left: 1ex;">

<div class=3D"im">On 12.04.2011 08:48, Harshit Jain wrote:<br>
&gt; 2) I used &#39;grub-mkconfig&#39; to create grub.cfg. In menuentry &qu=
ot;GNU/Linux,<br>
&gt; with Linux 2.6.35-22-generic (on /dev/sdb1)&#39;&#39;, there is bug in=
 line<br>
&gt; using &#39;linux&#39; command (line no. 122) where the<br>
&gt; UUID=3D9170712c-b76f-4363-b993-76c90d50b997 (installed on internal HD)=
<br>
&gt; is used instead of UUID=3D67af37cd-7a2d-4472-99f9-4ecdd8f0e591<br>
&gt; (installed on external HD). =A0Imho, there is some in grub-mkconfig sc=
ript.<br>
</div>What&#39;s the output of linux-boot-prober /dev/sdb1 ?<br>
<br>
--<br>
Regards<br>
<font color=3D"#888888">Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko<br>
<br>
<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Harshit Jain,<br>B.=
Tech Part IV,<br>Computer Science and Engineering,<br>IT-BHU, Varanasi.<br>=
Work Email: <a href=3D"mailto:harshit.jain.cse07@itbhu.ac.in" target=3D"_bl=
ank">harshit.jain.cse07@itbhu.ac.in</a>=A0 <br>

<br>

--002354470f88ab396a04a0b3a8eb--

