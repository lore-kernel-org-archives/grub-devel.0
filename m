Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d35A8-00057c-IX
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2017 14:26:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47939)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d35A5-00057V-Sz
	for grub-devel@gnu.org; Tue, 25 Apr 2017 14:26:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d35A1-0000gi-KO
	for grub-devel@gnu.org; Tue, 25 Apr 2017 14:26:05 -0400
Received: from mail-yw0-x22b.google.com ([2607:f8b0:4002:c05::22b]:33982)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d35A1-0000gX-Db
	for grub-devel@gnu.org; Tue, 25 Apr 2017 14:26:01 -0400
Received: by mail-yw0-x22b.google.com with SMTP id k11so53238569ywb.1
	for <grub-devel@gnu.org>; Tue, 25 Apr 2017 11:26:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=oB5qPg1eAIKarpyQliSpmOy+ZsJ5q6Ry3nZb5aeYb4Y=;
	b=BrBkvANEuJkcExQ93+cnsuJMTmBqhwkpf1YCG79kpD/utSKOfpyl93RPOAwYVNbrKu
	G8nahDYDgKDPTetfT6EDTcO2XHHX1jX6K/G8c0mmPkw4kgpE/xD6BgA7BldL96b+IHuZ
	Ax388DGiBWamzXkWkcv8wy3ylFMdJhYb1QHskGB82pFjuX4F5UjwHntHoRx/bU0uU62+
	uXW+n0trS8KkSjuJmGTo0GsUA+H6j2Lg/M5otsK87PW16t+pLRTxiwThUdTbhzb5QRkZ
	D0aWexA04xGsfpgYLUr79wPVv6+Po5LlkshBgz6dawWV41bM2X8HJLThGnN4y9m8Oqye
	+08w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=oB5qPg1eAIKarpyQliSpmOy+ZsJ5q6Ry3nZb5aeYb4Y=;
	b=fxdSAYIow/99IHILjdjcdE7nn5YIryyaBn7XqxlU34msUDiXmRRvy2YNxOsUw6mf0y
	bkBGIVzd4zek5VNm6mmE2+5EpoNjFDsYH1P/beabrQaZcQRTXLB79WgGJQTR27R/TsBB
	nzdKUvSIOTMr4PLVfJFcHsIKvTQ/o7POqZKRtoVRS6Jj6upsaPiXLx11bAetqno3SH/O
	nMzna4T5cYV4UaYRNX51HWr9AL1W6uQMt3WYUTRLm7jIdJT+UzwcnpBPnUw7sNzAfp5u
	8j7m8Q8jv/mb5J68F7ESsn6t4dFWYGUICLeBb4ZHkehfmvuWzBlM9ixhMuYDDCt5oUi1
	2ZZg==
X-Gm-Message-State: AN3rC/5/I5YX0sXdyZgWo3UtipDapj4Rl27bbiXlSbCKnOPRxGo8CzI7
	X/pv7PgJPE+/K3348p2aXcmIOTLb2w==
X-Received: by 10.129.74.212 with SMTP id x203mr11118285ywa.297.1493144760787; 
	Tue, 25 Apr 2017 11:26:00 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JM464KJ7CUM5hbJtbJEOcvd0q-DNX_W9deE4prhjDoy-A@mail.gmail.com>
	<CAODwPW9rjYg9SKu=AFxF0BoZQRdNBZL5wt-zcxN_PQ7wJmnXGA@mail.gmail.com>
In-Reply-To: <CAODwPW9rjYg9SKu=AFxF0BoZQRdNBZL5wt-zcxN_PQ7wJmnXGA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 25 Apr 2017 18:25:49 +0000
Message-ID: <CAEaD8JP2iph_jhvofc4LSCKffhTAu5XVG-FbPhx2-qyDcYzDjw@mail.gmail.com>
Subject: Re: [coreboot] RFC: Changing CBMEM console to run as a persistent
	ring-buffer
To: Julius Werner <jwerner@chromium.org>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	coreboot <coreboot@coreboot.org>
Content-Type: multipart/alternative; boundary=001a114d797810d310054e01dbf7
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22b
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
X-List-Received-Date: Tue, 25 Apr 2017 18:26:07 -0000

--001a114d797810d310054e01dbf7
Content-Type: text/plain; charset=UTF-8

On Tue, Apr 25, 2017, 20:15 Julius Werner <jwerner@chromium.org> wrote:

