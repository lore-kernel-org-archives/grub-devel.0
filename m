Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d36tB-0006zI-JJ
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2017 16:16:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57865)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jwerner@google.com>) id 1d36t7-0006yI-Po
	for grub-devel@gnu.org; Tue, 25 Apr 2017 16:16:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jwerner@google.com>) id 1d36t6-0003jo-LY
	for grub-devel@gnu.org; Tue, 25 Apr 2017 16:16:41 -0400
Received: from mail-io0-x232.google.com ([2607:f8b0:4001:c06::232]:34585)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jwerner@google.com>) id 1d36t6-0003jX-Bs
	for grub-devel@gnu.org; Tue, 25 Apr 2017 16:16:40 -0400
Received: by mail-io0-x232.google.com with SMTP id a103so222378146ioj.1
	for <grub-devel@gnu.org>; Tue, 25 Apr 2017 13:16:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=0qs7PbtesaE2Oe6ydx/qSmlTspzcrW4C2dtBSDGmCes=;
	b=q97HKKqNV56k4kv5sm/RfylNUv7tssONnfU0IzmEozICamsNeBw3D2zaWLHd0ebuU3
	18LRnUbN2pqxXijPMApFJPBxQJRi4faVM5oo101GwiHqI/lAaUDrRkaCleZ4o3g95wIs
	jYq0mcFz3czXM3a+pMl7W08GkGbEhYgHi+NVm/Rgi7osZBGSQCBHE0GUq0oOy9NCdnzN
	7XrUMpPeWCp0712vnk3jGccuqmT84FPShzQuVjzepbPqNYRVsuloZdOuD1gdeszgXy9y
	MpINOlSkbB8wXs6Ad7HKGOmYsmXTSBhiAMHVEpRc01ZSAAbFIULm5mZhwLDeCNcSai3i
	L4ew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chromium.org; s=google;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=0qs7PbtesaE2Oe6ydx/qSmlTspzcrW4C2dtBSDGmCes=;
	b=Drv7+hC+oRycxuXhGN8Ef84X6Luafr0viUu8LBH68vJcIs3aZfovp1oJI3I/p7SujZ
	UyqZVRk0QTfPI5lgpNv7BK8GV0CntGcnq5k9ix0Lbgh/QOFEYQ9UvRJL4Q3n+f3q8zQL
	woBYerLtoVncMDMhOoVu7s3/ZHQLieUmy2u54=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=0qs7PbtesaE2Oe6ydx/qSmlTspzcrW4C2dtBSDGmCes=;
	b=DGgQ6ssBoGnBBGqd7dAHn+rb4n7gKc7xjI9QWBkRFlowBDUUNxhsz8/v/Jdvj7v5fJ
	W0/CqSqny1ci3k0d2UwGS5ix29mbmUeYJI1cyeFhi3CydZ75COsRAhVFfH2/UAWbzbC1
	oRcXRWQsFX1nGHZFJRKz5iwvbDoCy2a0et1X+jYWSbA2oRSnATTNS97qT2TAsehc6ZKA
	ujh46qr4XZKCMZ3hVEkYyhvYw4RNmIqi5LCQiXJiho29oSBMtATsNhDwQpRMGU3cjkcz
	ngQtd/m5xENZCYOer+wF9k93FAM8NR9bZ2bad5luVEyTNXoUmCTr9toWXm6qYlNe6omu
	hP2A==
X-Gm-Message-State: AN3rC/4vFzKTIlthMOXANRF7HCRsACI4c+vMssFkoogqlOCTztEX7ddi
	pY/XSYQh1eTCSmAF1RU/wFMdkLX1Qpfp
X-Received: by 10.107.146.139 with SMTP id u133mr18674178iod.160.1493151399533;
	Tue, 25 Apr 2017 13:16:39 -0700 (PDT)
MIME-Version: 1.0
Sender: jwerner@google.com
Received: by 10.36.54.20 with HTTP; Tue, 25 Apr 2017 13:16:38 -0700 (PDT)
In-Reply-To: <CAODwPW-__9sRLahx9pVJzm1DjxJS+7Ho8LWodHu0=M1xpUad4g@mail.gmail.com>
References: <CAEaD8JM464KJ7CUM5hbJtbJEOcvd0q-DNX_W9deE4prhjDoy-A@mail.gmail.com>
	<CAODwPW9rjYg9SKu=AFxF0BoZQRdNBZL5wt-zcxN_PQ7wJmnXGA@mail.gmail.com>
	<CAEaD8JP2iph_jhvofc4LSCKffhTAu5XVG-FbPhx2-qyDcYzDjw@mail.gmail.com>
	<CAODwPW-__9sRLahx9pVJzm1DjxJS+7Ho8LWodHu0=M1xpUad4g@mail.gmail.com>
From: Julius Werner <jwerner@chromium.org>
Date: Tue, 25 Apr 2017 13:16:38 -0700
X-Google-Sender-Auth: hLOhMz6qvsmppt6qyZhEstwsI_4
Message-ID: <CAODwPW9V70ZoZ0n3wYOGG++sdx3-7eZjER07Hyn0A0dO67LWHw@mail.gmail.com>
Subject: Re: [coreboot] RFC: Changing CBMEM console to run as a persistent
	ring-buffer
