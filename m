Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0OVy-0005XO-5i
	for mharc-grub-devel@gnu.org; Sat, 02 May 2009 19:21:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0OVw-0005Wj-96
	for grub-devel@gnu.org; Sat, 02 May 2009 19:21:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0OVr-0005Us-4D
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:59 -0400
Received: from [199.232.76.173] (port=52003 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0OVq-0005Uj-Ru
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:54 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:56779)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0OVq-0008DZ-B8
	for grub-devel@gnu.org; Sat, 02 May 2009 19:20:54 -0400
Received: by mail-ew0-f162.google.com with SMTP id 6so3178964ewy.42
	for <grub-devel@gnu.org>; Sat, 02 May 2009 16:20:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=BD6Cxsh/srD/cV02Hu3AGEotuSC4TUGcH1VhdvYn9eA=;
	b=pcaRMbayGQx2vapPSuxUUG80uKFWxo+S6Oz1Tc1Xy3pKDTZCJgAz572BovxA6d5Wb0
	FMiogTQpuSLJ+6NSvLqWXOU+A0O7dZUSJX70UaGtk42/5yd+ToF/lDm6DGVTHzGqlA3Z
	OQzVKVxF4hwACH4MnoWrHRbt8iVVmWIcYxsBw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=DAZu3gsv/TN5YItEQvBhs4BWsorQWdVB0EswcwNipI5CnrHi4YEiHwBP2fIQV/Sfj/
	kMNwoDzMB7CUDpz4YmjbmnNS0povmhXl6HH5GtXMlWEd0qOZcz/6xIf91eQGN3F2V1tl
	k2yI7XHeIFxCxjTtAtzazjWoyEbMSq4ggqTT0=
MIME-Version: 1.0
Received: by 10.210.127.13 with SMTP id z13mr1079919ebc.93.1241306454030; Sat, 
	02 May 2009 16:20:54 -0700 (PDT)
In-Reply-To: <d7ead6de0904271242w7376eb2brb3f74e0b3fe5298c@mail.gmail.com>
References: <49E51246.8070606@gmail.com>
	<d7ead6de0904271242w7376eb2brb3f74e0b3fe5298c@mail.gmail.com>
Date: Sun, 3 May 2009 01:20:53 +0200
Message-ID: <d7ead6de0905021620y5122fc2cr98f984988afe3999@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c10a03ffb3e0468f62e7d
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
X-List-Received-Date: Sat, 02 May 2009 23:21:00 -0000

--0015174c10a03ffb3e0468f62e7d
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

commited

On Mon, Apr 27, 2009 at 9:42 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Update. No need to initialize efiemu manually anymore
>
> On Wed, Apr 15, 2009 at 12:46 AM, phcoder <phcoder@gmail.com> wrote:
>
>> Hello. Here is my xnu patch. Tested on i386-pc, i386-efi and x86_64-efi.
>> On non-efi it needs efiemu otherwise you need only include/grub/autoefi.h
>> file from efiemu patch. To resume xnu from hibernation do:
>> xnu_resume <hibernation file>
>> Note: you don't need efiemu in this case
>> How to boot xnu:
>> <efiemu if not on efi platform>
>> [on pc only:] vbe_mode=0xYYY # desired vga mode
>> fsb=133.3 # your fsb frequency
>> xnu_kernel <kernel> <command line>
>> <insert modules>
>> boot
>> Modules can be inserted one of the following ways:
>> 1) xnu_mkext <mkext file>
>> 2) xnu_kext extension.kext
>> 3) xnu_kext extension.kext/Info.plist extension.kext/extension
>> 4) xnu_kextdir <directory containing extensions>
>> It's also possible to execute these commands multiple times
>> The most typical case is
>> xnu_kernel /mach_kernel rd=disk0sX
>> xnu_mkext /System/Library/Extensions.mkext
>>
>>
>> If you need to add values to device tree the command
>> xnu_devtree <devtree file>
>> This file uses the following format:
>>   valuename:valuedata;
>>   keyname{
>>     contents
>>   }
>>   keyname, valuename and valuedata are in hex.
>>
>> If you need to adda ramdisk execute
>> xnu_ramdisk <ramdisk file>
>> ramdisk will be exposed as /dev/md0 which may be used as boot device with
>> rd=md0.
>>
>> The areas which need more work (every help is welcome):
>> 1) testing on different platforms
>> 2) Detect "device-properties" value in device tree. There are several
>> trivial values in device tree present in boot.efi but not in grub2. These
>> ones are easy to add and AFAIK don't change anything. But the value
>> "device-properties" is difficult. I already know it's format but not where
>> the values come from. It contains info about gfx and sound card which may
>> not work if this value is missing. The current workaround is xnu_devtree
>> command with a dump of device-properties
>> 3) autodetect fsb frequency
>> 4) Support video splash
>> 5) Define and use an unified interface to retrieve video information
>> uniformly across platforms
>> 6) Boot by UUID. I know how to do it but need md5 for it which is a part
>> of pending luks patch
>> 7) Scripts for automatic creating of grub.cfg entries
>> 8) Support for prelinked kernel. It's compressed and I have yet looked how
>> to decompress it (seems it's compressed with something called lzss)
>> 9) Use claimmap once available (see my multiboot on efi patch)
>> 10) Better collaboration with memory management once advanced mm's
>> available
>> 11) Resume from encrypted hibernation
>>
>> --
>>
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174c10a03ffb3e0468f62e7d
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

