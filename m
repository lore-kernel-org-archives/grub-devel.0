Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDPlr-0004cx-Fv
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2009 16:51:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDPlp-0004cH-9p
	for grub-devel@gnu.org; Wed, 25 Nov 2009 16:51:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDPlk-0004YY-4t
	for grub-devel@gnu.org; Wed, 25 Nov 2009 16:51:28 -0500
Received: from [199.232.76.173] (port=35772 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDPlj-0004YJ-V5
	for grub-devel@gnu.org; Wed, 25 Nov 2009 16:51:24 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:44016)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NDPlj-0004eb-HT
	for grub-devel@gnu.org; Wed, 25 Nov 2009 16:51:23 -0500
Received: by fxm5 with SMTP id 5so177712fxm.8
	for <grub-devel@gnu.org>; Wed, 25 Nov 2009 13:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=Gj7vV+9gwWy6kJYFLKD9plKGbZoUGysqizXYI4CIP1s=;
	b=pm+z/M1F6n3XPr6Bt5uXxN6NbD5MikjVjQUoRiuRx8NAK8PUL3LC8k0B/cOAoP4Za5
	KIA/EwYO/LrXjax35qfNVplvyYXorodDf3xKS14QRPmnHxrgDi6/F1qS7Udg+/sedhEI
	WZKOwNQUgPnAmH9ShDCDflMHCV4Zh3FvZCNNU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=GjtQCQob/Snc6sJs+TDL7XNkhwPM1QcaGBR217rGbAYKWujVS3i7/HFvc1JPLKavs3
	ZQkJbGFs9e6Grzw3py3vbQ1hPlVp/4pOoN9ZB6MAATmYBpUI/9f59pCLHazFTbRmkGoB
	Xq0YqIcOgLDxqc9SgrWuskywf9MJJmDViFcQY=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.139.89 with SMTP id s25mr877976hbs.113.1259185882137; Wed, 
	25 Nov 2009 13:51:22 -0800 (PST)
In-Reply-To: <4B0D6C79.50506@gmail.com>
References: <20091124121027.GA317@thorin> <4B0C3762.9000700@gmail.com> 
	<20091124232059.GA5332@thorin>
	<a5d587fb0911250101s53a34ccbo7d681ab6a74f3248@mail.gmail.com> 
	<4B0D07BB.9060400@gmail.com>
	<a5d587fb0911250312v5683a19bjbfe14535c73d345b@mail.gmail.com> 
	<4B0D16D1.70300@gmail.com>
	<86dc1cfc0911250557i71443457mafb50aaf54cf389d@mail.gmail.com> 
	<a5d587fb0911250804u7e45508y3c0d2725302489a3@mail.gmail.com> 
	<4B0D6C79.50506@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Wed, 25 Nov 2009 22:51:02 +0100
X-Google-Sender-Auth: 3b36690a36403fda
Message-ID: <a5d587fb0911251351xdd31a38y829f1852581a2e6f@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: fonts for gfxmenu, help needed
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Nov 2009 21:51:29 -0000

2009/11/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Michal Suchanek wrote:
>> 2009/11/25 feng shu <tumashu@gmail.com>:
>>
>>> 2009/11/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>>>
>>>> Michal Suchanek wrote:
>>>>
>>
>>
>>>>> Also if worse comes to worst Indic, Arabic or Hebrew can be feasibly
>>>>> written in Latin, Chinese cannot.
>>>>>
>>>>>
>>>> pinyin. I know it's disagreable to read for native speakers, but it's
>>>> similar for Arabic.
>>>>
>>> show grub menu with pinyin? =C2=A0it is very very stupid.
>>>
>>>
> I was mainly trying to say that menu with Russian or Arabic
> transliteration wouldn't make much sense either.
>>
>> I guess most people in Europe simply don't understand that pinyin is
>> unreadable.
>>
> You're right I don't understand it. So please enlighten me. According to
> wikipedia pinyin is used for teaching Chinese language in school, and
> pinyin is a major input method used. Pinyin when used with all
> diacritics represents the words as they would be spoken aloud and yet
> you say that it's completely unreadable even by Mandarin speakers. I
> understand that a speaker of Cantonese or w=C7=94 wouldn't be able to
> understand it because pronunciation is different but why is it the case
> for Mandarin speaker too?

Yes, if you are non-Chinese you would probably learn pinyin and it
indeed records the pronunciation. However, it is not necessary to
learn pinyin to read Chinese so I suspect Chinese would not learn
Mandarin and pinyin just to learn how to write.

It is also feasible to use a PC without knowing pinyin. Writing may be
difficult then but not everybody needs to write and alternate input
methods exist.

Pinyin is not readable because it conveys less information than the
Chinese character would. Many words are pronounced the same and would
have the same pinyin representation but would be written with a
distinct Chinese character.

In spoken Chinese you have to ensure enough context for the word to be
understood (either use reasonably long non-ambiguous sentence or use
previous conversation as context). In writing one or few characters
are often enough to convey a distinct meaning regardless of context
(ie in a menu entry).

> Another question: do you think vertical (top-to-bottom instead of
> left-to-right) menu themes would be useful for Chinese and Japanese
> computers?

I think they would be nice to have but not terribly useful.

It is completely feasible to read and write CJK in LTR order, and most
computer software uses that order for simplicity.
Many magazines seem to be typeset that way as well so this is not
limited to computers.

Thanks

Michal


