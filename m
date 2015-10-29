Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZriuI-0005j9-BV
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2015 04:50:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53101)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZriuF-0005iy-7B
	for grub-devel@gnu.org; Thu, 29 Oct 2015 04:50:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZriuD-0004hr-TZ
	for grub-devel@gnu.org; Thu, 29 Oct 2015 04:49:59 -0400
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:38156)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1ZriuA-0004hO-Q6; Thu, 29 Oct 2015 04:49:55 -0400
Received: by wmeg8 with SMTP id g8so20757931wme.1;
	Thu, 29 Oct 2015 01:49:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=dfAOdFZQSxQJ6rQEl0BGh6X3Ys2PM+0uHIJDAJLEoGQ=;
	b=pzmGSex1x8ZxrYPr7KdQOzNbtdDhVuIB2wxLA7neYnUnvSo9FatAOSugIsEF02QmV8
	W7HRFb0f39D8ZZc7J4+hP7II2Ru7MpPe9DXXl/bDXy1bnP0ke/zCfY8q1/Ue7Lokrx6Z
	hKFmvzsRv3UnXj03NtmwoqaxguO3bd9Cx1YgFHGqB+07F5YRl5AZ8rjLyLHzhXpqln2B
	C+L7fAychShjVWFDH3fVeFkEyMjrRUPhRtHQNLqIgY2m43/4Kyi12Uz3IlHEUAgUpiFI
	y3e8XHSbPxGflpvPV667QDBEBoI7Vy1WkXDLVjN/IVHjNuMrMoY+UYeWoOmG4ZzFp07H
	oHXQ==
MIME-Version: 1.0
X-Received: by 10.28.23.206 with SMTP id 197mr2361520wmx.88.1446108594010;
	Thu, 29 Oct 2015 01:49:54 -0700 (PDT)
Received: by 10.27.75.146 with HTTP; Thu, 29 Oct 2015 01:49:53 -0700 (PDT)
Received: by 10.27.75.146 with HTTP; Thu, 29 Oct 2015 01:49:53 -0700 (PDT)
In-Reply-To: <7ab66cbf8914b180e21f424fdffbf24b@riseup.net>
References: <b6cd059bd3d21b0b1bdad3ba59a0bdab@riseup.net>
	<CAEaD8JMdVXgY3qXWq8FhYQd3dNUyTsYgo4FiywbN3AXnAjsaFA@mail.gmail.com>
	<7ab66cbf8914b180e21f424fdffbf24b@riseup.net>
Date: Thu, 29 Oct 2015 09:49:53 +0100
Message-ID: <CAEaD8JNPRca4wnFxKPbB7o=D7VBpQ37FYdiQ9XBwYfU+EBvDiA@mail.gmail.com>
Subject: Re: Plain dm-crypt
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: christopher.toews@riseup.net
Content-Type: multipart/alternative; boundary=001a1146e1240d7e8905233a6549
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::229
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	grub-devel-bounces+christopher.toews=riseup.net@gnu.org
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
X-List-Received-Date: Thu, 29 Oct 2015 08:50:00 -0000

