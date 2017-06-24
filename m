Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dOsep-0003hy-Sh
	for mharc-grub-devel@gnu.org; Sat, 24 Jun 2017 17:31:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47552)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dOsen-0003hr-Ab
	for grub-devel@gnu.org; Sat, 24 Jun 2017 17:31:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dOsem-00050d-67
	for grub-devel@gnu.org; Sat, 24 Jun 2017 17:31:53 -0400
Received: from mail-yw0-x22b.google.com ([2607:f8b0:4002:c05::22b]:33873)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dOsem-0004zn-01
	for grub-devel@gnu.org; Sat, 24 Jun 2017 17:31:52 -0400
Received: by mail-yw0-x22b.google.com with SMTP id e142so26935230ywa.1
	for <grub-devel@gnu.org>; Sat, 24 Jun 2017 14:31:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=cJW9bDrf9aut0FMn0XFnCcLAkuJ5QTrENygUlpdR3Js=;
	b=SMT4ALnm9LlV808x3n606cg04Hmk/PUzaD2p0LzeHaYDApiJzzX/7onx7YOWeoHd2r
	fG0K1OHPxiTlfORMB/8iG/t2XKtGYaDlVdYd3YWAmrBMeVjvIB1gLVz1IeE27TX6Z839
	OOyRSLm097RhpQ0jP8q5O/6WIPDq9Jq1wnXDGCoC210dubRVYT8tSjkLFbuhPgCO+xHg
	YWNuUGoqKn2sU1V+Bf5OuZ+yl+Ov/OswdsdA2CPVHFomVTAap1AZHScg6XRM+cNy+Tk9
	WCjnrkrhdLX9GN91sXUDYVIyUy8xuIi9YuVr3ZYwI30s9Ev48INIoQDnqho9w16+nWvS
	wzgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=cJW9bDrf9aut0FMn0XFnCcLAkuJ5QTrENygUlpdR3Js=;
	b=LGx6Cs/rhtCojSvDGBg2240vwuLITzWpNmOgnQWcDs4pakvHYqNRTmToDs7y/7Lq8B
	nhV31a6EQNfRjueKrHTnTv8nsRQPCmAtOXVuTkS0EQo/SDOxrYW5ovT7bEQE+nIDQNry
	QtoX6s0lsaqSdt96gBJjT6bQXP63eVCebNK9LBnprGJOJEjtTBxhABa5cIbOR1G9pYBX
	HeCNCcjNcgsSD9w/VG0UgnUKVm8NMTDhwA6ppdCrvaR5vPJK4+vpyLErGoQuNB5Q9YId
	mELMOoa0hT4KSf0efPbXVhOlZNH7WZafEq2mK5wnrTOFlSfwglihwpjX1neJfYVh/HO1
	WkAw==
X-Gm-Message-State: AKS2vOzeIPCP88ovCSacPTb+btSiy1VNyEFjqa/uAYoNJ+z9raVudDu/
	DMpeEK2c7xaVjcDDVtz9rv2yQ5KXHgfD
X-Received: by 10.13.238.132 with SMTP id x126mr4718111ywe.12.1498339909509;
	Sat, 24 Jun 2017 14:31:49 -0700 (PDT)
MIME-Version: 1.0
References: <B2DFC17F-1CFC-410E-9449-2393D51C700B@illumenos.com>
	<20170623195318.cfs4ftpmy5nhcccy@thunk.org>
	<20170623232935.13fa4688@leda>
	<048DD704-9937-4E2F-9BBD-2430CB734E2D@illumenos.com>
In-Reply-To: <048DD704-9937-4E2F-9BBD-2430CB734E2D@illumenos.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 24 Jun 2017 21:31:38 +0000
Message-ID: <CAEaD8JONcxwx8fCwjs5PswxkbF4xAQ9aR8NZ1JVad8NYRo=J+g@mail.gmail.com>
Subject: Re: Possible regression in e2fsprogs-1.43.4
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Christian Hesse <list@eworm.de>
Cc: "Theodore Ts'o" <tytso@mit.edu>, linux-ext4@vger.kernel.org
Content-Type: multipart/alternative; boundary="94eb2c0ef5980f27df0552bb724c"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22b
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
X-List-Received-Date: Sat, 24 Jun 2017 21:31:54 -0000

--94eb2c0ef5980f27df0552bb724c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D0=B1, 24 =D0=B8=D1=8E=D0=BD. 2017 =D0=B3., 23:22 Felipe A Rodriguez=
 <far@illumenos.com>:

> On Jun 23, 2017, at 11:29 PM, Christian Hesse <list@eworm.de> wrote:
>
> > Theodore Ts'o <tytso@mit.edu> on Fri, 2017/06/23 15:53:
> >> +grub-devel
> >>
> >> On Sat, Jun 10, 2017 at 04:00:20PM +0200, Felipe A Rodriguez wrote:
> >>> Upgrading from e2fsprogs-1.42.13 to e2fsprogs-1.43.4 causes the boot
> >>> loader to fail (unknown filesystem error) on the x86_64 VM I use for
> >>> initial testing.  I traced the problem to changes in the e2fsprogs
> >>> configuration file which now sets 64 bit flags.  I tried upgrading
> >>> to GRUB 2.02 but that did not resolve the problem.  Reverting the
> >>> changes per the patch below fixes the problem.
> >>
> >> Hmm, my laptop has been using a file system with the 64-bit feature
> >> enabled for quite some time, and my Debian Stretch system has been
> >> using Grub 2.02 to boot my system without any difficulties.
> >>
> >> I've done a quick check of the Debian patches and none of them seem to
> >> modify Grub's ext2/ext4 file system implementation.  So I don't know
> >> what to tell you.  Are you sure you properly reinstalled grub on the
> >> boot device after you upgraded to grub 2.02?
> >
>
> Yes.  I did not upgrade the test VM directly.  I replaced GRUB 2.00 with
> 2.02 in my build automation which creates an installer ISO.  Installation
> onto the VM is also largely automated.  GRUB 2.02 (and 2.00) work fine if=
 I
