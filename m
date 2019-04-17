Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hGgTD-0001tG-Nk
	for mharc-grub-devel@gnu.org; Wed, 17 Apr 2019 05:03:07 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59772)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hGgTB-0001sp-Cr
	for grub-devel@gnu.org; Wed, 17 Apr 2019 05:03:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hGgT9-00058H-S1
	for grub-devel@gnu.org; Wed, 17 Apr 2019 05:03:05 -0400
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:39393)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hGgT9-00054F-Dg
	for grub-devel@gnu.org; Wed, 17 Apr 2019 05:03:03 -0400
Received: by mail-ed1-x541.google.com with SMTP id k45so20291768edb.6
	for <grub-devel@gnu.org>; Wed, 17 Apr 2019 02:03:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=6Sz1qmHA1SM5s0eEpbfUUSRk6AAvdLe+MBwW/L4cMUg=;
	b=M89OfBv+f4foIRoXDgpu7vdyhruM3t0V8mv8izO185Dph5+N2+f4fezslvI1pN052l
	YISoB8xOB97esOvGJdtdFgfZGQBmXTrYwiEAEEV4gZbQTOE0FHXQN593Wy5egwwP75AR
	NJowk2puZrfESzAxGZWcs+67p4e95sxOQ4GQARUD2PREhfGRiesAfdbqvjlcAcsSzQzm
	GSHcopotUa8G9liAFFzgbFSuZCjFWo4stDFsgOfV9eC8fGXEdM7g2LbZFmFzxScAmd4W
	pP1dlRqSndljnxPqDvrtO2NqvYdsJy1NrwnB6Y3b+/+hdPn70s4uUmVoKAv6Uuei23Jg
	W/5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=6Sz1qmHA1SM5s0eEpbfUUSRk6AAvdLe+MBwW/L4cMUg=;
	b=Acr2ftUfrFWDi84y4X09bzIngWDa5AxOn1sQEBVpNaeb8kTtwXHAkVV9eqLIrtuFZi
	eq+MUXeUK94UW2cskOriVcKGNjgUn7B3rFbQxhdCVhEPtp+vy652TPm0fUYS1aimO62b
	VJmnZaque2khppyfliaiSYiTJJfdP2v7YKNX71f+H7IOwF7zJskplF0ni6/k1jmzD/PA
	Y6NhhP1T/MqPYytOTDX5syky6emviEorezDV5xhHGj1RIRvL22PJhR8kIxq+YjhovdOf
	7911dvmtOSU4Rib9kFXQ4vt1/RRVID/1WXKKfKs23glhpIg1JiGKwYqtS02hgJ0dfpqq
	GnZg==
X-Gm-Message-State: APjAAAUaIclhg5mEmAHqhmPobTGjVtauyJwZoZEDJq06dIrBhPsrF0Iw
	GREetPko2wjdsPHPuQQqzPRcuifdYLJEtrCUssy5pj0E
X-Google-Smtp-Source: APXvYqzCwnN4CebPX6K/VcqeGGTEunaM+Boy86r2kLI7JrFOtZSVXqGUtuElBIURYL/p2cFx2A171KVZu/NAHNhWNo4=
X-Received: by 2002:a17:906:c301:: with SMTP id
	s1mr47671263ejz.48.1555491779868; 
	Wed, 17 Apr 2019 02:02:59 -0700 (PDT)
MIME-Version: 1.0
References: <b8c6749b-acec-d290-72aa-1996e0d0d200@physik.fu-berlin.de>
	<29D460D6-FD5B-43ED-928A-8225056DB640@oracle.com>
	<3f93dee9-dcf9-407e-2d45-110f4371786b@physik.fu-berlin.de>
In-Reply-To: <3f93dee9-dcf9-407e-2d45-110f4371786b@physik.fu-berlin.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 17 Apr 2019 21:02:47 +1200
Message-ID: <CAEaD8JOZV-F7jVtKKhUa4bqKw4G4tC+7tZ1jp+trKr21YvgE=w@mail.gmail.com>
Subject: Re: GRUB fails to load kernel on linux-sparc64
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000fd7c370586b62617"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::541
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
X-List-Received-Date: Wed, 17 Apr 2019 09:03:06 -0000

--000000000000fd7c370586b62617
Content-Type: text/plain; charset="UTF-8"

Try
insmod xzio
insmod gzio
insmod lzopio

On Wed, 17 Apr 2019, 07:39 John Paul Adrian Glaubitz, <
glaubitz@physik.fu-berlin.de> wrote:

> Hi Eric!
>
> On 4/16/19 9:27 PM, Eric Snowberg wrote:
> >> @Eric: Does GRUB 2.04~rc1 work fine for you on sparc64?
> >
> > I boot with an uncompressed kernel and do not see a problem. If I try
> with a compressed kernel I do see the error you have above.  But this is a
> known platform limitation:
> https://www.gnu.org/software/grub/manual/grub/grub.html#Platform-limitations
>
> That would indeed explain the problem. However, Debian's GRUB version
> does support compressed kernels on sparc64. I wonder whether we have
> a local modification that makes this possible.
>
> Adrian
>
> --
>  .''`.  John Paul Adrian Glaubitz
> : :' :  Debian Developer - glaubitz@debian.org
> `. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
>   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000fd7c370586b62617
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Try<div dir=3D"auto">insmod xzio</div><div dir=3D"auto">i=
nsmod gzio</div><div dir=3D"auto">insmod lzopio</div></div><br><div class=
=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, 17 Apr 2019,=
 07:39 John Paul Adrian Glaubitz, &lt;<a href=3D"mailto:glaubitz@physik.fu-=
berlin.de">glaubitz@physik.fu-berlin.de</a>&gt; wrote:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">Hi Eric!<br>
<br>
On 4/16/19 9:27 PM, Eric Snowberg wrote:<br>
&gt;&gt; @Eric: Does GRUB 2.04~rc1 work fine for you on sparc64?<br>
&gt; <br>
&gt; I boot with an uncompressed kernel and do not see a problem. If I try =
with a compressed kernel I do see the error you have above.=C2=A0 But this =
is a known platform limitation: <a href=3D"https://www.gnu.org/software/gru=
b/manual/grub/grub.html#Platform-limitations" rel=3D"noreferrer noreferrer"=
 target=3D"_blank">https://www.gnu.org/software/grub/manual/grub/grub.html#=
Platform-limitations</a><br>
<br>
That would indeed explain the problem. However, Debian&#39;s GRUB version<b=
r>
does support compressed kernels on sparc64. I wonder whether we have<br>
a local modification that makes this possible.<br>
<br>
Adrian<br>
<br>
-- <br>
=C2=A0.&#39;&#39;`.=C2=A0 John Paul Adrian Glaubitz<br>
: :&#39; :=C2=A0 Debian Developer - <a href=3D"mailto:glaubitz@debian.org" =
target=3D"_blank" rel=3D"noreferrer">glaubitz@debian.org</a><br>
`. `&#39;=C2=A0 =C2=A0Freie Universitaet Berlin - <a href=3D"mailto:glaubit=
z@physik.fu-berlin.de" target=3D"_blank" rel=3D"noreferrer">glaubitz@physik=
.fu-berlin.de</a><br>
=C2=A0 `-=C2=A0 =C2=A0 GPG: 62FF 8A75 84E0 2956 9546=C2=A0 0006 7426 3B37 F=
5B5 F913<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000fd7c370586b62617--

