Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0Xqe-0008EF-50
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 05:19:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0Xqa-0008C9-3q
	for grub-devel@gnu.org; Sun, 03 May 2009 05:18:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0XqV-00089Z-5s
	for grub-devel@gnu.org; Sun, 03 May 2009 05:18:55 -0400
Received: from [199.232.76.173] (port=52509 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0XqU-00089L-Of
	for grub-devel@gnu.org; Sun, 03 May 2009 05:18:50 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:51258)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0XqU-0006O8-7C
	for grub-devel@gnu.org; Sun, 03 May 2009 05:18:50 -0400
Received: by ewy6 with SMTP id 6so3323437ewy.42
	for <grub-devel@gnu.org>; Sun, 03 May 2009 02:18:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=uqXaBCuF0d2fNsfS4xT/HTqKaBwz1N68evu5FVZh47A=;
	b=sGnmw0NdIOulQubumjvayw1YC03a5ikdZ1ES34AAU0pQIj24+roqPJpz8+qivI2+4G
	sGvcpcB7lVv4mjz02JvBQ+1xRytdFKB3ONg9X4xdP2x2Lfa3PCFerO+R8i+/ZV9RFk6M
	TI5RZY6ZjPBmaePGBXj0iGBufy0Iv7YSow0zk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=sHPAGF5G1WBeAQCTCtjM1FnoAZn+gjBpZaydl7zT5sUu4WjZDr+eLjGb4oVYKdSPkZ
	ukay/CGFY3cVOynBhDLXtLXZR649agnUbQmPsJ+k3wTbowHMKiWDLDdjIDSAmj3K/6U5
	YIqicVwS1wOSSznooBN7oeUIVqTBAIvfvajEc=
MIME-Version: 1.0
Received: by 10.211.177.12 with SMTP id e12mr1022542ebp.8.1241342329545; Sun, 
	03 May 2009 02:18:49 -0700 (PDT)
In-Reply-To: <ca0f59980905022132ya42d809m53fbc2dd0c84b2e9@mail.gmail.com>
References: <49E51246.8070606@gmail.com>
	<d7ead6de0904271242w7376eb2brb3f74e0b3fe5298c@mail.gmail.com>
	<d7ead6de0905021620y5122fc2cr98f984988afe3999@mail.gmail.com>
	<ca0f59980905022132ya42d809m53fbc2dd0c84b2e9@mail.gmail.com>
Date: Sun, 3 May 2009 11:18:49 +0200
Message-ID: <d7ead6de0905030218l4341996dn9cde8196b9639b81@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c3ef098e68f0468fe880d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] xnu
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
X-List-Received-Date: Sun, 03 May 2009 09:18:56 -0000

--0015174c3ef098e68f0468fe880d
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sun, May 3, 2009 at 6:32 AM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> xnu usage is quite complicated, perhaps you could write a wiki page on it.
>
On it

