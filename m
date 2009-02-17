Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LZI5E-0008Dx-0R
	for mharc-grub-devel@gnu.org; Tue, 17 Feb 2009 00:01:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LZI5C-0008DG-KJ
	for grub-devel@gnu.org; Tue, 17 Feb 2009 00:01:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LZI5A-0008BO-UQ
	for grub-devel@gnu.org; Tue, 17 Feb 2009 00:01:22 -0500
Received: from [199.232.76.173] (port=52772 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LZI5A-0008BL-Rl
	for grub-devel@gnu.org; Tue, 17 Feb 2009 00:01:20 -0500
Received: from wa-out-1112.google.com ([209.85.146.181]:19896)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LZI5A-0004qH-4R
	for grub-devel@gnu.org; Tue, 17 Feb 2009 00:01:20 -0500
Received: by wa-out-1112.google.com with SMTP id k17so1259254waf.26
	for <grub-devel@gnu.org>; Mon, 16 Feb 2009 21:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=ZATELwvSyFWj3MJrx+byI2bLrrRoCUzDaPcHlTRUepc=;
	b=P9tSXpUCbFJpr25Qm5Xv70Jpv27vlJKaZEtrFwN3SW8crvVMTml5kfqUwZRwjlt//L
	3ArXys0neq3s9dHQ4c/JwKUczsco9jHA3BcTIzN+yihXCa0bIlsF/zZf9eU4q0VTEhT/
	ncNMjd7tzbFAJ51JSjI/resyrqwArciNZZMLc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=iNTFW58f6yIco7hv+YXgQYJItZrgN+AnzGSikz8mzWhpMJYYSSmhoKVtCIirgSmmi0
	uGGJrmfRtp3rwn3zo4cuk2tK9OprXDbVe67zXxosB0Ro03gfYf31q3fK+MZ2i66jYfVq
	C1oqEpBlnu8d9XlRCuKLbTBMNoIhE9QfToz1M=
MIME-Version: 1.0
Received: by 10.114.157.1 with SMTP id f1mr2454468wae.43.1234846878240; Mon, 
	16 Feb 2009 21:01:18 -0800 (PST)
In-Reply-To: <ca0f59980902161902s183101b7jed2df851f0652d21@mail.gmail.com>
References: <4999EE71.100@gmail.com>
	<48f46e890902161856p59ea40acxdb26903f02d3238f@mail.gmail.com>
	<ca0f59980902161902s183101b7jed2df851f0652d21@mail.gmail.com>
Date: Tue, 17 Feb 2009 16:01:18 +1100
Message-ID: <48f46e890902162101q7f4a2feau443791fe27ff0014@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636456fd68790b004631631ae
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub_machine_fini on efi systems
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
X-List-Received-Date: Tue, 17 Feb 2009 05:01:23 -0000

--001636456fd68790b004631631ae
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

1. Initially - With 2GB RAM

Imac8,1 has 256MB VRAM Radeon HD2600 1920x1200
MBP4,1 has 512MB VRAM Nvidia 8600 1920x1200

Imac8,1 grub boot linux shows Video frame buffer at 90520000 and blank
screen.

MBP4,1  gives 90000000 and scrambled video.

2. By overriding video_base  to set it at 2GB

grub_linux_setup_video ()

video_base = 0;
  grub_pci_iterate (grub_find_video_card);
/* override */
video_base = 0x80000000;

Result  -
MBP gets readable text screens from kernel boot and init.
Imac gets scrambled video (better than nothing)

3. further fiddling with
grub_linux_setup_video()

params->lfb_line_len = 8192;
 changed fromm 8192 to = width*4 gets clear script for Imac, but MBP wants
8192.

4. The results with 4GB RAM will differ I expect, and later effects unknown
as the linux initialization is not completing (other issues with libata).


On Tue, Feb 17, 2009 at 2:02 PM, Bean <bean123ch@gmail.com> wrote:

> On Tue, Feb 17, 2009 at 10:56 AM, Peter Cros <pxwpxw8@gmail.com> wrote:
> > There is also a problem with Apple 64 bit grub.efi booting ubuntu 2.6.27
> > linux in which the kernel is booted and starting but all video is lost
> after
> > the boot command. I don't know if there may be a connection.
> >  A temporary fix is to change Video frame buufer settings in
> > /loader/i386/efi/linux.c:
> > grub_find_video_card and grub_linux_setup_video
> > Then proceeds to the next bug (libata hangup during initrd ).
>
> Hi,
>
> What's your frame buffer address, does grub_find_video_card detect it wrong
> ?
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros

--001636456fd68790b004631631ae
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div>1. Initially - With 2GB RAM</div><div><br></div><div>Imac8,1 has 256MB=
 VRAM Radeon HD2600 1920x1200</div><div>MBP4,1 has 512MB VRAM Nvidia 8600 1=
920x1200</div><div><br></div><div>Imac8,1 grub boot linux shows Video frame=
 buffer at 90520000 and blank screen.</div>
<div><br></div><div>MBP4,1 &nbsp;gives 90000000 and scrambled video.</div><=
div><br></div><div>2. By overriding video_base &nbsp;to set it at 2GB</div>=
<div><br></div><div>grub_linux_setup_video ()</div><div><br></div><div>vide=
o_base =3D 0;</div>
<div>&nbsp;&nbsp;grub_pci_iterate (grub_find_video_card);</div><div>/* over=
ride */</div><div>video_base =3D 0x80000000;</div><div><br></div><div>Resul=
t &nbsp;-&nbsp;</div><div>MBP gets readable text screens from kernel boot a=
nd init.</div><div>
Imac gets scrambled video (better than nothing)&nbsp;</div><div><br></div><=
div>3. further fiddling with</div><div>grub_linux_setup_video()</div><div><=
br></div><div>params-&gt;lfb_line_len =3D 8192;</div><div>&nbsp;changed fro=
mm 8192 to =3D width*4 gets clear script for Imac, but MBP wants 8192.</div=
>
<div><br></div><div>4. The results with 4GB RAM will differ I expect, and l=
ater effects unknown as the linux initialization is not completing (other i=
ssues with libata).</div><div><br></div><br><div class=3D"gmail_quote">On T=
ue, Feb 17, 2009 at 2:02 PM, Bean <span dir=3D"ltr">&lt;<a href=3D"mailto:b=
ean123ch@gmail.com">bean123ch@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;"><div class=3D"Ih2E3d">On Tue, Feb 17, 2009 =
at 10:56 AM, Peter Cros &lt;<a href=3D"mailto:pxwpxw8@gmail.com">pxwpxw8@gm=
ail.com</a>&gt; wrote:<br>

&gt; There is also a problem with Apple 64 bit grub.efi booting ubuntu 2.6.=
27<br>
&gt; linux in which the kernel is booted and starting but all video is lost=
 after<br>
&gt; the boot command. I don&#39;t know if there may be a connection.<br>
&gt; &nbsp;A temporary fix is to change Video frame buufer settings in<br>
&gt; /loader/i386/efi/linux.c:<br>
&gt; grub_find_video_card and grub_linux_setup_video<br>
&gt; Then proceeds to the next bug (libata hangup during initrd ).<br>
<br>
</div>Hi,<br>
<br>
What&#39;s your frame buffer address, does grub_find_video_card detect it w=
rong ?<br>
<br>
--<br>
<font color=3D"#888888">Bean<br>
</font><div><div></div><div class=3D"Wj3C7c"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros<br>

--001636456fd68790b004631631ae--


