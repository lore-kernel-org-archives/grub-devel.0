Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O0uHI-0002eH-WC
	for mharc-grub-devel@gnu.org; Sun, 11 Apr 2010 06:20:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O0uHG-0002dD-VJ
	for grub-devel@gnu.org; Sun, 11 Apr 2010 06:20:31 -0400
Received: from [140.186.70.92] (port=37688 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O0uHF-0002cF-Dh
	for grub-devel@gnu.org; Sun, 11 Apr 2010 06:20:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1O0uHD-0006kW-Be
	for grub-devel@gnu.org; Sun, 11 Apr 2010 06:20:29 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:55174)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1O0uHC-0006k8-2m
	for grub-devel@gnu.org; Sun, 11 Apr 2010 06:20:26 -0400
Received: by fg-out-1718.google.com with SMTP id l26so191004fgb.12
	for <grub-devel@gnu.org>; Sun, 11 Apr 2010 03:20:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:received:message-id
	:subject:to:content-type:content-transfer-encoding;
	bh=xUQr4b0LriSCe24Wu9Y2a4fWs4BqZiQKAzGgiH7oS3Y=;
	b=QUPJcBL4cuDtdE8Sgxfnzi+mxlz379ukKw1Q6hzVFD61cDrzrsRlfmQL0KpREe+JlT
	muoX71iE/n/Yl5xmqBOFBpodMiBQJJPN+Qnxha/Y5e31ehe27IB+rGPKKmLIeZiDUiJo
	oaGeCHKKXAG7yIjpWN3JJw1Wl2jRLGEjwhLUI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=b5/oW8nPmtNQrsx8El90Q6fhoFx/NY0vZcutlMdj43Yl0dTJJ5UX9pLQsskxxPlXKz
	3QJEIbBsLBKAHvhLwFi/s9NXxJr1FixG+dBFvOquM1lzDSiqpt0EgIlZwjYPrdr8xXoW
	Ao6nlqMqbJPmMgLv3WDkPi+vw4rD3anhVQHy8=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.182.198 with HTTP; Sun, 11 Apr 2010 03:20:04 -0700 (PDT)
In-Reply-To: <20100409125638.7fd2bd84@svelte>
References: <1267019540.8797.9.camel@EK> <4BB65231.10205@gmail.com> 
	<1270446606.2581.41.camel@EK> <4BBF69BF.1060105@gmail.com> 
	<20100409125638.7fd2bd84@svelte>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Sun, 11 Apr 2010 12:20:04 +0200
X-Google-Sender-Auth: 70e4fa9966aa038d
Received: by 10.239.190.75 with SMTP id w11mr218868hbh.205.1270981224102; Sun, 
	11 Apr 2010 03:20:24 -0700 (PDT)
Message-ID: <h2la5d587fb1004110320h75dfeb1dj27b1aeae9eab2bb5@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Font antialiasing v2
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
X-List-Received-Date: Sun, 11 Apr 2010 10:20:31 -0000

2010/4/9 Colin D Bennett <colin@gibibit.com>:
> On Fri, 09 Apr 2010 19:54:07 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:
>
>> Evgeny Kolesnikov wrote:
>> > On Fri, 2010-04-02 at 22:23 +0200, Vladimir '=CF=86-coder/phcoder'
>> > Serbinenko wrote:
>> >
>> >> +#define FONT_FORMAT_STORAGE_PACK_MASK 0x0F
>> >> +#define FONT_FORMAT_STORAGE_PACKED 1
>> >> +#define FONT_FORMAT_STORAGE_DEPTH_MASK 0xF0
>> >> +#define FONT_FORMAT_STORAGE_1BIT 0
>> >> +#define FONT_FORMAT_STORAGE_8BIT_GRAY 32
>> >> Using entire byte for this is quite a waste. It's better to use 2
>> >> or 3 last bit as STORAGE_FORMAT
>> >
>> > This byte is already wasted with packed/unpacked bit.
>> > 3 bits actually, others as reserved. And I used reserved ones.
>> > See http://grub.gibibit.com/New_font_format (PFF2 spec, CHIX, item
>> > 2).
>> >
>> >
>> Well "current" doesn't mean "best possible". I want to know motivation
>> behind this packed/unpacked bit.
>
> Certainly I don't claim that PFF2 is the best possible. =C2=A0It was just=
 a
> first attempt that should be adapted and improved.
>
> Having storage flags for each character may or may not be helpful (we
> could easily require entire fonts to be either compressed or
> uncompressed), but that is just how it was initially specified.
>
> I will explain below the motivation behind the idea of "compressed
> character blocks".
>
>> Mixing compression and font engine will make the code more complex and
>> bug prone. It's better to put compression layer below the font and
>> make font subsystem unaware of it. The only exception is if
>> compression takes advantage of knowing font structures.
>
> My aim was to make it more practical to have full Unicode fonts of a
> decent size. =C2=A0Compressing the font would greatly decrease the disk
> space required, but if the entire font file was compressed using, for
> instance, GZip, then (generally speaking) the entire file would
> have to be decompressed to use the font. =C2=A0This would probably make i=
t
> far too slow to display the GRUB menu when a few fonts were loaded.
>
> In my thoughts on font compression, there are a couple of opposing
> factors:
>
> - Compressing too little data produces poorer compression since there
> is less redundancy to eliminate. =C2=A0Consider the extreme case of
> compressing each glyph by itself with GZip.
>
> - Compressing too much data means that more time is spent
> decompressing glyphs at runtime that will not be used (in general, a
> small fraction a Unicode font would be used at once in GRUB). =C2=A0Consi=
der
> the extreme case of compressing the entire font as a single unit with
> GZip.
>
> By compressing blocks of characters, where each block contains a number
> of characters that represents a compromise between too little data for
> good compression on disk and too much data for wasted time decompressing
> unused glyphs, good compression and good runtime performance can be
> attained.

Isn't gzip already compressed in fixed sized blocks?

I mean what you want is gzip random block access rather than stream
access, and it's been already done, at least in Linux cloop.

It is also general enough that it could be used for other files, not
only fonts and can work separate of the font system.

Thanks

Michal


