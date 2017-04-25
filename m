Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d35Vk-000283-3M
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2017 14:48:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56830)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jwerner@google.com>) id 1d35Vg-00025P-D1
	for grub-devel@gnu.org; Tue, 25 Apr 2017 14:48:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jwerner@google.com>) id 1d35Vf-0002iI-Di
	for grub-devel@gnu.org; Tue, 25 Apr 2017 14:48:24 -0400
Received: from mail-io0-x234.google.com ([2607:f8b0:4001:c06::234]:34147)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jwerner@google.com>) id 1d35Vf-0002hw-4T
	for grub-devel@gnu.org; Tue, 25 Apr 2017 14:48:23 -0400
Received: by mail-io0-x234.google.com with SMTP id a103so220809164ioj.1
	for <grub-devel@gnu.org>; Tue, 25 Apr 2017 11:48:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=Bfyep8rncNwnPT06EO58B2lrxIBAu3wEph1Kl86/S/k=;
	b=Tn6Dt53Ttf0jUTmbwZPLAALX4ikNtr+PLP5wvfrUtpIwnzKonARlE2GejfNbw9x4aL
	KJhrZ3cL+s/19JPc7/4bgMC/CN3uEvJ7HZEI+9vRg+StF8KxRt8obYlhdfvxkXcTj1el
	OHSpkrqPlGQyaa8yPOCx2uUHiMzZ0Vf2sSFgqkm0t4l9T0GGCJQLVHf9tVCTJnnkrwQ8
	BDpEfVxB4+N7xxwLK0XWH+QV1U2t76xDsllpfxU7pwMXB+h4qgaqANrb5rdSyGQv4Z7a
	M4zZl7tXB7i5xHqXqfIrr7mH2W9pKuzYDW2mkySd7Hs/8Ge/LpR5gR3JX86+WImEXkCl
	T/LA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chromium.org; s=google;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=Bfyep8rncNwnPT06EO58B2lrxIBAu3wEph1Kl86/S/k=;
	b=VfpJ5Vsh92r0YiCDvnDJDjko6hd35x0f+fnCjSs1JcHMKLfC3M+pgt/ktbDb5R0R5y
	kTPAw1492kMgs+ZehGBIZ5dSnFx6inaAJYC+4e6XHJXPbK3xHd+rHArjVkJaxe17Xug0
	CMOQWbzeRd32emHL6OFq49FeQK3F/lB+gNGf8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=Bfyep8rncNwnPT06EO58B2lrxIBAu3wEph1Kl86/S/k=;
	b=dh8YskbHa/YsKXbPwqBlWaAIUyYLNYh6Dyajc5TBw0kuSmTexeytozzALxjguZGUaH
	rPODGRFTpZrq/wcoRDJuLXp0MpKPvxzJf/mrS0gOdFTHMG3ZOE02j0s/DGwBB6Dw69Il
	1UzqgBiGCieawiCYYoVV9KMePSsZh+SsZI7lHFKG+jcplG5Kw45kJPVd3pBr+y48pqXf
	/sv5I0meTK+XV/dK2zEe5//3DOVEFJ6JcIxNMvXM+wmkdgIAgmG0LnlytgzbqrarF51v
	vwWcz/A2EDy6kpeaMOlnGrhqLN2Nm1wHtH0yZ/ao+p9sod0UJTdm3qKZ6KIlCeDAxUg9
	Bdkg==
X-Gm-Message-State: AN3rC/6gfkRsjD2SzKhkSqEw1HUP58CyD9DZOwbevTM0rMiPL1TDlgz+
	hEJkv2UKSU38rTzObvdqDjrNy04DGRko
X-Received: by 10.107.178.129 with SMTP id b123mr15717923iof.50.1493146102094; 
	Tue, 25 Apr 2017 11:48:22 -0700 (PDT)
MIME-Version: 1.0
Sender: jwerner@google.com
Received: by 10.36.54.20 with HTTP; Tue, 25 Apr 2017 11:48:20 -0700 (PDT)
In-Reply-To: <CAEaD8JP2iph_jhvofc4LSCKffhTAu5XVG-FbPhx2-qyDcYzDjw@mail.gmail.com>
References: <CAEaD8JM464KJ7CUM5hbJtbJEOcvd0q-DNX_W9deE4prhjDoy-A@mail.gmail.com>
	<CAODwPW9rjYg9SKu=AFxF0BoZQRdNBZL5wt-zcxN_PQ7wJmnXGA@mail.gmail.com>
	<CAEaD8JP2iph_jhvofc4LSCKffhTAu5XVG-FbPhx2-qyDcYzDjw@mail.gmail.com>
