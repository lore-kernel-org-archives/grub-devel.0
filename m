Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZthwL-00010I-OC
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2015 15:12:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34766)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1ZthwI-0000zC-Eg
	for grub-devel@gnu.org; Tue, 03 Nov 2015 15:12:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1ZthwH-0001vy-Ea
	for grub-devel@gnu.org; Tue, 03 Nov 2015 15:12:18 -0500
Received: from mail-ig0-x233.google.com ([2607:f8b0:4001:c05::233]:33366)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1ZthwH-0001vc-9B
	for grub-devel@gnu.org; Tue, 03 Nov 2015 15:12:17 -0500
Received: by igvi2 with SMTP id i2so76173564igv.0
	for <grub-devel@gnu.org>; Tue, 03 Nov 2015 12:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=06fgVJQjo/kelVecqFuAdbs0lVpb+WrGo6aOC4mJBsQ=;
	b=pqh4fvLc/7UE2fz1kYRAIdBbbsTsmsROhFoR7chkSjwZXW8cmoBYrcSQu2es51zl3J
	cBl9mFaIe4/1r60huChcORPhmFSx8s4aN+MdmsIC5jO0aUwg5CZHLQYooYZBmN5xgtI4
	w2gTE2okMmGYFF/3gQmajcg3ITc2+uSkd0m9GlAkSmQE2cceM3eEtYELBT/uCLZ0DH/9
	q5GLkeQFsA17ogBbIiXUcexhBWflyCCtLS6sXutVU4qcChgjXZKWJM8vIzTTxJS+Xu7H
	7EbbPbfQ/bTssbEGnmvZm6FDedbY5RNRRoqJBOOywupeWlr26zWubAaNFw2+rEun/MTW
	yucg==
MIME-Version: 1.0
X-Received: by 10.50.142.34 with SMTP id rt2mr18847355igb.40.1446581536518;
	Tue, 03 Nov 2015 12:12:16 -0800 (PST)
Received: by 10.36.0.133 with HTTP; Tue, 3 Nov 2015 12:12:16 -0800 (PST)
In-Reply-To: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
References: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
Date: Tue, 3 Nov 2015 15:12:16 -0500
Message-ID: <CAKCeAn8DGnLv41=06=mQ7kA0wp=E7_nRWKq9TK7Hf16PB4M_iA@mail.gmail.com>
Subject: Re: Grub get and set efi variables
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1130c9de9f77fd0523a8825a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::233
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
X-List-Received-Date: Tue, 03 Nov 2015 20:12:19 -0000

--001a1130c9de9f77fd0523a8825a
Content-Type: text/plain; charset=UTF-8

On Tuesday, November 3, 2015, Mat Troi <mattroisang@gmail.com> wrote:

> Hi,
>
> Searching through google, I see there was an email thread to add a patch
> for getting and setting efi variable in GRUB2.
> https://lists.gnu.org/archive/html/grub-devel/2013-11/msg00328.html
>
> However, looking at the tree, it doesn't look like this patch was added,
> am I missing something?  Does anyone know if we have command to get/set efi
> variables in GRUB2?
>
>
> http://git.savannah.gnu.org/gitweb/?p=grub.git;a=tree;f=grub-core/commands/efi;h=005fd2efc9a2eede2a1eb1cab8081c360219107b;hb=HEAD
>
>
I'm the author of that patch. No, it was never merged into the tree. As far
as I know, there is no equivalent functionality; GRUB does not support this
feature.


> Thanks,
> Mat
>

--001a1130c9de9f77fd0523a8825a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, November 3, 2015, Mat Troi &lt;<a href=3D"mailto:mattroisang@gm=
ail.com">mattroisang@gmail.com</a>&gt; wrote:<br><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex"><div dir=3D"ltr"><div><div><div><div>Hi,<br><br></div>Searching throug=
h google, I see there was an email thread to add a patch for getting and se=
tting efi variable in GRUB2.<br><a href=3D"https://lists.gnu.org/archive/ht=
ml/grub-devel/2013-11/msg00328.html" target=3D"_blank">https://lists.gnu.or=
g/archive/html/grub-devel/2013-11/msg00328.html</a><br><br></div>However, l=
ooking at the tree, it doesn&#39;t look like this patch was added, am I mis=
sing something?=C2=A0 Does anyone know if we have command to get/set efi va=
riables in GRUB2?</div><div><br><a href=3D"http://git.savannah.gnu.org/gitw=
eb/?p=3Dgrub.git;a=3Dtree;f=3Dgrub-core/commands/efi;h=3D005fd2efc9a2eede2a=
1eb1cab8081c360219107b;hb=3DHEAD" target=3D"_blank">http://git.savannah.gnu=
.org/gitweb/?p=3Dgrub.git;a=3Dtree;f=3Dgrub-core/commands/efi;h=3D005fd2efc=
9a2eede2a1eb1cab8081c360219107b;hb=3DHEAD</a><br><br></div></div></div></bl=
ockquote><div><br></div><div>I&#39;m the author of that patch. No, it was n=
ever merged into the tree. As far as I know, there is no equivalent functio=
nality; GRUB does not support this feature.</div><div>=C2=A0</div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex"><div dir=3D"ltr"><div>Thanks,<br></div>Mat<br></div>
</blockquote>

--001a1130c9de9f77fd0523a8825a--

