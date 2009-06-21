Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIMFg-00054a-J3
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 08:34:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIMFe-00053J-G9
	for grub-devel@gnu.org; Sun, 21 Jun 2009 08:34:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIMFa-00051Z-Ra
	for grub-devel@gnu.org; Sun, 21 Jun 2009 08:34:26 -0400
Received: from [199.232.76.173] (port=36635 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIMFa-00051P-KE
	for grub-devel@gnu.org; Sun, 21 Jun 2009 08:34:22 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:37610)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MIMFa-0005yj-3V
	for grub-devel@gnu.org; Sun, 21 Jun 2009 08:34:22 -0400
Received: by bwz5 with SMTP id 5so79361bwz.42
	for <grub-devel@gnu.org>; Sun, 21 Jun 2009 05:34:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=DQKMd+cfnrEHJunx58V/LgOCIH8PzCHULNheh/bxHe0=;
	b=nI9+Tn8HEwsfzS468KR9K9vg32NTITz3KAdDdC2LsNUblPRcFmMJm87LdSjk+8Li6K
	ex82185ldHRRgoWuJU/5DETlivIGAIeA2lHwjZ+D73wVpBeJdSevXw229VU5Qxio+dw/
	ncEQ2hQETtApfkTDcyZSoMH/6XM6zNyJkWjpw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=e8+0Qf1KwMG0oyKvm+MjA3UlhGZ9Wh5zht2rZgz+P096wSN/pj7O6/84mWK3x8mshz
	a4kCq59j3wX2cGVjgWp/yhFMmXvae2eFxC77715bvFLnAnp7LEbRkAcaA11YXMo55MD4
	SBS/VHv0BbcOb7J1AzMDqSQJFKUQ+QSB5i+cY=
MIME-Version: 1.0
Received: by 10.204.119.76 with SMTP id y12mr1062584bkq.114.1245587659933; 
	Sun, 21 Jun 2009 05:34:19 -0700 (PDT)
In-Reply-To: <20090621113829.GG27710@thorin>
References: <d7ead6de0906170627w731eeda4mfc938d493da231c@mail.gmail.com>
	<1245426366.2820.2.camel@mj> <20090621113829.GG27710@thorin>
Date: Sun, 21 Jun 2009 14:34:19 +0200
Message-ID: <d7ead6de0906210534v1247d071n642af043cb0fdd79@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6d59ea301c8f5046cdafadc
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix building bug with --enable-grub-emu-usb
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
X-List-Received-Date: Sun, 21 Jun 2009 12:34:26 -0000

--0016e6d59ea301c8f5046cdafadc
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

> Anyway, given that grub-emu is a debugging/development tool, I'm not sure
> it's that useful to export those flags to autoconf.  We could just live
> with #ifdefs in the code IMHO.  Distributors are going to ship whatever we
> choose as default for grub-emu anyway.
>
Actually the problem isn't grub-emu. It's building system. This was just a
revealer. Build system needs improvements and reorganisation. And we should
remove this bug too because it's one of the obstacles to e.g. declare all
the  filesystems as a variable in one place

>
> --
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0016e6d59ea301c8f5046cdafadc
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;"><br>
Anyway, given that grub-emu is a debugging/development tool, I&#39;m not su=
re<br>
it&#39;s that useful to export those flags to autoconf. =A0We could just li=
ve<br>
with #ifdefs in the code IMHO. =A0Distributors are going to ship whatever w=
e<br>
choose as default for grub-emu anyway.<br>
<font color=3D"#888888"></font></blockquote><div>Actually the problem isn&#=
39;t grub-emu. It&#39;s building system. This was just a revealer. Build sy=
stem needs improvements and reorganisation. And we should remove this bug t=
oo because it&#39;s one of the obstacles to e.g. declare all the=A0 filesys=
tems as a variable in one place<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><font color=
=3D"#888888"><br>
--<br>
Robert Millan<br>
<br>
 =A0The DRM opt-in fallacy: &quot;Your data belongs to us. We will decide w=
hen (and<br>
 =A0how) you may access your data; but nobody&#39;s threatening your freedo=
m: we<br>
 =A0still allow you to remove your data and not access it at all.&quot;<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--0016e6d59ea301c8f5046cdafadc--