--001a1146e1240d7e8905233a6549
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29 Oct 2015 6:24 am, <christopher.toews@riseup.net> wrote:
>
> Actually, plain dm-crypt has one distinct advantage to LUKS, and that is
one of plausible deniability. In some countries, you can be court-ordered
to decrypt the contents of a device if it can be proven that encrypted
contents exist. With LUKS, there is no denying it; with plain dm-crypt and
its lack of an encryption header, the device could just as well have been
overwritten with random data.
>
> I boot my OS off of an encrypted thumb drive in libreboot using
"cryptomount -a (usb0)",
-a already means "all". Having to indicate usb0 manually is already a proof
that you have an unmarked cryptocontainer. Moreover this line exactly
illustrates my point: what is usb0 depends on other plugged device and even
his fast they are and may vary from boot to boot. I'm not quite convinced
you can deny this line plausibly
>so UUIDs don't matter to me at all. I understand that for most users, this
will not be the case, but I'm sure that there are enough of us out there
who could really make use of this feature.
>
> Also, for those like myself who want this feature for reasons of
plausible deniabilty, patching it ourselves is not an option, as going to
that length to include the feature would indicate that we are most likely
using it, thus throwing plausible deniability out the window. In other
words, to keep it plausible, it would have to be a stock feature across the
board.
>
> Chris
>
>
> On 2015-10-27 11:10, Vladimir 'phcoder' Serbinenko wrote:
>>
>> There are patches for it but they will not be integrated as plain
dm-crypt
>> has no advantages compared to LUKS and cannot be configured reliably whe=
n
>> device names change as they have no UUID
>> Le 27 oct. 2015 8:20 AM, <christopher.toews@riseup.net> a =C3=A9crit :
>>
>>> Hello;
>>> I apologize if this question has already been asked. A web search didn'=
t
>>> turn anything up. Are there any plans to include plain dm-crypt support
in
>>> a future version of grub?
>>>
>>> Thank you.
>>> Chris
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a1146e1240d7e8905233a6549
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 29 Oct 2015 6:24 am, &lt;<a href=3D"mailto:christopher.toews@riseup.net"=
>christopher.toews@riseup.net</a>&gt; wrote:<br>
&gt;<br>
&gt; Actually, plain dm-crypt has one distinct advantage to LUKS, and that =
is one of plausible deniability. In some countries, you can be court-ordere=
d to decrypt the contents of a device if it can be proven that encrypted co=
ntents exist. With LUKS, there is no denying it; with plain dm-crypt and it=
s lack of an encryption header, the device could just as well have been ove=
rwritten with random data.<br>
&gt;<br>
&gt; I boot my OS off of an encrypted thumb drive in libreboot using &quot;=
cryptomount -a (usb0)&quot;, <br>
-a already means &quot;all&quot;. Having to indicate usb0 manually is alrea=
dy a proof that you have an unmarked cryptocontainer. Moreover this line ex=
actly illustrates my point: what is usb0 depends on other plugged device an=
d even his fast they are and may vary from boot to boot. I&#39;m not quite =
convinced you can deny this line plausibly<br>
&gt;so UUIDs don&#39;t matter to me at all. I understand that for most user=
s, this will not be the case, but I&#39;m sure that there are enough of us =
out there who could really make use of this feature.<br>
&gt;<br>
&gt; Also, for those like myself who want this feature for reasons of plaus=
ible deniabilty, patching it ourselves is not an option, as going to that l=
ength to include the feature would indicate that we are most likely using i=
t, thus throwing plausible deniability out the window. In other words, to k=
eep it plausible, it would have to be a stock feature across the board.<br>
&gt;<br>
&gt; Chris<br>
&gt;<br>
&gt;<br>
&gt; On 2015-10-27 11:10, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;&gt;<br>
&gt;&gt; There are patches for it but they will not be integrated as plain =
dm-crypt<br>
&gt;&gt; has no advantages compared to LUKS and cannot be configured reliab=
ly when<br>
&gt;&gt; device names change as they have no UUID<br>
&gt;&gt; Le 27 oct. 2015 8:20 AM, &lt;<a href=3D"mailto:christopher.toews@r=
iseup.net">christopher.toews@riseup.net</a>&gt; a =C3=A9crit :<br>
&gt;&gt;<br>
&gt;&gt;&gt; Hello;<br>
&gt;&gt;&gt; I apologize if this question has already been asked. A web sea=
rch didn&#39;t<br>
&gt;&gt;&gt; turn anything up. Are there any plans to include plain dm-cryp=
t support in<br>
&gt;&gt;&gt; a future version of grub?<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Thank you.<br>
&gt;&gt;&gt; Chris<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; _______________________________________________<br>
&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><b=
r>
&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">=
https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">http=
s://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
</p>

--001a1146e1240d7e8905233a6549--