>
> On Sun, May 3, 2009 at 7:20 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > commited
> >
> > On Mon, Apr 27, 2009 at 9:42 PM, Vladimir 'phcoder' Serbinenko
> > <phcoder@gmail.com> wrote:
> >>
> >> Update. No need to initialize efiemu manually anymore
> >>
> >> On Wed, Apr 15, 2009 at 12:46 AM, phcoder <phcoder@gmail.com> wrote:
> >>>
> >>> Hello. Here is my xnu patch. Tested on i386-pc, i386-efi and
> x86_64-efi.
> >>> On non-efi it needs efiemu otherwise you need only
> include/grub/autoefi.h
> >>> file from efiemu patch. To resume xnu from hibernation do:
> >>> xnu_resume <hibernation file>
> >>> Note: you don't need efiemu in this case
> >>> How to boot xnu:
> >>> <efiemu if not on efi platform>
> >>> [on pc only:] vbe_mode=0xYYY # desired vga mode
> >>> fsb=133.3 # your fsb frequency
> >>> xnu_kernel <kernel> <command line>
> >>> <insert modules>
> >>> boot
> >>> Modules can be inserted one of the following ways:
> >>> 1) xnu_mkext <mkext file>
> >>> 2) xnu_kext extension.kext
> >>> 3) xnu_kext extension.kext/Info.plist extension.kext/extension
> >>> 4) xnu_kextdir <directory containing extensions>
> >>> It's also possible to execute these commands multiple times
> >>> The most typical case is
> >>> xnu_kernel /mach_kernel rd=disk0sX
> >>> xnu_mkext /System/Library/Extensions.mkext
> >>>
> >>>
> >>> If you need to add values to device tree the command
> >>> xnu_devtree <devtree file>
> >>> This file uses the following format:
> >>>   valuename:valuedata;
> >>>   keyname{
> >>>     contents
> >>>   }
> >>>   keyname, valuename and valuedata are in hex.
> >>>
> >>> If you need to adda ramdisk execute
> >>> xnu_ramdisk <ramdisk file>
> >>> ramdisk will be exposed as /dev/md0 which may be used as boot device
> with
> >>> rd=md0.
> >>>
> >>> The areas which need more work (every help is welcome):
> >>> 1) testing on different platforms
> >>> 2) Detect "device-properties" value in device tree. There are several
> >>> trivial values in device tree present in boot.efi but not in grub2.
> These
> >>> ones are easy to add and AFAIK don't change anything. But the value
> >>> "device-properties" is difficult. I already know it's format but not
> where
> >>> the values come from. It contains info about gfx and sound card which
> may
> >>> not work if this value is missing. The current workaround is
> xnu_devtree
> >>> command with a dump of device-properties
> >>> 3) autodetect fsb frequency
> >>> 4) Support video splash
> >>> 5) Define and use an unified interface to retrieve video information
> >>> uniformly across platforms
> >>> 6) Boot by UUID. I know how to do it but need md5 for it which is a
> part
> >>> of pending luks patch
> >>> 7) Scripts for automatic creating of grub.cfg entries
> >>> 8) Support for prelinked kernel. It's compressed and I have yet looked
> >>> how to decompress it (seems it's compressed with something called lzss)
> >>> 9) Use claimmap once available (see my multiboot on efi patch)
> >>> 10) Better collaboration with memory management once advanced mm's
> >>> available
> >>> 11) Resume from encrypted hibernation
> >>>
> >>> --
> >>>
> >>> Regards
> >>> Vladimir 'phcoder' Serbinenko
> >>
> >>
> >>
> >> --
> >> Regards
> >> Vladimir 'phcoder' Serbinenko
> >
> >
> >
> > --
> > Regards
> > Vladimir 'phcoder' Serbinenko
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
>
>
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
Regards
Vladimir 'phcoder' Serbinenko

