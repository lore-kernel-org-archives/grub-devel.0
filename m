Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcOEE-0007yr-3L
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 15:48:18 -0400
Received: from [140.186.70.92] (port=57764 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcOEA-0007yi-HT
	for grub-devel@gnu.org; Fri, 23 Jul 2010 15:48:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OcOE9-0001je-A7
	for grub-devel@gnu.org; Fri, 23 Jul 2010 15:48:14 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:56439)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OcOE9-0001jX-7R
	for grub-devel@gnu.org; Fri, 23 Jul 2010 15:48:13 -0400
Received: by vws16 with SMTP id 16so667224vws.0
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 12:48:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=NfssT5zCWEJT1vZPfPECOx17bNfMjpRtWikUg7KHJwM=;
	b=dQhkVN6FkD5AL6SCiWrhIxRuRTcYXRjmlqWt9uicSxs9MSn0Y5MnUkfok0F0+hVh4E
	fw7gKEiHK0Bbyv6x/4Xhur49D8qvBm3k/kkLL4YG9RtyRdt0ywegP+aex0EWI3ZMa1EJ
	t17wzXAZg2oy5ztkS38PmvRUNP/pbJk74pVYw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OcA5ubry3og3VTcWRj67wvBlNJm8QFcsHSCxepmOixbOIteJERLLKc4eDeDByVn32P
	qLiHIhATSJQz2UPC0YQ0qfk5aIzvQ1xn30T9xszi8NAM8DsuwnMg7qn0o2Xpz6vBHz+o
	aIIm1sShQyyLmRVrS+1N8TH7AW3nZNL+t60dY=
MIME-Version: 1.0
Received: by 10.220.125.38 with SMTP id w38mr1969459vcr.189.1279914492360; 
	Fri, 23 Jul 2010 12:48:12 -0700 (PDT)
Received: by 10.220.175.87 with HTTP; Fri, 23 Jul 2010 12:48:12 -0700 (PDT)
In-Reply-To: <4C49D2BB.4050901@t-online.de>
References: <20100623213838.GI21862@riva.ucam.org> <4C24F508.6040501@gmail.com>
	<20100723111440.GU21862@riva.ucam.org>
	<AANLkTimsSzu6rMXAHenwjrV_uRJ8+MoHFtxAToJB4Qth@mail.gmail.com>
	<4C49D2BB.4050901@t-online.de>
Date: Fri, 23 Jul 2010 14:48:12 -0500
Message-ID: <AANLkTikB1F8J2WYOBQeOmN6piOXxdu-TAVcPh5FpM4su@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636b1462ea8f83c048c135072
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Optimise memset on i386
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
X-List-Received-Date: Fri, 23 Jul 2010 19:48:16 -0000

--001636b1462ea8f83c048c135072
Content-Type: text/plain; charset=UTF-8

On Fri, Jul 23, 2010 at 12:34 PM, Christian Franke <
Christian.Franke@t-online.de> wrote:

> richardvoigt wrote:
>
>>
>> might I suggest:
>>
>> unsigned long patternl = pattern8;
>> patternl |= patternl << 8;
>> patternl |= patternl << 16;
>> patternl |= patternl << 32;
>> patternl |= patternl << 64;
>>
>> O(lg N) instead of O(N), no loop, no branches, and the compiler should be
>> smart enough to optimize away the last two lines on systems with narrower
>> long.
>>
>
> The latter is unfortunately not the case. At least gcc 4.5.0 prints a
> warning but still produces code.
>
>
Ok then, a compile-time conditional should fix that.

unsigned long patternl = pattern8;
if (8 < sizeof patternl) patternl |= patternl << 8;
if (16 < sizeof patternl) patternl |= patternl << 16;
if (32 < sizeof patternl) patternl |= patternl << 32;
if (64 < sizeof patternl) patternl |= patternl << 64;

I'm pretty confident in gcc's ability to optimize this version.  I hope.

--001636b1462ea8f83c048c135072
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, Jul 23, 2010 at 12:34 PM, Christ=
ian Franke <span dir=3D"ltr">&lt;<a href=3D"mailto:Christian.Franke@t-onlin=
e.de">Christian.Franke@t-online.de</a>&gt;</span> wrote:<br><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex;">
<div class=3D"im">richardvoigt wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
might I suggest:<br>
<br>
unsigned long patternl =3D pattern8;<br>
patternl |=3D patternl &lt;&lt; 8;<br>
patternl |=3D patternl &lt;&lt; 16;<br>
patternl |=3D patternl &lt;&lt; 32;<br>
patternl |=3D patternl &lt;&lt; 64;<br>
<br>
O(lg N) instead of O(N), no loop, no branches, and the compiler should be s=
mart enough to optimize away the last two lines on systems with narrower lo=
ng.<br>
</blockquote>
<br></div>
The latter is unfortunately not the case. At least gcc 4.5.0 prints a warni=
ng but still produces code.<br><br></blockquote><div><br></div><div>Ok then=
, a compile-time conditional should fix that.</div><div>=C2=A0</div><div>un=
signed long patternl =3D pattern8;<br>
if (8 &lt; sizeof patternl)=C2=A0patternl |=3D patternl &lt;&lt; 8;<br>if (=
16 &lt; sizeof patternl) patternl |=3D patternl &lt;&lt; 16;<br>if (32 &lt;=
 sizeof patternl)=C2=A0patternl |=3D patternl &lt;&lt; 32;<br>if (64 &lt; s=
izeof patternl)=C2=A0patternl |=3D patternl &lt;&lt; 64;</div>
<div><br></div><div>I&#39;m pretty confident in gcc&#39;s ability to optimi=
ze this version. =C2=A0I hope.</div></div>

--001636b1462ea8f83c048c135072--

