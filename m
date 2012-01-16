Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RmoOf-000439-EH
	for mharc-grub-devel@gnu.org; Mon, 16 Jan 2012 10:22:57 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36483)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1RmoOT-00042g-Ob
	for grub-devel@gnu.org; Mon, 16 Jan 2012 10:22:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1RmoOM-0001Nv-9E
	for grub-devel@gnu.org; Mon, 16 Jan 2012 10:22:45 -0500
Received: from mail-lpp01m010-f41.google.com ([209.85.215.41]:35835)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cumulusnimbus@gmail.com>) id 1RmoOL-0001Np-QV
	for grub-devel@gnu.org; Mon, 16 Jan 2012 10:22:38 -0500
Received: by lagj5 with SMTP id j5so1958526lag.0
	for <grub-devel@gnu.org>; Mon, 16 Jan 2012 07:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=x06+wF4LJMzrJHu8I+PtIQUoyNrBSWiKyVi/ktqFeP0=;
	b=uOJvZBMIYTXxG4V5GUGUhkT758DGhuAg9aw0WDjLjM3eWs21zeFnseXnbA2cL6cqFd
	PC1v7uPw79FrdFQQn5I0HorWM2eKG/VYCYVnOwZGE5Q28U2WM9dvXCTw0qy09o29705C
	Elt1r/KDkDaZGclD74nZ8VCXsyr8FV9TjRgRE=
MIME-Version: 1.0
Received: by 10.152.147.103 with SMTP id tj7mr6350536lab.3.1326727356821; Mon,
	16 Jan 2012 07:22:36 -0800 (PST)
Received: by 10.152.102.146 with HTTP; Mon, 16 Jan 2012 07:22:36 -0800 (PST)
In-Reply-To: <4F143983.7030407@ubuntu.com>
References: <CAHtC_A36sRnXhkABQT+V0nEc3267gg916HOeVDp-8S+qCADa0g@mail.gmail.com>
	<4F143983.7030407@ubuntu.com>
Date: Mon, 16 Jan 2012 16:22:36 +0100
Message-ID: <CAHtC_A23KN_uOr5TeTkOdYLw-=Db8eXU5QH-tJ9H50_hhAKbFw@mail.gmail.com>
Subject: Re: Multiboot video mode request on EFI-gop
From: Thomas Nilsen <cumulusnimbus@gmail.com>
To: Phillip Susi <psusi@ubuntu.com>
Content-Type: multipart/alternative; boundary=e89a8f234d2bd12eb904b6a6c8ea
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 16 Jan 2012 15:22:55 -0000

--e89a8f234d2bd12eb904b6a6c8ea
Content-Type: text/plain; charset=UTF-8

Hi,

I think i might have explained myself incorrect.

What i mean is:

1. Grub2 runs very well on BIOS & (U)EFI bios. Nice graphics as requested
in gfxmode etc.

2. Grub2 loads multiboot kernel and gives it its requested videomode (from
the videomode request part of multibootheader)

3. Grub2 does NOT load multiboot kernel and gives it its requested
videomode. It seems to give it its mode, but the info is not right in the
multiboot parameters.. So the "kernel" cannot tell what mode it is, where
its LFB is and bpp etc.

Conclusion:

So what i think is happening (not happening) is that when using GOP and not
VBE (for bios) then the updating of the multibootparams are not handled
correctly.. It might be my mistake, but i cannot seem to get it working..
(might be my code that is not right..)

regards
Thomas

2012/1/16 Phillip Susi <psusi@ubuntu.com>

> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> On 1/16/2012 5:24 AM, Thomas Nilsen wrote:
> > Im thinking since its the efi-gop driver/module that handles video
> > mode on EFI boot this could probably be used when booting the same
> > way that vbe module does the change before executing the kernel.
>
> That's exactly what it is for.  Make sure you have that module loaded.
>
> > Im interrested in contributing on fixing this if someone with some
> > information can point me where to start off if someone knows whats
> > missing, or maby what is going wrong. I will start doing some
> > research aswell, but help is very much appreciated.
>
> If the GOP module is loaded and you are not satisfied with the video
> modes it provides, then AFAIK, you will need to either try a different
> motherboard ( that has a different EFI GOP implementation ) or get the
> specs for your video card and write your own EFI GOP driver.
>
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v2.0.17 (MingW32)
> Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/
>
> iQEcBAEBAgAGBQJPFDmDAAoJEJrBOlT6nu751w0IAK22Sr9ytvetkJRICpAILYXU
> vR2nPYXb5J8wHoUY3ooCtartmWv1bIs2TMcfjGWtwPyP0GCoJ/kH2XK8ZFx3MsAD
> uZGeKk5qP4x3XDEZvllreYm/tG1lv+Uwh6Bv7BFTGPA10BFFOv/5NRt0tn5RT3ke
> jR2/Fx+RKZ+haw//DhsC87RqhsQg53Wg3PnumpzWL9BU/pH4iajsE3FE8kck3eHK
> DUanFwDMIeu6e2+xPrDtgNdBGZEC0eUzCf5AMZYInCPZ1vJOYGrYGJaUBC6bD+wU
> 2eHED1LKZ3kanPNnsP79AdtmOwFrJ94QW80Cy/hTqLk4bfPkRel9TKzDSJpeRWw=
> =J+5A
> -----END PGP SIGNATURE-----
>

