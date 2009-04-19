Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvXmv-0003hZ-C0
	for mharc-grub-devel@gnu.org; Sun, 19 Apr 2009 10:14:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvXmu-0003hS-Az
	for grub-devel@gnu.org; Sun, 19 Apr 2009 10:14:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvXmp-0003gW-SS
	for grub-devel@gnu.org; Sun, 19 Apr 2009 10:14:27 -0400
Received: from [199.232.76.173] (port=37903 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvXmp-0003gT-N1
	for grub-devel@gnu.org; Sun, 19 Apr 2009 10:14:23 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160]:44157)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LvXmp-00073N-0j
	for grub-devel@gnu.org; Sun, 19 Apr 2009 10:14:23 -0400
Received: by ewy4 with SMTP id 4so1488940ewy.42
	for <grub-devel@gnu.org>; Sun, 19 Apr 2009 07:14:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=sePm/Y/H7ohMj+kkJtly+sxnUPh0oULdDjA4NPdA4qA=;
	b=rXUTwGRYKHStWoAJrQSLe9MRCPkxH9rioiq56jPC2Kk39DJJE/c919+y44bHZHdhhc
	37ttYxEjbjWVGqvuY31xBaNAeg/m21/xwHYcrLujSZQDPedyQ0eoEVci0l2oSxR0fGR0
	OWXNRtmgeY7Y5awsq7VarPfiofX3zs5M69+cQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=nJxkmKcR82NVtuyiX8mc0xqxC4EWBryJdW86UuVUwkJSMkiEqhx1JGlNbmOGxBe5sn
	dCSpF3pvfFqWjcUiLERuKp65qB648a39AGDLu81ZcfIW7OOLzIEdQ/RpsFM/v54LNIpr
	Ea4ZdN6LM5qZvFKjdnDm7DxKelar5wvHf6FEQ=
MIME-Version: 1.0
Received: by 10.210.30.10 with SMTP id d10mr377672ebd.51.1240150462074; Sun, 
	19 Apr 2009 07:14:22 -0700 (PDT)
In-Reply-To: <48f46e890904190626l78773fdbp17f4ddd18566cdec@mail.gmail.com>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
	<48f46e890904182151t55ad5e29sd7a280c62574ba40@mail.gmail.com>
	<d7ead6de0904190350k385a507al76d5211fed3db832@mail.gmail.com>
	<48f46e890904190626l78773fdbp17f4ddd18566cdec@mail.gmail.com>
Date: Sun, 19 Apr 2009 16:14:22 +0200
Message-ID: <d7ead6de0904190714n67079392g4b4e7b085d393f8d@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174bdc70c2915c0467e90722
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bless command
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
X-List-Received-Date: Sun, 19 Apr 2009 14:14:28 -0000

--0015174bdc70c2915c0467e90722
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Thank you for the testing and info.

>
> Redundant info -
> I checked the OSX bless utility, it requires both folder and file, or it
> will not agree to bless the file.
>
I'm nearly sure now that folder blessing (+tbxi attribute) is used on ppc
macs and file blessing on  intel macs. Now the question is how we do it. We
can either keep the current syntax or IMO it's better to have two commands:
intelmacbless and ppcmacbless both accepting file as an argument. First one
updates finderInfo[1] and the second one updates finderInfo[0] and sets
filetype of given file to tbxi and if any other file has the type tbxi in
the same directory then change it to any other value (e.g. tbxj)

>
> Now all we need is  --setBoot to make grub.efi the default boot, no Option
> key required.
>
In my todo. Thanks to ams I have all the needed info now

>
> Oh, and how do we get grub.efi booted to bless itself - the only way I know
> at present is to use a rEFIt CD, which is bootable by Apple EFI.
>
I don't understand your question but hfspbless works in grub-emu too. Also I
guess we have to write grub-setup wrapper around hfspbless and
grub-mkrescue. I've seen that genisoimage can create iso+hfs disks. Is
anybody interested in writing corresponding script?

