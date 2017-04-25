Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d34zy-00017m-Kp
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2017 14:15:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44958)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jwerner@google.com>) id 1d34zw-00017Z-JY
	for grub-devel@gnu.org; Tue, 25 Apr 2017 14:15:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jwerner@google.com>) id 1d34zv-0005Kj-GI
	for grub-devel@gnu.org; Tue, 25 Apr 2017 14:15:36 -0400
Received: from mail-it0-x22a.google.com ([2607:f8b0:4001:c0b::22a]:36804)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jwerner@google.com>) id 1d34zv-0005KY-83
	for grub-devel@gnu.org; Tue, 25 Apr 2017 14:15:35 -0400
Received: by mail-it0-x22a.google.com with SMTP id g66so24408287ite.1
	for <grub-devel@gnu.org>; Tue, 25 Apr 2017 11:15:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=zNblbiHLXSSGKG7YSvW9JGDeR8g9YfwrDFnfUS+RU+o=;
	b=OE7k4/p5FHzDAK/EMSrq7EOYQ7XbOjkqHRR8hZmJXAVU4pBz8L+VCtZLpSDyhqPJJU
	7FHrzK8Ra4R83aXNlthifReYMgbhZnGaYlsP7adgQRxWwdEWpX3XLw3dkoIfaow5/T8D
	hdy+144Sradh985ykuq+wHzm/2URr2gpA8pOfln2V9tXR5yP4cr249rjjpUdgPjM+SVf
	Kxvmb0emUfwDqjc7L9YqbUGS3l7mmO9/tQb6iVlMjwNwwl25nKskFRvp5vO0Dco3DIpP
	oe+a6fhdQ8b/oXSwv/Z5FdoRC4VT5gED+RO+5pL4p0KZYFOdAnhMx1njSQqBXtU9P/wy
	G9gQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chromium.org; s=google;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=zNblbiHLXSSGKG7YSvW9JGDeR8g9YfwrDFnfUS+RU+o=;
	b=VFPMUIkbk9eUv8RVmmQ3QR7MXKu7RxDc3mnN/JuGrTSDqGwCVtdQ3dPlkh8lvB7FVH
	lMbifW+OmPM9FF9iNlP3F9qNWi5rkbQyk6jmvnY4xUFmcfWWj7B+8b/drJf2jWT5BwPW
	JNEo1ySwoiTVL0jqicaHy6W3DiO1j0nCGJBGE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=zNblbiHLXSSGKG7YSvW9JGDeR8g9YfwrDFnfUS+RU+o=;
	b=TfwB8MjasuCblyIosdjh6Deyn1egywzA8FTxv1P+fSUud1SxOCeZZYLwJ0jYEUqHtw
	gytOHdvKNhhWCGbHSEBwrLktemHw1faH0cACJ45h3S517EKA2PaVkMF4XSFLRTzioWkV
	MJcDolhv0GxoyhO33gz4NJrvd7vMx6KNwCmeorzevTDajD5QiEKeGo5Hvoz8/gQUvpH4
	nXTN4wOsJlK6OMhPdcQqNO4FBneV4NM4K7ONXpfP0cszq5NzR4C/IGb9HLrdg0yw8EQC
	HWvWm06OxExSz/dV1R62IGir9xOY9/WWNJsIjlCNX44mgtkSUXb5Pt+mqK+joZbw4Qqu
	3GbQ==
X-Gm-Message-State: AN3rC/7PzQ7szbrHl76s6UD7H1hSv3+8+40MbO+V94eb7fYnigm1U9Nu
	IUsJTu24nltfuY2lHAo5qaqUkaTNftvQ
X-Received: by 10.36.98.21 with SMTP id d21mr1982147itc.94.1493144134202; Tue,
	25 Apr 2017 11:15:34 -0700 (PDT)
MIME-Version: 1.0
Sender: jwerner@google.com
Received: by 10.36.54.20 with HTTP; Tue, 25 Apr 2017 11:15:32 -0700 (PDT)
In-Reply-To: <CAEaD8JM464KJ7CUM5hbJtbJEOcvd0q-DNX_W9deE4prhjDoy-A@mail.gmail.com>
References: <CAEaD8JM464KJ7CUM5hbJtbJEOcvd0q-DNX_W9deE4prhjDoy-A@mail.gmail.com>
From: Julius Werner <jwerner@chromium.org>
Date: Tue, 25 Apr 2017 11:15:32 -0700
X-Google-Sender-Auth: gsJ6Vl8jRa2JQ15Nsdw1-XP038M
Message-ID: <CAODwPW9rjYg9SKu=AFxF0BoZQRdNBZL5wt-zcxN_PQ7wJmnXGA@mail.gmail.com>
Subject: Re: [coreboot] RFC: Changing CBMEM console to run as a persistent
	ring-buffer
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Julius Werner <jwerner@chromium.org>,
	The development of GRUB 2 <grub-devel@gnu.org>, 
	coreboot <coreboot@coreboot.org>
