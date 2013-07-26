Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V2lNC-0001uX-VD
	for mharc-grub-devel@gnu.org; Fri, 26 Jul 2013 13:00:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54305)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V2lNA-0001rb-06
	for grub-devel@gnu.org; Fri, 26 Jul 2013 13:00:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V2lN0-0002Js-Cd
	for grub-devel@gnu.org; Fri, 26 Jul 2013 13:00:07 -0400
Received: from mail-ve0-x236.google.com ([2607:f8b0:400c:c01::236]:62284)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V2lN0-0002Jk-2w
	for grub-devel@gnu.org; Fri, 26 Jul 2013 12:59:58 -0400
Received: by mail-ve0-f182.google.com with SMTP id m1so1020704ves.41
	for <grub-devel@gnu.org>; Fri, 26 Jul 2013 09:59:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=MFzPVzKigB7lXfwHloUFCQIS8WbuhBExHzIOgP8KPm4=;
	b=Sx75lP89VPHV8stKVkQ3Rp/vBB9kclu/gABRVfiYoCd2OcHCXlBKnlNn6GqAEMQydF
	mqbjgLUlGBM+rF2eHp0tWfLQHIl4cOwC7scQYwtIhwtdvtrCnP+o+ReOEAFHLa0KS5e+
	3DngazA46TpO12PcNX5tbq0kewm55ZB2JGXmLjePWEMi3ZREd7LQ5ZnIQP/W7Ibli3DB
	B/0xXH5IXniDHz2nNdcRFJMFzmGHGjip8ty6C6WfypxEpQI5IWM56a1Q0FA7MUvz36XZ
	8Q/c5AyDRBlmU+kDGkO7KKPBMgyG2RwymZKm7v4EhvLB6im1FZV1H/6pV/Y6bjZvfs3i
	Klzg==
MIME-Version: 1.0
X-Received: by 10.52.227.69 with SMTP id ry5mr6523697vdc.83.1374857997011;
	Fri, 26 Jul 2013 09:59:57 -0700 (PDT)
Received: by 10.220.163.70 with HTTP; Fri, 26 Jul 2013 09:59:56 -0700 (PDT)
In-Reply-To: <51F2960A.6030805@volny.cz>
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
Date: Fri, 26 Jul 2013 10:59:56 -0600
Message-ID: <CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::236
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
X-List-Received-Date: Fri, 26 Jul 2013 17:00:09 -0000

On Fri, Jul 26, 2013 at 9:30 AM, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote=
:
> Hi Javier,
>
> probably last chance to find the reason of Your GRUB USB keyboard trouble=
 is
> the debugging.
>
> I don't know how much debugging experience do You have, so there is short
> "manual" what You need to have/to do:

Hmm, I can access one laptop with 9 pins RS-232 port.  The mini-pc is
a 3 pins serial port.  I don't currently have a way to connect them.

I'll have to buy a some cable/converter...

And I'm not experienced debugging through serial interfaces, but I can
try to learn, :-)

I'll let you know when having such a cable/converter...

Thanks,

Javier.

