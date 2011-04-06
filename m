Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7Mkx-0005t6-Oj
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 03:02:23 -0400
Received: from [140.186.70.92] (port=49281 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7Mks-0005n3-NQ
	for grub-devel@gnu.org; Wed, 06 Apr 2011 03:02:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q7Mkq-0006Sa-Ne
	for grub-devel@gnu.org; Wed, 06 Apr 2011 03:02:17 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:59745)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q7Mkq-0006SO-DW
	for grub-devel@gnu.org; Wed, 06 Apr 2011 03:02:16 -0400
Received: by iyf13 with SMTP id 13so1544923iyf.0
	for <grub-devel@gnu.org>; Wed, 06 Apr 2011 00:02:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=TtvnkqotWqdXefuwHb5m3++rlTm5Sv6TqanlkvIPK7Y=;
	b=Y5HV77IIgwr6r5BQXM2VugihPHSnrJxG7LmhP/BRYzSO9SQcLos9uE6B+4nUyHwxrY
	j/lIpAmXDySlCzAn4mDfWAtDE3EXZxeoh3hfKkTDsyMtnZmlHUcV7Mb6iSC55uQ8JvTx
	BPVRrtXnciV0ojc65wLXBb/5zDr0Gu2j8pngQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	b=tgwm40aNWv6ZiPu5XdEXKZWjfNzfsdfgHEvI2dCr7j2dPKJ7vactFJnGo8opnF3IRe
	U8thgEiKx9jp+3EcDX4T9IdjiX6SI2nI1/kI37rd+zwgF51OwBbJLWdVeOpz/END/bNz
	nKXoAY6gzW70c3JZRXuYbqi+qt0h93SZofmkc=
MIME-Version: 1.0
Received: by 10.231.188.214 with SMTP id db22mr654325ibb.16.1302073335598;
	Wed, 06 Apr 2011 00:02:15 -0700 (PDT)
Received: by 10.231.141.209 with HTTP; Wed, 6 Apr 2011 00:02:15 -0700 (PDT)
In-Reply-To: <20110405141855.GF9163@riva.ucam.org>
References: <BANLkTimF4ZjyLdyAdGxgr5W44=9+04j4pQ@mail.gmail.com>
	<20110405141855.GF9163@riva.ucam.org>
Date: Wed, 6 Apr 2011 12:32:15 +0530
Message-ID: <BANLkTikZFr41mA+qDB65xnah1ET4B+gJRA@mail.gmail.com>
From: Naresh Bhat <nareshgbhat@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636e1f383a3cfd104a03a9260
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Cc: Colin Watson <cjwatson@ubuntu.com>
Subject: Re: GRUB2 git repo
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 06 Apr 2011 07:02:20 -0000

--001636e1f383a3cfd104a03a9260
Content-Type: text/plain; charset=ISO-8859-1

Thank you very much Colin.

Hi All,

I am able to boot my machine with linux kernel 2.6.32.28 from EFI shell
after following the instructions http://grub.enbug.org/TestingOnMacbook

Plug-in the USB stick on EFI firmware/Shell supported x86 32bit target
board. Edit the BIOS and change the boot priority to EFI shell. After target
is booted on EFI shell execute the below commands
*
*
*Shell> fs1:*
*fs1:\> cd efi*
*fs1:\efi> cd grub*
*fs1:\efi\grub> grub.efi*
*
*
*
*
*grub> set debug=video*
*grub> insmod efi_gop*
*grub> boot*

*But when I created a grub.cfg file and try to boot, my machine will show *
*
*
*"video/efi_gop:357: GOP: Sucess"*
*
*
*and hangs......*
*
*
*
*
*Any idea what is wrong with grub.cfg file or with my USB disk partitions ?*
*
*
My *grub.cfg* file contents are as below

============================================
*set debug=video*
*insmod efi_gop*
*
*
*menuentry "Linux Kernel-2.6.32.28 (Single Image)" {*
* linux (hd2,gpt2)/bzImage*
*}*
*
*
*menuentry "Linux-2.6.32.28 Kernel with custom ramdisk image" {*
* linux (hd2,gpt2)/bzImage*
* initrd (hd2,gpt2)/ramdisk.img*
*}*
===============================================================================

My USB disk partitions are as below
================================================================================
*Lenovo-Y310 nareshbhat # parted /dev/sdb*
*GNU Parted 2.3*
*Using /dev/sdb*
*Welcome to GNU Parted! Type 'help' to view a list of commands.*
*(parted) p                                                                *
*Model: Kingston DataTraveler G2 (scsi)*
*Disk /dev/sdb: 2000MB*
*Sector size (logical/physical): 512B/512B*
*Partition Table: gpt*
*
*
*Number  Start   End     Size   File system     Name  Flags*
* 1      1049kB  744MB   743MB  fat32*
* 2      744MB   1585MB  841MB  ext2*
* 3      1585MB  1999MB  413MB  linux-swap(v1)*
*
*
*(parted)*
==================================================================================