Content-Type: multipart/alternative; boundary=001a113f6a24b85989054e01b5e1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::22a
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
X-List-Received-Date: Tue, 25 Apr 2017 18:15:37 -0000

--001a113f6a24b85989054e01b5e1
Content-Type: text/plain; charset=UTF-8

>
> I'm very concerned with compatibility. You can't guarantee that coreboot
> and payload match. And in case of mismatch you get a memory corruption that
> is very hard to trace. Can we please change signature of cbmem entry?


I would rather allow older implementations to continue working as best as
possible. Changing the signature would mean that an old payload (or 'cbmem'
command line tool, etc.) couldn't interoperate at all with the console. The
changes I made are as backwards-compatible as possible: in many cases (e.g.
before the console rolled over once) the old payload will continue working
just fine. If the console did roll over, the old payload can no longer
append lines and may print existing contents out of order. It will never
access invalid memory, though. (You may have been worried about bit 31 I'm
setting in the "cursor" field, but all existing implementations were
already required to check (cursor < size) before trusting the cursor to be
accessible since the old console would continue counting characters even
after the buffer filled up.)


> You mentioned having trouble building GRUB. Can you detail those?
> What do you mean by not having hardware supported by grub-coreboot?
> Grub-coreboot should work on all coreboot-supported boards.
>

I am able to build it, I just had to figure out how and install some
dependencies. But I tried booting it on an HP Chromebook 14 2013 (falco)
and it doesn't seem to recognize my keyboard and will reboot a few seconds
after displaying the GRUB console. (Most of the devices I have are ARM
unfortunately, which I'm assuming it doesn't support since all the coreboot
code is in i386 directories? And even if it did, it probably wouldn't have
a keyboard driver for them either. I assume there's no way to make it run
over the UART instead?)

--001a113f6a24b85989054e01b5e1
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex"><span>I&#39;m very concerned with compatibility.=
 You can&#39;t guarantee that coreboot and payload match. And in case of mi=
smatch you get a memory corruption that is very hard to trace. Can we pleas=
e change signature of cbmem entry?</span></blockquote><div><br></div><div>I=
 would rather allow older implementations to continue working as best as po=
ssible. Changing the signature would mean that an old payload (or &#39;cbme=
m&#39; command line tool, etc.) couldn&#39;t interoperate at all with the c=
onsole. The changes I made are as backwards-compatible as possible: in many=
 cases (e.g. before the console rolled over once) the old payload will cont=
inue working just fine. If the console did roll over, the old payload can n=
o longer append lines and may print existing contents out of order. It will=
 never access invalid memory, though. (You may have been worried about bit =
31 I&#39;m setting in the &quot;cursor&quot; field, but all existing implem=
entations were already required to check (cursor &lt; size) before trusting=
 the cursor to be accessible since the old console would continue counting =
characters even after the buffer filled up.)=C2=A0</div><div>=C2=A0</div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex"><div>You mentioned having trouble building GRU=
B. Can you detail those?</div><div>What do you mean by not having hardware =
supported by grub-coreboot? Grub-coreboot should work on all coreboot-suppo=
rted boards.</div>
</blockquote></div><br></div><div class=3D"gmail_extra">I am able to build =
it, I just had to figure out how and install some dependencies. But I tried=
 booting it on an HP Chromebook 14 2013 (falco) and it doesn&#39;t seem to =
recognize my keyboard and will reboot a few seconds after displaying the GR=
UB console. (Most of the devices I have are ARM unfortunately, which I&#39;=
m assuming it doesn&#39;t support since all the coreboot code is in i386 di=
rectories? And even if it did, it probably wouldn&#39;t have a keyboard dri=
ver for them either. I assume there&#39;s no way to make it run over the UA=
RT instead?)</div></div>

--001a113f6a24b85989054e01b5e1--

