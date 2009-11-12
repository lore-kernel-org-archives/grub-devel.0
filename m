Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8Phe-00082v-D6
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 21:46:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8Phd-00082g-9q
	for grub-devel@gnu.org; Wed, 11 Nov 2009 21:46:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8PhY-00082D-Ms
	for grub-devel@gnu.org; Wed, 11 Nov 2009 21:46:28 -0500
Received: from [199.232.76.173] (port=58361 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8PhY-000828-Ja
	for grub-devel@gnu.org; Wed, 11 Nov 2009 21:46:24 -0500
Received: from mail-gx0-f224.google.com ([209.85.217.224]:39433)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shaposhnik@gmail.com>) id 1N8PhY-0003m2-9H
	for grub-devel@gnu.org; Wed, 11 Nov 2009 21:46:24 -0500
Received: by gxk24 with SMTP id 24so3948081gxk.6
	for <grub-devel@gnu.org>; Wed, 11 Nov 2009 18:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=DmV53f4A4ST4q/+XJAbF+ts6YWQL0u4Q3ziNQatgAn4=;
	b=waxCYw13PPsq48ZdR41MkFRNcMbLNQKDigVZlPGNC5cr1PhAGMkIKUdr6JSrh0WNrT
	lazS17bmbxaZjYxsjiK5u8jLW35AfIWJ8VGLABEB4AKbIu9BKaCT6GjfzLzk492x+tDs
	38deRy998mQE0jJaw5glSrc4Gpk3b63hrDy30=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=N9CWBD5PjbXaPw/VmADeRLxoX+fwlYKdo5MGrSjhK894/ZAKV3UZkxJyURJBtNliwW
	8wxcZQ/fv74uLMt/btbjJxms/QcRIlHBpMWtaQ2ZuNI6ovBTTTmhdd4BxKxjLFCtEGZA
	coYX3ga5UMhcOjh7t1gAWVapBbMEaDz+vcxSk=
MIME-Version: 1.0
Sender: shaposhnik@gmail.com
Received: by 10.150.127.18 with SMTP id z18mr4138998ybc.61.1257993983513; Wed, 
	11 Nov 2009 18:46:23 -0800 (PST)
In-Reply-To: <4AFB0840.5000802@gmail.com>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
	<1257936106.2864.5.camel@fz.local>
	<e763acc10911111013s3ce034bfucf3afaecf87a6af1@mail.gmail.com>
	<4AFB0840.5000802@gmail.com>
Date: Wed, 11 Nov 2009 18:46:23 -0800
X-Google-Sender-Auth: 7f92be7cb5a63039
Message-ID: <e763acc10911111846h4b646324y87673c2f4acb6b73@mail.gmail.com>
From: Roman Shaposhnik <roman@shaposhnik.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Roadmap for LUA support in GRUB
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
X-List-Received-Date: Thu, 12 Nov 2009 02:46:29 -0000

Hi!

On Wed, Nov 11, 2009 at 10:53 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>> I'd appreciated knowing non-licensing reasons as well.
>>
> The only other reason was to encourage developpement of sh-like scripting.

Fair enough. Would it be, then, fair to say that Lua was never meant to be
a scripting engine for GRUB, but was more of an oddity?

I was pretty excited when it first made its way into GRUB simply because it is
such a delight to do scripting in. Don't get me wrong, but compared to Lua
sh-like scripting feels like hard labor :-(

>> On the licensing front, though, what was an actual issue there?
>> After all, Lua has a respectable FOSS license and I'm sure there's tons of
>> MIT-licensed software in Debian. What made Lua different?
>>
> GNU isn't Debian. GNU has a very strong copyright policy and for code to
> become GNU it usually has to be copyright-assigned to FSF. It's not the
> case of LUA. So we created grub-extras specifically to hold code which
> is perfectly legal, free and GPLv3-compatible but not suitable for GNU.
> Any distribution which doesn't have anything against code not being
> copyrighted by FSF shouldn't have any reason not to add grub-extras

Got it! This makes perfect sense.

Thanks,
Roman.


