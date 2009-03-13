Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Li571-00047C-LF
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2009 06:59:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Li570-000469-Gw
	for grub-devel@gnu.org; Fri, 13 Mar 2009 06:59:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Li56v-00044Z-3Z
	for grub-devel@gnu.org; Fri, 13 Mar 2009 06:59:33 -0400
Received: from [199.232.76.173] (port=35967 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Li56u-00044W-U8
	for grub-devel@gnu.org; Fri, 13 Mar 2009 06:59:28 -0400
Received: from rv-out-0708.google.com ([209.85.198.240]:11918)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1Li56u-0000uM-0A
	for grub-devel@gnu.org; Fri, 13 Mar 2009 06:59:28 -0400
Received: by rv-out-0708.google.com with SMTP id k29so56167rvb.6
	for <grub-devel@gnu.org>; Fri, 13 Mar 2009 03:59:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=FbhvLroknwhIXsdGfwsUC/0wxMCDOYDwaC1jy1Xtsik=;
	b=nIzySqDw4ZluK8c0fUmSyXoHe/PbcaJBCL+AYtkzJN4CbG87NrzesOCwQ0ghzo/KYh
	Yy83qjLF6JJwdf/imW5nsAec4QFNN5Bt7RgFk/WreAUjLaxKDcMtkeQSB/iRjQRMvCTU
	YhD2e4CvsiajWVNCIgfp1SCQrwRMDueTYnpRQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=gmcIRYgCmzTbESAcvvlwoGITF6qrM+kyVIAgrtF2C1BJMRxtGRQEW1rd/275NzBAqB
	FgceeafhWPqM10B+l8Zc3GN6Yxa6i/SljGlipTbExSkJOWFYwFZhuULRnPphDKnM9pVb
	di+iFNLZHOBzDP1ySWjQTdSm/0CnDyAPmJI0k=
MIME-Version: 1.0
Received: by 10.142.214.5 with SMTP id m5mr536940wfg.110.1236941965887; Fri, 
	13 Mar 2009 03:59:25 -0700 (PDT)
In-Reply-To: <gpb6mm$579$1@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp6u7p$sc8$1@ger.gmane.org>
	<48f46e890903101858k73ca6673qc56dac25fad8d0d0@mail.gmail.com>
	<gp8k24$d44$1@ger.gmane.org> <gp9d0l$ad1$1@ger.gmane.org>
	<gp9emh$f30$1@ger.gmane.org> <49B83E6B.1040300@gmail.com>
	<gp9f95$f30$3@ger.gmane.org>
	<48f46e890903111917o204a235s7dd808c79f3c184f@mail.gmail.com>
	<gpb6mm$579$1@ger.gmane.org>
Date: Fri, 13 Mar 2009 21:59:25 +1100
Message-ID: <48f46e890903130359r2a8eda3enff50f2db108c7174@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd2e12c7c0a9e0464fdfe34
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Boot delay when using grub.efi on Mac Mini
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
X-List-Received-Date: Fri, 13 Mar 2009 10:59:34 -0000

--000e0cd2e12c7c0a9e0464fdfe34
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

A brief read of the mininmyth docs suggests it can also run on a fat
partition on the gpt hard disk.

You can put an hfs+ partition on a msdos disk, or a fat32 partition on a gpt
disk and grub.efi can handle both. plus linux ext2/3.

Have you installed the rEFIt boot manager http://refit.sourceforge.net/
It simplifies testing and the web site has good information on Apple efi
booting and some history.
You need to read the Mac OSX bless manual closely to compare the options,
and experiment.

Seems to me the key issue is getting your kernel and system running,
identity any grub development issues, the other stuff can be optimised
later.

My experience has been with other users of Apple Intel Macs  bootng
Debian/Ubuntu linux and Mac OSX, using grub-pc and grub-efi. It helps to
have a linux installation on the hard drive.


On Fri, Mar 13, 2009 at 1:37 AM, Grant Edwards <grante@visi.com> wrote:

> On 2009-03-12, Peter Cros <pxwpxw8@gmail.com> wrote:
>
> > I have used a separate small hfs+ partition, works well, and
> > fast if blessed.
>
> I think that's what I'll try next.
>
> The other option I'd like to try is a GPT-partitioned USB flash
> drive.  For that to be advantageous, I would need to add GPT
> partition table support to my Linux kernel to avoid having to
> plug in a second USB flash drive for the MiniMyth files.
>
> [The goal of the exercise is to use a Mac Mini as a "diskless"
> MythTv frontend using the distro from www.minimyth.org. This
> Mini is my first Mac since the 68k days, and I'm very impressed
> with the hardware, but the firmware seems mediocre at best.]
>
> > The EFI FAT32 partition is OK and a good backup if using rEFIt
> > to recognise it without needing to bless, but cant be blessed
> > --folder.
>
> That's what I'd more-or-less concluded. I tried blessing the
> device (/dev/disk0s1) and that didn't make any difference
> either.
>
> What's odd is that I found step-by-step instructions that
> specifically show booting elilo from the EFI partition on an
> Intel Mac Mini at
>
>  http://www.mythic-beasts.com/resources/macmini/walkthrough.html
>
> Did other versions of firmware allow blessing the EFI partition
> somehow?
>
> --
> Grant Edwards                   grante             Yow! Now I understand
> the
>                                  at               meaning of "THE MOD
> SQUAD"!
>                               visi.com
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--000e0cd2e12c7c0a9e0464fdfe34
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

A brief read of the mininmyth docs suggests it can also run on a fat partit=
ion on the gpt hard disk.<br><br>You can put an hfs+ partition on a msdos d=
isk, or a fat32 partition on a gpt disk and grub.efi can handle both. plus =
linux ext2/3.<br>
<br>Have you installed the rEFIt boot manager <a href=3D"http://refit.sourc=
eforge.net/">http://refit.sourceforge.net/</a><br>It simplifies testing and=
 the web site has good information on Apple efi booting and some history.<b=
r>
You need to read the Mac OSX bless manual closely to compare the options, a=
nd experiment.<br><br>Seems to me the key issue is getting your kernel and =
system running, identity any grub development issues, the other stuff can b=
e optimised later.<br>
<br>My experience has been with other users of Apple Intel Macs=A0 bootng D=
ebian/Ubuntu linux and Mac OSX, using grub-pc and grub-efi. It helps to hav=
e a linux installation on the hard drive.<br><br><br><div class=3D"gmail_qu=
ote">
On Fri, Mar 13, 2009 at 1:37 AM, Grant Edwards <span dir=3D"ltr">&lt;<a hre=
f=3D"mailto:grante@visi.com">grante@visi.com</a>&gt;</span> wrote:<br><bloc=
kquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, =
204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im">On 2009-03-12, Peter Cros &lt;<a href=3D"mailto:pxwpxw8@g=
mail.com">pxwpxw8@gmail.com</a>&gt; wrote:<br>
<br>
&gt; I have used a separate small hfs+ partition, works well, and<br>
&gt; fast if blessed.<br>
<br>
</div>I think that&#39;s what I&#39;ll try next.<br>
<br>
The other option I&#39;d like to try is a GPT-partitioned USB flash<br>
drive. =A0For that to be advantageous, I would need to add GPT<br>
partition table support to my Linux kernel to avoid having to<br>
plug in a second USB flash drive for the MiniMyth files.<br>
<br>
[The goal of the exercise is to use a Mac Mini as a &quot;diskless&quot;<br=
>
MythTv frontend using the distro from <a href=3D"http://www.minimyth.org" t=
arget=3D"_blank">www.minimyth.org</a>. This<br>
Mini is my first Mac since the 68k days, and I&#39;m very impressed<br>
with the hardware, but the firmware seems mediocre at best.]<br>
<div class=3D"im"><br>
&gt; The EFI FAT32 partition is OK and a good backup if using rEFIt<br>
&gt; to recognise it without needing to bless, but cant be blessed<br>
&gt; --folder.<br>
<br>
</div>That&#39;s what I&#39;d more-or-less concluded. I tried blessing the<=
br>
device (/dev/disk0s1) and that didn&#39;t make any difference<br>
either.<br>
<br>
What&#39;s odd is that I found step-by-step instructions that<br>
specifically show booting elilo from the EFI partition on an<br>
Intel Mac Mini at<br>
<br>
 =A0<a href=3D"http://www.mythic-beasts.com/resources/macmini/walkthrough.h=
tml" target=3D"_blank">http://www.mythic-beasts.com/resources/macmini/walkt=
hrough.html</a><br>
<br>
Did other versions of firmware allow blessing the EFI partition<br>
somehow?<br>
<font color=3D"#888888"><br>
--<br>
Grant Edwards =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 grante =A0 =A0 =A0 =A0 =
=A0 =A0 Yow! Now I understand the<br>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0at =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 meaning of &quot;THE MOD SQUAD&quot;!<br>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 <a href=3D"htt=
p://visi.com" target=3D"_blank">visi.com</a><br>
</font><div><div></div><div class=3D"h5"><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--000e0cd2e12c7c0a9e0464fdfe34--