*Thanks in Advance!!*
*
*
*-Naresh Bhat*

On Tue, Apr 5, 2011 at 7:48 PM, Colin Watson <cjwatson@ubuntu.com> wrote:

> On Tue, Apr 05, 2011 at 07:19:51PM +0530, Naresh Bhat wrote:
> > I wanted to checkout the GRUB2 git repository. Can somebody please
> provide
> > me the correct link ?
>
> GRUB is maintained in Bazaar, not git.  Instructions are here:
>
>  http://www.gnu.org/software/grub/grub-download.en.html
>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--001636e1f383a3cfd104a03a9260
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<font class=3D"Apple-style-span" color=3D"#000066">Thank you very much Coli=
n.</font><div><font class=3D"Apple-style-span" color=3D"#000066"><br></font=
></div><div><font class=3D"Apple-style-span" color=3D"#000066">Hi All,</fon=
t></div><div>
<font class=3D"Apple-style-span" color=3D"#000066"><br></font></div><div><f=
ont class=3D"Apple-style-span" color=3D"#000066">I am able to boot my machi=
ne with linux kernel 2.6.32.28 from EFI shell after following the instructi=
ons=A0<a href=3D"http://grub.enbug.org/TestingOnMacbook">http://grub.enbug.=
org/TestingOnMacbook</a></font></div>
<div><font class=3D"Apple-style-span" color=3D"#000066"><br></font></div><d=
iv><div><font class=3D"Apple-style-span" color=3D"#000066">Plug-in the USB =
stick on EFI firmware/Shell supported x86 32bit target board. Edit the BIOS=
 and change the boot priority to EFI shell. After target is booted on EFI s=
hell execute the below commands</font></div>
<div><font class=3D"Apple-style-span" color=3D"#000066"><b><br></b></font><=
/div><div><font class=3D"Apple-style-span" color=3D"#000066"><b>Shell&gt; f=
s1:</b></font></div><div><font class=3D"Apple-style-span" color=3D"#000066"=
><b>fs1:\&gt; cd efi</b></font></div>
<div><font class=3D"Apple-style-span" color=3D"#000066"><b>fs1:\efi&gt; cd =
grub</b></font></div><div><font class=3D"Apple-style-span" color=3D"#000066=
"><b>fs1:\efi\grub&gt; grub.efi</b></font></div><div><font class=3D"Apple-s=
tyle-span" color=3D"#000066"><b><br>
</b></font></div><div><font class=3D"Apple-style-span" color=3D"#000066"><b=
><br></b></font></div><div><font class=3D"Apple-style-span" color=3D"#00006=
6"><b>grub&gt; set debug=3Dvideo</b></font></div><div><font class=3D"Apple-=
style-span" color=3D"#000066"><b>grub&gt; insmod efi_gop</b></font></div>
</div><div><font class=3D"Apple-style-span" color=3D"#000066"><b>grub&gt; b=
oot</b></font></div><div><font class=3D"Apple-style-span" color=3D"#000066"=
><br></font></div><div><font class=3D"Apple-style-span" color=3D"#FF0000"><=
b>But when I created a grub.cfg file and try to boot, my machine will show=
=A0</b></font></div>
<div><font class=3D"Apple-style-span" color=3D"#FF0000"><b><br></b></font><=
/div><div><font class=3D"Apple-style-span" color=3D"#FF0000"><b>&quot;video=
/efi_gop:357: GOP: Sucess&quot;</b></font></div><div><font class=3D"Apple-s=
tyle-span" color=3D"#FF0000"><b><br>
</b></font></div><div><font class=3D"Apple-style-span" color=3D"#FF0000"><b=
>and hangs......</b></font></div><div><font class=3D"Apple-style-span" colo=
r=3D"#FF0000"><b><br></b></font></div><div><font class=3D"Apple-style-span"=
 color=3D"#FF0000"><b><br>
