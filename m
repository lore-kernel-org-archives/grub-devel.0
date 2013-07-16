Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Uz5US-0000pv-V7
	for mharc-grub-devel@gnu.org; Tue, 16 Jul 2013 09:40:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49363)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1Uz5UQ-0000m4-LC
	for grub-devel@gnu.org; Tue, 16 Jul 2013 09:40:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1Uz5UP-0006zo-8g
	for grub-devel@gnu.org; Tue, 16 Jul 2013 09:40:26 -0400
Received: from mail-vb0-x22a.google.com ([2607:f8b0:400c:c02::22a]:40492)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1Uz5UP-0006zV-2u
	for grub-devel@gnu.org; Tue, 16 Jul 2013 09:40:25 -0400
Received: by mail-vb0-f42.google.com with SMTP id i3so463608vbh.29
	for <grub-devel@gnu.org>; Tue, 16 Jul 2013 06:40:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=YKKez+wbV6nbwhFyrJ/9I5AVuNcs0gI49Izup4HxWf8=;
	b=O2LqayJ3WggeM41sj9B+SLR/kjCImY2J8UUq7yPjmZIQUsA2x1t8/xs0OIhkK4aioH
	2ge5iz+i7Cp14RThTK2EPku1InmzaT53IOgx9HZ4clWYOeF32WA3oqbOCqEgQWu9c1PW
	AVW1kisXEvrlvhsdCBUVXoA+uvbQhM3gJuj1VRnsdv7jPdGYb2hMzty1flGEqPjaOSuw
	DcNeZWujvw/YFnAu1Pem7kp7jpbiCfSkgOGuwdb6bltWd/7y0WX8CIR937PVf3S2JCRA
	FVkJmj9w1OE9HxuZgKDcfub4e5jeL790Dpni85BbniHPgzRCgXRReQqLcmZrs6zm+cLZ
	GsDQ==
MIME-Version: 1.0
X-Received: by 10.52.31.230 with SMTP id d6mr374248vdi.43.1373982024379; Tue,
	16 Jul 2013 06:40:24 -0700 (PDT)
Received: by 10.220.163.70 with HTTP; Tue, 16 Jul 2013 06:40:24 -0700 (PDT)
In-Reply-To: <51E3CE3E.70009@gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E02E16.5020404@volny.cz>
	<51E10C46.2070605@gmail.com> <51E197FC.7060905@volny.cz>
	<51E1B066.4010800@gmail.com> <51E1C52B.10204@volny.cz>
	<CALUrRGeqT560KmT6-Y_o62-v34Z8M4KM1yD2NgLcZinYP2Qz2g@mail.gmail.com>
	<CALUrRGdZJ8dVCN5mK4QFk0jB13YiUOEaHL6yC0-HFi6mE1-7kg@mail.gmail.com>
	<51E3CE3E.70009@gmail.com>
Date: Tue, 16 Jul 2013 07:40:24 -0600
Message-ID: <CALUrRGddioBmQq7nPwF4UYPMKPr0KWVs-BRMq7pqHc95hJzVaA@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::22a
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
X-List-Received-Date: Tue, 16 Jul 2013 13:40:28 -0000

On 7/15/13, Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =
wrote:
>> And using the grub.elf provided by grub-install, that didn't change a
>> thing, :-)  I still can't use the usb keyboard, :-(
>>
> You need to preload ehci and ohci.

Now I have this:

GRUB_PRELOAD_MODULES=3D"ehci ohci"

which generates in the menu:

insmod ehci
insmod ohci
...

and that doesn't help either.  Am I missing something still?

Thanks,

--=20
Javier.