To: Julius Werner <jwerner@chromium.org>
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
	The development of GRUB 2 <grub-devel@gnu.org>, 
	coreboot <coreboot@coreboot.org>
Content-Type: multipart/alternative; boundary=94eb2c055f4ec438e9054e0366ec
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::232
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Apr 2017 20:16:42 -0000

--94eb2c055f4ec438e9054e0366ec
Content-Type: text/plain; charset=UTF-8

Managed to get it working with serial input now. Found a few issues with my
patch. Will send a new, tested version out.

On Tue, Apr 25, 2017 at 11:48 AM, Julius Werner <jwerner@chromium.org>
wrote:

> Did you check that all implementations use unsigned?
>>
>
> Yes, all the ones that I'm now aware of used unsigned, 32-bit.
>
>
>> I am able to build it, I just had to figure out how and install some
>>> dependencies. But I tried booting it on an HP Chromebook 14 2013 (falco)
>>> and it doesn't seem to recognize my keyboard
>>>
>> Is it PS2 or USB? Is at_keyboard included in the payload?
>>
>
> It's a matrixed laptop keyboard. I believe the embedded controller does
> 8042 emulation, but I'm not sure honestly. I'm an ARM guy and this was the
> one old x86 machine I have lying around. I can try USB if I get it to not
> crash long enough to type something.
>
>  even if it did, it probably wouldn't have a keyboard driver for them
>>> either. I assume there's no way to make it run over the UART instead?)
>>>
>> terminal_input serial_com0
>> terminal_output serial_com0
>> In etc/grub.cfg
>>
>
> I don't think I have an etc/grub.cfg... is there a way to compile that in
> instead?
>
>
>> Possibly the problem is that some module hangs. Can you try minimal GRUB
>> without non-essential modules?
>>
>>>
> How do I do that? Is there some configure flag?
>
> For reference, I did:
>
> ./autogen.sh
> ./configure --with-platform=coreboot
> make
> make default_payload.elf
> <cbfstool default_payload.elf into my coreboot image and flash it>
>

--94eb2c055f4ec438e9054e0366ec
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr" style=3D"font-size:12.8px">Managed to get=
 it working with serial input now. Found a few issues with my patch. Will s=
end a new, tested version out.</div><div class=3D"gmail-yj6qo gmail-ajU" st=
yle=3D"margin:2px 0px 0px;font-size:12.8px"></div></div><div class=3D"gmail=
_extra"><br><div class=3D"gmail_quote">On Tue, Apr 25, 2017 at 11:48 AM, Ju=
lius Werner <span dir=3D"ltr">&lt;<a href=3D"mailto:jwerner@chromium.org" t=
arget=3D"_blank">jwerner@chromium.org</a>&gt;</span> wrote:<br><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_extra"><div class=
=3D"gmail_quote"><span class=3D""><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div>Did=
 you check that all implementations use unsigned?</div></blockquote><div><b=
r></div></span><div>Yes, all the ones that I&#39;m now aware of used unsign=
ed, 32-bit.</div><span class=3D""><div>=C2=A0</div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex"><span><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div=
 dir=3D"ltr"><div class=3D"gmail_extra">I am able to build it, I just had t=
o figure out how and install some dependencies. But I tried booting it on a=
n HP Chromebook 14 2013 (falco) and it doesn&#39;t seem to recognize my key=
board</div></div></blockquote></div></span><div>Is it PS2 or USB? Is at_key=
board included in the payload?</div></blockquote><div><br></div></span><div=
>It&#39;s a matrixed laptop keyboard. I believe the embedded controller doe=
s 8042 emulation, but I&#39;m not sure honestly. I&#39;m an ARM guy and thi=
s was the one old x86 machine I have lying around. I can try USB if I get i=
t to not crash long enough to type something.</div><span class=3D""><div><b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex"><span><div class=3D"gmail_quote"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_extra">=C2=
=A0even if it did, it probably wouldn&#39;t have a keyboard driver for them=
 either. I assume there&#39;s no way to make it run over the UART instead?)=
</div></div></blockquote></div></span><div>terminal_input serial_com0</div>=
<div>terminal_output serial_com0</div><div>In etc/grub.cfg</div></blockquot=
e><div><br></div></span><div>I don&#39;t think I have an etc/grub.cfg... is=
 there a way to compile that in instead?</div><span class=3D""><div>=C2=A0<=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex"><div>Possibly the problem is that some =
module hangs. Can you try minimal GRUB without non-essential modules?</div>=
<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
</blockquote></div>
</blockquote></span></div><br></div><div class=3D"gmail_extra">How do I do =
that? Is there some configure flag?</div><div class=3D"gmail_extra"><br></d=
iv><div class=3D"gmail_extra">For reference, I did:</div><div class=3D"gmai=
l_extra"><br></div><div class=3D"gmail_extra">./autogen.sh</div><div class=
=3D"gmail_extra">./configure --with-platform=3Dcoreboot</div><div class=3D"=
gmail_extra">make</div><div class=3D"gmail_extra">make default_payload.elf<=
/div><div class=3D"gmail_extra">&lt;cbfstool default_payload.elf into my co=
reboot image and flash it&gt;</div></div>
</blockquote></div><br></div>

--94eb2c055f4ec438e9054e0366ec--