> revert the config file to that in 1.42.13.
>
Do you mean grub is unable to read some files ? Can you try, recreating it
with grub-fstest? Can you upload failing image somewhere?

>
> To be clear:  I don=E2=80=99t believe any of the code changes between 1.4=
2.13 and
> 1.43.4 cause this issue.  The problem arises from just the changes in the
> built-in default configuration file that gets installed.  A distro that
> uses its own custom configuration file may not encounter this issue.
>
>
> > Grub should be fine, however syslinux still suffers issues with 64-bit
> > feature. Possibly you use a chain to load syslinux first, grub second?
>
> Yes, my test VM is configured to chain load GRUB from Syslinux
> (ISOLINUX).  I don=E2=80=99t recall whether I tried booting directly into=
 GRUB so I
> will test that tomorrow.
>
>
>
>
>
> Regards,
>
> Felipe
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c0ef5980f27df0552bb724c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">=D1=81=D0=B1, 24 =D0=B8=
=D1=8E=D0=BD. 2017 =D0=B3., 23:22 Felipe A Rodriguez &lt;<a href=3D"mailto:=
far@illumenos.com">far@illumenos.com</a>&gt;:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">On Jun 23, 2017, at 11:29 PM, Christian Hesse &lt;<a href=3D"mai=
lto:list@eworm.de" target=3D"_blank">list@eworm.de</a>&gt; wrote:<br>
<br>
&gt; Theodore Ts&#39;o &lt;<a href=3D"mailto:tytso@mit.edu" target=3D"_blan=
k">tytso@mit.edu</a>&gt; on Fri, 2017/06/23 15:53:<br>
&gt;&gt; +grub-devel<br>
&gt;&gt;<br>
&gt;&gt; On Sat, Jun 10, 2017 at 04:00:20PM +0200, Felipe A Rodriguez wrote=
:<br>
&gt;&gt;&gt; Upgrading from e2fsprogs-1.42.13 to e2fsprogs-1.43.4 causes th=
e boot<br>
&gt;&gt;&gt; loader to fail (unknown filesystem error) on the x86_64 VM I u=
se for<br>
&gt;&gt;&gt; initial testing.=C2=A0 I traced the problem to changes in the =
e2fsprogs<br>
&gt;&gt;&gt; configuration file which now sets 64 bit flags.=C2=A0 I tried =
upgrading<br>
&gt;&gt;&gt; to GRUB 2.02 but that did not resolve the problem.=C2=A0 Rever=
ting the<br>
&gt;&gt;&gt; changes per the patch below fixes the problem.<br>
&gt;&gt;<br>
&gt;&gt; Hmm, my laptop has been using a file system with the 64-bit featur=
e<br>
&gt;&gt; enabled for quite some time, and my Debian Stretch system has been=
<br>
&gt;&gt; using Grub 2.02 to boot my system without any difficulties.<br>
&gt;&gt;<br>
&gt;&gt; I&#39;ve done a quick check of the Debian patches and none of them=
 seem to<br>
&gt;&gt; modify Grub&#39;s ext2/ext4 file system implementation.=C2=A0 So I=
 don&#39;t know<br>
&gt;&gt; what to tell you.=C2=A0 Are you sure you properly reinstalled grub=
 on the<br>
&gt;&gt; boot device after you upgraded to grub 2.02?<br>
&gt;<br>
<br>
Yes.=C2=A0 I did not upgrade the test VM directly.=C2=A0 I replaced GRUB 2.=
00 with 2.02 in my build automation which creates an installer ISO.=C2=A0 I=
nstallation onto the VM is also largely automated.=C2=A0 GRUB 2.02 (and 2.0=
0) work fine if I revert the config file to that in 1.42.13.<br></blockquot=
e></div><div>Do you mean grub is unable to read some files ? Can you try, r=
ecreating it with grub-fstest? Can you upload failing image somewhere?</div=
><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
To be clear:=C2=A0 I don=E2=80=99t believe any of the code changes between =
1.42.13 and 1.43.4 cause this issue.=C2=A0 The problem arises from just the=
 changes in the built-in default configuration file that gets installed.=C2=
=A0 A distro that uses its own custom configuration file may not encounter =
this issue.<br>
<br>
<br>
&gt; Grub should be fine, however syslinux still suffers issues with 64-bit=
<br>
&gt; feature. Possibly you use a chain to load syslinux first, grub second?=
<br>
<br>
Yes, my test VM is configured to chain load GRUB from Syslinux (ISOLINUX).=
=C2=A0 I don=E2=80=99t recall whether I tried booting directly into GRUB so=
 I will test that tomorrow.<br>
<br>
<br>
<br>
<br>
<br>
Regards,<br>
<br>
Felipe<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c0ef5980f27df0552bb724c--

