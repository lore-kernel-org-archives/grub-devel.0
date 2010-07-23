Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcOYq-0002dz-GD
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 16:09:36 -0400
Received: from [140.186.70.92] (port=51149 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcOYm-0002cR-QC
	for grub-devel@gnu.org; Fri, 23 Jul 2010 16:09:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OcOYj-0004id-U2
	for grub-devel@gnu.org; Fri, 23 Jul 2010 16:09:30 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:35110)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1OcOYj-0004iY-OH
	for grub-devel@gnu.org; Fri, 23 Jul 2010 16:09:29 -0400
Received: by vws16 with SMTP id 16so692207vws.0
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 13:09:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=mP69S5G/iGcqwDnTJhZSISGXtB69vOpJ2x1zbyNRaCQ=;
	b=qfVrfegwqkSryc8Mo7HsVc1uTz9NOZUsiX8MNCITuVZQ4LCVI0Ecg/V9QPKIz4XtLw
	suo8sTfdQl5Ls29R3KHZcYGELeg3+c+T19TWz4k2vpfVHwS9VTe/6GSGIZEd0wRKpGqJ
	8zA87ctYORCo+GpIHPxW9LKRbwIf6+81o9gyI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=H98dboruVVylCjbPppLSLBp8dyAiWg4b+FhuaM0pKFveF9qp56UP62JJE0PxqY9R/K
	aojBebEl9nVzr01GZpx0sy67QeLI9HA3B+wcIHsAkoo9hMBIqQYKqZZfIvMo280CgUis
	EAVRl/cfulRPSOzfZZmhCY2cP0YGOdIXO7ix0=
MIME-Version: 1.0
Received: by 10.220.76.74 with SMTP id b10mr2090832vck.218.1279915768881; Fri, 
	23 Jul 2010 13:09:28 -0700 (PDT)
Received: by 10.220.175.87 with HTTP; Fri, 23 Jul 2010 13:09:28 -0700 (PDT)
In-Reply-To: <AANLkTikB1F8J2WYOBQeOmN6piOXxdu-TAVcPh5FpM4su@mail.gmail.com>
References: <20100623213838.GI21862@riva.ucam.org> <4C24F508.6040501@gmail.com>
	<20100723111440.GU21862@riva.ucam.org>
	<AANLkTimsSzu6rMXAHenwjrV_uRJ8+MoHFtxAToJB4Qth@mail.gmail.com>
	<4C49D2BB.4050901@t-online.de>
	<AANLkTikB1F8J2WYOBQeOmN6piOXxdu-TAVcPh5FpM4su@mail.gmail.com>
Date: Fri, 23 Jul 2010 15:09:28 -0500
Message-ID: <AANLkTi=_LyV10q=mQj04ALW6ENHexO-MCbe7P+BC2-_2@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e64769e4bf2376048c139c87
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
X-List-Received-Date: Fri, 23 Jul 2010 20:09:35 -0000

--0016e64769e4bf2376048c139c87
Content-Type: text/plain; charset=UTF-8

On Fri, Jul 23, 2010 at 2:48 PM, richardvoigt@gmail.com <
richardvoigt@gmail.com> wrote:

>
>
> On Fri, Jul 23, 2010 at 12:34 PM, Christian Franke <
> Christian.Franke@t-online.de> wrote:
>
>> richardvoigt wrote:
>>
>>>
>>> might I suggest:
>>>
>>> unsigned long patternl = pattern8;
>>> patternl |= patternl << 8;
>>> patternl |= patternl << 16;
>>> patternl |= patternl << 32;
>>> patternl |= patternl << 64;
>>>
>>> O(lg N) instead of O(N), no loop, no branches, and the compiler should be
>>> smart enough to optimize away the last two lines on systems with narrower
>>> long.
>>>
>>
>> The latter is unfortunately not the case. At least gcc 4.5.0 prints a
>> warning but still produces code.
>>
>>
> Ok then, a compile-time conditional should fix that.
>
>

Thanks to Seth for pointing out my obvious bug.

unsigned long patternl = pattern8;
if (1 < sizeof patternl) patternl |= patternl << 8;
if (2 < sizeof patternl) patternl |= patternl << 16;
if (4 < sizeof patternl) patternl |= patternl << 32;
if (8 < sizeof patternl) patternl |= patternl << 64;



> I'm pretty confident in gcc's ability to optimize this version.  I hope.
>

--0016e64769e4bf2376048c139c87
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, Jul 23, 2010 at 2:48 PM, <a href=
=3D"mailto:richardvoigt@gmail.com">richardvoigt@gmail.com</a> <span dir=3D"=
ltr">&lt;<a href=3D"mailto:richardvoigt@gmail.com">richardvoigt@gmail.com</=
a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;"><br><br><div class=3D"gmail_quote"><div cla=
ss=3D"im">On Fri, Jul 23, 2010 at 12:34 PM, Christian Franke <span dir=3D"l=
tr">&lt;<a href=3D"mailto:Christian.Franke@t-online.de" target=3D"_blank">C=
hristian.Franke@t-online.de</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<div>richardvoigt wrote:<br>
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
ng but still produces code.<br><br></blockquote><div><br></div></div><div>O=
k then, a compile-time conditional should fix that.</div><div>=C2=A0</div><=
/div>
</blockquote><div><br></div><div>Thanks to Seth for pointing out my obvious=
 bug.</div><div><br></div><div>unsigned long patternl =3D pattern8;<br>if (=
1 &lt; sizeof patternl)=C2=A0patternl |=3D patternl &lt;&lt; 8;<br>if (2 &l=
t; sizeof patternl) patternl |=3D patternl &lt;&lt; 16;<br>
if (4 &lt; sizeof patternl)=C2=A0patternl |=3D patternl &lt;&lt; 32;<br>if =
(8 &lt; sizeof patternl)=C2=A0patternl |=3D patternl &lt;&lt; 64;</div><div=
>=C2=A0</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
<div class=3D"gmail_quote"><div></div><div>I&#39;m pretty confident in gcc&=
#39;s ability to optimize this version. =C2=A0I hope.</div></div>
</blockquote></div><br>

--0016e64769e4bf2376048c139c87--