From: Julius Werner <jwerner@chromium.org>
Date: Tue, 25 Apr 2017 11:48:20 -0700
X-Google-Sender-Auth: lpegPFlPMvqv6VQRSdWwFQNj4Fk
Message-ID: <CAODwPW-__9sRLahx9pVJzm1DjxJS+7Ho8LWodHu0=M1xpUad4g@mail.gmail.com>
Subject: Re: [coreboot] RFC: Changing CBMEM console to run as a persistent
	ring-buffer
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Julius Werner <jwerner@chromium.org>,
	The development of GRUB 2 <grub-devel@gnu.org>, 
	coreboot <coreboot@coreboot.org>
Content-Type: multipart/alternative; boundary=94eb2c09cbea03b089054e022bd2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::234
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
X-List-Received-Date: Tue, 25 Apr 2017 18:48:25 -0000

--94eb2c09cbea03b089054e022bd2
Content-Type: text/plain; charset=UTF-8

>
> Did you check that all implementations use unsigned?
>

Yes, all the ones that I'm now aware of used unsigned, 32-bit.


> I am able to build it, I just had to figure out how and install some
>> dependencies. But I tried booting it on an HP Chromebook 14 2013 (falco)
>> and it doesn't seem to recognize my keyboard
>>
> Is it PS2 or USB? Is at_keyboard included in the payload?
>

It's a matrixed laptop keyboard. I believe the embedded controller does
8042 emulation, but I'm not sure honestly. I'm an ARM guy and this was the
one old x86 machine I have lying around. I can try USB if I get it to not
crash long enough to type something.

 even if it did, it probably wouldn't have a keyboard driver for them
>> either. I assume there's no way to make it run over the UART instead?)
>>
> terminal_input serial_com0
> terminal_output serial_com0
> In etc/grub.cfg
>

I don't think I have an etc/grub.cfg... is there a way to compile that in
instead?


> Possibly the problem is that some module hangs. Can you try minimal GRUB
> without non-essential modules?
>
>>
How do I do that? Is there some configure flag?

For reference, I did:

./autogen.sh
./configure --with-platform=coreboot
make
make default_payload.elf
<cbfstool default_payload.elf into my coreboot image and flash it>

--94eb2c09cbea03b089054e022bd2
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex"><div>Did you check that all implementations use =
unsigned?</div></blockquote><div><br></div><div>Yes, all the ones that I&#3=
9;m now aware of used unsigned, 32-bit.</div><div>=C2=A0</div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex"><span class=3D""><div class=3D"gmail_quote"><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_extra">I am able to =
build it, I just had to figure out how and install some dependencies. But I=
 tried booting it on an HP Chromebook 14 2013 (falco) and it doesn&#39;t se=
em to recognize my keyboard</div></div></blockquote></div></span><div>Is it=
 PS2 or USB? Is at_keyboard included in the payload?</div></blockquote><div=
><br></div><div>It&#39;s a matrixed laptop keyboard. I believe the embedded=
 controller does 8042 emulation, but I&#39;m not sure honestly. I&#39;m an =
ARM guy and this was the one old x86 machine I have lying around. I can try=
 USB if I get it to not crash long enough to type something.</div><div><br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex"><span class=3D""><div class=3D"gmail_q=
uote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_e=
xtra">=C2=A0even if it did, it probably wouldn&#39;t have a keyboard driver=
 for them either. I assume there&#39;s no way to make it run over the UART =
instead?)</div></div></blockquote></div></span><div>terminal_input serial_c=
om0</div><div>terminal_output serial_com0</div><div>In etc/grub.cfg</div></=
blockquote><div><br></div><div>I don&#39;t think I have an etc/grub.cfg... =
is there a way to compile that in instead?</div><div>=C2=A0</div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex"><div>Possibly the problem is that some module hangs. C=
an you try minimal GRUB without non-essential modules?</div><div class=3D"g=
mail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">
</blockquote></div>
</blockquote></div><br></div><div class=3D"gmail_extra">How do I do that? I=
s there some configure flag?</div><div class=3D"gmail_extra"><br></div><div=
 class=3D"gmail_extra">For reference, I did:</div><div class=3D"gmail_extra=
"><br></div><div class=3D"gmail_extra">./autogen.sh</div><div class=3D"gmai=
l_extra">./configure --with-platform=3Dcoreboot</div><div class=3D"gmail_ex=
tra">make</div><div class=3D"gmail_extra">make default_payload.elf</div><di=
v class=3D"gmail_extra">&lt;cbfstool default_payload.elf into my coreboot i=
mage and flash it&gt;</div></div>

--94eb2c09cbea03b089054e022bd2--