>
>
> On Sun, Apr 19, 2009 at 8:50 PM, Vladimir Serbinenko <phcoder@gmail.com>wrote:
>
>> Hello, thank you for the testing. Two concepts together (system folder and
>> system file) are clearly redundant. I thought that intel macs look which
>> folder is blessed and load boot.efi file from this directory. Here I attach
>> a patch which updates finderinfo[0] when argument is a directory and
>> finderinfo[1] when argument is a file. Can you do a test and tell me which
>> concept is really used by intel macs? When doing tests don't forget to hold
>> option key and select your testing partition. I will do a similar test on my
>> ppc mac
>>
>>
>> On Sun, Apr 19, 2009 at 6:51 AM, Peter Cros <pxwpxw8@gmail.com> wrote:
>>
>>> Hi,
>>>
>>> Tested and works on Apple imac81 with Mac OSX 10.5, patch applied to r
>>> 2074
>>>
>>> grub> hfspbless (hd0,3)/efi
>>>
>>> Last login: Sun Apr 19 14:30:23 on console
>>> im81:~ pxw$ bless --info /Volumes/hfsp
>>> finderinfo[0]:     52 => Blessed System Folder is /Volumes/hfsp/efi
>>> finderinfo[1]:      0 => No Blessed System File
>>> finderinfo[2]:      0 => Open-folder linked list empty
>>> finderinfo[3]:      0 => No OS 9 + X blessed 9 folder
>>> finderinfo[4]:      0 => Unused field unset
>>> finderinfo[5]:      0 => No OS 9 + X blessed X folder
>>> 64-bit VSDB volume id:  0x0F87F7680B9C5211
>>> im81:~ pxw$
>>>
>>> Now it just needs to bless the file in order to boot from grub.efi on
>>> Apple EFI
>>>
>>> hfspbless <DIRECTORY> <FILE>
>>>
>>> This would be VERY useful, making grub.efi boot possible on Apple Mac
>>> without needing Mac OSX or refit.
>>>
>>> hfspbless is fine for a name
>>>
>>>
>>> 2009/4/19 Vladimir Serbinenko <phcoder@gmail.com>
>>>
>>>> Hello, due to request by ams I wrote this. It's an analog of "bless"
>>>> command available under OSX rewritten using grub2 fs functions and according
>>>> to apple specification of hfs+ on-disk format. This command only update the
>>>> blessed folder on a partition it doesn't change which drive is used for
>>>> booting. The later will be a separate command. Also you can choose which
>>>> volume to boot from by holding option key. Syntax:
>>>> hfspbless <DIRECTORY>
>>>> It works only on HFS+ volumes. Also due to the lack of hardware I wasn't
>>>> unable to test this "in vivo"
>>>>
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>
>>>
>>> --
>>> Cros (pxw)
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> --
> Cros (pxw)
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--0015174bdc70c2915c0467e90722
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Thank you for the testing and info.<br><div class=3D"gmail_quote"><blockquo=
te class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204)=
; margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br><div>Redundant info -<=
/div>
<div>I checked the OSX bless utility, it requires both folder and file, or =
it will not agree to bless the file.</div><div></div></blockquote><div>I&#3=
9;m nearly sure now that folder blessing (+tbxi attribute) is used on ppc m=
acs and file blessing on=A0 intel macs. Now the question is how we do it. W=
e can either keep the current syntax or IMO it&#39;s better to have two com=
mands:<br>
intelmacbless and ppcmacbless both accepting file as an argument. First one=
 updates finderInfo[1] and the second one updates finderInfo[0] and sets fi=
letype of given file to tbxi and if any other file has the type tbxi in the=
 same directory then change it to any other value (e.g. tbxj)<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div><br></=
div><div>Now all we need is =A0--setBoot to make grub.efi the default boot,=
 no Option key required.</div>
<div></div></blockquote><div>In my todo. Thanks to ams I have all the neede=
d info now <br></div><blockquote class=3D"gmail_quote" style=3D"border-left=
: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1e=
x;">
<div><br></div><div>Oh, and how do we get grub.efi booted to bless itself -=
 the only way I know at present is to use a rEFIt CD, which is bootable by =
