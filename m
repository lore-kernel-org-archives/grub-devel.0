Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZIeb-0003gi-Gm
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 08:41:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40431)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZIeY-0003g6-EA
	for grub-devel@gnu.org; Fri, 26 Feb 2016 08:41:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZIeW-0003T9-Tv
	for grub-devel@gnu.org; Fri, 26 Feb 2016 08:41:54 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:37856)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZIeW-0003T5-JU
	for grub-devel@gnu.org; Fri, 26 Feb 2016 08:41:52 -0500
Received: by mail-wm0-x22c.google.com with SMTP id g62so70699881wme.0
	for <grub-devel@gnu.org>; Fri, 26 Feb 2016 05:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=Yy8PKCtTYQOP4Wrz6lxKfyvbnXHrLkFe1Aor0DXO8nw=;
	b=cciwCBM9FQxGbFhMeqveRnbE0L3YoVPaH23XZ3AWLNae1OVJ21IqOR9Xa4VaHvl6lB
	fUpoRgHGdkxlyyIrQ3f9q6d33xR2YesY8cIT+QnBXXAkAlDKNXibrcfwsih7SoF5W1wn
	zIpN5bYFY7cM1bUcvpaplwOBaxnRDwUGHrNILK0O2mHH2frmYwYO2+wZvIkZQTyAxU5L
	S93Ae0v0kGpzeTMSmxIA3QnhRRztQwPvhHxiXsjbPdq69tUGgh3prNs5EfS6bgMpgN6N
	vJAIhljkSkXaINXIRqXT+3PEL1KERUuj7iqRuox6bddkFEJDMt2zKr4U7UcqqBTUtm7S
	0N3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=Yy8PKCtTYQOP4Wrz6lxKfyvbnXHrLkFe1Aor0DXO8nw=;
	b=KAnxMe4bAFZqhz4ZgZrolbpr+j8KQhjuH2gnL0NWSKxWGiUVjB4gLHl1KoutBXhfEn
	/XoijiQjnwRmoMuL0F8FzPIRAPCCLxtYec0OH1JQ9QNY5ydwk1pEO4hyyBX13Ux4WEIV
	GGQ+jF42q8qhChOA9icHAVBSDkvstIgh5b7di7dlvBXSvZ2juTvGAxRmTXFk6hQQ9xJD
	oJ9hjq6XGkX5rYLR4ehRCLXLQqt+mnUxgmmPCRNB/5SpBKYV07eyJf57L175TIXR98S9
	sJUu+Sf/ZGdjPTbw6cCWwMv14bp8efVOvvzMT5M+Yd8eJAO5IGc3M7Juo33wHSMaGhm2
	A9mQ==
X-Gm-Message-State: AD7BkJIl7KEA5S4Jq+WiD4cFrwKwByZeRjt5Kb4BIK0z0G3r+MKxzmpNralkpkvAFIqsfUUbPJhLqBZ+sHLzlg==
X-Received: by 10.28.227.134 with SMTP id a128mr3477001wmh.67.1456494111670;
	Fri, 26 Feb 2016 05:41:51 -0800 (PST)
MIME-Version: 1.0
References: <1454691380-8296-1-git-send-email-arvidjaar@gmail.com>
	<56BDEC31.30409@gmail.com>
	<CAA91j0W7ADgXRpc=1FC-ibR3a6uGfLCSnjWMJNA-Z4sF9aVOoQ@mail.gmail.com>
	<56BDF101.80003@gmail.com> <56BEC202.2010100@gmail.com>
In-Reply-To: <56BEC202.2010100@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 26 Feb 2016 13:41:42 +0000
Message-ID: <CAEaD8JMtmBUZ6q54bBXKtYJM1rkkCH1quhce+jo-SiBYt0GJFA@mail.gmail.com>
Subject: Re: [PATCH] efidisk: prevent errors from diskfilter scan of removable
	drives
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114b1cd024c7e0052cac7663
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22c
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
X-List-Received-Date: Fri, 26 Feb 2016 13:41:55 -0000

--001a114b1cd024c7e0052cac7663
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead

Le sam. 13 f=C3=A9vr. 2016 06:41, Andrei Borzenkov <arvidjaar@gmail.com> a
=C3=A9crit :

