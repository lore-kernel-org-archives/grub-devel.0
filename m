Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a1JBj-00013n-30
	for mharc-grub-devel@gnu.org; Tue, 24 Nov 2015 14:23:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46745)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1a1JBf-00012S-MQ
	for grub-devel@gnu.org; Tue, 24 Nov 2015 14:23:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1a1JBe-0002Qt-Ib
	for grub-devel@gnu.org; Tue, 24 Nov 2015 14:23:35 -0500
Received: from mail-io0-x235.google.com ([2607:f8b0:4001:c06::235]:35385)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1a1JBe-0002Qp-Bx
	for grub-devel@gnu.org; Tue, 24 Nov 2015 14:23:34 -0500
Received: by ioc74 with SMTP id 74so30837555ioc.2
	for <grub-devel@gnu.org>; Tue, 24 Nov 2015 11:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=UaJjr+tRAQnJ1keYxAWpDdagd9aYqXxFHt8qeY6hb8Y=;
	b=vcJG2RibiI6OLbei9qXW5Z21RHrzHa8hdOZI6PDH+9V/Eue/U4mcY4HFzb8ZUoyIS5
	MEYsPpi6nkGqeOc2ndXnFVRaCjCiT+VoQxoxSC7KyMFn5kLDb/zeTodD5gBw7gt5Igla
	tb+BPAVXIt0HtB70yu/8SSz54a5SctsLCxEaFzWv+vGASbVAZx9mPYidmcSGIsCH9rS4
	RnacFrRIA+SxsEK/uRE4FBiq+LAaUMScXEATRe0+Parvy3uAZIC5R5h4/aRxCBTCH2uv
	X86v3bMauMXGFtGVadwkMvCFmDIAZk1FX3QRSQqkXCWGsMDeeMMJ1pc3mbhE/Wi6OFIF
	9FJQ==
MIME-Version: 1.0
X-Received: by 10.107.11.166 with SMTP id 38mr32608666iol.186.1448393013646;
	Tue, 24 Nov 2015 11:23:33 -0800 (PST)
Received: by 10.36.51.74 with HTTP; Tue, 24 Nov 2015 11:23:33 -0800 (PST)
In-Reply-To: <5646B275.5040707@gmail.com>
References: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
	<CAKCeAn8DGnLv41=06=mQ7kA0wp=E7_nRWKq9TK7Hf16PB4M_iA@mail.gmail.com>
	<CAA0a8nUtS1TQBPpY2qaRfz3KmrwSFWZJDCWBCu9rAXn424E4oQ@mail.gmail.com>
	<563999B9.7020108@gmail.com>
	<CAKCeAn-6deosYohUDGnwR6JimC7YWhOzFJi=ovyJ=14GJn2QeA@mail.gmail.com>
	<CALrw=nFgzf9Ymbrm2S7LHy2R_2h+xP2X8pibc9CjGZ=VSnd+fw@mail.gmail.com>
	<5643845E.9060204@gmail.com>
	<CALrw=nHa3ZHLeeNd0FzYRAqFDLgD8_R0GQsspTnB-CFHjdDNMQ@mail.gmail.com>
	<CALrw=nE39PP7D1N-E=FceMdKy7K7Z=kfgG2Trcfjg-CQw6DP5A@mail.gmail.com>
	<5646B275.5040707@gmail.com>
Date: Tue, 24 Nov 2015 11:23:33 -0800
Message-ID: <CAA0a8nVMzL8MU9bKOs1GBvJ2d4SDf0gA30rQRrfn_ntdK1Rxbw@mail.gmail.com>
Subject: Re: Grub get and set efi variables
From: Mat Troi <mattroisang@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113ed81812d9f305254e4747
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c06::235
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
X-List-Received-Date: Tue, 24 Nov 2015 19:23:37 -0000

--001a113ed81812d9f305254e4747
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

For a specific project implementation, I need to be able to write and read
one EFI variable during boot only.  So I have written a grub command to do
just that.  But the issue is with setting these attributes to the variable
(GRUB_EFI_VARIABLE_NON_VOLATILE, GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS), I
am not able to modify it during boot on some platform.  Since this is so
specific, I am wondering if anyone has seen similar issue?

