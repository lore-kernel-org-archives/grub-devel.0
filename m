Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RVIC1-0006As-Nd
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2011 02:33:29 -0500
Received: from eggs.gnu.org ([140.186.70.92]:41330)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RVIBy-0006Ad-5O
	for grub-devel@gnu.org; Tue, 29 Nov 2011 02:33:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RVIBw-0007PD-8G
	for grub-devel@gnu.org; Tue, 29 Nov 2011 02:33:25 -0500
Received: from mail-gx0-f169.google.com ([209.85.161.169]:35811)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RVIBw-0007P4-3f
	for grub-devel@gnu.org; Tue, 29 Nov 2011 02:33:24 -0500
Received: by ggnq4 with SMTP id q4so2116016ggn.0
	for <grub-devel@gnu.org>; Mon, 28 Nov 2011 23:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=2XOVUK7s4EjOaOlzAkea48nKUcclL8E8E+KAcQ8DN8s=;
	b=qom/joWa4UMBvrqDvqmd7nmDQhpKLBqesDom5EvXL4fy+yflEL4UW+SLxGgrjHbbB8
	WfDl1WeusCEJfUdQQOaEva3mx/QyMkAi5Nmqv8uGf7ND4g1ZRcEGvBxO9d0aOzqErlB9
	JuHpA9N6eBlm4CxWSZT2jx8zQKiX3QO5OamPU=
Received: by 10.68.30.10 with SMTP id o10mr61200144pbh.131.1322552002160; Mon,
	28 Nov 2011 23:33:22 -0800 (PST)
MIME-Version: 1.0
Received: by 10.142.50.17 with HTTP; Mon, 28 Nov 2011 23:25:04 -0800 (PST)
In-Reply-To: <36DA8C1F-F042-48E9-A552-3B1C076306DA@oracle.com>
References: <4ED38BC0.6090100@gmail.com> <4ED409C8.1000307@gmail.com>
	<36DA8C1F-F042-48E9-A552-3B1C076306DA@oracle.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Tue, 29 Nov 2011 12:55:04 +0530
Message-ID: <CAMPnHXygSyM=JuOgreKX-B33LM49S+KirM018h83mYeotJUNkw@mail.gmail.com>
Subject: Re: [PATCH, RFC, RFT] Mactel integration
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec51dd69b492a2504b2daa277
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.169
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
X-List-Received-Date: Tue, 29 Nov 2011 07:33:27 -0000

--bcaec51dd69b492a2504b2daa277
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 29, 2011 at 12:04, Seth Goldberg <seth.goldberg@oracle.com>wrot=
e:

>
> On Nov 28, 2011, at 2:23 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko w=
rote:
>
> > On 28.11.2011 14:25, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> >> Hello all. Based on the information from
> http://mjg59.dreamwidth.org/7468.html I intend to add support for such
> install. It requires a small HFS+ volume mounted at /boot/mactel. I also
> simplify handling of EFI directories by adding explicit option to specify
> it and removing some "compatibility" kludges (they don't make anything
> compatible with anything since "old behaviour" was mostly not to install =
at
> all) which made the code in question difficult to maintain. Patch attache=
d
> and branch "mactel" pushed.
> > Now attached the right patch.
> >> I've tested only as far as to see the appropriate directory structure
> in place. Can anybody test it on real mac?
> >>
> >
>
>   The only thing I'd suggest, after some more thought, is to remove
> --efi-directory and just use the install_device (the non-option arg given
> to grub-install) as the EFI directory -- this is also most-consistent wit=
h
> the usage a user might expect (IMHO).
>

The --efi-directory option does same thing as --root-directory option for
specifying mountpoint of UEFISYS partition. At first I thought grub-install
now allows specifying the EXACT directory where all the files aka grub.efi
, *.mod and grub.cfg should exist.

From my understanding of how grub-install works, if I specify

--efi-directory=3D/boot/efi --bootloader-id=3Dgrub2

grubx64.efi is installed at /boot/efi/efi/grub2/grubx64.efi ,  but the
modules are located at /boot/grub (which is $grubdir aka prefix set in
grubx64.efi/core.efi). But this again creates confusion for some users who
have to find out the "actual" prefix dir in case he/she wants to modify
grub.cfg and grubenv in that dir. The only way to force grub-install to
install "everything" in /boot/efi/efi/grub/ is to use

--efi-directory=3D/boot/efi --boot-directory=3D/boot/efi/efi
--bootloader-id=3Dgrub

Even if I use

