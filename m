Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlEnq-0003so-BO
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 23:56:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlEnn-0003sX-MR
	for grub-devel@gnu.org; Sat, 21 Mar 2009 23:56:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlEnn-0003sL-6S
	for grub-devel@gnu.org; Sat, 21 Mar 2009 23:56:47 -0400
Received: from [199.232.76.173] (port=45993 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlEnn-0003sI-0n
	for grub-devel@gnu.org; Sat, 21 Mar 2009 23:56:47 -0400
Received: from yw-out-1718.google.com ([74.125.46.155]:46296)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LlEnm-00061U-HZ
	for grub-devel@gnu.org; Sat, 21 Mar 2009 23:56:46 -0400
Received: by yw-out-1718.google.com with SMTP id 9so1136532ywk.66
	for <grub-devel@gnu.org>; Sat, 21 Mar 2009 20:56:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=6RHimg8SYz1QrNul3Xvl08JuDxk6AwtfhWfcqTKMTXg=;
	b=QYWxnm1MXcnnPvmdTs8yRvQ51zX8mzlQHpYKrlDm0nxZm5JZcIW27wsDmKx3uEhB5+
	zXxJ0YyzQNw8mcHoczthC1x35R/9iw4PenDJ1AfLQ7vlPtwDyCWj8eq6Spuux6tgmIMn
	N+cHxyAoNm9U8SaDQmHlEBZr5nnPNLCwQ/lG8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Rdaciyrd1AVhSCwhEXksBEWqSCbpL29zwZbYL3Dx6NDfVtgAjkMt35c4HSgqR/tdTF
	mW6uTcpT+iwPCjXJMth+zvSfrtRUs/hSsKvUfE+itnMLZNg+EAnKOYElUzYdw9yzRWfr
	hI/5vlZppRN1Sy2Cm1/98w1TPLVgGfYyvm2Bg=
MIME-Version: 1.0
Received: by 10.90.84.17 with SMTP id h17mr3230805agb.73.1237694205063; Sat, 
	21 Mar 2009 20:56:45 -0700 (PDT)
In-Reply-To: <gq3m9l$70p$1@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp9emh$f30$1@ger.gmane.org>
	<49B83E6B.1040300@gmail.com> <gp9f95$f30$3@ger.gmane.org>
	<48f46e890903111917o204a235s7dd808c79f3c184f@mail.gmail.com>
	<gpb6mm$579$1@ger.gmane.org>
	<48f46e890903130359r2a8eda3enff50f2db108c7174@mail.gmail.com>
	<gpdqek$qbs$1@ger.gmane.org>
	<48f46e890903132257u51f7ecdap15253b114073c957@mail.gmail.com>
	<gq3m9l$70p$1@ger.gmane.org>
Date: Sun, 22 Mar 2009 14:56:44 +1100
Message-ID: <48f46e890903212056m4f0022ecg7bf455a7585f2779@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0014853493406ef4b60465ad2396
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
X-List-Received-Date: Sun, 22 Mar 2009 03:56:48 -0000

--0014853493406ef4b60465ad2396
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Don't know, rechecked it here and it sees all the usb partitions whichever
way its booted, maybe something wrong with your grub.efi build preloaded
modules. Check the latest svn.

On Sun, Mar 22, 2009 at 8:30 AM, Grant Edwards <grante@visi.com> wrote:

> On 2009-03-14, Peter Cros <pxwpxw8@gmail.com> wrote:
> > On Sat, Mar 14, 2009 at 1:26 AM, Grant Edwards <grante@visi.com> wrote:
> >
> >>  1) Mac firmware not being able to boot from anything other
> >>     than an HFS+ partion on a GPT partioned drive.
> >
> > I got curious and rechecked this -
> > Here is grub.efi booting from usb msdos drive with hfsplus partition -
>
> When I try that, I get one of two things:
>
>  1) When it boots directly into grub, grub can only see hd0
>    (which appears to be the USB drive), but it can't see any
>    of the paritions on hd0.  Needless to say, it can't find
>    it's config file.
>
>  2) Holding down the Option key and selecting grub allows it to
>    see both disks -- it can see partitions on the
>    GPT-partitioned hard drive but not on the MS-DOS
>    partitioned USB drive.  I can manually load a config-file
>    from the hard drive, none of the menu entries work -- I see
>    stuff like
>
>       error: unknown command `initrd'
>
>     or
>
>       error: unkown command `search'
>
> Here's the info on the USB drive:
>
> bash-3.2# diskutil list /dev/disk1
> /dev/disk1
>   #:                       TYPE NAME                    SIZE
> IDENTIFIER
>   0:     FDisk_partition_scheme                        *3.7 Gi     disk1
>   1:                 DOS_FAT_32 minimyth                1.9 Gi     disk1s1
>   2:                  Apple_HFS mmhfs                   1.9 Gi     disk1s2
>
> bash-3.2# bless --info /Volumes/mmhfs
> finderinfo[0]:      2 => Blessed System Folder is /Volumes/mmhfs/
> finderinfo[1]:    120 => Blessed System File is
> /Volumes/mmhfs/efi/grub/grub.efi
> finderinfo[2]:      0 => Open-folder linked list empty
> finderinfo[3]:      0 => No OS 9 + X blessed 9 folder
> finderinfo[4]:      0 => Unused field unset
> finderinfo[5]:      2 => OS X blessed folder is /Volumes/mmhfs/
> 64-bit VSDB volume id:  0xA3FBF66150DE9BB1
>
> > --setBoot gives deafult fast boot to grub menu, but when booted that way,
> > grub can only see its own disk (hd0)
>
> Same here, and it can't see any of the partitions on that disk.
>
> End result: still no luck booting from USB drive, just a larger
> variety of failure modes.
>
> --
> Grant
>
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

