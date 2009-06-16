Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGgVo-0006RK-0G
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 17:48:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGgVl-0006QW-RJ
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:48:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGgVh-0006OA-10
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:48:09 -0400
Received: from [199.232.76.173] (port=36417 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGgVg-0006O3-Sd
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:48:04 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:39797)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <usercheg@gmail.com>) id 1MGgVg-0007oy-Cw
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:48:04 -0400
Received: by ewy6 with SMTP id 6so669196ewy.42
	for <grub-devel@gnu.org>; Tue, 16 Jun 2009 14:48:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=daATgHhWsN8vP+nI04vkWwYdU1oQ64fYpXKE4Z7LyqQ=;
	b=LwIwyVGO3/jhZiBrbAy0R8hzXAdmzMSdhelE04Y6LDC/4rSKM/1SCt4IikKsn83wgv
	IC1cWi+AykU9F/VDEVZDoCb1wOpoiJtFeFkwUK4gyWaXfDbCuhgCC3GFayKpGV6Bp4Cu
	NYqRBSZUH+kVecMe37q1c254hdeAlqJ2cMlZg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=ViHSjGMa4qyTXsUjZX0ooSxQNsmLHECFdSKzTKlC+gLPQR4JtaDVUqnlncIqY+ViR7
	24Urdy2Ipasr0W6zbBzRWP4qVUwVOT4Vr2p8VO8J60211aSQcktKxVOccC4rNx9F9lzf
	GRrr3UbYrj76qW9g2OCKJgaMwz4IXo0N/PVPg=
MIME-Version: 1.0
Received: by 10.210.115.15 with SMTP id n15mr6146071ebc.20.1245188883574; Tue, 
	16 Jun 2009 14:48:03 -0700 (PDT)
In-Reply-To: <d7ead6de0906161425s64a10415w65aca9ef4a5eae4a@mail.gmail.com>
References: <fd8d61830906151241n64598813me2aad1eb3b5a6408@mail.gmail.com>
	<d7ead6de0906151305l17f8c0c1rabb62f6680a3f522@mail.gmail.com>
	<fd8d61830906151444g7a5a860eyc5e62b22f80f1488@mail.gmail.com>
	<d7ead6de0906151501rb12a392p322c8683f260812b@mail.gmail.com>
	<1245106283.10970.51.camel@mj>
	<fd8d61830906161407s26ad574bh4dcc96022d628c07@mail.gmail.com>
	<d7ead6de0906161425s64a10415w65aca9ef4a5eae4a@mail.gmail.com>
Date: Wed, 17 Jun 2009 00:48:03 +0300
Message-ID: <fd8d61830906161448r56019e04w6123a43eecfebbc5@mail.gmail.com>
From: uzer cheg <usercheg@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c1bb815715f046c7e2164
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: how to boot Xen Dom0 in Grub2 SVN trunk
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Jun 2009 21:48:10 -0000

--0015174c1bb815715f046c7e2164
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Thank you for advice. It's certainly what I planned to do tomorrow.Vladimir,
I'm going to test Grub2 on mu Xserve is case of successful Xen Dom0 on Bios
PC.

As I see posted modmem.diff and posted before efiboot.diff both contains
patches for loader/i386/multiboot.c
Which code is actual for my EFI testing purpose?

Thank you in advance, usercheg.


On Wed, Jun 17, 2009 at 12:25 AM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> It should be ok. Be sure to have a kernel with dom0 support. My
> recommendation is a kernel from git
>
> git://git.kernel.org/pub/scm/linux/kernel/git/jeremy/xen.git
>
> branch xen-tip/master
> With enabled paravirtops
>
> more details on: http://wiki.xensource.com/xenwiki/XenParavirtOps
>

--0015174c1bb815715f046c7e2164
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Thank you for advice.=A0<div>It&#39;s=A0certainly=A0what I planned to do to=
morrow.<div>Vladimir, I&#39;m going to test Grub2 on mu Xserve is case of s=
uccessful Xen Dom0 on Bios PC.</div><div><br></div><div>As I see posted mod=
mem.diff and posted before efiboot.diff=A0both=A0contains patches for=A0loa=
der/i386/multiboot.c</div>
<div>Which code is actual for my EFI testing purpose?</div><div><br></div><=
div>Thank you in advance, usercheg.</div><div>=A0=A0</div><div><br><div cla=
ss=3D"gmail_quote">On Wed, Jun 17, 2009 at 12:25 AM, Vladimir &#39;phcoder&=
#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">=
phcoder@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;"><div class=3D"gmail_quote"><div>It should b=
e ok. Be sure to have a kernel with dom0 support. My recommendation is a ke=
rnel from git <br>
<pre>git://<a href=3D"http://git.kernel.org/pub/scm/linux/kernel/git/jeremy=
/xen.git" target=3D"_blank">git.kernel.org/pub/scm/linux/kernel/git/jeremy/=
xen.git</a> <br>
branch xen-tip/master<br>With enabled paravirtops<br></pre>more details on:=
 <a href=3D"http://wiki.xensource.com/xenwiki/XenParavirtOps" target=3D"_bl=
ank">http://wiki.xensource.com/xenwiki/XenParavirtOps</a>=A0</div></div></b=
lockquote>
</div></div></div>

--0015174c1bb815715f046c7e2164--


