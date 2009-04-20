Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lvs2m-0004Zf-2B
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 07:52:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lvs2i-0004ZU-Kz
	for grub-devel@gnu.org; Mon, 20 Apr 2009 07:52:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lvs2e-0004ZI-9X
	for grub-devel@gnu.org; Mon, 20 Apr 2009 07:52:08 -0400
Received: from [199.232.76.173] (port=59004 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lvs2d-0004ZF-Ud
	for grub-devel@gnu.org; Mon, 20 Apr 2009 07:52:03 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160]:34912)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Lvs2c-0005Vm-UY
	for grub-devel@gnu.org; Mon, 20 Apr 2009 07:52:03 -0400
Received: by ewy4 with SMTP id 4so1747844ewy.42
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 04:52:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=JpWl7r86zJRd/NnGILEMCPVvWSOQl7un8uOn30sJnjE=;
	b=vuNCHB9qkyogEhMsWThibx+BX6YYV3R8dH+e+xOR7ijWLAA44zNYbR0d5iiRMj43TG
	KBKLDfKFYijhDX3D3EeLRqnEj9GLfI32++99ej9G3cPB3JwTpKI9exEU8Jv2eXpd0Tbx
	alyhsAw8neDaWvOwOGczQzbNF4fHo6T9puvWQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=WWFWYcwi5L3AhYmpOFW64COASNwvXsFN1MZf6DqytUATyw4RhHZJC/01CVCdrsYaMF
	QPavkj/SCj0s1MA0qlWdPH0dWTowgbp9Iwxu8ionYi5ATOpXtwgaAeCuQeuuwHQN3jJX
	AN0BppAKhtJHi8kX4rXuEGvvwh6tILrbjAW8A=
MIME-Version: 1.0
Received: by 10.210.53.5 with SMTP id b5mr1452019eba.95.1240228321052; Mon, 20 
	Apr 2009 04:52:01 -0700 (PDT)
In-Reply-To: <48f46e890904200217x2a6b791eh2598e74cab5d4b52@mail.gmail.com>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
	<48f46e890904182151t55ad5e29sd7a280c62574ba40@mail.gmail.com>
	<d7ead6de0904190350k385a507al76d5211fed3db832@mail.gmail.com>
	<48f46e890904190626l78773fdbp17f4ddd18566cdec@mail.gmail.com>
	<d7ead6de0904190714n67079392g4b4e7b085d393f8d@mail.gmail.com>
	<48f46e890904190830m3d23f7dqdbdf0227a9f580cf@mail.gmail.com>
	<d7ead6de0904191305v102f05e2td359c9e33f2a307e@mail.gmail.com>
	<48f46e890904200217x2a6b791eh2598e74cab5d4b52@mail.gmail.com>
Date: Mon, 20 Apr 2009 13:52:01 +0200
Message-ID: <d7ead6de0904200452g11ba0d1fpb17bfc3a835ac7f6@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174be18a844a9b0467fb28a2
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
X-List-Received-Date: Mon, 20 Apr 2009 11:52:09 -0000

--0015174be18a844a9b0467fb28a2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Mon, Apr 20, 2009 at 11:17 AM, Peter Cros <pxwpxw8@gmail.com> wrote:

> Hi,
>
> On Mon, Apr 20, 2009 at 6:05 AM, Vladimir Serbinenko <phcoder@gmail.com>wrote:
>
>> Hello
>>
>>>
>>> You can use the bootable CD of your favourite distro. I hope that
>> grub2.efi will become a default bootloader to install on efi system for
>> major linux distributions
>>
>
> The thought was just to avoid dependance on the apple pc-bios emulation and
> go toward a grub.efi installation as you suggest. (Also the apple Xserve
> machines do not have pc-bios emulation.)
>
>
The bootable cd can have both eltorito (bios) and grub2.efi

> Could you determine the priority? E.g. if you have both blessed file and
>>> boot.efi in blessed directory which one is loaded?
>>>
>>
> In both these cases the blessed grub.efi file is selected and boots.
> The boot.efi file here is a copy of the OSX boot.efi
>
But what happens if you do something like:
blessed folder -> /test1 contains boot.efi
blessed file -> /test2/grub2.efi

