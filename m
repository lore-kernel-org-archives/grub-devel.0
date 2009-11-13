Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8yAq-0007b3-WC
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2009 10:34:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8yAp-0007a1-97
	for grub-devel@gnu.org; Fri, 13 Nov 2009 10:34:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8yAk-0007YK-Kt
	for grub-devel@gnu.org; Fri, 13 Nov 2009 10:34:54 -0500
Received: from [199.232.76.173] (port=49506 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8yAk-0007YC-IT
	for grub-devel@gnu.org; Fri, 13 Nov 2009 10:34:50 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:44997)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shaposhnik@gmail.com>) id 1N8yAk-0004hB-7L
	for grub-devel@gnu.org; Fri, 13 Nov 2009 10:34:50 -0500
Received: by yxe29 with SMTP id 29so3542885yxe.14
	for <grub-devel@gnu.org>; Fri, 13 Nov 2009 07:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=Jd7iRUTtidEAbMEZeg1CK1yhjuZEpcrmdGYILKq6fhc=;
	b=Dskvg9/h6YRVGPisTDTg2xLWzVxy3J5sSsUJKgKHOYiqgngmSKzdrxSWsXENxmLQDB
	ClbuqFmbP5SIxA9H/Txwtr/UlsoCyhCebcY6xl3Q7pjpI2JOl7bzgSTrPH+7EHMHM3Ej
	SGKHw2OBxZeB32i4yJGjrMubLL1qSnX1chSu4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=tMMCWIImJvaKBwlISX22kelaGg6LzcXM1H/RaMrdF8bZXt6OMfVZxzYK+S6OHG3BId
	N5bsSYCL4JuckceA2BQglIoLGPhVop3j5DgQ771t+MKOKo12XZbjiqqUtknLgOlpwpKU
	SjikQMZ7fRWb63Cn1vs+DRTSqJy1ea0pIyLQs=
MIME-Version: 1.0
Sender: shaposhnik@gmail.com
Received: by 10.150.19.21 with SMTP id 21mr8068509ybs.291.1258126488848; Fri, 
	13 Nov 2009 07:34:48 -0800 (PST)
In-Reply-To: <4AFD48DA.2050903@gmail.com>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
	<20091112103856.GA27359@thorin>
	<e763acc10911130008u42bf8c08wb39a5967af34e4ee@mail.gmail.com>
	<4AFD48DA.2050903@gmail.com>
Date: Fri, 13 Nov 2009 07:34:48 -0800
X-Google-Sender-Auth: 6b9ad0fca89c3932
Message-ID: <e763acc10911130734vdf74ce3l2f604ce35e8b842a@mail.gmail.com>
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
X-List-Received-Date: Fri, 13 Nov 2009 15:34:55 -0000

On Fri, Nov 13, 2009 at 3:54 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>> Aha! So the Lua license really is a red herring here..
>>
>>
> We already explained the reasons.

You did. But, unfortunately, your explanation was not entirely correct. Which
is fine, because thanks to Robert I now know the answer that actually
makes perfect sense.

Licensing is thorny issues. It usually helps when it gets explained very, very
precisely.

> Please don't become personal on this.

What would make you say this? I don't think I've made any statements that
could be interpreted like making this matter a personal one.

> Except rescue parsers all parsers
> are implemented the same way and can replace one another. So what do you
> mean by "primary scripting language"?

A scripting language that is actively maintained and used for writing extensions
to GRUB. My original understanding was that Lua would fit this description,
now it seems that it was more like an odd experiment in GRUB trunk.

IOW, at the moment -- if I need to script GRUB my only portable choice would be,
unfortunately, its internal shell. With the current state of things I
can't rely on
Lua always being there for me.

> If what you mean is just one being
> default then no project can make default which suit all usres. It's what
> configuration is for. If you speak about invested efforts then you can't
> force people to spend time on something they don't want (but you can pay
> one of us to do stuff you need).

There's no need to be upset. What I'm after here is a simple statement of fact,
not value judgments. Its ok for GRUB not be interested in Lua. As long
as everybody
is clear on that -- no harm done.

Thanks,
Roman.


