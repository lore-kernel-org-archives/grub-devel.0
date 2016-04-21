Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1atGPQ-0003f3-S5
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2016 11:20:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44265)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wmknapik@gmail.com>) id 1atGPK-0003XA-Sd
	for grub-devel@gnu.org; Thu, 21 Apr 2016 11:20:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wmknapik@gmail.com>) id 1atGPJ-0003RG-Up
	for grub-devel@gnu.org; Thu, 21 Apr 2016 11:20:42 -0400
Received: from mail-lb0-x22a.google.com ([2a00:1450:4010:c04::22a]:35033)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wmknapik@gmail.com>) id 1atGPJ-0003QR-71
	for grub-devel@gnu.org; Thu, 21 Apr 2016 11:20:41 -0400
Received: by mail-lb0-x22a.google.com with SMTP id os9so28906757lbb.2
	for <grub-devel@gnu.org>; Thu, 21 Apr 2016 08:20:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=MIfJoRXDNJDR5QpFhHIQTHstoWOW4Y7yo6Cm5oQh9eA=;
	b=ZQeJ0ybQZ2Mc4Ut753jkIopLaDvyceWNTvBpANM2PC5X+pcy4ybwhvzhjiZArzcSKS
	SaOWrKQo9O3CFWB+8gEsxMwrUPGlC5x9+AjWNwa904dYdvUJ39uHYO6wObisBBtef6Pt
	svv67ftZq8lw7557a9Jcy+ozIDbNiqFDXkuBj3uqTrKkpdXEsrhyO12KKFOSnqhvSLTZ
	gz5C57j2doe2dACiFIvcFOweThx9NM0wJJTPQXcc4mbV1oVYN4n43Aj1Il3B+kfdR3Nz
	irw2/ESt6WdeJkwaslp9zuwSdePgnBwff52By/eMAgZsuALGT0VeQvYFffW4U5HEu9s+
	B9Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=MIfJoRXDNJDR5QpFhHIQTHstoWOW4Y7yo6Cm5oQh9eA=;
	b=DBulxZFcuvCOIkETxx+FmgB40C0JGTj7lHEDJVgDMzTphbF7HYAehLNkcI34pRmOOt
	c+bVkyKTH9GDraRUGoFxUtNQSxzMexHapa36FV2/fIBeq7RhtW9KsOW75faqCA5djkHm
	8qDK7jCvqKSzNtm1e1O6Rw+RLp1rwteHYwd8oChPW53alQ0CboGU/YgNMuml2i5sDq/u
	JrVSv/ULVaVwktTEd4Sno/2Z6nf8HNeps/Xhsrk+PanhIfbaIg84G3yCqjTZnUc2isHL
	nPl83cYR4xMCc5u11iyTlxqla1VGUQ43UPJg7yqV95ZOGYOsmb1SzkWjCa5zgv5I/CiX
	9vvA==
X-Gm-Message-State: AOPr4FVdaM4RLAEEqv2aLGOGXH1L4m/PxckaEpZrr+pUSRLXhLMoXOHqvjmrfGz7bH6y7U1u4TLsMk02UCB2xg==
MIME-Version: 1.0
X-Received: by 10.112.53.168 with SMTP id c8mr6725742lbp.10.1461252039939;
	Thu, 21 Apr 2016 08:20:39 -0700 (PDT)
Received: by 10.114.237.194 with HTTP; Thu, 21 Apr 2016 08:20:39 -0700 (PDT)
In-Reply-To: <5718EA09.700@quarantine.de>
References: <5718EA09.700@quarantine.de>
Date: Thu, 21 Apr 2016 17:20:39 +0200
Message-ID: <CACsYzEBqrwFtEjZPXxjSqBOufDFG2-WzGZAmkw+Xocsk+17V6w@mail.gmail.com>
Subject: Re: hdparm --security-unlock with password prompt
From: W K <wmknapik@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1133d0ccc49d050531004089
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::22a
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
X-List-Received-Date: Thu, 21 Apr 2016 15:20:47 -0000

--001a1133d0ccc49d050531004089
Content-Type: text/plain; charset=UTF-8

On Thu, Apr 21, 2016 at 4:56 PM, Philippe Kueck <
a4obmfyynyjaahcwbylaulqddmkhi@quarantine.de> wrote:

here's a patch for unlocking the ATA password from grub command line.


Thanks a lot for replying Philippe.


> As mentioned in [1] it does not prompt for a password at boot but enables
> the hdparm module to support the security unlock feature.
>

Ah, right. Well, it's a start.

I'm not really a C developer, so I can't supply a patch for the password
prompt, but if we have anyone willing to take the time to add that
functionality, that would be fantastic.

Philippe - any chance you'd take that up ?;]


> In case anyone asks, the patch is GPL.
>

I guess that works, right ?

WK

--001a1133d0ccc49d050531004089
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On T=
hu, Apr 21, 2016 at 4:56 PM, Philippe Kueck <span dir=3D"ltr">&lt;<a href=
=3D"mailto:a4obmfyynyjaahcwbylaulqddmkhi@quarantine.de" target=3D"_blank">a=
4obmfyynyjaahcwbylaulqddmkhi@quarantine.de</a>&gt;</span> wrote:</div><div =
class=3D"gmail_quote"><br><blockquote class=3D"gmail_quote" style=3D"margin=
:0px 0px 0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204)=
;border-left-style:solid;padding-left:1ex">here&#39;s a patch for unlocking=
 the ATA password from grub command line. </blockquote><div><br></div><div>=
Thanks a lot for replying Philippe.</div><div>=C2=A0<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1p=
x;border-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1=
ex">As=C2=A0mentioned in [1] it does not prompt for a password at boot but =
enables<br>
the hdparm module to support the security unlock feature.<br></blockquote><=
div><br></div><div>Ah, right. Well, it&#39;s a start.</div><div><br></div><=
div>I&#39;m not really a C developer, so I can&#39;t supply a patch for the=
 password prompt, but if we have anyone willing to take the time to add tha=
t functionality, that would be fantastic.</div><div><br></div><div>Philippe=
 - any chance you&#39;d take that up ?;]<br></div><div>=C2=A0</div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-wid=
th:1px;border-left-color:rgb(204,204,204);border-left-style:solid;padding-l=
eft:1ex">
In case anyone asks, the patch is GPL.<br></blockquote><div><br></div><div>=
I guess that works, right ?</div><div><br></div><div>WK</div></div></div></=
div>

--001a1133d0ccc49d050531004089--

