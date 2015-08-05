Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZN5MK-00021u-HE
	for mharc-grub-devel@gnu.org; Wed, 05 Aug 2015 16:32:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41237)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZN5MH-0001zu-9F
	for grub-devel@gnu.org; Wed, 05 Aug 2015 16:32:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZN5MG-0003Es-1m
	for grub-devel@gnu.org; Wed, 05 Aug 2015 16:32:17 -0400
Received: from mail-wi0-x22e.google.com ([2a00:1450:400c:c05::22e]:33840)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZN5MF-0003EK-MZ
	for grub-devel@gnu.org; Wed, 05 Aug 2015 16:32:15 -0400
Received: by wicne3 with SMTP id ne3so19416012wic.1
	for <grub-devel@gnu.org>; Wed, 05 Aug 2015 13:32:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=wmn9fEPKw/7ZPRO/7LPmyBsc4IeeCeVnZYXAob0JyIA=;
	b=UFVc/ow/i86Cr7W4ErtRHi/kNBdxajp8Fs9Jq+NBecbpT3OFFf/awIkvaraXrLByeR
	DaxL8EjR9HR0pL2IC1IM0ORKZtwOZFwhqMkUPI7R6dPSFoQajDgceVm4kS9H2mKNvajF
	XuUTU84SNLAgqVtO9CFE6wJYTAGHBDM82s2iwbAtOFiPIDxp1oySeBwqvjd1bQ57AC00
	/m43rsqWcu011ZVvdCpy2b3ttd2MhEJIQrGI0lyFIZR00BLdW55SBiZS+DRsTXsQMi3C
	YHvupGL0/G9GYQbQckkKn60Y5JIstmobVbkO46SirKfkRB4g2DJ6JsIILWOxfbbI9Mfr
	zomA==
MIME-Version: 1.0
X-Received: by 10.180.72.145 with SMTP id d17mr2146655wiv.69.1438806734201;
	Wed, 05 Aug 2015 13:32:14 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Wed, 5 Aug 2015 13:32:13 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Wed, 5 Aug 2015 13:32:13 -0700 (PDT)
In-Reply-To: <55C27179.6020104@fb.com>
References: <1438799799-32097-1-git-send-email-jbacik@fb.com>
	<20150805230442.1bf65b2d@opensuse.site> <55C27179.6020104@fb.com>
Date: Wed, 5 Aug 2015 22:32:13 +0200
Message-ID: <CAEaD8JNnLe-FQbbpbEyYgEyHrkrWLmFkfXZDcyfSZat2SytM9Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] efinet: handle get_status() properly
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=14dae9cc94924ae746051c964c0c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22e
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, mchang@suse.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 05 Aug 2015 20:32:18 -0000

--14dae9cc94924ae746051c964c0c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

This patch improperly assumes that GRUB is the only thing in EFI that
transmits. Your patch surely fixed your machine but likely breaks some
other machines. Could you instead make an explicit check for (void *)1 and
add a comment on which machine it's necessary?
Le 5 ao=C3=BBt 2015 10:28 PM, "Josef Bacik" <jbacik@fb.com> a =C3=A9crit :

> On 08/05/2015 04:04 PM, Andrei Borzenkov wrote:
>
>> =D0=92 Wed, 5 Aug 2015 14:36:37 -0400
>> Josef Bacik <jbacik@fb.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>> The EFI SNP documentation isn't super clear on the value that is returne=
d
>>> in
>>> txbuf when calling into GetStatus.  The documentation says its the
>>> pointer to
>>> the recycle buffer, but the documentation for Transmit() says that it
>>> should be
>>> the pointer to the buffer that we transmitted.
>>>
>>
>> Actually it says "Recycled transmit buffer address" and further
>> "GetStatus() until the transmitted buffer shows up in the recycled
>> transmit buffer" so it looks reasonably clear to me.
>>
>>                                                On the boxes I'm using
>>> it's just
>>> a random pointer (usually 0x1).  It is definitely transmitting stuff,
>>> but the
>>> get_status call is not returning the pointer to the txbuf we passed in.
>>>
>>
>> Which sounds like firmware bug. To be sure - you observe it also using
>> current GIT master?
>>
>>
> This is on git master as of last week, so I have your latest patch
>
> efinet: enable hardware filters when opening interface
>
> and it was still happening.  I know what Transmit() says, but GetStatus()
> says it'll just be a pointer to the recycled transmit buffer address, whi=
ch
> to me could mean the pointer to whatever the internal queue was being use=
d
> by UEFI.  Anyway that's not important, what is important is that the
> current code doesn't work with hardware that exists in the wild.  If it's=
 a
> firmware bug then fine, what do users do if they have buggy firmware that
> isn't being updated anymore?  I think making grub more tolerant to crappy
> firmware is a good thing.  Thanks,
>
> Josef
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--14dae9cc94924ae746051c964c0c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">This patch improperly assumes that GRUB is the only thing in=
 EFI that transmits. Your patch surely fixed your machine but likely breaks=
 some other machines. Could you instead make an explicit check for (void *)=
1 and add a comment on which machine it&#39;s necessary?</p>
<div class=3D"gmail_quote">Le=C2=A05 ao=C3=BBt 2015 10:28 PM, &quot;Josef B=
acik&quot; &lt;<a href=3D"mailto:jbacik@fb.com">jbacik@fb.com</a>&gt; a =C3=
=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On 08=
/05/2015 04:04 PM, Andrei Borzenkov wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
=D0=92 Wed, 5 Aug 2015 14:36:37 -0400<br>
Josef Bacik &lt;<a href=3D"mailto:jbacik@fb.com" target=3D"_blank">jbacik@f=
b.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
The EFI SNP documentation isn&#39;t super clear on the value that is return=
ed in<br>
txbuf when calling into GetStatus.=C2=A0 The documentation says its the poi=
nter to<br>
the recycle buffer, but the documentation for Transmit() says that it shoul=
d be<br>
the pointer to the buffer that we transmitted.<br>
</blockquote>
<br>
Actually it says &quot;Recycled transmit buffer address&quot; and further<b=
r>
&quot;GetStatus() until the transmitted buffer shows up in the recycled<br>
transmit buffer&quot; so it looks reasonably clear to me.<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0On the boxes I&#39;m using it&#39;s just<br>
a random pointer (usually 0x1).=C2=A0 It is definitely transmitting stuff, =
but the<br>
get_status call is not returning the pointer to the txbuf we passed in.<br>
</blockquote>
<br>
Which sounds like firmware bug. To be sure - you observe it also using<br>
current GIT master?<br>
<br>
</blockquote>
<br>
This is on git master as of last week, so I have your latest patch<br>
<br>
efinet: enable hardware filters when opening interface<br>
<br>
and it was still happening.=C2=A0 I know what Transmit() says, but GetStatu=
s() says it&#39;ll just be a pointer to the recycled transmit buffer addres=
s, which to me could mean the pointer to whatever the internal queue was be=
ing used by UEFI.=C2=A0 Anyway that&#39;s not important, what is important =
is that the current code doesn&#39;t work with hardware that exists in the =
wild.=C2=A0 If it&#39;s a firmware bug then fine, what do users do if they =
have buggy firmware that isn&#39;t being updated anymore?=C2=A0 I think mak=
ing grub more tolerant to crappy firmware is a good thing.=C2=A0 Thanks,<br=
>
<br>
Josef<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--14dae9cc94924ae746051c964c0c--

