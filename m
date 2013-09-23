Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VOBlG-0001LF-Kz
	for mharc-grub-devel@gnu.org; Mon, 23 Sep 2013 15:25:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51532)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <me@massimo-maggi.eu>) id 1VOBlA-0001H1-0D
	for grub-devel@gnu.org; Mon, 23 Sep 2013 15:25:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <me@massimo-maggi.eu>) id 1VOBl4-0003xW-WA
	for grub-devel@gnu.org; Mon, 23 Sep 2013 15:25:27 -0400
Received: from mmserver.massimo-maggi.eu ([94.23.66.90]:56711)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <me@massimo-maggi.eu>) id 1VOBl4-0003wl-NX
	for grub-devel@gnu.org; Mon, 23 Sep 2013 15:25:22 -0400
Received: from mail-ve0-x234.google.com (mail-ve0-x234.google.com
	[IPv6:2607:f8b0:400c:c01::234])
	by mmserver.massimo-maggi.eu (Postfix) with ESMTPSA id 173903C0
	for <grub-devel@gnu.org>; Mon, 23 Sep 2013 21:25:13 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=massimo-maggi.eu;
	s=mmserver; t=1379964314;
	bh=G5H6mYZhtI1Uppj7tkUgUecDmBfvHxUR8/phii4FMvM=;
	h=In-Reply-To:References:From:Date:Subject:To;
	b=Ae1yzNMYdunBJx91mwIT8CKfgP+2OCKldB9aujN4f8ikjMcqdUkP+VkdiosaTiH8N
	k6AshK/zeSeql+rzX4Q9YbnpmXj682zx8/HCh5RESp+Nm2yBZrGczxmoJwNDDSadd5
	JQKInkpXYCu1F4gsSki/FIxEyzk5UWS1aveWZJMM=
Received: by mail-ve0-f180.google.com with SMTP id jz11so2598996veb.25
	for <grub-devel@gnu.org>; Mon, 23 Sep 2013 12:25:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	bh=2FiTFTIj85DWByjXaLVVH1beXkKcnrAeR66MTi08bEs=;
	b=hlj6WSJ5bSf8sOHQ/EsHs9M7m8z9QOPapOheJbhudT2lk3lmZs9Y4AW9a7R1sIkQ0Z
	bII8NgN6WtwcEBd5vsXiygXolEKlEpRH5SkOcMFMMuxlvOK6vdTrNQBUfzIKR64h04Iq
	IUSREcYKiKtYWIZPPoOV/fVzYi7KEGx9uR9v3dT8kOrpu7w0YxWYZ5JOFRInBYPfZvJ7
	xyyNlSLFXI1mPMKEKDMuCTBnZxtPS4nFVINc7AcymsaJE6T8os3o0kR7knXUsz5Srla5
	ghja7vuSTU1eMVKDprWZH4cHWzCSEfy1SszXdUVa0dEnM7+E2UaLXLx6a080uUn7RRRO
	3VCQ==
X-Received: by 10.220.76.201 with SMTP id d9mr178615vck.49.1379964312684; Mon,
	23 Sep 2013 12:25:12 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.52.231.136 with HTTP; Mon, 23 Sep 2013 12:24:32 -0700 (PDT)
In-Reply-To: <CAPSTsksxvxjfjRNAKRzuEeb534OxyVE77XjEN1pVAh7Q1Ej4gg@mail.gmail.com>
References: <CAPSTsksxvxjfjRNAKRzuEeb534OxyVE77XjEN1pVAh7Q1Ej4gg@mail.gmail.com>
From: Massimo Maggi <me@massimo-maggi.eu>
Date: Mon, 23 Sep 2013 21:24:32 +0200
Message-ID: <CAOPrR7poxhCuGWg+MCMbEUMgMLw1rkz4Gdzr+BP3GZT+W4-2XQ@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c2cfb0a910cd04e711fade
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 94.23.66.90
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
X-List-Received-Date: Mon, 23 Sep 2013 19:25:32 -0000

--001a11c2cfb0a910cd04e711fade
Content-Type: text/plain; charset=UTF-8

2013/9/23 Beeblebrox <zaphod@berentweb.com>

> menuentry 'FreeBSD-ZFS' {
>     insmod zfs
>     set root='hd0,gpt2'
>     kfreebsd /boot/loader      }
>
> Fails because grub cannot find bootloader and gives "no such file" error.
>

You didn't specify the dataset (or snapshot) which has the /boot/loader
file you're interested in.
For instance:
tankpool/mydataset/myfolder/myfile
should be written as (hd0,gpt2)/mydataset/@/myfolder/myfile.
You can check the syntax by using the Grub interactive command line and
tab-completion.
Regards,
Massimo Maggi

--001a11c2cfb0a910cd04e711fade
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">2013/9/23 Beeblebrox <span dir=3D"ltr">&lt;<a href=3D"mail=
to:zaphod@berentweb.com" target=3D"_blank">zaphod@berentweb.com</a>&gt;</sp=
an><br><div class=3D"gmail_extra"><div class=3D"gmail_quote"><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">

menuentry &#39;FreeBSD-ZFS&#39; {<br>
=C2=A0 =C2=A0 insmod zfs<br>
=C2=A0 =C2=A0 set root=3D&#39;hd0,gpt2&#39;<br>
=C2=A0 =C2=A0 kfreebsd /boot/loader =C2=A0 =C2=A0 =C2=A0}<br>
<br>
Fails because grub cannot find bootloader and gives &quot;no such file&quot=
; error.<br></blockquote><div><br></div><div>You didn&#39;t specify the dat=
aset (or snapshot) which has the /boot/loader file you&#39;re interested in=
.</div>

<div>For instance:</div><div>tankpool/mydataset/myfolder/myfile</div><div>s=
hould be written as (hd0,gpt2)/mydataset/@/myfolder/myfile.</div><div>You c=
an check the syntax by using the Grub interactive command line and tab-comp=
letion.</div>

<div>Regards,</div><div>Massimo Maggi</div><div>=C2=A0</div></div></div></d=
iv>

--001a11c2cfb0a910cd04e711fade--

