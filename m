Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NvBMG-0004SY-FZ
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2010 11:22:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NvBME-0004Re-PX
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:21:58 -0400
Received: from [140.186.70.92] (port=41336 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NvBMD-0004QN-AB
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:21:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <famcool@gmail.com>) id 1NvBMB-0008Tz-Px
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:21:57 -0400
Received: from mail-pv0-f169.google.com ([74.125.83.169]:39554)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <famcool@gmail.com>) id 1NvBMB-0008Tg-L3
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:21:55 -0400
Received: by pvg2 with SMTP id 2so5750925pvg.0
	for <grub-devel@gnu.org>; Fri, 26 Mar 2010 08:21:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:received:message-id:subject:to:content-type;
	bh=z5BOtHyDFLWUR+q/mP4TFsYfWmlS6KW+QACIxqMnq4c=;
	b=ovhscMVbVx5+TC1tCLgqV/yyyaQbuTQ51euWourWNONinnugQqAV6YNLykLulHaVP9
	Y5709AnrhEaHkXzBQ69Tqq8ip47Gbhp6qGvAt4XECnXByG+S75J4OlkfMmqrzpDJwNO2
	NfHhiocFDs8A/kTgaXUAtXvudDUCp5uVFz+W0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=tQNWbDmm2olR1vJFsGh2lDzSsnRbkLgHWBagnQ41EYyH03/y2ftGlHQ5ZHC9d2occm
	0hj6VimmY1iJh+2J3M+795RWWIfBQk6OGcnyuj4Pxhh9val+IttCvMW51CKE4MZAuPV2
	RUjVeK/Jwwp1Og91/mA0ApYjieWxWPtHUVYoY=
MIME-Version: 1.0
Received: by 10.142.212.2 with HTTP; Fri, 26 Mar 2010 08:21:32 -0700 (PDT)
In-Reply-To: <4BACCBFF.7010807@gmail.com>
References: <81ad598c1003171807m5aaae29bhc5abc3d9e3e80637@mail.gmail.com> 
	<4BACCBFF.7010807@gmail.com>
From: Fam Zheng <famcool@gmail.com>
Date: Fri, 26 Mar 2010 23:21:32 +0800
Received: by 10.142.151.23 with SMTP id y23mr482067wfd.110.1269616912465; Fri, 
	26 Mar 2010 08:21:52 -0700 (PDT)
Message-ID: <81ad598c1003260821w334281f3uf852403d569f42e0@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd154a411817f0482b5b961
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Minix subpartition support.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Mar 2010 15:21:59 -0000

--000e0cd154a411817f0482b5b961
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Thank you for the notify, I'll check it soon.

2010/3/26 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>

>
> minix.mod handles only minixfs. Partititions are handled by respective
> partition modules. I've just merged subpartitions support. Since minix
> subpartition is actually msdos subpartition it may work as is. Please tes=
t
>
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
Best Regards!
Fam

--000e0cd154a411817f0482b5b961
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Thank you for the notify, I&#39;ll check it soon.<br><br><div class=3D"gmai=
l_quote">2010/3/26 Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko <span di=
r=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt=
;</span><br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div><div></div><=
div class=3D"h5"><br>
</div></div>minix.mod handles only minixfs. Partititions are handled by res=
pective<br>
partition modules. I&#39;ve just merged subpartitions support. Since minix<=
br>
subpartition is actually msdos subpartition it may work as is. Please test<=
br><div><div class=3D"h5">
<br>
<br>
--<br>
Regards<br>
Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko<br>
<br>
<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Best Regards!<br>Fa=
m<br>

--000e0cd154a411817f0482b5b961--