> 12.02.2016 17:49, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
> > On 12.02.2016 15:38, Andrei Borzenkov wrote:
> >> On Fri, Feb 12, 2016 at 5:29 PM, Vladimir '=CF=86-coder/phcoder' Serbi=
nenko
> >> <phcoder@gmail.com> wrote:
> >>> On 05.02.2016 17:56, Andrei Borzenkov wrote:
> >>>> Map EFI_NO_MEDIA to GRUB_ERR_OUT_OF_RANGE that is ignored by
> diskfilter. This
> >>>> actually matches pretty close (we obviously attempt to read outside
> of media)
> >>>> and avoids adding more error codes.
> >>>>
> >>>> This affects only internally initiated scans. If read/write from
> removable is
> >>>> explicitly requested, we still return an error and text explanation
> is more
> >>>> clear for user than generic error.
> >>>>
> >>>> Reported and tested by Andreas Loew <Andreas.Loew@gmx.net>
> >>>>
> >>> I feel like we should be fixing diskfilter. Consider another case: de=
ad
> >>> disk dangling on cable and returning mostly I/O errors
> >>
> >> Could you explain what do you mean? Removable media detection remains
> >> valid case and cannot be solved without low level driver cooperation
> >> anyway. If you mean some ratelimiting, this probably has to go into
> >> core, not in diskfilter, but it looks orthogonal to this patch.
> >>
> > I mean what if we have a legitimately bad disk unrelated to any
> > diskfilter VGs. If diskfilter is unable to read from it, it should stil=
l
> > be able to assemble VGs and skip failed disk
>
>
> There is probably misunderstanding. There is no problem assembling VGs;
> diskfilter prints error and continues. The purpose of this patch is to
> suppress error print when there is no error (media not present is not an
> error when we scan for diskfilter devices).
>
> This was not as cosmetic because on boot from within menu it would stop
> telling user to press any key if there are removable devices.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114b1cd024c7e0052cac7663
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le sam. 13 f=C3=
=A9vr. 2016 06:41, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.c=
om">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">12.02.2016 17:49, Vladimir &#39;=CF=86-coder/phcoder&#39; =
Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; On 12.02.2016 15:38, Andrei Borzenkov wrote:<br>
&gt;&gt; On Fri, Feb 12, 2016 at 5:29 PM, Vladimir &#39;=CF=86-coder/phcode=
r&#39; Serbinenko<br>
&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder=
@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt; On 05.02.2016 17:56, Andrei Borzenkov wrote:<br>
&gt;&gt;&gt;&gt; Map EFI_NO_MEDIA to GRUB_ERR_OUT_OF_RANGE that is ignored =
by diskfilter. This<br>
&gt;&gt;&gt;&gt; actually matches pretty close (we obviously attempt to rea=
d outside of media)<br>
&gt;&gt;&gt;&gt; and avoids adding more error codes.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; This affects only internally initiated scans. If read/writ=
e from removable is<br>
&gt;&gt;&gt;&gt; explicitly requested, we still return an error and text ex=
planation is more<br>
&gt;&gt;&gt;&gt; clear for user than generic error.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Reported and tested by Andreas Loew &lt;<a href=3D"mailto:=
Andreas.Loew@gmx.net" target=3D"_blank">Andreas.Loew@gmx.net</a>&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt; I feel like we should be fixing diskfilter. Consider another c=
ase: dead<br>
&gt;&gt;&gt; disk dangling on cable and returning mostly I/O errors<br>
&gt;&gt;<br>
&gt;&gt; Could you explain what do you mean? Removable media detection rema=
ins<br>
&gt;&gt; valid case and cannot be solved without low level driver cooperati=
on<br>
&gt;&gt; anyway. If you mean some ratelimiting, this probably has to go int=
o<br>
&gt;&gt; core, not in diskfilter, but it looks orthogonal to this patch.<br=
>
&gt;&gt;<br>
&gt; I mean what if we have a legitimately bad disk unrelated to any<br>
&gt; diskfilter VGs. If diskfilter is unable to read from it, it should sti=
ll<br>
&gt; be able to assemble VGs and skip failed disk<br>
<br>
<br>
There is probably misunderstanding. There is no problem assembling VGs;<br>
diskfilter prints error and continues. The purpose of this patch is to<br>
suppress error print when there is no error (media not present is not an<br=
>
error when we scan for diskfilter devices).<br>
<br>
This was not as cosmetic because on boot from within menu it would stop<br>
telling user to press any key if there are removable devices.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114b1cd024c7e0052cac7663--