--0015174c3ef098e68f0468fe880d
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sun, May 3, 2009 at 6:32 AM, Bean <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.c=
om</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bord=
er-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-l=
eft: 1ex;">
Hi,<br>
<br>
xnu usage is quite complicated, perhaps you could write a wiki page on it.<=
br>
</blockquote><div>On it <br></div><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;"><br>
On Sun, May 3, 2009 at 7:20 AM, Vladimir &#39;phcoder&#39; Serbinenko<br>
<div><div></div><div class=3D"h5">&lt;<a href=3D"mailto:phcoder@gmail.com">=
phcoder@gmail.com</a>&gt; wrote:<br>
&gt; commited<br>
&gt;<br>
&gt; On Mon, Apr 27, 2009 at 9:42 PM, Vladimir &#39;phcoder&#39; Serbinenko=
<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt;&gt;<br>
&gt;&gt; Update. No need to initialize efiemu manually anymore<br>
&gt;&gt;<br>
&gt;&gt; On Wed, Apr 15, 2009 at 12:46 AM, phcoder &lt;<a href=3D"mailto:ph=
coder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Hello. Here is my xnu patch. Tested on i386-pc, i386-efi and x=
86_64-efi.<br>
&gt;&gt;&gt; On non-efi it needs efiemu otherwise you need only include/gru=
b/autoefi.h<br>
&gt;&gt;&gt; file from efiemu patch. To resume xnu from hibernation do:<br>
&gt;&gt;&gt; xnu_resume &lt;hibernation file&gt;<br>
&gt;&gt;&gt; Note: you don&#39;t need efiemu in this case<br>
&gt;&gt;&gt; How to boot xnu:<br>
&gt;&gt;&gt; &lt;efiemu if not on efi platform&gt;<br>
&gt;&gt;&gt; [on pc only:] vbe_mode=3D0xYYY # desired vga mode<br>
&gt;&gt;&gt; fsb=3D133.3 # your fsb frequency<br>
&gt;&gt;&gt; xnu_kernel &lt;kernel&gt; &lt;command line&gt;<br>
&gt;&gt;&gt; &lt;insert modules&gt;<br>
&gt;&gt;&gt; boot<br>
&gt;&gt;&gt; Modules can be inserted one of the following ways:<br>
&gt;&gt;&gt; 1) xnu_mkext &lt;mkext file&gt;<br>
&gt;&gt;&gt; 2) xnu_kext extension.kext<br>
&gt;&gt;&gt; 3) xnu_kext extension.kext/Info.plist extension.kext/extension=
<br>
&gt;&gt;&gt; 4) xnu_kextdir &lt;directory containing extensions&gt;<br>
&gt;&gt;&gt; It&#39;s also possible to execute these commands multiple time=
s<br>
&gt;&gt;&gt; The most typical case is<br>
&gt;&gt;&gt; xnu_kernel /mach_kernel rd=3Ddisk0sX<br>
&gt;&gt;&gt; xnu_mkext /System/Library/Extensions.mkext<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; If you need to add values to device tree the command<br>
&gt;&gt;&gt; xnu_devtree &lt;devtree file&gt;<br>
&gt;&gt;&gt; This file uses the following format:<br>
&gt;&gt;&gt; =A0 valuename:valuedata;<br>
&gt;&gt;&gt; =A0 keyname{<br>
&gt;&gt;&gt; =A0 =A0 contents<br>
&gt;&gt;&gt; =A0 }<br>
&gt;&gt;&gt; =A0 keyname, valuename and valuedata are in hex.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; If you need to adda ramdisk execute<br>
&gt;&gt;&gt; xnu_ramdisk &lt;ramdisk file&gt;<br>
&gt;&gt;&gt; ramdisk will be exposed as /dev/md0 which may be used as boot =
device with<br>
&gt;&gt;&gt; rd=3Dmd0.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; The areas which need more work (every help is welcome):<br>
&gt;&gt;&gt; 1) testing on different platforms<br>
&gt;&gt;&gt; 2) Detect &quot;device-properties&quot; value in device tree. =
There are several<br>
&gt;&gt;&gt; trivial values in device tree present in boot.efi but not in g=
rub2. These<br>
&gt;&gt;&gt; ones are easy to add and AFAIK don&#39;t change anything. But =
the value<br>
&gt;&gt;&gt; &quot;device-properties&quot; is difficult. I already know it&=
#39;s format but not where<br>
&gt;&gt;&gt; the values come from. It contains info about gfx and sound car=
d which may<br>
&gt;&gt;&gt; not work if this value is missing. The current workaround is x=
nu_devtree<br>
&gt;&gt;&gt; command with a dump of device-properties<br>
&gt;&gt;&gt; 3) autodetect fsb frequency<br>
&gt;&gt;&gt; 4) Support video splash<br>
&gt;&gt;&gt; 5) Define and use an unified interface to retrieve video infor=
mation<br>
&gt;&gt;&gt; uniformly across platforms<br>
&gt;&gt;&gt; 6) Boot by UUID. I know how to do it but need md5 for it which=
 is a part<br>
&gt;&gt;&gt; of pending luks patch<br>
&gt;&gt;&gt; 7) Scripts for automatic creating of grub.cfg entries<br>
&gt;&gt;&gt; 8) Support for prelinked kernel. It&#39;s compressed and I hav=
e yet looked<br>
&gt;&gt;&gt; how to decompress it (seems it&#39;s compressed with something=
 called lzss)<br>
&gt;&gt;&gt; 9) Use claimmap once available (see my multiboot on efi patch)=
<br>
&gt;&gt;&gt; 10) Better collaboration with memory management once advanced =
mm&#39;s<br>
&gt;&gt;&gt; available<br>
&gt;&gt;&gt; 11) Resume from encrypted hibernation<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; --<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Regards<br>
&gt;&gt;&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; --<br>
&gt;&gt; Regards<br>
&gt;&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; --<br>
&gt; Regards<br>
&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;<br>
</div></div><div class=3D"im">&gt; ________________________________________=
_______<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
<br>
<br>
<br>
</div>--<br>
<font color=3D"#888888">Bean<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--0015174c3ef098e68f0468fe880d--


