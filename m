Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a2JxZ-0007v0-FD
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2015 09:25:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51536)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1a2JxW-0007sL-5p
	for grub-devel@gnu.org; Fri, 27 Nov 2015 09:25:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1a2JxR-0008PD-Ro
	for grub-devel@gnu.org; Fri, 27 Nov 2015 09:25:10 -0500
Received: from mail-yk0-x235.google.com ([2607:f8b0:4002:c07::235]:36068)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1a2JxR-0008Oz-OB
	for grub-devel@gnu.org; Fri, 27 Nov 2015 09:25:05 -0500
Received: by ykdr82 with SMTP id r82so119144887ykd.3
	for <grub-devel@gnu.org>; Fri, 27 Nov 2015 06:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=WXVg5n/U2cCgZxXWshvQB8svMYM5Yp8zJVAwNMUQop0=;
	b=sbW4nf4PBGLQ0DmqzY0XubTknmI1O3S8m9Gv1IXmJuNrtm4P1I1fJYzU7HXdljhOL4
	Yk25atZq1WrrLR1Pk9MD+qnILh4C64rGNmOUd7f0+EDGQuyJzJLXCWny1dtITLFQY+rO
	bmhDzw7TxXstbEee46ziMP9OlRGq9AJfpjAH8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=WXVg5n/U2cCgZxXWshvQB8svMYM5Yp8zJVAwNMUQop0=;
	b=gZvn6/+l0RlFKGJa+ViD/uxx0kIDVrmjGGRJHIUcds3GN9M6cRwtOheE7VQnsUxYgi
	M/Z7hD5Tcb5YStSwtARUcB4fBrXFFWHSgEvmkrHVrpNiaKUfkq12Nrsj81yl13Xrn/Bw
	eyVDNE/NMtmZE+aPieQK3PSpfyhRnlkKUsssIXLYL+MEHW3Q0m+3Fhf+n8djscSg8ivh
	Qk4tT8ERZazeUg1/QD1aBlvC0oAHCZMAEIGz40KoK6kPBXcGcPAzdp5CS+r8aAnqO3ey
	3RdnIHMxzlMbhrf2LZXKYETUK4DwdY16M7e4tMq5CpIGbtTjjY3hoZ8bsxJgi8Tqzp6o
	qClw==
X-Gm-Message-State: ALoCoQnaLoRCeQ7mdnxFiXzbDfGfNG3y93xTrWsJSKzJ8bQrX3TOTVBE0uj8F52Xz7HQ6uc52CDX
MIME-Version: 1.0
X-Received: by 10.129.74.6 with SMTP id x6mr38531448ywa.46.1448634305084; Fri,
	27 Nov 2015 06:25:05 -0800 (PST)
Received: by 10.129.27.14 with HTTP; Fri, 27 Nov 2015 06:25:04 -0800 (PST)
In-Reply-To: <56586384.1030504@gmail.com>
References: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
	<CAKCeAn8DGnLv41=06=mQ7kA0wp=E7_nRWKq9TK7Hf16PB4M_iA@mail.gmail.com>
	<CAA0a8nUtS1TQBPpY2qaRfz3KmrwSFWZJDCWBCu9rAXn424E4oQ@mail.gmail.com>
	<563999B9.7020108@gmail.com>
	<CAKCeAn-6deosYohUDGnwR6JimC7YWhOzFJi=ovyJ=14GJn2QeA@mail.gmail.com>
	<CALrw=nFgzf9Ymbrm2S7LHy2R_2h+xP2X8pibc9CjGZ=VSnd+fw@mail.gmail.com>
	<5643845E.9060204@gmail.com>
	<CALrw=nHa3ZHLeeNd0FzYRAqFDLgD8_R0GQsspTnB-CFHjdDNMQ@mail.gmail.com>
	<CALrw=nE39PP7D1N-E=FceMdKy7K7Z=kfgG2Trcfjg-CQw6DP5A@mail.gmail.com>
	<5646B275.5040707@gmail.com> <56586384.1030504@gmail.com>
Date: Fri, 27 Nov 2015 14:25:04 +0000
Message-ID: <CALrw=nF5-e62xHQq7NByUUNsPi7iv4EqYc=qUF4VCf=4NJd8nw@mail.gmail.com>
Subject: Re: Grub get and set efi variables
From: Ignat Korchagin <ignat@cloudflare.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::235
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
X-List-Received-Date: Fri, 27 Nov 2015 14:25:11 -0000

> I would add:
> * hex. To print and store in hex form
> * utf16. Decode utf16 into utf8. utf16 is a common encoding in EFI land.

hex is already part of the latest proposed patch:
>> +    case EFI_VAR_HEX:

I'm not sure whether utf16 will be useful, as all standard UEFI
variables now are using ASCII for string data.

On Fri, Nov 27, 2015 at 2:07 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 14.11.2015 05:03, Andrei Borzenkov wrote:
>> 13.11.2015 22:42, Ignat Korchagin =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>>>> +static enum efi_var_type
>>>>>> +parse_efi_var_type (const char *type)
>>>>>> +{
>>>>>> +  if (!grub_strncmp (type, "string", sizeof("string")))
>>>>>> +    return EFI_VAR_STRING;
>>>>>> +
>>>>>
>>>>>
>>>>> I think this should be "ascii" or "utf8". "string" is too ambiguous
>>>>> in UEFI
>>>>> environment, it can also mean sequence of UCS-2 characters.
>>>> I'm still not sure how exactly GRUB + UEFI interprets "raw buffers"
>>>> when printing. Maybe, to avoid confusion, it might be better to
>>>> completely remove this option. Basically, you do not want to interpret
>>>> raw buffers as strings. For best compatibility "hex" mode should be
>>>> promoted, I guess. What do you think?
>>> Checked again the UEFI spec. For globally defined variables which are
>>> strings they specify ASCII. So if we leave this option, ascii is the
>>> best name.
>>>
>>
>> What about
>>
>>   - ascii - print ASCII characters verbatim, escape non-ASCII in usual
>> way (similar to "od -c")
>>
>>   - raw - simply put raw variable without any interpretation.
>>
> I would add:
> * hex. To print and store in hex form
> * utf16. Decode utf16 into utf8. utf16 is a common encoding in EFI land.
> I would also skip on raw, at least until we have a real need for it as
> we currently are not equiped to handle raw strings in variable contents,
> including but not limited to \0 being considered a terminator
>> This is better aligned with argument describing output formatting rather
>> than attempting to "type" variable.
>>
>> Alternative (or in addition to) ascii - dump which prints usual pretty
>> hex dump of content (hexdump -C). This is handy to interactively look at
>> variable content.
>>
>> Or, and change name from --type to --format :)
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

