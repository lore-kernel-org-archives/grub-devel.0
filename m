Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XhjwT-0000Pz-OL
	for mharc-grub-devel@gnu.org; Fri, 24 Oct 2014 14:50:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40280)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1XhjwQ-0000PT-8y
	for grub-devel@gnu.org; Fri, 24 Oct 2014 14:50:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1XhjwO-0003Dm-MQ
	for grub-devel@gnu.org; Fri, 24 Oct 2014 14:50:26 -0400
Received: from mail-ob0-x231.google.com ([2607:f8b0:4003:c01::231]:45569)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1XhjwO-0003CM-2N
	for grub-devel@gnu.org; Fri, 24 Oct 2014 14:50:24 -0400
Received: by mail-ob0-f177.google.com with SMTP id uy5so767992obc.22
	for <grub-devel@gnu.org>; Fri, 24 Oct 2014 11:50:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=dqelqvCLR9tsS/lM29xUSVIPci3L+HXk5uWsE29jEbE=;
	b=JMF6A+TCC4tt2TxcuxbEMd01SUl8YI2Gu9bqmuInBM62eEBTk18YJD32vIg0IOqYR4
	a8+0JtV9J9zlKVu0Rk/KPtCuiec5Q+bbekW9OgADROgVfT3gDFpRI6i339ggX38CoU2/
	dZSLkKp+hJEpiG9g2I5JYqeQXOEAG4Wv3NLE5LtpWoONRDKlfsXrp+GVJ/Y0vX7Gknd9
	COLxA1YwJffkviEJM5rUg68MweiR6inu2sUtECrg8zm61M3/6jpoRXvd0v7b9T3QOsgO
	xN9KC6v/aeni7ms7rmDhp0Y3PKIlcCFNQcSUE/caLDz/+RnvgxSEEJEpISDNCS51A2Xp
	wrUA==
MIME-Version: 1.0
X-Received: by 10.202.179.10 with SMTP id c10mr1621808oif.102.1414176621756;
	Fri, 24 Oct 2014 11:50:21 -0700 (PDT)
Received: by 10.182.68.68 with HTTP; Fri, 24 Oct 2014 11:50:21 -0700 (PDT)
In-Reply-To: <23F75FF8-A1AA-4BE0-9CB6-1AC8C7F78CD3@colorremedies.com>
References: <23F75FF8-A1AA-4BE0-9CB6-1AC8C7F78CD3@colorremedies.com>
Date: Fri, 24 Oct 2014 14:50:21 -0400
Message-ID: <CAKCeAn80Td8z4jCaCYVei9GX0OgChfkKSO3eg6VpRA1-OzCC4w@mail.gmail.com>
Subject: Re: GRUB booting Mac OS X (xnu)
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113ce1483085c105062fa737
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::231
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
X-List-Received-Date: Fri, 24 Oct 2014 18:50:28 -0000

--001a113ce1483085c105062fa737
Content-Type: text/plain; charset=UTF-8

On Friday, October 24, 2014, Chris Murphy <lists@colorremedies.com> wrote:

> We need to re-evaluate how GRUB will boot OS X for the following reasons:
>
> 1. Apple OS X 10.10 (just released) now by default converts for existing,
> and new installs, the partition to use their "LVM-like" technology, called
> Core Storage. Neither GRUB nor Linux can read this format.


I believe there wasn't more published on this. Why would Apple do this? It
makes resizing disks 10x harder...


>  So the xnu module can't locate xnu to directly boot it, nor do
> grub-mkconfig+os-prober even find that there's an OS X installation
> available, to know to create boot entries for it. This is probably the
> biggest show stopper problem; as a majority of OS X users are expected to
> be using 10.10 by the end of the year, if historical upgrade behavior
> applies.
>
> 2. Increasingly, users are using OS X's full disk encryption (FileVault
> 2), which likewise uses Core Storage. GRUB xnu modules can't boot this
> either, even if the user hasn't upgraded to OS X 10.10 (applies to 10.7
> released 4 years ago, and newer OS versions).
>
> 3. The existing GRUB xnu modules don't support signature verification, so
> it's a problem for distributions that create a prebaked grubx64.efi that's
> signed, because potentially arbitrary code can be executed by including the
> xnu module in the prebaked binary. So distributions aren't doing this,
> meaning it's not available, and thus xnu based boot entries for OS X fail
> (and have been failing for a couple years).
>
> 4. Since OS X 10.8 there's no longer a 32-bit kernel, so the 32-bit kernel
> boot option is obsolete.
>
> My suggestion is that GRUB chainload the Apple bootloader, which is found
> on an unencrypted HFS+ formatted volume, with a unique partition type GUID:
> 426F6F74-0000-11AA-AA11-00306543ECAC (Apple Boot partition), colloquially
> called "Recovery HD". This used to work with GRUB2 of some version (?) but
> isn't anymore and I'm not sure why.
> https://savannah.gnu.org/bugs/?42954
> https://bugzilla.redhat.com/show_bug.cgi?id=1128374
>
> Once the Apple bootloader is chainloaded, it can of course read Core
> Storage volumes, encrypted or not, and properly ask for user authentication
> if the volume is encrypted. So it seems like the simplest solution.