> I'm very concerned with compatibility. You can't guarantee that coreboot
>> and payload match. And in case of mismatch you get a memory corruption that
>> is very hard to trace. Can we please change signature of cbmem entry?
>
>
> I would rather allow older implementations to continue working as best as
> possible. Changing the signature would mean that an old payload (or 'cbmem'
> command line tool, etc.) couldn't interoperate at all with the console. The
> changes I made are as backwards-compatible as possible: in many cases (e.g.
> before the console rolled over once) the old payload will continue working
> just fine. If the console did roll over, the old payload can no longer
> append lines and may print existing contents out of order. It will never
> access invalid memory, though. (You may have been worried about bit 31 I'm
> setting in the "cursor" field, but all existing implementations were
> already required to check (cursor < size) before trusting the cursor to be
> accessible since the old console would continue counting characters even
> after the buffer filled up.)
>
Did you check that all implementations use unsigned?

>
>
>> You mentioned having trouble building GRUB. Can you detail those?
>> What do you mean by not having hardware supported by grub-coreboot?
>> Grub-coreboot should work on all coreboot-supported boards.
>>
>
> I am able to build it, I just had to figure out how and install some
> dependencies. But I tried booting it on an HP Chromebook 14 2013 (falco)
> and it doesn't seem to recognize my keyboard
>
Is it PS2 or USB? Is at_keyboard included in the payload?

> and will reboot a few seconds after displaying the GRUB console. (Most of
> the devices I have are ARM unfortunately, which I'm assuming it doesn't
> support since all the coreboot code is in i386 directories?
>
Arm is in separate branch due to freeze.

>  even if it did, it probably wouldn't have a keyboard driver for them
> either. I assume there's no way to make it run over the UART instead?)
>
terminal_input serial_com0
terminal_output serial_com0
In etc/grub.cfg

Possibly the problem is that some module hangs. Can you try minimal GRUB
without non-essential modules?

>

--001a114d797810d310054e01dbf7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, Apr 25, 2017, 2=
0:15 Julius Werner &lt;<a href=3D"mailto:jwerner@chromium.org">jwerner@chro=
mium.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D=
"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex"><span>I&#39;m very concerned with compatibility. You can&#3=
9;t guarantee that coreboot and payload match. And in case of mismatch you =
get a memory corruption that is very hard to trace. Can we please change si=
gnature of cbmem entry?</span></blockquote><div><br></div></div></div></div=
><div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><di=
v>I would rather allow older implementations to continue working as best as=
 possible. Changing the signature would mean that an old payload (or &#39;c=
bmem&#39; command line tool, etc.) couldn&#39;t interoperate at all with th=
e console. The changes I made are as backwards-compatible as possible: in m=
any cases (e.g. before the console rolled over once) the old payload will c=
ontinue working just fine. If the console did roll over, the old payload ca=
n no longer append lines and may print existing contents out of order. It w=
ill never access invalid memory, though. (You may have been worried about b=
it 31 I&#39;m setting in the &quot;cursor&quot; field, but all existing imp=
lementations were already required to check (cursor &lt; size) before trust=
ing the cursor to be accessible since the old console would continue counti=
ng characters even after the buffer filled up.)=C2=A0</div></div></div></di=
v></blockquote></div><div>Did you check that all implementations use unsign=
ed?</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=
=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><div>=C2=A0<=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex"><div>You mentioned having trouble build=
ing GRUB. Can you detail those?</div><div>What do you mean by not having ha=
rdware supported by grub-coreboot? Grub-coreboot should work on all coreboo=
t-supported boards.</div>
</blockquote></div></div></div><div dir=3D"ltr"><div class=3D"gmail_extra">=
<div class=3D"gmail_quote"></div><br></div><div class=3D"gmail_extra">I am =
able to build it, I just had to figure out how and install some dependencie=
s. But I tried booting it on an HP Chromebook 14 2013 (falco) and it doesn&=
#39;t seem to recognize my keyboard</div></div></blockquote></div><div>Is i=
t PS2 or USB? Is at_keyboard included in the payload?</div><div class=3D"gm=
ail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div class=3D"gm=
ail_extra"> and will reboot a few seconds after displaying the GRUB console=
. (Most of the devices I have are ARM unfortunately, which I&#39;m assuming=
 it doesn&#39;t support since all the coreboot code is in i386 directories?=
</div></div></blockquote></div><div>Arm is in separate branch due to freeze=
.</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=
=3D"ltr"><div class=3D"gmail_extra">=C2=A0even if it did, it probably would=
n&#39;t have a keyboard driver for them either. I assume there&#39;s no way=
 to make it run over the UART instead?)</div></div></blockquote></div><div>=
terminal_input serial_com0</div><div>terminal_output serial_com0</div><div>=
In etc/grub.cfg</div><div><br></div><div>Possibly the problem is that some =
module hangs. Can you try minimal GRUB without non-essential modules?</div>=
<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
</blockquote></div>

--001a114d797810d310054e01dbf7--