commited<br><br><div class=3D"gmail_quote">On Mon, Apr 27, 2009 at 9:42 PM,=
 Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquo=
te class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204)=
; margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Update. No need to initialize efiemu manually anymore<br><br><div class=3D"=
gmail_quote"><div class=3D"im">On Wed, Apr 15, 2009 at 12:46 AM, phcoder <s=
pan dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">=
phcoder@gmail.com</a>&gt;</span> wrote:<br>

</div><div><div></div><div class=3D"h5"><blockquote class=3D"gmail_quote" s=
tyle=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8e=
x; padding-left: 1ex;">Hello. Here is my xnu patch. Tested on i386-pc, i386=
-efi and x86_64-efi. On non-efi it needs efiemu otherwise you need only inc=
lude/grub/autoefi.h file from efiemu patch. To resume xnu from hibernation =
do:<br>


xnu_resume &lt;hibernation file&gt;<br>
Note: you don&#39;t need efiemu in this case<br>
How to boot xnu:<br>
&lt;efiemu if not on efi platform&gt;<br>
[on pc only:] vbe_mode=3D0xYYY # desired vga mode<br>
fsb=3D133.3 # your fsb frequency<br>
xnu_kernel &lt;kernel&gt; &lt;command line&gt;<br>
&lt;insert modules&gt;<br>
boot<br>
Modules can be inserted one of the following ways:<br>
1) xnu_mkext &lt;mkext file&gt;<br>
2) xnu_kext extension.kext<br>
3) xnu_kext extension.kext/Info.plist extension.kext/extension<br>
4) xnu_kextdir &lt;directory containing extensions&gt;<br>
It&#39;s also possible to execute these commands multiple times<br>
The most typical case is<br>
xnu_kernel /mach_kernel rd=3Ddisk0sX<br>
xnu_mkext /System/Library/Extensions.mkext<br>
<br>
<br>
If you need to add values to device tree the command<br>
xnu_devtree &lt;devtree file&gt;<br>
This file uses the following format:<br>
 =A0 valuename:valuedata;<br>
 =A0 keyname{<br>
 =A0 =A0 contents<br>
 =A0 }<br>
 =A0 keyname, valuename and valuedata are in hex.<br>
<br>
If you need to adda ramdisk execute<br>
xnu_ramdisk &lt;ramdisk file&gt;<br>
ramdisk will be exposed as /dev/md0 which may be used as boot device with r=
d=3Dmd0.<br>
<br>
The areas which need more work (every help is welcome):<br>
1) testing on different platforms<br>
2) Detect &quot;device-properties&quot; value in device tree. There are sev=
eral trivial values in device tree present in boot.efi but not in grub2. Th=
ese ones are easy to add and AFAIK don&#39;t change anything. But the value=
 &quot;device-properties&quot; is difficult. I already know it&#39;s format=
 but not where the values come from. It contains info about gfx and sound c=
ard which may not work if this value is missing. The current workaround is =
xnu_devtree command with a dump of device-properties<br>


3) autodetect fsb frequency<br>
4) Support video splash<br>
5) Define and use an unified interface to retrieve video information unifor=
mly across platforms<br>
6) Boot by UUID. I know how to do it but need md5 for it which is a part of=
 pending luks patch<br>
7) Scripts for automatic creating of grub.cfg entries<br>
8) Support for prelinked kernel. It&#39;s compressed and I have yet looked =
how to decompress it (seems it&#39;s compressed with something called lzss)=
<br>
9) Use claimmap once available (see my multiboot on efi patch)<br>
10) Better collaboration with memory management once advanced mm&#39;s avai=
lable<br>
11) Resume from encrypted hibernation<br><font color=3D"#888888">
<br>
-- <br>
<br>
Regards<br>
Vladimir &#39;phcoder&#39; Serbinenko<br>
</font></blockquote></div></div></div><font color=3D"#888888"><br><br clear=
=3D"all"><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br>

--0015174c10a03ffb3e0468f62e7d--


