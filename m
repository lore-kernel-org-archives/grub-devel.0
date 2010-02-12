Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NfrdM-0004RE-OG
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2010 04:16:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NfrdL-0004QX-3K
	for grub-devel@gnu.org; Fri, 12 Feb 2010 04:16:19 -0500
Received: from [140.186.70.92] (port=49227 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NfrdK-0004Q6-8y
	for grub-devel@gnu.org; Fri, 12 Feb 2010 04:16:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NfrdJ-0000GC-Fn
	for grub-devel@gnu.org; Fri, 12 Feb 2010 04:16:18 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:59780)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NfrdJ-0000Fz-Aa
	for grub-devel@gnu.org; Fri, 12 Feb 2010 04:16:17 -0500
Received: by fxm7 with SMTP id 7so2325714fxm.8
	for <grub-devel@gnu.org>; Fri, 12 Feb 2010 01:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=+Rud47y3r+GjZqud20K128YBbffloXF6YcYV8rxBy1c=;
	b=jh5/i7AKVYRK7LjGeEfDR/Yzw6WzoWp5jGmJOovmGKGC/p1N3yG9AyhXLWhbyBRISX
	6NRX2uOZ2HkzleNTrqtXRUXRN3raOxWUnvX6lLxKNG5Go6G3yJXwFyLlRZuwQXtlpZuC
	KPIAApfPPPEP3kC6DkMLXUinSbQ5Ub0dWsCTo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=dc7cDH5qe9a9r5MOWi6PAWmWTbh3bBgpzdakXvIQRVfGeaw6EgIlJvlufej4mslpOC
	L56xgJEevFWtvf/vW8M3A/8lkDnDATHw0aFM4PNTYqxvCP1AO6ceuOeCzN8m1W1B12HJ
	Y/n1IASJ/LKskld/2WfWGYK2l+EntQUp40J98=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.184.82 with SMTP id x18mr114773hbg.67.1265966176443; Fri, 
	12 Feb 2010 01:16:16 -0800 (PST)
In-Reply-To: <4B750134.4090203@gmail.com>
References: <dd80fa511001210519t1a866220v7eb909868ae0cda7@mail.gmail.com> 
	<4B585690.8090602@gmail.com> <1264160815.29881.61.camel@EK> 
	<4B5EB1A5.5040200@gmail.com> <1264500247.3195.22.camel@EK> 
	<a5d587fb1002110530h377d8de7sab7ec1b22de07be4@mail.gmail.com> 
	<1265958489.2292.33.camel@EK> <4B750134.4090203@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Fri, 12 Feb 2010 10:15:56 +0100
X-Google-Sender-Auth: 442d9b2d2774342a
Message-ID: <a5d587fb1002120115k6e4e2f8cmffffc51121b3df53@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Antialiased fonts patch.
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
X-List-Received-Date: Fri, 12 Feb 2010 09:16:19 -0000

On 12 February 2010 08:20, Bruce Dubbs <bruce.dubbs@gmail.com> wrote:
> Evgeny Kolesnikov wrote:
>
>> If we really care about speed we should use 1-bit fonts. Nothing can be
>> faster. And 1-bit fonts will stay here.
>>
>> But if we care about eye-candy view, we should not throw away any bits
>> from FT library result. This will not be fast enough to replace 1-bit
>> fonts, and it will differ from other desktop apps. So, what the profit?

I personally don't want antialiasing to make grub pixel equivalent of
desktop applications but to get usable fonts at sizes different from
16px (or whatever unifont uses as it's the only fairly complete bitmap
font we have).

It turns out that rendering TrueType fonts into 1bit bitmaps yields
glyphs that are ugly and in some cases quite unreadable. If 4bit
bitmap improves this situation enough that we can get fonts of
different sizes that don't cause people run away in horror then 4bits
are good enough for me.

>>
>> You also may concern about font size itsef (15-30 Mb for sub-pixel AA),
>> but who really care about it when 1 Tb HDD costs less than 100$? Also we
>> can gzip entire font file later if it will really be the problem.
>
> Actually I don't understand why AA fonts are needed for a screen that mos=
t
> users will look at for about 3 seconds to select their OS and boot.
>
> I suspect most distros will set up grub to skip the GRUB screen completel=
y.
>
> Is the effort worth the cost? =C2=A0I suppose doing it 'because you can' =
or
> because someone is 'scratching and itch' is OK, but I don't think it shou=
ld
> be a major consideration.
>

There are two reasons. First you cannot make a stylish boot screen
with only single bitmap font. With grub legacy it turned out that some
people would care enough that they would fork the bootloader just to
get that so it is better if we can provide the feature in the main.

The other reason is that in some cases you will see the grub menu for
more than a few seconds. Some installation/live CDs would need to
provide help texts and option selections before the system boots
because selecting some options is vital for the system to booting at
all on some hardware.

Thanks

Michal


