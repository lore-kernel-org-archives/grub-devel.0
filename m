Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1duvEj-0001nC-Bq
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 02:45:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42857)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <inisider@gmail.com>) id 1duvEh-0001mt-Uk
	for grub-devel@gnu.org; Thu, 21 Sep 2017 02:45:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <inisider@gmail.com>) id 1duvEh-0005IS-8J
	for grub-devel@gnu.org; Thu, 21 Sep 2017 02:45:23 -0400
Received: from mail-io0-x230.google.com ([2607:f8b0:4001:c06::230]:54576)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <inisider@gmail.com>) id 1duvEh-0005ID-3X
	for grub-devel@gnu.org; Thu, 21 Sep 2017 02:45:23 -0400
Received: by mail-io0-x230.google.com with SMTP id h66so8661945ioh.11
	for <grub-devel@gnu.org>; Wed, 20 Sep 2017 23:45:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=vqCCSzTHRtIUUX1RQdnBdouEXrQdqjt1+ApdKNdJfsQ=;
	b=G1P5Cf3QcNtTcyqmEVi235+4Gxze0cD2x3BlFUif5NNTiy+h2++Howe+BiAJSa96a4
	cVCG1M+dtfkLJmlzgKac0qjjO4B8qa2js5PImO0pe0qDnV3j7FkZ/6y0MDFhryE94Fa1
	jVeNTD1M30s8hsdAhb+4lj7b4fO7D5iXlRRC5UpXuzWqqCNYOeZb81vDwZkkCvQZVoEu
	7KCvBQ16ccFVq7T0/aa9hOH1S25MHeZyazczS4FHM20EedecAd7ggIZxRJh9Y+FBdwMk
	xV5PtZ56xlu9DVJrTGxrsf9lm/13s8ENfJmJPtp+YpqRZCFxYcX/0zTlOHoazbxZwREi
	gY2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=vqCCSzTHRtIUUX1RQdnBdouEXrQdqjt1+ApdKNdJfsQ=;
	b=S0WWO7p3a9Q4YcAxKrO6RT3K6sAhI5RkI5WQO4pvI7RIvLTYQNzY2bHPup5xspiXop
	HMBRO5oWdMM4TbMSrU31WnM7uuTr7yML6GnEFSyF/tTK78EXqisW+lUvSL9PTnhNbgoi
	fYaVMWMPMBpnaxPqZcep8EjLldnLdbteHlMbSybvB06I7IDUMH3tfYtE+A0zG6Qo0z0l
	gf0Ivmk0ATpTwv1Z4shfXFRRJzkc7nmT/FHJmCTq4RXPAG2gnf9YaKjKL0CLUcYGu6KG
	cVxVcujCjWLVwRCImdxiKuyn0Ejui1D2bm+kinNarpG00s0e5INXXd9syYkL8QU8zJO0
	WjwQ==
X-Gm-Message-State: AHPjjUjt96m+XtybmE7cxGCN+fGPTTFvVCukwbth9447fpY3IZrT70+v
	hbKSIfQdWOtZv/sA/o3Xr7cAywZELTwMkOmFy+ekfmvy
X-Google-Smtp-Source: AOwi7QBd8dAxjrzn02B00fpLShakZjwX8rQjpEfDBrqWLsVNZRS2NmDWQApfmBQV430sDHLZaBZABQ3Ooi6f+0C8Dxc=
X-Received: by 10.107.173.131 with SMTP id m3mr1496844ioo.124.1505976322041;
	Wed, 20 Sep 2017 23:45:22 -0700 (PDT)
MIME-Version: 1.0
From: Oleksii Kurochko <inisider@gmail.com>
Date: Thu, 21 Sep 2017 06:45:11 +0000
Message-ID: <CAFgOghJ_GnOMHY-twwwBNxCkDOx_F9VaufiW01TnHTD41RV8uA@mail.gmail.com>
Subject: Re: Re: Boot 2 Linux simultineously
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a11449a7ab72b1c0559ad6f0c"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::230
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
X-List-Received-Date: Thu, 21 Sep 2017 06:45:25 -0000

--001a11449a7ab72b1c0559ad6f0c
Content-Type: text/plain; charset="UTF-8"

Hello!

After all there is only one interrupt controller, keyboard, PCI bus,
video card, etc (at least usually).

Generally this is not problem because of each CPU has own APIC or we can
handle some interrupts in one OS and some in other OS and resolve interrupt
issue through mask.

With best regards,
 Oleksii

--001a11449a7ab72b1c0559ad6f0c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div></div>Hello!<br><br><div class=3D"inbox-inbox-uyb8Gf"=
><div><div class=3D"inbox-inbox-vI"><div dir=3D"ltr"><div>After all there i=
s only one interrupt controller, keyboard, PCI bus,<br>
video card, etc (at least usually).<br><br></div></div></div></div></div><d=
iv class=3D"inbox-inbox-uyb8Gf"><div><div class=3D"inbox-inbox-F3hlO"><div =
dir=3D"ltr">Generally this is not problem because of each CPU has own APIC =
or we can handle some interrupts in one OS and some in other OS and resolve=
 interrupt issue through mask.</div><div dir=3D"ltr"><br></div><div>With be=
st regards,</div><div>=C2=A0Oleksii<br></div></div></div></div></div>

--001a11449a7ab72b1c0559ad6f0c--