--0014853493406ef4b60465ad2396
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Don&#39;t know, rechecked it here and it sees all the usb partitions whiche=
ver way its booted, maybe something wrong with your grub.efi build preloade=
d modules. Check the latest svn.=A0<br><br><div class=3D"gmail_quote">On Su=
n, Mar 22, 2009 at 8:30 AM, Grant Edwards <span dir=3D"ltr">&lt;<a href=3D"=
mailto:grante@visi.com">grante@visi.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;">On 2009-03-14, Peter Cros &lt;<a href=3D"ma=
ilto:pxwpxw8@gmail.com">pxwpxw8@gmail.com</a>&gt; wrote:<br>
&gt; On Sat, Mar 14, 2009 at 1:26 AM, Grant Edwards &lt;<a href=3D"mailto:g=
rante@visi.com">grante@visi.com</a>&gt; wrote:<br>
&gt;<br>
&gt;&gt; =A01) Mac firmware not being able to boot from anything other<br>
&gt;&gt; =A0 =A0 than an HFS+ partion on a GPT partioned drive.<br>
&gt;<br>
&gt; I got curious and rechecked this -<br>
&gt; Here is grub.efi booting from usb msdos drive with hfsplus partition -=
<br>
<br>
When I try that, I get one of two things:<br>
<br>
=A01) When it boots directly into grub, grub can only see hd0<br>
 =A0 =A0(which appears to be the USB drive), but it can&#39;t see any<br>
 =A0 =A0of the paritions on hd0. =A0Needless to say, it can&#39;t find<br>
 =A0 =A0it&#39;s config file.<br>
<br>
=A02) Holding down the Option key and selecting grub allows it to<br>
 =A0 =A0see both disks -- it can see partitions on the<br>
 =A0 =A0GPT-partitioned hard drive but not on the MS-DOS<br>
 =A0 =A0partitioned USB drive. =A0I can manually load a config-file<br>
 =A0 =A0from the hard drive, none of the menu entries work -- I see<br>
 =A0 =A0stuff like<br>
<br>
 =A0 =A0 =A0 error: unknown command `initrd&#39;<br>
<br>
 =A0 =A0 or<br>
<br>
 =A0 =A0 =A0 error: unkown command `search&#39;<br>
<br>
Here&#39;s the info on the USB drive:<br>
<br>
bash-3.2# diskutil list /dev/disk1<br>
/dev/disk1<br>
 =A0 #: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 TYPE NAME =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0SIZE =A0 =A0 =A0 IDENTIFIER<br>
 =A0 0: =A0 =A0 FDisk_partition_scheme =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0*3.7 Gi =A0 =A0 disk1<br>
 =A0 1: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 DOS_FAT_32 minimyth =A0 =A0 =A0 =A0=
 =A0 =A0 =A0 =A01.9 Gi =A0 =A0 disk1s1<br>
 =A0 2: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0Apple_HFS mmhfs =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 1.9 Gi =A0 =A0 disk1s2<br>
<br>
bash-3.2# bless --info /Volumes/mmhfs<br>
finderinfo[0]: =A0 =A0 =A02 =3D&gt; Blessed System Folder is /Volumes/mmhfs=
/<br>
finderinfo[1]: =A0 =A0120 =3D&gt; Blessed System File is /Volumes/mmhfs/efi=
/grub/grub.efi<br>
finderinfo[2]: =A0 =A0 =A00 =3D&gt; Open-folder linked list empty<br>
finderinfo[3]: =A0 =A0 =A00 =3D&gt; No OS 9 + X blessed 9 folder<br>
finderinfo[4]: =A0 =A0 =A00 =3D&gt; Unused field unset<br>
finderinfo[5]: =A0 =A0 =A02 =3D&gt; OS X blessed folder is /Volumes/mmhfs/<=
br>
64-bit VSDB volume id: =A00xA3FBF66150DE9BB1<br>
<br>
&gt; --setBoot gives deafult fast boot to grub menu, but when booted that w=
ay,<br>
&gt; grub can only see its own disk (hd0)<br>
<br>
Same here, and it can&#39;t see any of the partitions on that disk.<br>
<br>
End result: still no luck booting from USB drive, just a larger<br>
variety of failure modes.<br>
<br>
--<br>
Grant<br>
<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><br>

--0014853493406ef4b60465ad2396--


