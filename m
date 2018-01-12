Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eZtp0-0007lh-D2
	for mharc-grub-devel@gnu.org; Fri, 12 Jan 2018 02:32:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36904)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1eZtox-0007jv-LT
	for grub-devel@gnu.org; Fri, 12 Jan 2018 02:32:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1eZtow-0002My-Hv
	for grub-devel@gnu.org; Fri, 12 Jan 2018 02:32:11 -0500
Received: from mail-io0-x235.google.com ([2607:f8b0:4001:c06::235]:33426)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <michel.hermier@gmail.com>)
	id 1eZtow-0002Mg-CO
	for grub-devel@gnu.org; Fri, 12 Jan 2018 02:32:10 -0500
Received: by mail-io0-x235.google.com with SMTP id t63so4853947iod.0
	for <grub-devel@gnu.org>; Thu, 11 Jan 2018 23:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=8/UCn4OKltytUOrk4nhHWRrG7kIufThxGlNseRSyRMo=;
	b=k/TSG/Y7/gvZCyW/9gJFfrOGh7HESLmDt/FC0O7YiGrQdh0C0kcdrdMHPlXX1ADtm1
	y8U68yzwt6bu5iorpH38X8iduzz6e006l41Zj6FCXLQE9gZgE3cY6z21fAfnS+KkbcRD
	1LsPiDJuZqstg2cyDBKcJoxQia3mnl7SthFguwkkAw0/oKDS6EC9io6ykvvv+N2ufQV1
	Pg2qBlSFX6AqzvW5oZlfGwIBBPDGHLfpESq7C8fj3GnEaGUwedK57NfsaerzrEiP6FQP
	yU68RdewWdq6LFJI4HLfNURzo+eu16uPf2K5Sh6T3iH2dqOCoR6gRW2jBj2tVUr/t20p
	qaGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=8/UCn4OKltytUOrk4nhHWRrG7kIufThxGlNseRSyRMo=;
	b=QpGQDoYaw6mhKlewgP/MOILxaNYU9NVRpBg9lRwhsvzxuq/lZAOwqk/IkdQyzH4ekG
	B1nBbvfI0RIDlcUZAEQTBrYUF77nE0Av7YYzcUUYPdmVcgTr9lRiV93xwlMdPYGzjvBt
	nMQq+3KI9VloPYZINRYv+UpzPs5PScdD1IaWq/NAM9clL5rHlffoJPD/QYE43coWDWg+
	bxrkq7yxBCjMSUIv/q5ktQthtHH8Z6YOMl2laKjSnDDI82708GTQy8ZBn+5WzTaNZDIk
	fsOto4L4xD4izrN/Da1Hn7DTqaOIqYUF61XKqZtz6a7Z72tfUU/16TYHBjsYiG7nHsaX
	xuRQ==
X-Gm-Message-State: AKwxytfaSCfa8n/vU2a5lznpnbLQN8+CUoBjgPhkMyfw+sZrGHo3FtpB
	bOEr6y8udtkBo7Sk1B1DfmY7beCoaeHpY4z6Oq8=
X-Google-Smtp-Source: ACJfBovVeOLmnfNg75Yv+r+yyNYlhqc749u1oxCXvcVl4zpcKCDXIeSOwCxB5toCmK+l96mPDTMoUFRxQoQXULjhCmI=
X-Received: by 10.107.162.78 with SMTP id l75mr7688416ioe.275.1515742328888;
	Thu, 11 Jan 2018 23:32:08 -0800 (PST)
MIME-Version: 1.0
Received: by 10.2.35.14 with HTTP; Thu, 11 Jan 2018 23:32:08 -0800 (PST)
Received: by 10.2.35.14 with HTTP; Thu, 11 Jan 2018 23:32:08 -0800 (PST)
In-Reply-To: <alpine.LNX.2.20.1801110817070.501@bruno>
References: <alpine.LNX.2.20.1801110817070.501@bruno>
From: Michel Hermier <michel.hermier@gmail.com>
Date: Fri, 12 Jan 2018 08:32:08 +0100
Message-ID: <CAAZ5spB9kpybKVeUovzH4+78WUFKs5Bi7nc3ORhSG+rEPHsBzg@mail.gmail.com>
Subject: Re: Can't read md0 with grub
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a11c01a7415a19105628f4324"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::235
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
X-List-Received-Date: Fri, 12 Jan 2018 07:32:12 -0000

--001a11c01a7415a19105628f4324
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

First idea check that your grub.cfg was updated. Pointing to older kernel
really looks like it was not updated.

Le 11 janv. 2018 4:18 PM, "Joseph Parmelee" <jparmele@bruno> a =C3=A9crit :

Good morning:

I have been using a raid1 array (version 09) with grub for several years.
My grub.cfg file loads module mdraid09.mod which seems to work.  Suddenly
grub cannot see /boot/vmlimuz-4.14.11 or /boot/vmlinuz-4.14.12 and always
loads /boot/vmlinuz-4.14.10 at boot even though /boot/vmlinuz is a soft
link to newer kernels.  What is wrong.  Thanks in advance for any help.

Yours,

Joseph W. Parmelee
jparmele@wildbear.com


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11c01a7415a19105628f4324
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>First idea check that your grub.cfg was updated. Poi=
nting to older kernel really looks like it was not updated.<br><div class=
=3D"gmail_extra"><br><div class=3D"gmail_quote">Le=C2=A011 janv. 2018 4:18 =
PM, &quot;Joseph Parmelee&quot; &lt;jparmele@bruno&gt; a =C3=A9crit=C2=A0:<=
br type=3D"attribution"><blockquote class=3D"quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">Good morning:<br>
<br>
I have been using a raid1 array (version 09) with grub for several years. M=
y grub.cfg file loads module mdraid09.mod which seems to work.=C2=A0 Sudden=
ly grub cannot see /boot/vmlimuz-4.14.11 or /boot/vmlinuz-4.14.12 and alway=
s loads /boot/vmlinuz-4.14.10 at boot even though /boot/vmlinuz is a soft l=
ink to newer kernels.=C2=A0 What is wrong.=C2=A0 Thanks in advance for any =
help.<br>
<br>
Yours,<br>
<br>
Joseph W. Parmelee<br>
<a href=3D"mailto:jparmele@wildbear.com" target=3D"_blank">jparmele@wildbea=
r.com</a><br>
<br>
<br>
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</blockquote></div><br></div></div></div>

--001a11c01a7415a19105628f4324--