>
> im81:~ pxw$ bless --info /Volumes/hfsp
> finderinfo[0]:   7891 => Blessed System Folder is <missing>
> finderinfo[1]:   8123 => Blessed System File is
> /Volumes/hfsp/efi/test/grub523.efi
>
> im81:~ pxw$ bless --info /Volumes/hfsp
> finderinfo[0]:   8120 => Blessed System Folder is /Volumes/hfsp/efi/test
> finderinfo[1]:   8123 => Blessed System File is
> /Volumes/hfsp/efi/test/grub523.efi
>
> im81:~ pxw$ ls /Volumes/hfsp/efi/test/*.efi
> /Volumes/hfsp/efi/test/boot.efi
> /Volumes/hfsp/efi/test/grub523.efi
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

--0015174be18a844a9b0467fb28a2
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Mon, Apr 20, 2009 at 11:17 AM, Peter =
Cros <span dir=3D"ltr">&lt;<a href=3D"mailto:pxwpxw8@gmail.com">pxwpxw8@gma=
il.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"=
border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; paddi=
ng-left: 1ex;">
Hi,<br><br><div class=3D"gmail_quote">On Mon, Apr 20, 2009 at 6:05 AM, Vlad=
imir Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" =
target=3D"_blank">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquote cl=
ass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); mar=
gin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">

Hello<div class=3D"im"><br><div class=3D"gmail_quote"><div><blockquote clas=
s=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margi=
n: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"gmail_quote"><div><=
div><br>
</div>

<div></div></div></div></blockquote></div><div>You can use the bootable CD =
of your favourite distro. I hope that grub2.efi will become a default bootl=
oader to install on efi system for major linux distributions=A0</div></div>

</div></blockquote><div><br></div><div>The thought was just to avoid depend=
ance on the apple pc-bios emulation and go toward a grub.efi installation a=
s you suggest. (Also the apple Xserve machines do not have pc-bios emulatio=
n.)</div>
<div class=3D"im">
<div>=A0</div></div></div></blockquote><div>The bootable cd can have both e=
ltorito (bios) and grub2.efi <br></div><blockquote class=3D"gmail_quote" st=
yle=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex=
; padding-left: 1ex;">
<div class=3D"gmail_quote"><div class=3D"im"><div></div><blockquote class=
=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin=
: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"gmail_quote"><div></=
div><div>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"gmail_quote"><div><div>Could you determine the priority? E.g.=
 if you have both blessed
file and boot.efi in blessed directory which one is loaded?</div></div></di=
v></blockquote></div></div></blockquote></div><div><div><br></div><div>In b=
oth these cases the blessed grub.efi file is selected and boots.</div>
<div>The boot.efi file here is a copy of the OSX boot.efi</div><div class=
=3D"im">
<div></div></div></div></div></blockquote><div>But what happens if you do s=
omething like:<br>blessed folder -&gt; /test1 contains boot.efi <br>blessed=
 file -&gt; /test2/grub2.efi<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex;=
 padding-left: 1ex;">
<div class=3D"gmail_quote"><div><div class=3D"im"><div><br></div><div>im81:=
~ pxw$ bless --info /Volumes/hfsp=A0</div></div><div>finderinfo[0]: =A0 789=
1 =3D&gt; Blessed System Folder is &lt;missing&gt;</div><div>finderinfo[1]:=
 =A0 8123 =3D&gt; Blessed System File is /Volumes/hfsp/efi/test/grub523.efi=
</div>

<div><br></div><div>im81:~ pxw$ bless --info /Volumes/hfsp=A0</div><div>fin=
derinfo[0]: =A0 8120 =3D&gt; Blessed System Folder is /Volumes/hfsp/efi/tes=
t</div><div>finderinfo[1]: =A0 8123 =3D&gt; Blessed System File is /Volumes=
/hfsp/efi/test/grub523.efi</div>

<div><br></div><div>im81:~ pxw$ ls /Volumes/hfsp/efi/test/*.efi</div><div c=
lass=3D"im"><div>/Volumes/hfsp/efi/test/boot.efi</div></div><div class=3D"i=
m"><div>/Volumes/hfsp/efi/test/grub523.efi</div><div><br></div></div></div>
</div><font color=3D"#888888">-- <br>Cros (pxw)<br><br><br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--0015174be18a844a9b0467fb28a2--


