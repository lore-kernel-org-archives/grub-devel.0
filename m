Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cla2n-0004aA-4s
	for mharc-grub-devel@gnu.org; Wed, 08 Mar 2017 06:46:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51265)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1cla2l-0004Ys-4m
	for grub-devel@gnu.org; Wed, 08 Mar 2017 06:46:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1cla2k-00015u-41
	for grub-devel@gnu.org; Wed, 08 Mar 2017 06:46:11 -0500
Received: from mail-wr0-x22e.google.com ([2a00:1450:400c:c0c::22e]:35671)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <michel.hermier@gmail.com>)
	id 1cla2j-00014R-RS
	for grub-devel@gnu.org; Wed, 08 Mar 2017 06:46:10 -0500
Received: by mail-wr0-x22e.google.com with SMTP id g10so21445656wrg.2
	for <grub-devel@gnu.org>; Wed, 08 Mar 2017 03:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=/8/6O2CYsUDYkZ4twL4CJW4dUC09de+cRDuJ7BoX3hI=;
	b=N1dljuNdAeHz8iFU9O1syUT2+zy/R8XLSICbMe3O3GUp/v20T3ziIYDfw3xigOzpwp
	08rWtrR230l+4lFFI0qf/gpqU/S8Cm5RDo9Nb1WTYTuXwQG6NXGav7R7FMSrJE6beXdw
	Cdzkx5WMUrzPfab6pG9T7bPrUY3SbZo8k94fTFL6XpUQ37x/vIUxFF6aRa3vWjIsNpcU
	6nOnURRepdZixoCDircVy09h+P6F5zXIrCTgndwCMPDGLisigTyCsUPHJVgAZrlv0lOB
	1Pck80aQsArCNS5lhyVbzNdDrw19YlyTI8gK2gHDz+Ddg2RnIVS5YvZWHMiplCTwE2dV
	87hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=/8/6O2CYsUDYkZ4twL4CJW4dUC09de+cRDuJ7BoX3hI=;
	b=XRmUdL8PHLR4v0cnyDL7LquSG1Sbuc4Nnkq3zn02dp3+PP3cj2AgYB+l/u0W/sd4sc
	UPSATU9XX+rS4odgLpMWKBR8Zxkq54WGvvMpo+fmHQ0ud74hN6vDValgY5g1B5/s/hyi
	XS11nEZdXv30DTnvlAxJRTYHpU0QlyPBRkdgajHqpDfQ6XHg7XMpV8g5W2WX/UajDnIV
	ftpjVUBXOEX19d+8S6N8T9WYt9UMwdY6y8FccQQJXOYKDefKoej8e3h+YO3ioOw2zGCN
	xdEMxzTkEC9l0LpUCglzbNX4euKkR0wPsmSdKmlJhAzVxFrtNpmqImcdOU3AOhlutpaK
	6IRA==
X-Gm-Message-State: AMke39mnR1+LpppBsxe838leLk6gWiUPA1rKiSDtyFElLz3Vv7GgYdaMFK/llrDySX6QuS3gM8opxljeMPHfPA==
X-Received: by 10.223.148.230 with SMTP id 93mr5296453wrr.111.1488973568321;
	Wed, 08 Mar 2017 03:46:08 -0800 (PST)
MIME-Version: 1.0
Received: by 10.223.174.226 with HTTP; Wed, 8 Mar 2017 03:46:07 -0800 (PST)
Received: by 10.223.174.226 with HTTP; Wed, 8 Mar 2017 03:46:07 -0800 (PST)
In-Reply-To: <CAELHeEfKw4UYqWeFy=HAOPL+-L0Gh5FHKb3K88iZMxVGjhYLMg@mail.gmail.com>
References: <E2038AA59DBA7C47A3E5F307432A734C3180A89E@DGGEMA505-MBS.china.huawei.com>
	<0F096E795C1FFC47A7AE6BB0F7A9C1764BDD05B1@nkgeml513-mbs.china.huawei.com>
	<20170307155811.GM16034@bivouac.eciton.net>
	<CAEaD8JN9Dw=fyu+DiHytv+Z_BZApdox9B7YiKKvZAEKdTCHnfA@mail.gmail.com>
	<CAAZ5spBiKUPXq1nQRW4nXi8AK-vVdE7fvpr0HethfGRm2ByeCg@mail.gmail.com>
	<CAEaD8JPa2yEpk3DKpXPjAX82jCuLqKUvROYap0R8Lkup-uGSRA@mail.gmail.com>
	<CAAZ5spC+emFQuR9G860_EpOyjz1ZzXe0yMe3-nqTdCuVBSopFQ@mail.gmail.com>
	<CAEaD8JN7KdmQU7y7S-EJivg9KWSG5+5LA90aRA5POmNRZ49VXw@mail.gmail.com>
	<CAELHeEfKw4UYqWeFy=HAOPL+-L0Gh5FHKb3K88iZMxVGjhYLMg@mail.gmail.com>
