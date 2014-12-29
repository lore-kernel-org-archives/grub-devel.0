Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Y5Tq0-0003BR-2N
	for mharc-grub-devel@gnu.org; Mon, 29 Dec 2014 01:29:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46635)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1Y5Tpx-0003BK-J8
	for grub-devel@gnu.org; Mon, 29 Dec 2014 01:29:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1Y5Tpv-00065j-Uu
	for grub-devel@gnu.org; Mon, 29 Dec 2014 01:29:53 -0500
Received: from mail-ig0-x236.google.com ([2607:f8b0:4001:c05::236]:51218)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1Y5Tpv-00065U-OK
	for grub-devel@gnu.org; Mon, 29 Dec 2014 01:29:51 -0500
Received: by mail-ig0-f182.google.com with SMTP id hn15so10960427igb.9
	for <grub-devel@gnu.org>; Sun, 28 Dec 2014 22:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=RsB0lIhVMa4QoJ91DcIrHB67ONLDT85DY4iUIK2LGdg=;
	b=WURhxcJ7uyNPWJMrdwR6stIXoheEwaf5glnEdDs4Eww4TNbvChvPJ8CReWLiUrPf3C
	62EGUjY+3wKW5UGQhPU2ahFUGJCJBsl5iizLeUuPsBGUH/APv3AA1C33iZn6L4oCjF3D
	GSnFiQY6QC4vUwOvfF4YlwPNjRfnGTkqARrcpMM/jVMVKjFXHEmEV5xbeTrklnSzhfoJ
	IedLlfE9FFjTNP8LvSNQnUyTD/rlZU4RouyBimgjG6IwLgJdQNKyTXc6RJOFcOlKkzKr
	RH2D7ZuxaThi0t0Sea4vz2PbT7NdTYMs4l1slfHEYWSwCQ0AWyuT4H1nQzGxRgXLER3N
	5+ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=RsB0lIhVMa4QoJ91DcIrHB67ONLDT85DY4iUIK2LGdg=;
	b=OuuTvaT5VewVmlS6Ra3NLKA0jATFb3DfTugI/Q1f6LsgapbCvoa106dbu+at0b0thE
	83wLsoTc0N7LeoRN2V5d+CCt6WcKuxN2gR7IDNu5buOYMoe0MJs78dj0a4zM7VCF5cQB
	ttodUK3Yvq5F758j5+/gVTDjyJqv8njQMaG7AFbub/iTCPGO2sEGXIiNtuQlb5DpWgGG
	SfOxwbWehNdfySv92ph6krwMNI1QXU8AHqBmtNf2rxeuPWiL6I3s6DJUp0TOGqG6/QuD
	Wo+Ue8TrDLT5FKfwkD/nYkWlJLFEY/lO7G52sRvvXg/DPXodwTtFDy3YsZ4veVguxyyn
	J1kw==
X-Gm-Message-State: ALoCoQk9WFVdzJwxYX0f1FpnLP5EvORPnhEQcZpPA+X3+3P3T5gEGaeBrvBAYzoLZ40fLE7cAmbE
MIME-Version: 1.0
X-Received: by 10.42.44.197 with SMTP id c5mr12086263icf.35.1419834590468;
	Sun, 28 Dec 2014 22:29:50 -0800 (PST)
Received: by 10.64.32.132 with HTTP; Sun, 28 Dec 2014 22:29:50 -0800 (PST)
In-Reply-To: <CAAXZBWL+MekO+4VoFHiDDseKGxefpwdPd=Wdyn=Ath6peNbBsg@mail.gmail.com>
References: <CAAXZBWL+MekO+4VoFHiDDseKGxefpwdPd=Wdyn=Ath6peNbBsg@mail.gmail.com>
Date: Sun, 28 Dec 2014 22:29:50 -0800
Message-ID: <CADtfRCWfOPbuFv69Dmj=G86Tauaa3z6CwhO+J3oLm8HpyXuVkg@mail.gmail.com>
Subject: Re: Deterministic grub-mkimage
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec51968cf67d359050b5500ef
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::236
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
X-List-Received-Date: Mon, 29 Dec 2014 06:29:55 -0000

