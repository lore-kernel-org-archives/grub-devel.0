Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZgca-0003Jg-2T
	for mharc-grub-devel@gnu.org; Fri, 03 Feb 2017 11:22:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46435)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cZgcU-0003Eh-Sj
	for grub-devel@gnu.org; Fri, 03 Feb 2017 11:21:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cZgcP-0005Sq-C9
	for grub-devel@gnu.org; Fri, 03 Feb 2017 11:21:54 -0500
Received: from mail-vk0-x22b.google.com ([2607:f8b0:400c:c05::22b]:36607)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cZgcP-0005SQ-7N
	for grub-devel@gnu.org; Fri, 03 Feb 2017 11:21:49 -0500
Received: by mail-vk0-x22b.google.com with SMTP id t8so16087924vke.3
	for <grub-devel@gnu.org>; Fri, 03 Feb 2017 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=Wg2+/nXTFzBJZdIbPqUkf/qaw34r5SA7wRAzy4xekCM=;
	b=HU6t7Xk95aCbxqnYLCAYcfb/8zuPRK3te/vBQFSPm90eG4VnOq4hfhFOW+OPAtICF1
	ovWwr2X7UBq25Md/0ErCwiXVxy+2SyrOq7JZH0NBMQhUQQb0mZc89zm/r8yjPKQrRVVV
	0mCvzicOTvOVFYMvvJ6gKjw7DfOiFQwxMyiZtYcowqmEYG09i56q2O0iFKm2272ANYhB
	VoDbEuWdPQSe95Uy4vFy7kBaOeKvLuoUroGI36dzAgR+XrtC0eQrAPz93cF+MzfKcXcY
	r8mlOoxR7bOaL9vZ0DhNKpNfT5BTdHi1oZCpNTtjD5pnxOzhvTHWFJipYjQy9KQQBP3l
	KEmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=Wg2+/nXTFzBJZdIbPqUkf/qaw34r5SA7wRAzy4xekCM=;
	b=cpjCc31TiOF5fQ32Y0WeZfnaaUS8TkLs2vgfyZ2g09JHaQjYDL1sY19N415GsooddT
	rwP0x7uTZQy+x9cWOzQCf0BnpWVxc+g1OdxUgLscIWKDDpMW5F/7UJVBfH5vfV/V203w
	UEi8lEy3U1Q9N/l53boLd1kY5eByi/7blwew2oNUtAw6urGoQngwS6ZFjLQfwf029363
	eg2LP5KZ+ccChYpTTwHeF4rlZ08HtHLIRMe2qYalH8BEP5+il4CntxV/BeUHws0HZ/4/
	Q2/wbW+JZLwRiAOx512ufMYheuSridKGraaEujDZE9pdm9cGAoVX1VToFU60londO79q
	5UNA==
X-Gm-Message-State: AIkVDXKytpe9tsIb4oXQiRVMAv/36BoHmPLEIU+Sbf2Y4bwcEjR/Ec9XQKg/EiQjYCA6y0yuf5JL1dNb3dYVrA==
X-Received: by 10.31.83.66 with SMTP id h63mr7041271vkb.72.1486138908401; Fri,
	03 Feb 2017 08:21:48 -0800 (PST)
MIME-Version: 1.0
References: <20170203171337.1672a7c3@leda>
In-Reply-To: <20170203171337.1672a7c3@leda>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 03 Feb 2017 16:21:37 +0000
Message-ID: <CAEaD8JNLDgs4o_z6qrUpLCzDmq6RhaE68V4aFO_xBJ4hr5HX7Q@mail.gmail.com>
Subject: Re: truncated checksums.h
To: Christian Hesse <list@eworm.de>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114e5a54b8eaaa0547a2adba
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22b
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
X-List-Received-Date: Fri, 03 Feb 2017 16:21:58 -0000

--001a114e5a54b8eaaa0547a2adba
Content-Type: text/plain; charset=UTF-8

You're right. Looks like it got truncated. I'm going to repush when I get
to the hotel

On Fri, 3 Feb 2017, 17:18 Christian Hesse <list@eworm.de> wrote:

> Hello everybody,
>
> just wanted to build grub from git master / tag 2.02-rc1. Looks like
> checksums.h is truncated... This broke with commit fcb1528d93.
> --
> main(a){char*c=/*    Schoene Gruesse                         */"C7?Bj;MEH"
> "CX:;",b;for(a/*    Best regards             my address:    */=0;b=c[a++];)
> putchar(b-1/(/*    Chris            cc -ox -xc - && ./x
> */b/42*2-3)*42);}
>

--001a114e5a54b8eaaa0547a2adba
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

You&#39;re right. Looks like it got truncated. I&#39;m going to repush when=
 I get to the hotel<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On F=
ri, 3 Feb 2017, 17:18 Christian Hesse &lt;<a href=3D"mailto:list@eworm.de">=
list@eworm.de</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hello =
everybody,<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
just wanted to build grub from git master / tag 2.02-rc1. Looks like<br cla=
ss=3D"gmail_msg">
checksums.h is truncated... This broke with commit fcb1528d93.<br class=3D"=
gmail_msg">
--<br class=3D"gmail_msg">
main(a){char*c=3D/*=C2=A0 =C2=A0 Schoene Gruesse=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/&quot;C7?B=
j;MEH&quot;<br class=3D"gmail_msg">
&quot;CX:;&quot;,b;for(a/*=C2=A0 =C2=A0 Best regards=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0my address:=C2=A0 =C2=A0 */=3D0;b=3Dc[a++];)<br =
class=3D"gmail_msg">
putchar(b-1/(/*=C2=A0 =C2=A0 Chris=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 cc -ox -xc - &amp;&amp; ./x=C2=A0 =C2=A0 */b/42*2-3)*42);}<br class=3D"gma=
il_msg">
</blockquote></div>

--001a114e5a54b8eaaa0547a2adba--

