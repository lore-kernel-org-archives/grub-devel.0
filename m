Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dVdLj-0004sg-Fi
	for mharc-grub-devel@gnu.org; Thu, 13 Jul 2017 08:36:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40975)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dVdLg-0004qg-3H
	for grub-devel@gnu.org; Thu, 13 Jul 2017 08:36:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dVdLf-0001FO-7W
	for grub-devel@gnu.org; Thu, 13 Jul 2017 08:36:04 -0400
Received: from mail-yw0-x232.google.com ([2607:f8b0:4002:c05::232]:36055)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dVdLf-0001En-29
	for grub-devel@gnu.org; Thu, 13 Jul 2017 08:36:03 -0400
Received: by mail-yw0-x232.google.com with SMTP id a12so21794567ywh.3
	for <grub-devel@gnu.org>; Thu, 13 Jul 2017 05:36:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=tXiotdyX+31LcYAs3sbv51sPeqShkogLzsHPzKOYkqM=;
	b=QYEgApd9GI+J7acHcaAi7xdpsZbbFuEtZUQuMBAeXBpMpR9f52K2LDkuBEnsOdcezr
	y2bnsqqbASX5jtTMW75mB+3d4/ejjAEMrK4niV4astGhsdDN+mog0WXmHomINCn9CIXb
	+AnMd/ElQ3s5/6RR3UELJPCEylUKQNS6pwL5Bs+aSgDUDsAJgnU88yDu6P1NAraGrvTR
	6GfruMNH9Y2r4R4cakuSLYilCqGu7MMj/BCNu8fNTHj3lguM7LlEKFs40K55SsyQyaGi
	CtFFn/X9dgqzCUHtmYe2miu+lwoaffX2K36oe36mitxsi1/EwFRpoqvmdFjaqcFkjFTD
	OMxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=tXiotdyX+31LcYAs3sbv51sPeqShkogLzsHPzKOYkqM=;
	b=NwMYJwEwhHcH9YQko8B+iMMTFCGgIy3VyPnQPmBAkefUrg3BQsqtKsUuTpQ+FW0idw
	GmKuo9jlsdWXbg221njK0NT1kEBs1S8WxfVsvfwXlDR/OxakAp1WF0HDVJa2kfCU+d4x
	HkzT3XsOnVXlvmec6ff0HNTNiXTBhedZawHTx3AfgNXX7KdR65qR86y8XeBWheXICNd1
	zHu5ZbgeLKY41yPZeux+uMnZ3SPeoVNTXtqieVy8kuGPfZeKRzUvVfWnyyhG4q8Srd1D
	8hqzH/cOVCP/RD1UQzOAVuCowT/dSFGcxfwbBKrUBb1Pi0TBV3LDZJmCd3QUbGGJ1/8A
	VgAw==
X-Gm-Message-State: AIVw112AMpXbncKgpj6cKEmBKNye7H25StzLqrmnzbIWpTmewZCtzy4w
	WcuKQfjhksjjPP5Rytiv1HXMkYkV6oOf
X-Received: by 10.13.210.196 with SMTP id u187mr1752443ywd.218.1499949360440; 
	Thu, 13 Jul 2017 05:36:00 -0700 (PDT)
MIME-Version: 1.0
References: <6212f8b8-b380-2f1a-247d-f6338b032ea1@shaw.ca>
In-Reply-To: <6212f8b8-b380-2f1a-247d-f6338b032ea1@shaw.ca>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 13 Jul 2017 12:35:49 +0000
Message-ID: <CAEaD8JP4iVJUStN3=85H2wHBBvNM8aMWvjoFd=2-OTCgBLdrww@mail.gmail.com>
Subject: Re: Boot strap coded mostly in C
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a114daacecf83d20554322c28"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::232
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 13 Jul 2017 12:36:05 -0000

--001a114daacecf83d20554322c28
Content-Type: text/plain; charset="UTF-8"

On Thu, Jul 13, 2017, 09:32 Mr. Miyagi <r.miyagi@shaw.ca> wrote:

> Hello Everybody;
>
> I have just implemented a boot sector program and second stage program
> written almost entirely in C using the -Os option of GCC.  I am
> wondering if this is a good idea, and if so, if it would be practical to
> use for GRUB's bootstrap procedure. Please see the attached file for
> more information.
>
As described it doesn't sound any different from what GRUB does: it's
written in C as much as possible.

>
> Robin.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114daacecf83d20554322c28
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Jul 13, 2017, 0=
9:32 Mr. Miyagi &lt;<a href=3D"mailto:r.miyagi@shaw.ca">r.miyagi@shaw.ca</a=
>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hello Everybody;<br>
<br>
I have just implemented a boot sector program and second stage program<br>
written almost entirely in C using the -Os option of GCC.=C2=A0 I am<br>
wondering if this is a good idea, and if so, if it would be practical to<br=
>
use for GRUB&#39;s bootstrap procedure. Please see the attached file for<br=
>
more information.<br></blockquote></div><div>As described it doesn&#39;t so=
und any different from what GRUB does: it&#39;s written in C as much as pos=
sible.</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Robin.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114daacecf83d20554322c28--

