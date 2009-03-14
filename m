Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LiMsg-0006Cp-LA
	for mharc-grub-devel@gnu.org; Sat, 14 Mar 2009 01:57:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LiMse-0006Ck-7r
	for grub-devel@gnu.org; Sat, 14 Mar 2009 01:57:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LiMsZ-0006CF-Ix
	for grub-devel@gnu.org; Sat, 14 Mar 2009 01:57:55 -0400
Received: from [199.232.76.173] (port=39366 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LiMsZ-0006CC-Du
	for grub-devel@gnu.org; Sat, 14 Mar 2009 01:57:51 -0400
Received: from rv-out-0708.google.com ([209.85.198.242]:40140)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LiMsY-0006Vy-Se
	for grub-devel@gnu.org; Sat, 14 Mar 2009 01:57:51 -0400
Received: by rv-out-0708.google.com with SMTP id k29so615604rvb.6
	for <grub-devel@gnu.org>; Fri, 13 Mar 2009 22:57:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=ijUUJQCRa2cBJCV1umrUKnJNR9uyWzds6pAZSu+z/NI=;
	b=D4ARu2VvF2n8nw9rmV/IE0m4CIpIRiiFE5RoVF1G2JNjOFjfDaKjJAvNKvFdN7Reo8
	+0z26yysHmkOZ0OmdlBofOtOfV378XD1mcN62qdG1itMKMPVDrc63SbygMUi8tq0BWqX
	qxrPJ4IGYGWGvNt6yevW9aoxgHc2//Kkqtrw4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=lCQ4WqtZce7ZNkdWYiNh0NZZgfUQFgD/rrepToZ033HS/z+0qyHcJDMMjyJUmqjylS
	LhOa7TA14TzQ7693kTRjILkuwkOW+bSaNbKuiYsxSY8W3kCX514uNEolNgXlqMcjrdV5
	bHc8SZFVIzEfupCF0l9JLJpwrqX7/gCDOmIxE=
MIME-Version: 1.0
Received: by 10.142.13.13 with SMTP id 13mr968128wfm.83.1237010269533; Fri, 13 
	Mar 2009 22:57:49 -0700 (PDT)
In-Reply-To: <gpdqek$qbs$1@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp8k24$d44$1@ger.gmane.org>
	<gp9d0l$ad1$1@ger.gmane.org> <gp9emh$f30$1@ger.gmane.org>
	<49B83E6B.1040300@gmail.com> <gp9f95$f30$3@ger.gmane.org>
	<48f46e890903111917o204a235s7dd808c79f3c184f@mail.gmail.com>
	<gpb6mm$579$1@ger.gmane.org>
	<48f46e890903130359r2a8eda3enff50f2db108c7174@mail.gmail.com>
	<gpdqek$qbs$1@ger.gmane.org>
Date: Sat, 14 Mar 2009 16:57:49 +1100
Message-ID: <48f46e890903132257u51f7ecdap15253b114073c957@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd5097ab2f6f604650de538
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
X-List-Received-Date: Sat, 14 Mar 2009 05:57:56 -0000

--000e0cd5097ab2f6f604650de538
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sat, Mar 14, 2009 at 1:26 AM, Grant Edwards <grante@visi.com> wrote:


>  1) Mac firmware not being able to boot from anything other
>     than an HFS+ partion on a GPT partioned drive.
>

I got curious and rechecked this -
Here is grub.efi booting from usb msdos drive with hfsplus partition -

sh-3.2# diskutil list /dev/disk1

/dev/disk1
   #:                       TYPE NAME                    SIZE
IDENTIFIER
   0:     FDisk_partition_scheme                        *1.9 Gi     disk1
   1:                      Linux                         1.2 Gi     disk1s1
   2:                  Apple_HFS disk1s2                 572.6 Mi   disk1s2
   3:                 DOS_FAT_32 fat32                   100.4 Mi   disk1s3

sh-3.2# bless --folder /Volumes/disk1s2 --file /Volumes/disk1s2/grub64.efi
--label "msdoshfsp" --setBoot

sh-3.2# bless --info /Volumes/disk1s2 finderinfo[0]:      2 => Blessed
System Folder is /Volumes/disk1s2/
finderinfo[1]:     85 => Blessed System File is /Volumes/disk1s2/grub64.efi
finderinfo[2]:      0 => Open-folder linked list empty
finderinfo[3]:      0 => No OS 9 + X blessed 9 folder
finderinfo[4]:      0 => Unused field unset
finderinfo[5]:      2 => OS X blessed folder is /Volumes/disk1s2/
64-bit VSDB volume id:  0x795006DDA23084CA
sh-3.2#