</b></font></div><div><font class=3D"Apple-style-span" color=3D"#FF0000"><b=
>Any idea what is wrong with grub.cfg file or with my USB disk partitions ?=
</b></font></div><div><font class=3D"Apple-style-span" color=3D"#FF0000"><b=
><br>
</b></font></div><meta http-equiv=3D"content-type" content=3D"text/html; ch=
arset=3Dutf-8"><div><font class=3D"Apple-style-span" color=3D"#000066">My <=
b>grub.cfg</b> file contents are as below</font></div><div><font class=3D"A=
pple-style-span" color=3D"#000066"><br>
</font></div><div><font class=3D"Apple-style-span" color=3D"#000066">=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</font></div><div><div><=
font class=3D"Apple-style-span" color=3D"#000066"><b>set debug=3Dvideo</b><=
/font></div><div><font class=3D"Apple-style-span" color=3D"#000066"><b>insm=
od efi_gop</b></font></div>
<div><font class=3D"Apple-style-span" color=3D"#000066"><b><br></b></font><=
/div><div><font class=3D"Apple-style-span" color=3D"#000066"><b>menuentry &=
quot;Linux Kernel-2.6.32.28 (Single Image)&quot; {</b></font></div><div><fo=
nt class=3D"Apple-style-span" color=3D"#000066"><b><span class=3D"Apple-tab=
-span" style=3D"white-space:pre">	</span>linux (hd2,gpt2)/bzImage</b></font=
></div>
<div><font class=3D"Apple-style-span" color=3D"#000066"><b>}</b></font></di=
v><div><font class=3D"Apple-style-span" color=3D"#000066"><b><br></b></font=
></div><div><font class=3D"Apple-style-span" color=3D"#000066"><b>menuentry=
 &quot;Linux-2.6.32.28 Kernel with custom ramdisk image&quot; {</b></font><=
/div>
<div><font class=3D"Apple-style-span" color=3D"#000066"><b><span class=3D"A=
pple-tab-span" style=3D"white-space:pre">	</span>linux (hd2,gpt2)/bzImage</=
b></font></div><div><font class=3D"Apple-style-span" color=3D"#000066"><b><=
span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>initrd (hd2=
,gpt2)/ramdisk.img</b></font></div>
<div><font class=3D"Apple-style-span" color=3D"#000066"><b>}</b></font></di=
v><div><font class=3D"Apple-style-span" color=3D"#000066">=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</f=
ont></div><div>
<font class=3D"Apple-style-span" color=3D"#000066"><br></font></div><div><f=
ont class=3D"Apple-style-span" color=3D"#000066">My USB disk partitions are=
 as below</font></div><div><span class=3D"Apple-style-span" style=3D"color:=
 rgb(0, 0, 102); ">=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</span></div>
<div><font class=3D"Apple-style-span" color=3D"#000066"><div><b>Lenovo-Y310=
 nareshbhat # parted /dev/sdb</b></div><div><b>GNU Parted 2.3</b></div><div=
><b>Using /dev/sdb</b></div><div><b>Welcome to GNU Parted! Type &#39;help&#=
39; to view a list of commands.</b></div>
<div><b>(parted) p =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0</b>=
</div><div><b>Model: Kingston DataTraveler G2 (scsi)</b></div><div><b>Disk =
/dev/sdb: 2000MB</b></div><div><b>Sector size (logical/physical): 512B/512B=
</b></div>
<div><b>Partition Table: gpt</b></div><div><b><br></b></div><div><b>Number =
=A0Start =A0 End =A0 =A0 Size =A0 File system =A0 =A0 Name =A0Flags</b></di=
v><div><b>=A01 =A0 =A0 =A01049kB =A0744MB =A0 743MB =A0fat32</b></div><div>=
<b>=A02 =A0 =A0 =A0744MB =A0 1585MB =A0841MB =A0ext2</b></div>
<div><b>=A03 =A0 =A0 =A01585MB =A01999MB =A0413MB =A0linux-swap(v1)</b></di=
v><div><b><br></b></div><div><b>(parted)</b></div><div>=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D</div></font></div><div>
<br></div><div><font class=3D"Apple-style-span" color=3D"#330000"><b>Thanks=
 in Advance!!</b></font></div><div><font class=3D"Apple-style-span" color=
=3D"#330000"><b><br></b></font></div><div><font class=3D"Apple-style-span" =
color=3D"#330000"><b>-Naresh Bhat</b></font></div>
<div><br></div><div>On Tue, Apr 5, 2011 at 7:48 PM, Colin Watson <span dir=
=3D"ltr">&lt;<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>=
&gt;</span> wrote:</div><div class=3D"gmail_quote"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex;">
<div class=3D"im">On Tue, Apr 05, 2011 at 07:19:51PM +0530, Naresh Bhat wro=
te:<br>
&gt; I wanted to checkout the GRUB2 git repository. Can somebody please pro=
vide<br>
&gt; me the correct link ?<br>
<br>
</div>GRUB is maintained in Bazaar, not git. =A0Instructions are here:<br>
<br>
 =A0<a href=3D"http://www.gnu.org/software/grub/grub-download.en.html" targ=
et=3D"_blank">http://www.gnu.org/software/grub/grub-download.en.html</a><br=
>
<font color=3D"#888888"><br>
--<br>
Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com=
</a>]<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></blockquote></div><br><br clear=3D"all"><br><br>
</div>

--001636e1f383a3cfd104a03a9260--