From: Michel Hermier <michel.hermier@gmail.com>
Date: Wed, 8 Mar 2017 12:46:07 +0100
Message-ID: <CAAZ5spCJrPDy-JMiVw=6DbDe48DGEFU8EeK5X-h3Q4fMja1xow@mail.gmail.com>
Subject: Re: Grub2: add UEFI support for accessing memory address above 4GB.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c0d24709eb077054a36ac91
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22e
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
X-List-Received-Date: Wed, 08 Mar 2017 11:46:12 -0000

--94eb2c0d24709eb077054a36ac91
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 8 mars 2017 10:58 AM, "Brendan Trotter" <btrotter@gmail.com> a =C3=A9cri=
t :

Hi,


> Le 7 mars 2017 17:24, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
a =C3=A9crit :
>
> I'd like to know more about the usecase. Generally you should avoid
downloading or loading too large files in bootloader. I.a. TFTP protocol
has problems with files over about 100MIB. Generally you should download
only kernel + initrd and rest of the system should be on iSCSI or NFS.

"Ancient TFTP" (with 512-byte blocks and 16-bit block numbers that aren't
allowed to roll over) has problems with files over 32 MiB. "Modern
TFTP" (with larger/negotiated block size and 16-bit block numbers that are
allowed to roll over) has no limit at all.


> On Tue, Mar 7, 2017, 09:09 Michel Hermier <michel.hermier@gmail.com>
wrote:
>
> Because I don't trust automatic detection. Even if one say it is 200%
safe, there is allways that machine that nobody heard of that will fail. So
having user being able to force some values is usually a good idea.

What do you think is more reliable: well designed auto-detection code that
was written and tested by competent developer/s that know exactly what
they're doing and why; or a random user who failed read the documentation,
thought it did something else, screwed everything up, then blames you for
their mistake, then blames you for giving them the ability to make the
mistake?


Something in the middle, have a well tuned detection, and user defined
variable (with a taint mechanism, that *blame/inform* the user that he use
a sensible option)

--94eb2c0d24709eb077054a36ac91
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><div class=3D"gmail_extra"><br><div class=3D"gma=
il_quote">Le=C2=A08 mars 2017 10:58 AM, &quot;Brendan Trotter&quot; &lt;<a =
href=3D"mailto:btrotter@gmail.com">btrotter@gmail.com</a>&gt; a =C3=A9crit=
=C2=A0:<br type=3D"attribution"><blockquote class=3D"quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr">H=
i,<div class=3D"quoted-text"><br><br>&gt; Le 7 mars 2017 17:24, &quot;Vladi=
mir &#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mailto:phcoder@gmail.=
com" target=3D"_blank">phcoder@gmail.com</a>&gt; a =C3=A9crit :<br>&gt;</di=
v><div><div class=3D"quoted-text">&gt; I&#39;d like to know more about the =
usecase. Generally you should avoid downloading or loading too large files =
in bootloader. I.a. TFTP protocol has problems with files over about 100MIB=
. Generally you should download only kernel + initrd and rest of the system=
 should be on iSCSI or NFS.<br></div><div><div><br></div><div>&quot;Ancient=
 TFTP&quot; (with 512-byte blocks and 16-bit block numbers that aren&#39;t =
allowed to roll over) has problems with files over 32 MiB. &quot;Modern TFT=
P&quot;=C2=A0(with larger/negotiated block size and 16-bit block numbers th=
at are allowed to roll over) has no limit at all.</div><div class=3D"quoted=
-text"><div><br></div><div><br></div><div>&gt; On Tue, Mar 7, 2017, 09:09 M=
ichel Hermier &lt;<a href=3D"mailto:michel.hermier@gmail.com" target=3D"_bl=
ank">michel.hermier@gmail.com</a>&gt; wrote:<br></div><div>&gt;</div></div>=
<div class=3D"quoted-text"><div>&gt; Because I don&#39;t trust automatic de=
tection. Even if one say it is 200% safe, there is allways that machine tha=
t nobody heard of that will fail. So having user being able to force some v=
alues is usually a good idea.<br><br><div class=3D"gmail_extra">
</div></div></div></div><div>What do you think is more reliable: well desig=
ned auto-detection code that was written and tested by competent developer/=
s that know exactly what they&#39;re doing and why; or a random user who fa=
iled=C2=A0read the documentation, thought it did something else, screwed ev=
erything up, then blames you for their mistake, then blames you for giving =
them the ability to make the mistake?</div></div></div></blockquote></div><=
/div></div><div dir=3D"auto"><br></div><div dir=3D"auto">Something in the m=
iddle, have a well tuned detection, and user defined variable (with a taint=
 mechanism, that *blame/inform* the user that he use a sensible option)</di=
v></div>

--94eb2c0d24709eb077054a36ac91--