--setBoot gives deafult fast boot to grub menu, but when booted that way,
grub can only see its own disk (hd0)

If booted via Option key or rEFIt all drives are seen and bootable.


>
>  2) MiniMyth kernel lacks support for EFI/GPT parition tables
>     and SATA hard drives.
>


On the GPT drive, an MSDOS partition table is generated from gpt tables by
the Mac OSX Bootcamp utility which creates a fat32 partition for the Windows
msdos compatible mode.
Or the msdos MBR can also be checked and generated by rEFIt (used by apple
intel linux users).

The list of  drivers for minimyth seems to include those used for sata on my
macs, but you may have better info.

_______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--000e0cd5097ab2f6f604650de538
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sat, Mar 14, 2009 at 1:26 AM, Grant E=
dwards <span dir=3D"ltr">&lt;<a href=3D"mailto:grante@visi.com">grante@visi=
.com</a>&gt;</span> wrote:</div><div class=3D"gmail_quote"><div>=A0</div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex;">
=A01) Mac firmware not being able to boot from anything other<br>
 =A0 =A0 than an HFS+ partion on a GPT partioned drive.<br></blockquote><di=
v><br></div><div><div>I got curious and rechecked this -=A0</div><div>Here =
is grub.efi booting from usb msdos drive with hfsplus partition -</div><div=
>
<br></div><div>sh-3.2# diskutil list /dev/disk1</div><div><br></div><div>/d=
ev/disk1</div><div>=A0=A0 #: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 TY=
PE NAME =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0SIZE =A0 =A0 =A0 IDENTIFIER<=
/div><div>=A0=A0 0: =A0 =A0 FDisk_partition_scheme =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0*1.9 Gi =A0 =A0 disk1</div>
<div>=A0=A0 1: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0Linux =A0 =A0 =A0=
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 1.2 Gi =A0 =A0 disk1s1</div><div>=A0=
=A0 2: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0Apple_HFS disk1s2 =A0 =A0 =A0 =A0=
 =A0 =A0 =A0 =A0 572.6 Mi =A0 disk1s2</div><div>=A0=A0 3: =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 DOS_FAT_32 fat32 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 100.4 =
Mi =A0 disk1s3</div>
<div>=A0</div><div>sh-3.2# bless --folder /Volumes/disk1s2 --file /Volumes/=
disk1s2/grub64.efi --label &quot;msdoshfsp&quot; --setBoot</div><div><br></=
div><div>sh-3.2# bless --info /Volumes/disk1s2 finderinfo[0]: =A0 =A0 =A02 =
=3D&gt; Blessed System Folder is /Volumes/disk1s2/</div>
<div>finderinfo[1]: =A0 =A0 85 =3D&gt; Blessed System File is /Volumes/disk=
1s2/grub64.efi</div><div>finderinfo[2]: =A0 =A0 =A00 =3D&gt; Open-folder li=
nked list empty</div><div>finderinfo[3]: =A0 =A0 =A00 =3D&gt; No OS 9 + X b=
lessed 9 folder</div>
<div>finderinfo[4]: =A0 =A0 =A00 =3D&gt; Unused field unset</div><div>finde=
rinfo[5]: =A0 =A0 =A02 =3D&gt; OS X blessed folder is /Volumes/disk1s2/</di=
v><div>64-bit VSDB volume id: =A00x795006DDA23084CA</div><div>sh-3.2#=A0</d=
iv><div><br></div>
<div>--setBoot gives deafult fast boot to grub menu, but when booted that w=
ay, grub can only see its own disk (hd0)</div><div><br></div><div>If booted=
 via Option key or rEFIt all drives are seen and bootable.</div><div>=A0<br=
>
</div></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex;">
<br>
 =A02) MiniMyth kernel lacks support for EFI/GPT parition tables<br>
 =A0 =A0 and SATA hard drives.<br></blockquote><div><br></div><div><div><br=
></div><div>On the GPT drive, an MSDOS partition table is generated from gp=
t tables by the Mac OSX Bootcamp utility which creates a fat32 partition fo=
r the Windows msdos compatible mode.</div>
<div>Or the msdos MBR can also be checked and generated by rEFIt (used by a=
pple intel linux users).</div><div><br></div><div>The list of =A0drivers fo=
r minimyth seems to include those used for sata on my macs, but you may hav=
e better info.</div>
<div><br></div></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex;"><div><div class=3D"h5"=
>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--000e0cd5097ab2f6f604650de538--


