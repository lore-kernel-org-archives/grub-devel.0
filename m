Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ooe2J-0003pF-Um
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 11:06:40 -0400
Received: from [140.186.70.92] (port=55765 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ooe2C-0003lp-NP
	for grub-devel@gnu.org; Thu, 26 Aug 2010 11:06:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1Ooe26-0004pE-UJ
	for grub-devel@gnu.org; Thu, 26 Aug 2010 11:06:28 -0400
Received: from mail-pv0-f169.google.com ([74.125.83.169]:53984)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1Ooe26-0004p2-KS
	for grub-devel@gnu.org; Thu, 26 Aug 2010 11:06:26 -0400
Received: by pvc30 with SMTP id 30so1216511pvc.0
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 08:06:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=jafAKbKWip0vFg4pPxldPV0xc+8sFeoAzCsvPWH9j74=;
	b=bBPIwKCEatLNCxNQPnaXEHOgEdcZ4sQ76MWbpipB66IAFjxq8KBmU+3ljyZK95Z4wB
	AlJuRq6rYYy8HU/RqVerNy6ufRS6PgKFQ1M+2ZtSU2Yx/x6PMeNxYHp54EwBUCEPMSlb
	t4Ff1lwfcWH0iGeetjVvFeNjUaBppn5jhc59E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=qpH1eOS9/XVPeI9R+ODQk9nZveDh69BCwbg7hNz+KaKLW3iyrnwPmAOwZ8NQYaDaCr
	wxZVpsJrcNcuJwKRsEqcKlOEGpTcUNKCZvypLSTRJFf/w3VgnUNMuMtMZfSV0HmSOKC6
	VBkRvlTMniowxg7OltUDFRnRl8EtU63+U+Wo8=
MIME-Version: 1.0
Received: by 10.143.166.21 with SMTP id t21mr8483485wfo.194.1282835184963;
	Thu, 26 Aug 2010 08:06:24 -0700 (PDT)
Received: by 10.220.172.144 with HTTP; Thu, 26 Aug 2010 08:06:24 -0700 (PDT)
In-Reply-To: <4C762A60.7030800@omniflux.com>
References: <D1A3B6E525F5F943AB9D12DED819DD5F013EAF98@NYCMBX3.winmail.deshaw.com>
	<4C761D28.7070906@gmail.com> <4C762A60.7030800@omniflux.com>
Date: Thu, 26 Aug 2010 08:06:24 -0700
Message-ID: <AANLkTi=K=KrX=vaXjrbGwHzh-Ozcp2TpRY0xSK4rnpSG@mail.gmail.com>
From: Bruce Edge <bruce.edge@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636e1fa518151ea048ebb57b4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Problems booting Linux via PXE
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
X-List-Received-Date: Thu, 26 Aug 2010 15:06:38 -0000

--001636e1fa518151ea048ebb57b4
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

On Thu, Aug 26, 2010 at 1:48 AM, Omni Flux
<omniflux+lists@omniflux.com<omniflux%2Blists@omniflux.com>
> wrote:

> The newreloc branch resolves this issue for me; hopefully it does for Ian
> as well.
>
> Thanks for pointing it out.
>
> --
> Omni Flux
>
>
I have also seen this issue but chalked it up to user error. (version
1.98-1ubuntu7) I watched wireshark traces show 3 pkts and stop. This was
from a Xen domU so I suspected a Xen problem at the time and gave up and
went to Xen's pv-grub instead that has a built-in tftp client.

Where can I retrieve a Grub2 branch that resolves this issue? An Ubuntu
package would be nice, but I'll take anything that builds.

Thanks

-Bruce



>
> On 2010-08-26 01:52, Vladimir '=F6-coder/phcoder' Serbinenko wrote:
>
>> On 08/25/2010 09:02 PM, Turner, Ian wrote:
>>
>>> I=A2m having some trouble using GRUB to boot Linux via PXE. It seems
>>> that for some reason the call to the PXE BIOS fails when retrieving
>>> the third packet of the Linux kernel. I don=A2t have this problem
>>> loading multiboot kernels or GRUB modules. This is using GRUB 1.98.
>>>
>>>  Please avoid using HTML mail. Changing color of your text only makes i=
t
>> annoying to read. This is plain-text mailing list even if no filters are
>> configured to strictly enforce that.
>> Could you try newreloc branch which is about to be merged?
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--001636e1fa518151ea048ebb57b4
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<div><br></div><div class=3D"gmail_quote">On Thu, Aug 26, 2010 at 1:48 AM, =
Omni Flux <span dir=3D"ltr">&lt;<a href=3D"mailto:omniflux%2Blists@omniflux=
.com">omniflux+lists@omniflux.com</a>&gt;</span> wrote:<br><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex;">
The newreloc branch resolves this issue for me; hopefully it does for Ian a=
s well.<br>
<br>
Thanks for pointing it out.<br>
<br>
-- <br><font color=3D"#888888">
Omni Flux</font><div class=3D"im"><br></div></blockquote><div><br></div><di=
v>I have also seen this issue but chalked it up to user error. (version 1.9=
8-1ubuntu7) I watched wireshark traces show 3 pkts and stop. This was from =
a Xen domU so I suspected a Xen problem at the time and gave up and went to=
 Xen&#39;s pv-grub instead that has a built-in tftp client.</div>
<div><br></div><div>Where can I retrieve a Grub2 branch that resolves this =
issue? An Ubuntu package would be nice, but I&#39;ll take anything that bui=
lds.</div><div><br></div><div>Thanks</div><div><br></div><div>-Bruce</div>
<div><br></div><div>=A0</div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;"><div class=3D"=
im">
<br>
On 2010-08-26 01:52, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko wrote:=
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
On 08/25/2010 09:02 PM, Turner, Ian wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
I=A2m having some trouble using GRUB to boot Linux via PXE. It seems<br>
that for some reason the call to the PXE BIOS fails when retrieving<br>
the third packet of the Linux kernel. I don=A2t have this problem<br>
loading multiboot kernels or GRUB modules. This is using GRUB 1.98.<br>
<br>
</blockquote>
Please avoid using HTML mail. Changing color of your text only makes it<br>
annoying to read. This is plain-text mailing list even if no filters are<br=
>
configured to strictly enforce that.<br>
Could you try newreloc branch which is about to be merged?<br>
</blockquote>
<br></div><div><div></div><div class=3D"h5">
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--001636e1fa518151ea048ebb57b4--