Apple EFI.</div><div><div></div><div class=3D"h5">
<div></div></div></div></blockquote><div>I don&#39;t understand your questi=
on but hfspbless works in grub-emu too. Also I guess we have to write grub-=
setup wrapper around hfspbless and grub-mkrescue. I&#39;ve seen that geniso=
image can create iso+hfs disks. Is anybody interested in writing correspond=
ing script? <br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div><div c=
lass=3D"h5"><div><br></div><br><div class=3D"gmail_quote">On Sun, Apr 19, 2=
009 at 8:50 PM, Vladimir Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto=
:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt;</span> wrot=
e:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Hello, thank you for the testing. Two concepts together (system folder and =
system file) are clearly redundant. I thought that intel macs look which fo=
lder is blessed and load boot.efi file from this directory. Here I attach a=
 patch which updates finderinfo[0] when argument is a directory and finderi=
nfo[1] when argument is a file. Can you do a test and tell me which concept=
 is really used by intel macs? When doing tests don&#39;t forget to hold op=
tion key and select your testing partition. I will do a similar test on my =
ppc mac<div>

<div></div><div><br>
<br><div class=3D"gmail_quote">On Sun, Apr 19, 2009 at 6:51 AM, Peter Cros =
<span dir=3D"ltr">&lt;<a href=3D"mailto:pxwpxw8@gmail.com" target=3D"_blank=
">pxwpxw8@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quo=
te" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt=
 0.8ex; padding-left: 1ex;">


<div>Hi,</div><div><br></div><div>Tested and works on Apple imac81 with Mac=
 OSX 10.5, patch applied to r 2074</div><div><br></div><div>grub&gt; hfspbl=
ess (hd0,3)/efi</div><div><br></div><div>Last login: Sun Apr 19 14:30:23 on=
 console</div>



<div>im81:~ pxw$ bless --info /Volumes/hfsp=A0</div><div>finderinfo[0]: =A0=
 =A0 52 =3D&gt; Blessed System Folder is /Volumes/hfsp/efi</div><div>finder=
info[1]: =A0 =A0 =A00 =3D&gt; No Blessed System File</div><div>finderinfo[2=
]: =A0 =A0 =A00 =3D&gt; Open-folder linked list empty</div>



<div>finderinfo[3]: =A0 =A0 =A00 =3D&gt; No OS 9 + X blessed 9 folder</div>=
<div>finderinfo[4]: =A0 =A0 =A00 =3D&gt; Unused field unset</div><div>finde=
rinfo[5]: =A0 =A0 =A00 =3D&gt; No OS 9 + X blessed X folder</div><div>64-bi=
t VSDB volume id: =A00x0F87F7680B9C5211</div>



<div>im81:~ pxw$=A0</div><div><br></div><div>Now it just needs to bless the=
 file in order to boot from grub.efi on Apple EFI</div><div><br></div><div>=
hfspbless &lt;DIRECTORY&gt; &lt;FILE&gt;</div><div><br></div><div>This woul=
d be VERY useful, making grub.efi boot possible on Apple Mac without needin=
g Mac OSX or refit.</div>



<div><br></div><div>hfspbless is fine for a name</div><div><br></div><br><d=
iv class=3D"gmail_quote">2009/4/19 Vladimir Serbinenko <span dir=3D"ltr">&l=
t;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com<=
/a>&gt;</span><br>


<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div>
Hello, due to request by ams I wrote this. It&#39;s an analog of &quot;bles=
s&quot; command available under OSX rewritten using grub2 fs functions and =
according to apple specification of hfs+ on-disk format. This command only =
update the blessed folder on a partition it doesn&#39;t change which drive =
is used for booting. The later will be a separate command. Also you can cho=
ose which volume to boot from by holding option key. Syntax:<br>




hfspbless &lt;DIRECTORY&gt;<br>It works only on HFS+ volumes. Also due to t=
he lack of hardware I wasn&#39;t unable to test this &quot;in vivo&quot;<br=
><br>=A0<br>
<br></div>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><font color=3D"#888888"><br><br clear=3D"all"><br>--=
 <br>Cros (pxw)<br><br><br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><=
br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--0015174bdc70c2915c0467e90722--