On Fri, Nov 13, 2015 at 8:03 PM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> 13.11.2015 22:42, Ignat Korchagin =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> +static enum efi_var_type
>>>>> +parse_efi_var_type (const char *type)
>>>>> +{
>>>>> +  if (!grub_strncmp (type, "string", sizeof("string")))
>>>>> +    return EFI_VAR_STRING;
>>>>> +
>>>>>
>>>>
>>>>
>>>> I think this should be "ascii" or "utf8". "string" is too ambiguous in
>>>> UEFI
>>>> environment, it can also mean sequence of UCS-2 characters.
>>>>
>>> I'm still not sure how exactly GRUB + UEFI interprets "raw buffers"
>>> when printing. Maybe, to avoid confusion, it might be better to
>>> completely remove this option. Basically, you do not want to interpret
>>> raw buffers as strings. For best compatibility "hex" mode should be
>>> promoted, I guess. What do you think?
>>>
>> Checked again the UEFI spec. For globally defined variables which are
>> strings they specify ASCII. So if we leave this option, ascii is the
>> best name.
>>
>>
> What about
>
>   - ascii - print ASCII characters verbatim, escape non-ASCII in usual wa=
y
> (similar to "od -c")
>
>   - raw - simply put raw variable without any interpretation.
>
> This is better aligned with argument describing output formatting rather
> than attempting to "type" variable.
>
> Alternative (or in addition to) ascii - dump which prints usual pretty he=
x
> dump of content (hexdump -C). This is handy to interactively look at
> variable content.
>
> Or, and change name from --type to --format :)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113ed81812d9f305254e4747
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">For a specific project implementation, I need to be able t=
o write and read one EFI variable during boot only.=C2=A0 So I have written=
 a grub command to do just that.=C2=A0 But the issue is with setting these =
attributes to the variable (GRUB_EFI_VARIABLE_NON_VOLATILE,
    GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS), I am not able to modify it durin=
g boot on some platform.=C2=A0 Since this is so specific, I am wondering if=
 anyone has seen similar issue? </div><div class=3D"gmail_extra"><br><div c=
lass=3D"gmail_quote">On Fri, Nov 13, 2015 at 8:03 PM, Andrei Borzenkov <spa=
n dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">=
arvidjaar@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>13.11.2015 22:42, Ignat Korchagin =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=
=3D""><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+static enum efi_var_type<br>
+parse_efi_var_type (const char *type)<br>
+{<br>
+=C2=A0 if (!grub_strncmp (type, &quot;string&quot;, sizeof(&quot;string&qu=
ot;)))<br>
+=C2=A0 =C2=A0 return EFI_VAR_STRING;<br>
+<br>
</blockquote>
<br>
<br>
I think this should be &quot;ascii&quot; or &quot;utf8&quot;. &quot;string&=
quot; is too ambiguous in UEFI<br>
environment, it can also mean sequence of UCS-2 characters.<br>
</blockquote></span>
I&#39;m still not sure how exactly GRUB + UEFI interprets &quot;raw buffers=
&quot;<br>
when printing. Maybe, to avoid confusion, it might be better to<br>
completely remove this option. Basically, you do not want to interpret<br>
raw buffers as strings. For best compatibility &quot;hex&quot; mode should =
be<br>
promoted, I guess. What do you think?<br>
</blockquote>
Checked again the UEFI spec. For globally defined variables which are<br>
strings they specify ASCII. So if we leave this option, ascii is the<br>
best name.<br>
<br>
</blockquote>
<br>
What about<br>
<br>
=C2=A0 - ascii - print ASCII characters verbatim, escape non-ASCII in usual=
 way (similar to &quot;od -c&quot;)<br>
<br>
=C2=A0 - raw - simply put raw variable without any interpretation.<br>
<br>
This is better aligned with argument describing output formatting rather th=
an attempting to &quot;type&quot; variable.<br>
<br>
Alternative (or in addition to) ascii - dump which prints usual pretty hex =
dump of content (hexdump -C). This is handy to interactively look at variab=
le content.<br>
<br>
Or, and change name from --type to --format :)<div class=3D"HOEnZb"><div cl=
ass=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</div></div></blockquote></div><br></div>

--001a113ed81812d9f305254e4747--

