Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NPUby-0005cS-OA
	for mharc-grub-devel@gnu.org; Tue, 29 Dec 2009 00:27:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NPUbx-0005cL-CD
	for grub-devel@gnu.org; Tue, 29 Dec 2009 00:27:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NPUbt-0005bt-Kg
	for grub-devel@gnu.org; Tue, 29 Dec 2009 00:27:13 -0500
Received: from [199.232.76.173] (port=49008 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NPUbt-0005bq-FP
	for grub-devel@gnu.org; Tue, 29 Dec 2009 00:27:09 -0500
Received: from mail-yw0-f177.google.com ([209.85.211.177]:42887)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bbenson@gmail.com>) id 1NPUbt-0006fn-Jt
	for grub-devel@gnu.org; Tue, 29 Dec 2009 00:27:09 -0500
Received: by ywh7 with SMTP id 7so1174684ywh.24
	for <grub-devel@gnu.org>; Mon, 28 Dec 2009 21:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=b0fc0JIDKFf0Pd6ouVJ/B3uYBgBlAMuzP1qL+EBQVs8=;
	b=Ggev5WTaBJN+8FAwHhcPcCnaSp716cD0jVYm0XpsafkS9dJCXbOqQFIzteDFoU4qRA
	WSQA2BwaPJF44r95eeMS6cpYdsu8cDeFWMcoq/eKL8zsYQdFyMxpTCtSgrI6mZYzdElI
	ViYG20fGE3zDRUCWj6RHTxxwaf4we8Qsy/z8E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=hzC/KCIjVG11WH3K9h0a0uOwvNPg61m2BFF7HK/S7tX4bTVVvXvNFqVt4jSM9KJysy
	07ed8M4L2y1rcgtTtym16ilcqg6b03o0318bUu0T9kDer7EXojxhmB/KwZ0Lg7fyk9Ka
	UJWlzTxCau65k4wWn++3MWgEJC/hxKwfF4flw=
MIME-Version: 1.0
Received: by 10.101.4.22 with SMTP id g22mr6072026ani.40.1262064427537; Mon, 
	28 Dec 2009 21:27:07 -0800 (PST)
In-Reply-To: <4B398DD5.3070804@gmail.com>
References: <4B157A71.5060402@gmail.com> <4B157B51.2060402@gmail.com>
	<4B1582CD.2020906@gmail.com> <4B159518.8060709@gmail.com>
	<4B15A877.1080604@gmail.com> <4B171489.4050009@gmail.com>
	<4B17A304.5000204@gmail.com>
	<ea1996ba0912282027t6e7aef96q8d4d00ebd58b9417@mail.gmail.com>
	<4B398DD5.3070804@gmail.com>
Date: Tue, 29 Dec 2009 00:27:07 -0500
Message-ID: <ea1996ba0912282127l17bc365di41958c22750d250@mail.gmail.com>
From: "Bruce O. Benson" <bbenson@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001636c92900e31663047bd74510
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.info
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
X-List-Received-Date: Tue, 29 Dec 2009 05:27:13 -0000

--001636c92900e31663047bd74510
Content-Type: text/plain; charset=ISO-8859-1

2009/12/29 Bruce Dubbs <bruce.dubbs@gmail.com>

> Bruce O. Benson wrote:
>
>  I have examined the hierarchy of the manual and it currently has the
>>>> structure below.  I also did some research and propose a different
>>>> layout, also shown below.
>>>>
>>>
>> The current layout of the grub2 manual is actually here:
>>
>> http://grub.enbug.org/Manual
>>
>
> From one Bruce to another:
>
> The content of bzr trunk/docs has a file, grub.texi.  Line 6 says:
>
>  @settitle GNU GRUB Manual @value{VERSION}
>
> The wiki is indeed helpful, but not the official GRUB Manual.  Both
> 'Manuals' are terribly incomplete.
>
>

Yes Bruce, I certainly stand corrected.  My post probably sounded more
presumptuous than helpful.

If I:
- ...merged the contents of both existing documents into a new one...
- ...that adhered to the outline you enumerated...
- ...assigned copyright to FSF...
- ...rendered in texi, html, and pdf.

...Would that be useful for someone to check in to trunk/docs?  I don't
wanna get deep into a piece of work like that if it's not wanted.


Yours,
Bruce
-- 
Bruce O. Benson, mailto:bbenson@gmail.com | http://www.tux.org
Donating spare CPU to science: Folding@home Team Debian (#2019)

--001636c92900e31663047bd74510
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">2009/12/29 Bruce Dubbs <span dir=3D"ltr"=
>&lt;<a href=3D"mailto:bruce.dubbs@gmail.com">bruce.dubbs@gmail.com</a>&gt;=
</span><br><blockquote class=3D"gmail_quote" style=3D"border-left: 1px soli=
d rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im">Bruce O. Benson wrote:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><blockquote class=
=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin=
: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
I have examined the hierarchy of the manual and it currently has the<br>
structure below. =A0I also did some research and propose a different<br>
layout, also shown below.<br>
</blockquote></blockquote>
<br>
The current layout of the grub2 manual is actually here:<br>
<br>
<a href=3D"http://grub.enbug.org/Manual" target=3D"_blank">http://grub.enbu=
g.org/Manual</a><br>
</blockquote>
<br></div>
From one Bruce to another:<br>
<br>
The content of bzr trunk/docs has a file, grub.texi. =A0Line 6 says:<br>
<br>
 =A0@settitle GNU GRUB Manual @value{VERSION}<br>
<br>
The wiki is indeed helpful, but not the official GRUB Manual. =A0Both &#39;=
Manuals&#39; are terribly incomplete.<br><font color=3D"#888888">=A0</font>=
<br></blockquote><div><br>Yes Bruce, I certainly stand corrected.=A0 My pos=
t probably sounded more presumptuous than helpful.<br>
<br>If I:<br>- ...merged the contents of both existing documents into a new=
 one...<br>- ...that adhered to the outline you enumerated...<br>- ...assig=
ned copyright to FSF...<br>- ...rendered in texi, html, and pdf.<br><br>
...Would that be useful for someone to check in to trunk/docs?=A0 I don&#39=
;t wanna get deep into a piece of work like that if it&#39;s not wanted.<br=
><br><br>Yours,<br clear=3D"all"></div></div>Bruce<br>-- <br>Bruce O. Benso=
n, mailto:<a href=3D"mailto:bbenson@gmail.com">bbenson@gmail.com</a> | <a h=
ref=3D"http://www.tux.org">http://www.tux.org</a><br>
Donating spare CPU to science: Folding@home Team Debian (#2019)<br><br>

--001636c92900e31663047bd74510--


