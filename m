Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V3DAY-0005B2-OU
	for mharc-grub-devel@gnu.org; Sat, 27 Jul 2013 18:40:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59991)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V3DAW-0005Aw-Bw
	for grub-devel@gnu.org; Sat, 27 Jul 2013 18:40:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V3DAU-0002Wc-60
	for grub-devel@gnu.org; Sat, 27 Jul 2013 18:40:56 -0400
Received: from mail-vb0-x230.google.com ([2607:f8b0:400c:c02::230]:43664)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V3DAU-0002WP-1l
	for grub-devel@gnu.org; Sat, 27 Jul 2013 18:40:54 -0400
Received: by mail-vb0-f48.google.com with SMTP id w15so2003951vbf.21
	for <grub-devel@gnu.org>; Sat, 27 Jul 2013 15:40:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=SyJjp7LDIPXGjLMEoXmMnm2s39ZQl85UFwWMi06wqjo=;
	b=BK6viftEE1qOY44hhdwlngNnpIbVrIAKeBVM9iXzzvcnBurELdSDUXtuXcrMbL5GsF
	dO3wmTTk5mMcSDBzwAHPrFDdUSJpG7FWzEW2ldGUmiSz1cjYWSQjkjsKtIFZ+3RulzIY
	xqTgujHYrtD8T/DIJy7fRR57nZgR1WeAPFAoQPhRHtFYsCR/wdFq3esgDdQXgKw4v8KL
	LwQyYspj4YgM4w5PdTedyjFwyIgiiaVhkSnQ87YEohVaZyJiiFva94dHt6c/UXCo5tzS
	WtICcYz83k22jLLdvFsAQ0l6RmACPKvrunygTOg7fgOsQvUP+/YLb1Ct10/q1SY3u1/X
	nUSg==
MIME-Version: 1.0
X-Received: by 10.52.22.4 with SMTP id z4mr8084554vde.115.1374964853344; Sat,
	27 Jul 2013 15:40:53 -0700 (PDT)
Received: by 10.220.163.70 with HTTP; Sat, 27 Jul 2013 15:40:53 -0700 (PDT)
In-Reply-To: <51F2AE5E.5070700@gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E45E19.6080401@volny.cz>
	<51E59E32.4080608@volny.cz> <51E59EFE.6080301@volny.cz>
	<51E81366.10804@volny.cz>
	<CALUrRGcBdVTyi6Ppo2sOsE8kCAVCNiHNABqrS5SewBqr6uTBBg@mail.gmail.com>
	<51EB078D.3070303@volny.cz>
	<CALUrRGeeL2VCjZW+oPBjA3KKzoBHp2LKNpm55rxOU-y2tfDG4Q@mail.gmail.com>
	<51EBFE3F.2020509@volny.cz>
	<CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>
	<754db81ef5b348866aa9285809d3889d@mail.volny.cz>
	<51F2960A.6030805@volny.cz>
	<CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>
	<51F2AE5E.5070700@gmail.com>
Date: Sat, 27 Jul 2013 16:40:53 -0600
Message-ID: <CALUrRGchN_chd5L_A0BVHyZ7e3LJ0gv7tqry0q8yFeKffZVyDQ@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::230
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
X-List-Received-Date: Sat, 27 Jul 2013 22:40:57 -0000

> On Fri, Jul 26, 2013 at 11:14 AM, Vladimir '=CF=86-coder/phcoder' Serbine=
nko <phcoder@gmail.com> wrote:
>> On 26.07.2013 18:59, Javier Vasquez wrote:
>> ...
>> Hmm, I can access one laptop with 9 pins RS-232 port.  The mini-pc is
>> a 3 pins serial port.  I don't currently have a way to connect them.
>>
>> I'll have to buy a some cable/converter...
>>
> Cable is shipped with fuloong. It's straight passive cable to RS-232.

Thanks for that...  I just found it (took me a while, since I totally
forgot about it)...

I still need to buy a male to female adapter, and/or a serial to usb
converter.  The laptop has a male port, and the lemote cable has a
RS-232 male port also, :-(  Perhaps those are easier to find...

Thanks,

--=20
Javier.

