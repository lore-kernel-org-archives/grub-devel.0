Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WDqPF-0001W6-8O
	for mharc-grub-devel@gnu.org; Thu, 13 Feb 2014 02:08:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44673)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WDqPC-0001VB-PU
	for grub-devel@gnu.org; Thu, 13 Feb 2014 02:08:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WDqPA-0001YN-Tj
	for grub-devel@gnu.org; Thu, 13 Feb 2014 02:08:18 -0500
Received: from mail-yk0-x229.google.com ([2607:f8b0:4002:c07::229]:35606)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WDqPA-0001YJ-PQ
	for grub-devel@gnu.org; Thu, 13 Feb 2014 02:08:16 -0500
Received: by mail-yk0-f169.google.com with SMTP id 142so18205233ykq.0
	for <grub-devel@gnu.org>; Wed, 12 Feb 2014 23:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=5gMllXalQbY6/htizyveAzfFDVYb2vRTe+qCFM+Tmpw=;
	b=Q+FJKTpysm1EbHY3Z8t1BNh85IFe9IxMNA7JxsMiHEoQ24fly+gWUFjKAb45Qerjz6
	3VNZRfxaOzCtRhVciZUGqSJL/T5Ok9cIpEJvYTI0V2/LCnWNhaHlLuhfyFtfu+ENBxEX
	pYWZJXZSO0KQ4Yd12OF0Oh3MSsNy21tC8/sDxOO8dcI1D9yO28qdb8Yoah9q0SZ8/g/N
	qPtt5CxuZE4AEMrQyiOEgvOtp6qMaS1mSfZgMk6ZZoxXYXgLi0FSCqmAImA0hs4RJia3
	EILWMntWbhyGOP98320J7vmEgeMOckipap0vIIu9UgTthdwUQ2p34S3yVoxjKUZ5Q0KQ
	xxOw==
MIME-Version: 1.0
X-Received: by 10.236.93.7 with SMTP id k7mr10082yhf.122.1392275296348; Wed,
	12 Feb 2014 23:08:16 -0800 (PST)
Received: by 10.170.153.213 with HTTP; Wed, 12 Feb 2014 23:08:16 -0800 (PST)
Received: by 10.170.153.213 with HTTP; Wed, 12 Feb 2014 23:08:16 -0800 (PST)
In-Reply-To: <52FC6D66.7000902@gmail.com>
References: <1392245158.4489.180.camel@mattotaupa> <52FC6D66.7000902@gmail.com>
Date: Thu, 13 Feb 2014 08:08:16 +0100
Message-ID: <CAEaD8JMoQr9--afm3r=qO=8CVFQQ7EC1qL5WydD_bi1iqjzt1w@mail.gmail.com>
Subject: Re: Drive not always detected with coreboot and GRUB 2 payload
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=20cf301b5f6f77efa704f2445aec
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::229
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
X-List-Received-Date: Thu, 13 Feb 2014 07:08:19 -0000

--20cf301b5f6f77efa704f2445aec
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

I'll need your lspci -vvnnxxx
On Feb 13, 2014 7:59 AM, "Vladimir '=F6-coder/phcoder' Serbinenko" <
phcoder@gmail.com> wrote:

> On 12.02.2014 23:45, Paul Menzel wrote:
> > Dear GRUB folks,
> >
> >
> > using the Asus M2V-MX SE with coreboot and GRUB 2 as payload, sometimes
> > the attached hard drive is not detected. I was not able to figure out
> > what the reason is, I just know that I did not experience that problem
> > using SeaBIOS as a payload.
> >
> From dmesg it looks like special driver (sata_via) is used for this. No
> idea why it wasn't a problem for SeaBIOS.
> > The drive is connecting using the SATA interface but the board does not
> > support AHCI.
> >
> > On the GRUB command line interface, entering `ls` the drive is not
> > shown.
> >
> > Please find the coreboot log of a boot where the drive was not detected
> > attached.
> >
> >
> > Thanks,
> >
> > Paul
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>

--20cf301b5f6f77efa704f2445aec
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<p>I&#39;ll need your lspci -vvnnxxx</p>
<div class=3D"gmail_quote">On Feb 13, 2014 7:59 AM, &quot;Vladimir &#39;=F6=
-coder/phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mailto:phcoder@gmail.co=
m">phcoder@gmail.com</a>&gt; wrote:<br type=3D"attribution"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
On 12.02.2014 23:45, Paul Menzel wrote:<br>
&gt; Dear GRUB folks,<br>
&gt;<br>
&gt;<br>
&gt; using the Asus M2V-MX SE with coreboot and GRUB 2 as payload, sometime=
s<br>
&gt; the attached hard drive is not detected. I was not able to figure out<=
br>
&gt; what the reason is, I just know that I did not experience that problem=
<br>
&gt; using SeaBIOS as a payload.<br>
&gt;<br>
From dmesg it looks like special driver (sata_via) is used for this. No<br>
idea why it wasn&#39;t a problem for SeaBIOS.<br>
&gt; The drive is connecting using the SATA interface but the board does no=
t<br>
&gt; support AHCI.<br>
&gt;<br>
&gt; On the GRUB command line interface, entering `ls` the drive is not<br>
&gt; shown.<br>
&gt;<br>
&gt; Please find the coreboot log of a boot where the drive was not detecte=
d<br>
&gt; attached.<br>
&gt;<br>
&gt;<br>
&gt; Thanks,<br>
&gt;<br>
&gt; Paul<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
</blockquote></div>

--20cf301b5f6f77efa704f2445aec--

