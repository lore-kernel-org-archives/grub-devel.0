Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lm7QU-0003pn-HQ
	for mharc-grub-devel@gnu.org; Tue, 24 Mar 2009 10:16:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lm7QT-0003pi-Ds
	for grub-devel@gnu.org; Tue, 24 Mar 2009 10:16:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lm7QS-0003pW-PN
	for grub-devel@gnu.org; Tue, 24 Mar 2009 10:16:21 -0400
Received: from [199.232.76.173] (port=53952 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lm7QS-0003pT-Lu
	for grub-devel@gnu.org; Tue, 24 Mar 2009 10:16:20 -0400
Received: from yx-out-1718.google.com ([74.125.44.158]:25142)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1Lm7QS-0006AU-9m
	for grub-devel@gnu.org; Tue, 24 Mar 2009 10:16:20 -0400
Received: by yx-out-1718.google.com with SMTP id 3so1773157yxi.66
	for <grub-devel@gnu.org>; Tue, 24 Mar 2009 07:16:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=MvM48cy5ZN3gU99CTeQYoPNmltfqQbiUQcz8ffIG2GI=;
	b=wBkiESDehpjuBPBipHe3iRsjCwVyYxpZ2X6j9KmEl4h9ApeMBSPV68EieSJbmGJVnY
	shLylNSzPTw+ihNWOwbqnDHo9uN/0h6FvuRh9Todr0awxUyphZk/NI75+ly5pWw9hoED
	PV+n5Qo3KoRnJoZUTty+lH+3Bk9jSwRNzuR/I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=GuIVN1u0BhKR97ul0sevLj+lFcgjnuh3buV1O+G3ocRBaJ/WRIv+ncDEHqpd/HVv7r
	TvSOcSKrP5qfoOHKiVYioDO3cmeWnxojHpxi2lFPaarKrPosar/R+DYj/ELmdMDEkyTU
	nXHnPF5q36bbTZG63yZrCZFThFEgUNUTRqDT8=
MIME-Version: 1.0
Received: by 10.90.53.5 with SMTP id b5mr4848387aga.91.1237904178832; Tue, 24 
	Mar 2009 07:16:18 -0700 (PDT)
In-Reply-To: <ca0f59980903210338t7e479dhf2ce69207c450c62@mail.gmail.com>
References: <ca0f59980903210338t7e479dhf2ce69207c450c62@mail.gmail.com>
Date: Wed, 25 Mar 2009 01:16:15 +1100
Message-ID: <48f46e890903240716x4aec7666i6c256865934dee6e@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636283b0ad8657f0465de0684
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New frame buffer detection algorithm and loadrom
	command for efi platform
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
X-List-Received-Date: Tue, 24 Mar 2009 14:16:21 -0000

--001636283b0ad8657f0465de0684
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,
svn rev 2043 patched loadrom.diff on imac81 with ati fglrx.

I find loadrom needs time when called in menuentry, otherwise linux load
fails or loadrom fails. So I had to use sleep.
Then it works very nicely.
----------------------
insmod sleep

menuentry "loadrom hd0,4 sda4" {
search --set /ivt.bin
loadrom /bios.bin /ivt.bin
sleep 1
root=hd0,4
linux /vmlinuz root=/dev/sda4 video=vesafb
initrd /initrd.img
}

This is not apparent from command line with manual entry pauses.
---------------------------------

2009/3/21 Bean <bean123ch@gmail.com>

> Hi,
>
> This patch improves the frame buffer detection algorithm. It uses pci
> to find the video memory base, then scan it for frame buffer.
>
> It also add a loadrom command which can be used to enable accel
> graphic driver. The idea is that you can grab the video bios dump, and
> optionally the IVT from pc mode, then load them in efi.
>
> To grab bios dump:
> sudo dd if=/dev/mem of=bios.bin bs=65536 skip=12 count=1
>
> You can also include the system bios by changing the count to 4.
>
> To grab IVT dump:
> sudo dd if=/dev/mem of=ivt.bin bs=1024 count=1
>
> Then, to load them in grub-efi (ivt.bin is optionally):
> loadrom /bios.bin /ivt.bin
>
> Here are some of the findings concerning different video cards:
>
> Old 32-bit efi model, intel card:
> Works with intel driver, no need to load vbios or ivt.
>
> New 64-bit efi model, intel card:
> Works with intel driver, needs to load vbios.
>
> New 64-bit efi model, nvidia card:
> Works with nvidia driver, no needs to load vbios or ivt. However, the
> backlight value is set too low so desktop is barely visible. You need
> to use a small tool to adjust backlight. The nv driver doesn't work.
>
> New 64-bit efi model, ati radeon card:
> Works with fglrx driver, needs to load vbios and ivt. The radeonhd
> driver doesn't work.
>
> --
> Bean
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Cros (pxw)

--001636283b0ad8657f0465de0684
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi,<div><br></div><div><div>svn rev 2043 patched loadrom.diff on imac81 wit=
h ati fglrx.</div><div><br></div><div>I find loadrom needs time when called=
 in menuentry, otherwise linux load fails or loadrom fails. So I had to use=
 sleep.</div>
<div>Then it works very nicely.</div><div>----------------------</div><div>=
insmod sleep</div><div><br></div><div>menuentry &quot;loadrom hd0,4 sda4&qu=
ot; {</div><div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	<=
/span>search --set /ivt.bin</div>
<div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>loadr=
om /bios.bin /ivt.bin</div><div><span class=3D"Apple-tab-span" style=3D"whi=
te-space:pre">	</span>sleep 1</div><div><span class=3D"Apple-tab-span" styl=
e=3D"white-space:pre">	</span>root=3Dhd0,4</div>
<div><span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>linux=
 /vmlinuz root=3D/dev/sda4 video=3Dvesafb</div><div><span class=3D"Apple-ta=
b-span" style=3D"white-space:pre">	</span>initrd /initrd.img</div><div>}</d=
iv><div>
<br></div><div>This is not apparent from command line with manual entry pau=
ses.</div><div>---------------------------------</div><br><div class=3D"gma=
il_quote">2009/3/21 Bean <span dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@=
gmail.com">bean123ch@gmail.com</a>&gt;</span><br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;">Hi,<br>
<br>
This patch improves the frame buffer detection algorithm. It uses pci<br>
to find the video memory base, then scan it for frame buffer.<br>
<br>
It also add a loadrom command which can be used to enable accel<br>
graphic driver. The idea is that you can grab the video bios dump, and<br>
optionally the IVT from pc mode, then load them in efi.<br>
<br>
To grab bios dump:<br>
sudo dd if=3D/dev/mem of=3Dbios.bin bs=3D65536 skip=3D12 count=3D1<br>
<br>
You can also include the system bios by changing the count to 4.<br>
<br>
To grab IVT dump:<br>
sudo dd if=3D/dev/mem of=3Divt.bin bs=3D1024 count=3D1<br>
<br>
Then, to load them in grub-efi (ivt.bin is optionally):<br>
loadrom /bios.bin /ivt.bin<br>
<br>
Here are some of the findings concerning different video cards:<br>
<br>
Old 32-bit efi model, intel card:<br>
Works with intel driver, no need to load vbios or ivt.<br>
<br>
New 64-bit efi model, intel card:<br>
Works with intel driver, needs to load vbios.<br>
<br>
New 64-bit efi model, nvidia card:<br>
Works with nvidia driver, no needs to load vbios or ivt. However, the<br>
backlight value is set too low so desktop is barely visible. You need<br>
to use a small tool to adjust backlight. The nv driver doesn&#39;t work.<br=
>
<br>
New 64-bit efi model, ati radeon card:<br>
Works with fglrx driver, needs to load vbios and ivt. The radeonhd<br>
driver doesn&#39;t work.<br>
<br>
--<br>
<font color=3D"#888888">Bean<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><=
br>
</div>

--001636283b0ad8657f0465de0684--


