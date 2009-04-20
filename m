Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lvpdc-0008W3-2s
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 05:18:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvpdZ-0008VA-UP
	for grub-devel@gnu.org; Mon, 20 Apr 2009 05:18:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvpdU-0008Tv-3z
	for grub-devel@gnu.org; Mon, 20 Apr 2009 05:18:00 -0400
Received: from [199.232.76.173] (port=32831 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvpdT-0008Tm-UW
	for grub-devel@gnu.org; Mon, 20 Apr 2009 05:17:56 -0400
Received: from wf-out-1314.google.com ([209.85.200.169]:12212)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LvpdS-0003nt-S7
	for grub-devel@gnu.org; Mon, 20 Apr 2009 05:17:55 -0400
Received: by wf-out-1314.google.com with SMTP id 23so1682639wfg.24
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 02:17:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=dYwmwKtoU7OISn3suPFPKX4a8pLbdnugUp1p+Vnt89s=;
	b=IihcB5eOizchxQWJISOC/dgxAsmZD9IfrccUr0365ga6t07BPyLCrwYL2RhnRv41KO
	SiIR5AJbbPwSRNpeYmJFEzNnO+aZRmuxtVYwk5YqR8O60PcwZYC+rcw5kpao/lGEjKcy
	L8vYMjSdBwQSqGQymXGsq5UHOXabRXlxdsFMA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=rGSp1F1Xz1FEHGZdSnCQGBG8SSgOxcvAmpTdlgLnD9s2SFHNUmzQJoy8jC3JEV9BtJ
	vd7sG166LVOJS53qH/m+E8xf68uJr/gmqy8hjOfC1PaMnGX/7EXNA/EMNzi7B52F/IJ7
	Qi6bQoju/ZglNNMn9m3HD4m7dQf5TWU6P0FgU=
MIME-Version: 1.0
Received: by 10.142.147.15 with SMTP id u15mr409040wfd.341.1240219073098; Mon, 
	20 Apr 2009 02:17:53 -0700 (PDT)
In-Reply-To: <d7ead6de0904191305v102f05e2td359c9e33f2a307e@mail.gmail.com>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
	<48f46e890904182151t55ad5e29sd7a280c62574ba40@mail.gmail.com>
	<d7ead6de0904190350k385a507al76d5211fed3db832@mail.gmail.com>
	<48f46e890904190626l78773fdbp17f4ddd18566cdec@mail.gmail.com>
	<d7ead6de0904190714n67079392g4b4e7b085d393f8d@mail.gmail.com>
	<48f46e890904190830m3d23f7dqdbdf0227a9f580cf@mail.gmail.com>
	<d7ead6de0904191305v102f05e2td359c9e33f2a307e@mail.gmail.com>
Date: Mon, 20 Apr 2009 19:17:53 +1000
Message-ID: <48f46e890904200217x2a6b791eh2598e74cab5d4b52@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd28d524bb3560467f901fb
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
X-List-Received-Date: Mon, 20 Apr 2009 09:18:02 -0000

--000e0cd28d524bb3560467f901fb
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

On Mon, Apr 20, 2009 at 6:05 AM, Vladimir Serbinenko <phcoder@gmail.com>wrote:

> Hello
>
>>
>> You can use the bootable CD of your favourite distro. I hope that
> grub2.efi will become a default bootloader to install on efi system for
> major linux distributions
>

The thought was just to avoid dependance on the apple pc-bios emulation and
go toward a grub.efi installation as you suggest. (Also the apple Xserve
machines do not have pc-bios emulation.)


> Could you determine the priority? E.g. if you have both blessed file and
>> boot.efi in blessed directory which one is loaded?
>>
>
In both these cases the blessed grub.efi file is selected and boots.
The boot.efi file here is a copy of the OSX boot.efi

im81:~ pxw$ bless --info /Volumes/hfsp
finderinfo[0]:   7891 => Blessed System Folder is <missing>
finderinfo[1]:   8123 => Blessed System File is
/Volumes/hfsp/efi/test/grub523.efi

im81:~ pxw$ bless --info /Volumes/hfsp
finderinfo[0]:   8120 => Blessed System Folder is /Volumes/hfsp/efi/test
finderinfo[1]:   8123 => Blessed System File is
/Volumes/hfsp/efi/test/grub523.efi

im81:~ pxw$ ls /Volumes/hfsp/efi/test/*.efi
/Volumes/hfsp/efi/test/boot.efi
/Volumes/hfsp/efi/test/grub523.efi

-- 
Cros (pxw)

--000e0cd28d524bb3560467f901fb
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi,<br><br><div class=3D"gmail_quote">On Mon, Apr 20, 2009 at 6:05 AM, Vlad=
imir Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">=
phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
Hello<br><div class=3D"gmail_quote"><div class=3D"im"><blockquote class=3D"=
gmail_quote" style=3D"border-left:1px solid rgb(204, 204, 204);margin:0pt 0=
pt 0pt 0.8ex;padding-left:1ex"><div class=3D"gmail_quote"><div><div><br></d=
iv>

<div></div></div></div></blockquote></div><div>You can use the bootable CD =
of your favourite distro. I hope that grub2.efi will become a default bootl=
oader to install on efi system for major linux distributions=A0</div></div>
</blockquote><div><br></div><div>The thought was just to avoid dependance o=
n the apple pc-bios emulation and go toward a grub.efi installation as you =
suggest. (Also the apple Xserve machines do not have pc-bios emulation.)</d=
iv>
<div>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex;"><div class=3D"gmail_quote"><d=
iv></div><div class=3D"im"><blockquote class=3D"gmail_quote" style=3D"borde=
r-left:1px solid rgb(204, 204, 204);margin:0pt 0pt 0pt 0.8ex;padding-left:1=
ex">
<div class=3D"gmail_quote"><div><div>Could you determine the priority? E.g.=
 if you have both blessed
file and boot.efi in blessed directory which one is loaded?</div></div></di=
v></blockquote></div></div></blockquote><div><div><br></div><div>In both th=
ese cases the blessed grub.efi file is selected and boots.</div><div>The bo=
ot.efi file here is a copy of the OSX boot.efi</div>
<div><br></div><div>im81:~ pxw$ bless --info /Volumes/hfsp=A0</div><div>fin=
derinfo[0]: =A0 7891 =3D&gt; Blessed System Folder is &lt;missing&gt;</div>=
<div>finderinfo[1]: =A0 8123 =3D&gt; Blessed System File is /Volumes/hfsp/e=
fi/test/grub523.efi</div>
<div><br></div><div>im81:~ pxw$ bless --info /Volumes/hfsp=A0</div><div>fin=
derinfo[0]: =A0 8120 =3D&gt; Blessed System Folder is /Volumes/hfsp/efi/tes=
t</div><div>finderinfo[1]: =A0 8123 =3D&gt; Blessed System File is /Volumes=
/hfsp/efi/test/grub523.efi</div>
<div><br></div><div>im81:~ pxw$ ls /Volumes/hfsp/efi/test/*.efi</div><div>/=
Volumes/hfsp/efi/test/boot.efi</div><div>/Volumes/hfsp/efi/test/grub523.efi=
</div><div><br></div></div></div>-- <br>Cros (pxw)<br><br><br>

--000e0cd28d524bb3560467f901fb--


