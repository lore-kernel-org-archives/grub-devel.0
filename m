Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dpJGN-0000i3-L6
	for mharc-grub-devel@gnu.org; Tue, 05 Sep 2017 15:11:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33440)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dpJGI-0000dU-Ad
	for grub-devel@gnu.org; Tue, 05 Sep 2017 15:11:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dpJGD-0005hW-LK
	for grub-devel@gnu.org; Tue, 05 Sep 2017 15:11:50 -0400
Received: from mail-oi0-x236.google.com ([2607:f8b0:4003:c06::236]:36121)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dpJGD-0005gL-Fm
	for grub-devel@gnu.org; Tue, 05 Sep 2017 15:11:45 -0400
Received: by mail-oi0-x236.google.com with SMTP id x190so14591917oix.3
	for <grub-devel@gnu.org>; Tue, 05 Sep 2017 12:11:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=/zSUrJHocSN04LAPlYWMIpRwkjS2s8ay5wwxYUacj+8=;
	b=lbaza+6fGQKLIkembXdS4iYwEnpThU5ScRRXMZ/YZ4yG19rczPZzrSWpuUEhTyJVV+
	+f8+uoV1wrTmdTkcVomQzBO96liARMpdrAIzdf8Eh10WGfuHqpp5fW7i7ChfQ9wTLsI1
	m2MSu1pTJeGqAvVZE3xToGagNJMs4AP8ixG+n+8I9nSWQcJPsznWw51TW0+CPlKNRSOC
	/V0hmTlqHsugv8ADCS6IqLh6CI/3FK0QW99FvhYcTFgXIWHq+GBs1lIW6wLyQ1RZLXLl
	3WvGUvAIYPRAUH6qlFMtvWFH3IICuLWCuI2IMPiTZTIZjNQpm3VRdlQJk+jsBtdbLuAz
	IijQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=/zSUrJHocSN04LAPlYWMIpRwkjS2s8ay5wwxYUacj+8=;
	b=h3gciNkhmfNT8WXwiKkXj84S8aeuTxfrK82KUahShWT7tUx5Slc+ed+KRxIkuWBs4s
	UpReQAQGlcgu5XpfUde19mtsjkO0LGi0HlMNu9kz5UVEEG4SIi2qTua3lG2rNu6W7Nw6
	zkoVNHM3T2ATwFY8BVDZJr4+3E0tAwBSrqVYjuD+pScodKXtMSBaPVGIy6TA8CLwJ0pz
	tXqFAhKi0NO67la/F1e2Jtxp+MCiRseziF2dCUYeV6wgh4XDb6TcQJOSFaXQfKrhjBM2
	EBXdJNUTxONgrquiZssHc9DhqCXi88glfkNseQH8W2LPm7GLGeJ9e/HVe0Gcmp9uDSt2
	M6lg==
X-Gm-Message-State: AHPjjUgEIxLzweGEfND10wiZOpsIQ6kN6/YkeKzTZ4ih1s8cx+ef+7Cr
	NrzWPYoOMbkqPBd0a4iuar8SFfl+Mg==
X-Google-Smtp-Source: ADKCNb6Igi1jyNj5UrESBSpqx7a47nzE0EbFx+AjjAgXxbzeO5ksQKKpK5+3vV1GcULXjvr9DXkffUpIHdhoM0t9Das=
X-Received: by 10.202.85.140 with SMTP id j134mr124568oib.222.1504638703475;
	Tue, 05 Sep 2017 12:11:43 -0700 (PDT)
MIME-Version: 1.0
References: <20170905191100.sx4czyfcck6p4m6m@bivouac.eciton.net>
In-Reply-To: <20170905191100.sx4czyfcck6p4m6m@bivouac.eciton.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 05 Sep 2017 19:11:32 +0000
Message-ID: <CAEaD8JNU7ZbizKWVLOyRnFDeRydmUzptQJ83RUtoU92fPZkH_g@mail.gmail.com>
Subject: Re: master broken?
To: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="001a113de35c6fa100055875ff05"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::236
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
X-List-Received-Date: Tue, 05 Sep 2017 19:11:55 -0000

--001a113de35c6fa100055875ff05
Content-Type: text/plain; charset="UTF-8"

Repairing

On Tue, Sep 5, 2017, 21:11 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> Hi,
>
> Preparing a new prerequisite set for the ARM* EFI changes, I find
> myself to test build any of the x86 targets after
>
> 21e4a6fa0 multiboot: disentangle multiboot and multiboot2
>
> Build fails with
> loader/multiboot_mbi2.c:25:29: fatal error: grub/multiboot2.h: No such
> file or directory  #include <grub/multiboot2.h>
>
> For now, I will submit the set rebased to the commit before that.
>
> /
>     Leif
>

--001a113de35c6fa100055875ff05
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Repairing<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, Sep 5,=
 2017, 21:11 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">=
leif.lindholm@linaro.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">Hi,<br>
<br>
Preparing a new prerequisite set for the ARM* EFI changes, I find<br>
myself to test build any of the x86 targets after<br>
<br>
21e4a6fa0 multiboot: disentangle multiboot and multiboot2<br>
<br>
Build fails with<br>
loader/multiboot_mbi2.c:25:29: fatal error: grub/multiboot2.h: No such file=
 or directory=C2=A0 #include &lt;grub/multiboot2.h&gt;<br>
<br>
For now, I will submit the set rebased to the commit before that.<br>
<br>
/<br>
=C2=A0 =C2=A0 Leif<br>
</blockquote></div>

--001a113de35c6fa100055875ff05--