--bcaec51968cf67d359050b5500ef
Content-Type: text/plain; charset=UTF-8

On Sun, Dec 28, 2014 at 3:24 AM, Andrew Clausen <andrew.p.clausen@gmail.com>
wrote:

> Hi all,
>
> Deterministic software builds are helpful for spotting and preventing
> malicious modifications such as inserting back-doors.
>

Agree.


> At the moment, grub builds are mostly deterministic.  However,
> grub-mkimage does not deterministically build EFI binaries.  This is
> because the PE/COFF headers include timestamps.  This is a widespread
> problem in the Windows world -- see for example a discussion of
> deterministically building TrueCrypt. [1]
>
> One solution would be to:
>  * build deterministically by default by using a constant timestamp, and
>

I think doing this by default would be a poor choice, as most of the time
during development it is very useful to easily identify which version /
build / experiment / etc is in use.

 * add a --with-timestamps option (disabled by default), which would
> enable honest timestamps.
>
> What do you think?  Are you accepting patches?
>
>
The availability of a flag to explicitly set a specific timestamp for the
purpose of reproducing a build, seems sane to me. I don't think I would
enable it by default.

/$0.02
-Jon




> Cheers,
> Andrew
>
> [1]
> https://madiba.encs.concordia.ca/~x_decarn/truecrypt-binaries-analysis/
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--bcaec51968cf67d359050b5500ef
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On S=
un, Dec 28, 2014 at 3:24 AM, Andrew Clausen <span dir=3D"ltr">&lt;<a href=
=3D"mailto:andrew.p.clausen@gmail.com" target=3D"_blank">andrew.p.clausen@g=
mail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-color:rgb(20=
4,204,204);border-left-style:solid;padding-left:1ex">Hi all,<br>
<br>
Deterministic software builds are helpful for spotting and preventing<br>
malicious modifications such as inserting back-doors.<br></blockquote><div>=
<br></div><div>Agree.</div><div>=C2=A0</div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-colo=
r:rgb(204,204,204);border-left-style:solid;padding-left:1ex">
At the moment, grub builds are mostly deterministic.=C2=A0 However,<br>
grub-mkimage does not deterministically build EFI binaries.=C2=A0 This is<b=
r>
because the PE/COFF headers include timestamps.=C2=A0 This is a widespread<=
br>
problem in the Windows world -- see for example a discussion of<br>
deterministically building TrueCrypt. [1]<br>
<br>
One solution would be to:<br>
=C2=A0* build deterministically by default by using a constant timestamp, a=
nd<br></blockquote><div><br></div><div>I think doing this by default would =
be a poor choice, as most of the time during development it is very useful =
to easily identify which version / build / experiment / etc is in use.</div=
><div><br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-le=
ft-style:solid;padding-left:1ex">
=C2=A0* add a --with-timestamps option (disabled by default), which would<b=
r>
enable honest timestamps.<br>
<br>
What do you think?=C2=A0 Are you accepting patches?<br>
<br></blockquote><div><br></div><div>The availability of a flag to explicit=
ly set a specific timestamp for the purpose of reproducing a build, seems s=
ane to me. I don&#39;t think I would enable it by default.<br></div><div><b=
r></div><div>/$0.02<br></div><div>-Jon</div><div><br></div><div><br></div><=
div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-le=
ft-style:solid;padding-left:1ex">
Cheers,<br>
Andrew<br>
<br>
[1] <a href=3D"https://madiba.encs.concordia.ca/~x_decarn/truecrypt-binarie=
s-analysis/" target=3D"_blank">https://madiba.encs.concordia.ca/~x_decarn/t=
ruecrypt-binaries-analysis/</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br></div></div>

--bcaec51968cf67d359050b5500ef--

