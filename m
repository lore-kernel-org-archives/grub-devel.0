Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIMGD-0002A8-2u
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 08:07:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIMGB-000283-4g
	for grub-devel@gnu.org; Wed, 09 Dec 2009 08:07:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIMG5-00021b-IQ
	for grub-devel@gnu.org; Wed, 09 Dec 2009 08:07:13 -0500
Received: from [199.232.76.173] (port=48341 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIMG5-00021V-FB
	for grub-devel@gnu.org; Wed, 09 Dec 2009 08:07:09 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:51076)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nando4eva@gmail.com>) id 1NIMG4-0007Xq-Ti
	for grub-devel@gnu.org; Wed, 09 Dec 2009 08:07:09 -0500
Received: by pwi1 with SMTP id 1so1898526pwi.26
	for <grub-devel@gnu.org>; Wed, 09 Dec 2009 05:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=ZncbBvwjd1SPIPXwMPojNt2oa+OTa3heV0tvyVs5QNA=;
	b=QyR3Ae7e6iXWurbFCebBLPPJ2gBJ6Zvy6hX4Im5n120wnntIqY0eDr4+gnkkhZWfcO
	z4CctE7bLJGFwkKN45VdX2nBJZKUTHWc+4GCbsszf7XaxPTHr3bjhqVd9AxnWMuf2aQP
	SdoosSe5h72V5XGXvt4pWlTRAjVRL2Lsg9Ck8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=uZwb8s1RLLJtuSnU7R4s6cX0qRVbcHtQLzwE/4aTQRl9Pc1xNZMmdZ58tpYKSazfEv
	jJ59o/EClbNu5Qep98GRF62ecgl2oNVJbtRCa7TypOso3tGgLejawyoLEnT69DtKyAy3
	PbR4GBu9hGwl5oqStuBsfqLjjICQ+vNHsdSHQ=
MIME-Version: 1.0
Received: by 10.142.6.20 with SMTP id 20mr1189919wff.262.1260364027700; Wed, 
	09 Dec 2009 05:07:07 -0800 (PST)
In-Reply-To: <1NILvO-1xiLAG0@fwd04.aul.t-online.de>
References: <4116f8730912090308r10531d96o62518575120dbcd8@mail.gmail.com>
	<1NILvO-1xiLAG0@fwd04.aul.t-online.de>
Date: Thu, 10 Dec 2009 00:07:07 +1100
Message-ID: <4116f8730912090507v647ed1c4t5aea64119cd74a2e@mail.gmail.com>
From: Nando <nando4eva@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00504502b22e28a655047a4b5eb6
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Easy grub2 installation for non Linux (Windows) systems?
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
X-List-Received-Date: Wed, 09 Dec 2009 13:07:15 -0000

--00504502b22e28a655047a4b5eb6
Content-Type: text/plain; charset=ISO-8859-1

Hi Christian,

Thank you. I'll keep an eye open for the 1.97 Cygwin package.

Regards,
Nando

On Wed, Dec 9, 2009 at 11:45 PM, Christian Franke <
Christian.Franke@t-online.de> wrote:

> Nando wrote:
> > For non Linux users, it is possible to load the grub2 package and
> > modules on an ntfs filesystem? ...
> >
>
> Yes, GRUB 1.97 builds and runs out-of-the-box on Cygwin.
> (Note: requires previous binutils-20080624-2 due to a regression in ld
> from binutils-2.19.51-1)
>
> 1.96 is available as a Cygwin package, 1.97 will be provided when
> binutils regression is fixed.
>
> --
> Regards,
> Christian Franke
>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--00504502b22e28a655047a4b5eb6
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi Christian,<br><br>Thank you. I&#39;ll keep an eye open for the 1.97 Cygw=
in package.<br><br>Regards,<br>Nando<br><br><div class=3D"gmail_quote">On W=
ed, Dec 9, 2009 at 11:45 PM, Christian Franke <span dir=3D"ltr">&lt;<a href=
=3D"mailto:Christian.Franke@t-online.de" target=3D"_blank">Christian.Franke=
@t-online.de</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div>Nando wrote:<br>
&gt; For non Linux users, it is possible to load the grub2 package and<br>
</div>&gt; modules on an ntfs filesystem? ...<br>
&gt;<br>
<br>
Yes, GRUB 1.97 builds and runs out-of-the-box on Cygwin.<br>
(Note: requires previous binutils-20080624-2 due to a regression in ld<br>
from binutils-2.19.51-1)<br>
<br>
1.96 is available as a Cygwin package, 1.97 will be provided when<br>
binutils regression is fixed.<br>
<br>
--<br>
Regards,<br>
Christian Franke<br>
<br>
<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--00504502b22e28a655047a4b5eb6--


