Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDsJT-0004Nb-Ft
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2009 23:47:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDsJR-0004NW-OD
	for grub-devel@gnu.org; Mon, 08 Jun 2009 23:47:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDsJQ-0004NK-AP
	for grub-devel@gnu.org; Mon, 08 Jun 2009 23:47:48 -0400
Received: from [199.232.76.173] (port=52607 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDsJQ-0004NH-3w
	for grub-devel@gnu.org; Mon, 08 Jun 2009 23:47:48 -0400
Received: from qw-out-1920.google.com ([74.125.92.148]:10166)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1MDsJP-0002eN-KQ
	for grub-devel@gnu.org; Mon, 08 Jun 2009 23:47:47 -0400
Received: by qw-out-1920.google.com with SMTP id 4so1857841qwk.24
	for <grub-devel@gnu.org>; Mon, 08 Jun 2009 20:47:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=wjbFKtZ9VUyE4Nlmp1pt9OmbGZqlivjQgSiyRWP2O/Y=;
	b=m4nUf3N5zK1MNxZn8l+XqvLrU+cs0n/oZ3onqdbkBsLcsVuI3lxkeGcpidBqkFwOy4
	hyL5r23FfntPsPNPfW6RojqccR+NCzordFVUn8BnpIuBIF5KRWo3oaZIhRP6s0lp/QDo
	pGTngAwnEWjdeNbc9kbBe0KIfVRXh77d+/JPc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=SGxQuwXkKwfAHxOnd/81Qaldqyp/mZmqe7N6PAjFs1Q5FI24efk6Z3Sj7MVHLFIYxw
	XCUJOlVFFs1mz1EFU69dn0z1g0HjREyewYZcipZ/9IKrowJ9fuU3ijH6j4Pl+vxmlzl3
	zWyxaS2DC129g6J1IMYGGzsjXg+bcOUtsoyMk=
MIME-Version: 1.0
Received: by 10.220.71.206 with SMTP id i14mr4295443vcj.67.1244519266241; Mon, 
	08 Jun 2009 20:47:46 -0700 (PDT)
In-Reply-To: <4A2D14A7.4040405@ed.ac.uk>
References: <4A2CF763.50105@ed.ac.uk>
	<d7ead6de0906080442l4ab463ebr1f38275892bda4d7@mail.gmail.com>
	<4A2D14A7.4040405@ed.ac.uk>
Date: Tue, 9 Jun 2009 13:47:46 +1000
Message-ID: <48f46e890906082047j51afd316gf2bd1566c45875f8@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6464e24c7d1f9046be2387f
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: echo and hello bug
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
X-List-Received-Date: Tue, 09 Jun 2009 03:47:49 -0000

--0016e6464e24c7d1f9046be2387f
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

May be of interest -

This is the module subset I am using with fat grub efi rev 2202 for 64/32bit
efi on
Imac81, MacBookPro41, MacBook21.

(  ./fatglue.py grub2202fat.efi grub2202-32.efi grub2202-64.efi )

I dont use hello, but echo works.

appleldr boot cat cmp chain configfile crc date echo ext2 fixvideo fat
fs_uuid gpt gptsync halt help hexdump hfs  hfsplus iso9660 linux loopback
loadbios lspci ls minicmd memrw ntfs pc pci reboot reiserfs read scsi sleep
search sh video videotest xfs.



On Mon, Jun 8, 2009 at 11:39 PM, James Jarvis <James.Jarvis@ed.ac.uk> wrote:

> Vladimir 'phcoder' Serbinenko wrote:
>
>> On Mon, Jun 8, 2009 at 1:34 PM, James Jarvis<James.Jarvis@ed.ac.uk>
>> wrote:
>>
>>
>>> I have submitted a bug in to the bugzilla at
>>>
>>> https://savannah.gnu.org/bugs/?26744
>>>
>>> in which hello just hangs.
>>>
>>> I have tried a few tests around this to see if I can get any output via
>>> hello from the command line (from menu pressing C) but I cannot. The
>>> problem
>>> also occurs if I use echo. Any suggestions on how I might try to fix this
>>> (I
>>> am happy to test it)?
>>>
>>> The fact that both hello and echo seem to exhibit the same problem
>>> suggests
>>> it is not the input as the former is set as a string in the code.
>>>
>>>
>> What is your build environment?
>>
>>
> I build on Ubuntu 9.04 SMP x86_64 on the iMac 9,1
>
> I tend to use a fat binary  using - the dev is towards a grub image to work
> on both 32 and 64 bit macs however I have tested just as 64 bit and it has
> the same error. As the bug report says I compile and build for efi platform.
> In OSX  the efi.tar.gz is unpacked to MacOSX root (hd0,1)/ and bless the
> (hd0,1)/efi/grub/grub.efi there.
>
> Menus work. Appleloader works.
>
> I have attached the script I use to build it.
>
> James
>
>
>
>  James
>>>
>>>
>>>
>>> --
>>> The University of Edinburgh is a charitable body, registered in
>>> Scotland, with registration number SC005336.
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>>
>>
>>
>>
>>
>>
>
>
> --
> The University of Edinburgh is a charitable body, registered in
> Scotland, with registration number SC005336.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Cros (pxw)

--0016e6464e24c7d1f9046be2387f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

May be of interest -<br><br>This is the module subset I am using with fat g=
rub efi rev 2202 for 64/32bit efi on<br>Imac81, MacBookPro41, MacBook21. <b=
r><br>(=A0 ./fatglue.py grub2202fat.efi grub2202-32.efi grub2202-64.efi )<b=
r>
<br>I dont use hello, but echo works.<br><br>appleldr boot cat cmp chain co=
nfigfile crc date echo ext2 fixvideo fat fs_uuid gpt gptsync halt help hexd=
ump hfs=A0 hfsplus iso9660 linux loopback loadbios lspci ls minicmd memrw n=
tfs pc pci reboot reiserfs read scsi sleep search sh video videotest xfs.<b=
r>
<br><br><br><div class=3D"gmail_quote">On Mon, Jun 8, 2009 at 11:39 PM, Jam=
es Jarvis <span dir=3D"ltr">&lt;<a href=3D"mailto:James.Jarvis@ed.ac.uk">Ja=
mes.Jarvis@ed.ac.uk</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quo=
te" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt=
 0.8ex; padding-left: 1ex;">
<div class=3D"im">Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
On Mon, Jun 8, 2009 at 1:34 PM, James Jarvis&lt;<a href=3D"mailto:James.Jar=
vis@ed.ac.uk" target=3D"_blank">James.Jarvis@ed.ac.uk</a>&gt; wrote:<br>
 =A0<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
I have submitted a bug in to the bugzilla at<br>
<br>
<a href=3D"https://savannah.gnu.org/bugs/?26744" target=3D"_blank">https://=
savannah.gnu.org/bugs/?26744</a><br>
<br>
in which hello just hangs.<br>
<br>
I have tried a few tests around this to see if I can get any output via<br>
hello from the command line (from menu pressing C) but I cannot. The proble=
m<br>
also occurs if I use echo. Any suggestions on how I might try to fix this (=
I<br>
am happy to test it)?<br>
<br>
The fact that both hello and echo seem to exhibit the same problem suggests=
<br>
it is not the input as the former is set as a string in the code.<br>
 =A0 =A0<br>
</blockquote>
What is your build environment?<br>
 =A0<br>
</blockquote></div>
I build on Ubuntu 9.04 SMP x86_64 on the iMac 9,1<br>
<br>
I tend to use a fat binary =A0using - the dev is towards a grub image to wo=
rk on both 32 and 64 bit macs however I have tested just as 64 bit and it h=
as the same error. As the bug report says I compile and build for efi platf=
orm. In OSX =A0the efi.tar.gz is unpacked to MacOSX root (hd0,1)/ and bless=
 the (hd0,1)/efi/grub/grub.efi there.<br>

<br>
Menus work. Appleloader works.<br>
<br>
I have attached the script I use to build it.<br><font color=3D"#888888">
<br>
James</font><div><div></div><div class=3D"h5"><br>
<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><blockquote class=
=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin=
: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">

James<br>
<br>
<br>
<br>
--<br>
The University of Edinburgh is a charitable body, registered in<br>
Scotland, with registration number SC005336.<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
 =A0 =A0<br>
</blockquote>
<br>
<br>
<br>
 =A0<br>
</blockquote>
<br>
<br>
-- <br>
The University of Edinburgh is a charitable body, registered in<br>
Scotland, with registration number SC005336.<br>
<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><=
br>

--0016e6464e24c7d1f9046be2387f--


