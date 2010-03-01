Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NmAQZ-0003L5-8Z
	for mharc-grub-devel@gnu.org; Mon, 01 Mar 2010 13:33:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NmAQY-0003K5-8E
	for grub-devel@gnu.org; Mon, 01 Mar 2010 13:33:10 -0500
Received: from [140.186.70.92] (port=45461 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NmAQX-0003JI-GZ
	for grub-devel@gnu.org; Mon, 01 Mar 2010 13:33:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <nando4eva@gmail.com>) id 1NmAQW-0005Rs-CC
	for grub-devel@gnu.org; Mon, 01 Mar 2010 13:33:09 -0500
Received: from mail-yw0-f172.google.com ([209.85.211.172]:43377)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <nando4eva@gmail.com>) id 1NmAQW-0005RV-85
	for grub-devel@gnu.org; Mon, 01 Mar 2010 13:33:08 -0500
Received: by ywh2 with SMTP id 2so1500349ywh.24
	for <grub-devel@gnu.org>; Mon, 01 Mar 2010 10:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=va790tF7ER6AqDW944UyWXelDJaQtkJiCH85JKFOksI=;
	b=B9/FfV+mw5YjFYkL3AEGrp74ropEEXwOqqV9M+au25D1rkZ1cvvbY00idj+2A0iFXU
	LESnCyqsyuBN5HW9RPfuZUWq/MXPfR2GiHmhDS2fv5vyef/jV8w7ISKrpl9AFHpTB8a2
	gf2k8exgH20nocO2EqueB0QrZ/LVsHxqVEHKU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=abaxWBtpN1xL1A6GkBwH+9I6hP+NXW7AVvFvtQ4iMYdz2S4UOm+pulR6iPyRYkFioI
	kDCHMk9JgyktSmwL0M5uYx6chmoU8keS2EH+ZVQdbiACnGP9378OztddzXKfEiB7fhad
	KrTNOVM8nGZdyrkq18FNg8vnwENQV53f2VaJk=
MIME-Version: 1.0
Received: by 10.101.184.7 with SMTP id l7mr4314730anp.125.1267468387052; Mon, 
	01 Mar 2010 10:33:07 -0800 (PST)
In-Reply-To: <4B8C021D.2010505@gmail.com>
References: <4B8C021D.2010505@gmail.com>
Date: Tue, 2 Mar 2010 05:33:06 +1100
Message-ID: <4116f8731003011033v5a4b521xabd356e699609b69@mail.gmail.com>
From: Nando <nando4eva@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636988b17f96dd10480c17af5
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: New maintainer. 1.98 release.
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
X-List-Received-Date: Mon, 01 Mar 2010 18:33:10 -0000

--001636988b17f96dd10480c17af5
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Hi Vlad,

Have the  'setpci' and "hdparm -X udma5" (set IDE transfer mode) been taken
out of patch status and incorporated for release in 1.98? setpci in
particularly will be very welcome for various PCI fixups.

Regards,
Nando

2010/3/2 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>

> Hello, all. First of all I would like to announce that I was appointed
> as a co-maintainer of GRUB.
> I will release 1.98 in 24 hours. Feel free to update NEWS before then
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

--001636988b17f96dd10480c17af5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Vlad,<br><br>Have the=C2=A0 &#39;setpci&#39; and &quot;hdparm -X udma5&q=
uot; (set IDE transfer mode) been taken out of patch status and incorporate=
d for release in 1.98? setpci in particularly will be very welcome for vari=
ous PCI fixups.<br>
<br>Regards,<br>Nando<br><br><div class=3D"gmail_quote">2010/3/2 Vladimir &=
#39;=CF=86-coder/phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"m=
ailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span><br><blockquote cl=
ass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); mar=
gin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Hello, all. First of all I would like to announce that I was appointed<br>
as a co-maintainer of GRUB.<br>
I will release 1.98 in 24 hours. Feel free to update NEWS before then<br>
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

--001636988b17f96dd10480c17af5--