--e89a8f234d2bd12eb904b6a6c8ea
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,<br><br>I think i might have explained myself incorrect.<br><br>What i m=
ean is:<br><br>1. Grub2 runs very well on BIOS &amp; (U)EFI bios. Nice grap=
hics as requested in gfxmode etc.<br><br>2. Grub2 loads multiboot kernel an=
d gives it its requested videomode (from the videomode request part of mult=
ibootheader)<br>
<br>3. Grub2 does NOT load multiboot kernel and gives it its requested vide=
omode. It seems to give it its mode, but the info is not right in the multi=
boot parameters.. So the &quot;kernel&quot; cannot tell what mode it is, wh=
ere its LFB is and bpp etc.<br>
<br>Conclusion:<br><br>So what i think is happening (not happening) is that=
 when using GOP and not VBE (for bios) then the updating of the multibootpa=
rams are not handled correctly.. It might be my mistake, but i cannot seem =
to get it working.. (might be my code that is not right..)<br>
<br>regards<br>Thomas<br><br><div class=3D"gmail_quote">2012/1/16 Phillip S=
usi <span dir=3D"ltr">&lt;<a href=3D"mailto:psusi@ubuntu.com">psusi@ubuntu.=
com</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
-----BEGIN PGP SIGNED MESSAGE-----<br>
Hash: SHA1<br>
<div class=3D"im"><br>
On 1/16/2012 5:24 AM, Thomas Nilsen wrote:<br>
&gt; Im thinking since its the efi-gop driver/module that handles video<br>
&gt; mode on EFI boot this could probably be used when booting the same<br>
&gt; way that vbe module does the change before executing the kernel.<br>
<br>
</div>That&#39;s exactly what it is for. =C2=A0Make sure you have that modu=
le loaded.<br>
<div class=3D"im"><br>
&gt; Im interrested in contributing on fixing this if someone with some<br>
&gt; information can point me where to start off if someone knows whats<br>
&gt; missing, or maby what is going wrong. I will start doing some<br>
&gt; research aswell, but help is very much appreciated.<br>
<br>
</div>If the GOP module is loaded and you are not satisfied with the video<=
br>
modes it provides, then AFAIK, you will need to either try a different<br>
motherboard ( that has a different EFI GOP implementation ) or get the<br>
specs for your video card and write your own EFI GOP driver.<br>
<br>
-----BEGIN PGP SIGNATURE-----<br>
Version: GnuPG v2.0.17 (MingW32)<br>
Comment: Using GnuPG with Mozilla - <a href=3D"http://enigmail.mozdev.org/"=
 target=3D"_blank">http://enigmail.mozdev.org/</a><br>
<br>
iQEcBAEBAgAGBQJPFDmDAAoJEJrBOlT6nu751w0IAK22Sr9ytvetkJRICpAILYXU<br>
vR2nPYXb5J8wHoUY3ooCtartmWv1bIs2TMcfjGWtwPyP0GCoJ/kH2XK8ZFx3MsAD<br>
uZGeKk5qP4x3XDEZvllreYm/tG1lv+Uwh6Bv7BFTGPA10BFFOv/5NRt0tn5RT3ke<br>
jR2/Fx+RKZ+haw//DhsC87RqhsQg53Wg3PnumpzWL9BU/pH4iajsE3FE8kck3eHK<br>
DUanFwDMIeu6e2+xPrDtgNdBGZEC0eUzCf5AMZYInCPZ1vJOYGrYGJaUBC6bD+wU<br>
2eHED1LKZ3kanPNnsP79AdtmOwFrJ94QW80Cy/hTqLk4bfPkRel9TKzDSJpeRWw=3D<br>
=3DJ+5A<br>
-----END PGP SIGNATURE-----<br>
</blockquote></div><br>

--e89a8f234d2bd12eb904b6a6c8ea--