Apologies for my ignorance, but isn't how OS X has traditionally been
booted with GRUB to begin with?

I don't see how this will work. My understanding is that the Recovery HD
contains an install of OS X that is specifically designed to recovery the
OS X copy on the main user partition. Wouldn't chain loading the boot
loader in this partition just boot the Recovery software, and not the
actual OS X system that the user actually intends to use?


>
>
> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113ce1483085c105062fa737
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Friday, October 24, 2014, Chris Murphy &lt;<a href=3D"mailto:lists@color=
remedies.com">lists@colorremedies.com</a>&gt; wrote:<br><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">We need to re-evaluate how GRUB will boot OS X for the follow=
ing reasons:<br>
<br>
1. Apple OS X 10.10 (just released) now by default converts for existing, a=
nd new installs, the partition to use their &quot;LVM-like&quot; technology=
, called Core Storage. Neither GRUB nor Linux can read this format.</blockq=
uote><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex"></blockquote><div><br></div><div>I beli=
eve there wasn&#39;t more published on this. Why would Apple do this? It ma=
kes resizing disks 10x harder...</div><div>=C2=A0</div><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">=C2=A0So the xnu module can&#39;t locate xnu to directly boot it=
, nor do grub-mkconfig+os-prober even find that there&#39;s an OS X install=
ation available, to know to create boot entries for it. This is probably th=
e biggest show stopper problem; as a majority of OS X users are expected to=
 be using 10.10 by the end of the year, if historical upgrade behavior appl=
ies.<br>
<br>
2. Increasingly, users are using OS X&#39;s full disk encryption (FileVault=
 2), which likewise uses Core Storage. GRUB xnu modules can&#39;t boot this=
 either, even if the user hasn&#39;t upgraded to OS X 10.10 (applies to 10.=
7 released 4 years ago, and newer OS versions).<br>
<br>
3. The existing GRUB xnu modules don&#39;t support signature verification, =
so it&#39;s a problem for distributions that create a prebaked grubx64.efi =
that&#39;s signed, because potentially arbitrary code can be executed by in=
cluding the xnu module in the prebaked binary. So distributions aren&#39;t =
doing this, meaning it&#39;s not available, and thus xnu based boot entries=
 for OS X fail (and have been failing for a couple years).<br>
<br>
4. Since OS X 10.8 there&#39;s no longer a 32-bit kernel, so the 32-bit ker=
nel boot option is obsolete.<br>
<br>
My suggestion is that GRUB chainload the Apple bootloader, which is found o=
n an unencrypted HFS+ formatted volume, with a unique partition type GUID: =
426F6F74-0000-11AA-AA11-00306543ECAC (Apple Boot partition), colloquially c=
alled &quot;Recovery HD&quot;. This used to work with GRUB2 of some version=
 (?) but isn&#39;t anymore and I&#39;m not sure why.<br>
<a href=3D"https://savannah.gnu.org/bugs/?42954" target=3D"_blank">https://=
savannah.gnu.org/bugs/?42954</a><br>
<a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D1128374" target=3D=
"_blank">https://bugzilla.redhat.com/show_bug.cgi?id=3D1128374</a><br>
<br>
Once the Apple bootloader is chainloaded, it can of course read Core Storag=
e volumes, encrypted or not, and properly ask for user authentication if th=
e volume is encrypted. So it seems like the simplest solution.</blockquote>=
<div><br></div><div>Apologies for my ignorance, but isn&#39;t how OS X has =
traditionally been booted with GRUB to begin with?</div><div><br></div><div=
>I don&#39;t see=C2=A0how this will work. My understanding is that the Reco=
very HD contains an install of OS X that is specifically designed to recove=
ry the OS X copy on the main user partition. Wouldn&#39;t chain loading the=
 boot loader in this partition just boot the Recovery software, and not the=
 actual OS X system that the user actually intends to use?</div><div>=C2=A0=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">
<br>
<br>
Chris Murphy<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Grub-dev=
el@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote>

--001a113ce1483085c105062fa737--