--efi-directory=3D/boot/efi --boot-directory=3D/boot/efi/efi
--bootloader-id=3Dgrub2

I get /boot/efi/efi/grub/{core.efi,*.mod} and
/boot/efi/efi/grub2/grubx64.efi . Is there any option to specify to exact
dir (both for grub-install and grub-mkconfig and other related scripts
which use --boot-dir and --root-dir)?

I don't know whether it is okay to compare grub2 with syslinux, but
extlinux provides --install option to specify the directory where ALL
syslinux related files are present, no --root-dir , --boot-dir ,
--bootloader-id confusion. I want all files under one dir
(/boot/efi/efi/grub2, not referencing to /boot/grub or /boot/efi/efi/grub).
Thanks in advance.

Regards.

Keshav

--bcaec51dd69b492a2504b2daa277
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">On Tue, Nov 29, 2011 at 12:04, Seth Goldberg <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:seth.goldberg@oracle.com">seth.goldber=
g@oracle.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">

<div class=3D"im"><br>
On Nov 28, 2011, at 2:23 PM, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbin=
enko wrote:<br>
<br>
</div><div><div class=3D"h5">&gt; On 28.11.2011 14:25, Vladimir &#39;=CF=86=
-coder/phcoder&#39; Serbinenko wrote:<br>
&gt;&gt; Hello all. Based on the information from <a href=3D"http://mjg59.d=
reamwidth.org/7468.html" target=3D"_blank">http://mjg59.dreamwidth.org/7468=
.html</a> I intend to add support for such install. It requires a small HFS=
+ volume mounted at /boot/mactel. I also simplify handling of EFI directori=
es by adding explicit option to specify it and removing some &quot;compatib=
ility&quot; kludges (they don&#39;t make anything compatible with anything =
since &quot;old behaviour&quot; was mostly not to install at all) which mad=
e the code in question difficult to maintain. Patch attached and branch &qu=
ot;mactel&quot; pushed.<br>


&gt; Now attached the right patch.<br>
&gt;&gt; I&#39;ve tested only as far as to see the appropriate directory st=
ructure in place. Can anybody test it on real mac?<br>
&gt;&gt;<br>
&gt;<br>
<br>
</div></div> =C2=A0The only thing I&#39;d suggest, after some more thought,=
 is to remove --efi-directory and just use the install_device (the non-opti=
on arg given to grub-install) as the EFI directory -- this is also most-con=
sistent with the usage a user might expect (IMHO).<br>


<span class=3D"HOEnZb"><font color=3D"#888888"></font></span></blockquote><=
div><br>The --efi-directory option does same thing as --root-directory opti=
on for specifying mountpoint of UEFISYS partition. At first I thought grub-=
install now allows specifying the EXACT directory where all the files aka g=
rub.efi , *.mod and grub.cfg should exist.<br>

<br>From my understanding of how grub-install works, if I specify<br><br>--=
efi-directory=3D/boot/efi --bootloader-id=3Dgrub2 <br><br>grubx64.efi is in=
stalled at /boot/efi/efi/grub2/grubx64.efi ,=C2=A0 but the modules are loca=
ted at /boot/grub (which is $grubdir aka prefix set in grubx64.efi/core.efi=
). But this again creates confusion for some users who have to find out the=
 &quot;actual&quot; prefix dir in case he/she wants to modify grub.cfg and =
grubenv in that dir. The only way to force grub-install to install &quot;ev=
erything&quot; in /boot/efi/efi/grub/ is to use<br>

<br>--efi-directory=3D/boot/efi --boot-directory=3D/boot/efi/efi --bootload=
er-id=3Dgrub<br><br>Even if I use<br><br>--efi-directory=3D/boot/efi --boot=
-directory=3D/boot/efi/efi --bootloader-id=3Dgrub2<br><br>I get /boot/efi/e=
fi/grub/{core.efi,*.mod} and /boot/efi/efi/grub2/grubx64.efi . Is there any=
 option to specify to exact dir (both for grub-install and grub-mkconfig an=
d other related scripts which use --boot-dir and --root-dir)?<br>

<br>I don&#39;t know whether it is okay to compare grub2 with syslinux, but=
 extlinux provides --install option to specify the directory where ALL sysl=
inux related files are present, no --root-dir , --boot-dir , --bootloader-i=
d confusion. I want all files under one dir (/boot/efi/efi/grub2, not refer=
encing to /boot/grub or /boot/efi/efi/grub). Thanks in advance.<br>

<br>Regards.<br><br>Keshav<br>
<br></div></div><br>

--bcaec51dd69b492a2504b2daa277--

