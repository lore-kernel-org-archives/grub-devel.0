Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VHU0L-0008WT-62
	for mharc-grub-devel@gnu.org; Thu, 05 Sep 2013 03:29:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50350)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VHU0G-0008WN-50
	for grub-devel@gnu.org; Thu, 05 Sep 2013 03:29:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VHU0B-0001iq-MC
	for grub-devel@gnu.org; Thu, 05 Sep 2013 03:29:20 -0400
Received: from mail-ve0-x22a.google.com ([2607:f8b0:400c:c01::22a]:45523)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VHU0B-0001il-Fr
	for grub-devel@gnu.org; Thu, 05 Sep 2013 03:29:15 -0400
Received: by mail-ve0-f170.google.com with SMTP id c14so230825vea.15
	for <grub-devel@gnu.org>; Thu, 05 Sep 2013 00:29:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type:content-transfer-encoding;
	bh=1UrQgu0X01Kh/kjjWCKD8L4V12xq99z3HnQYv8jp5jk=;
	b=L0ZVBe2405jgsZf+bdy12oB04cVr1OMXBq8kgk3jnICzUOFhE2UpE8ciz86cuxx7kV
	HYJYaQVUNeN+MdcHH7Nnu8FnCkreBfHT8Wwnzye9B1QR84o0N+ifyre/18ereUi/W4dB
	o+WzVVHub7N4kx6mSzj1g1AjIiEOTxPLy0McM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=1UrQgu0X01Kh/kjjWCKD8L4V12xq99z3HnQYv8jp5jk=;
	b=jPaDimn0qXT1abwGYpjmp8kEpWZFe301FDHmKBCdGqpVwgdwv8SjyTbq+pkyvfiO+h
	MLrWKdKRLLDAxvj7e0HssBIbrMvXNOYqV1WC+bFBn8tDBzI4/2cQCFAWGTFkXLHlGK2w
	RcUAjainDO/KsMii4zu9CsJpalE2uUsxs2DoGjqeCncebxe4kciydhjNv5IK58QSFVON
	xmJYBaJzA1dCqLv1iR1eJZTJG2dwrHvSrpVxeTnXJUAaoftOem118DDhT/eqBI+vHXzP
	QhaP7cyew9xvWBFTl+A3joWvvHHKtwpLuszgJQYvZ8E6zA/UqQYIoyb+anDbK7mBHwga
	QxCA==
X-Gm-Message-State: ALoCoQmqzOThBvlzyRrJX2v8oag40GxaUQOLKNpCAek92TBofsJZ8ifEgNKjyRzhbJT8bQAeTFT6
MIME-Version: 1.0
X-Received: by 10.52.35.171 with SMTP id i11mr1445709vdj.4.1378366153589; Thu,
	05 Sep 2013 00:29:13 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.220.76.68 with HTTP; Thu, 5 Sep 2013 00:29:13 -0700 (PDT)
X-Originating-IP: [94.123.98.65]
In-Reply-To: <20130831084258.62e9f493@opensuse.site>
References: <CAPSTsksNaYcSDPCkz0NoyjgJu784oLBz0bduzo4MH-AMK4pNQA@mail.gmail.com>
	<20130831084258.62e9f493@opensuse.site>
Date: Thu, 5 Sep 2013 10:29:13 +0300
X-Google-Sender-Auth: J-CoC6p1LV7D7F9Hm__I6cRI5ns
Message-ID: <CAPSTskuF2_czCuC-dff27UjUueT9ZRPuywELPNqt3cnL+DGVdg@mail.gmail.com>
Subject: Re: grub2 boot freedos kernel.sys
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::22a
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 05 Sep 2013 07:29:24 -0000

After giving some further thought to this concept, I am now of the
opinion that it might be a bad idea. The reason is, the USB connection
might get closed-out during the flash by the BIOS, whereas when loaded
into RAM (as ramdisk) there is no chance of the BIOS closing off the
connection.
So flashing the bios from dos-booted USB drive is probably risky.
Thanks and regards.

On Sat, Aug 31, 2013 at 7:42 AM, Andrey Borzenkov <arvidjaar@gmail.com> wro=
te:
> =D0=92 Wed, 28 Aug 2013 12:04:31 +0300
> Beeblebrox <zaphod@berentweb.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> I would like to know if the following is possible:
>>
>> * USB thumb drive has grub-1.98 on hd(0,1) gpt layout (boot-bios is hd0,=
2)
>> * hd(0,1)/boot/freedos has files
>> autoexec.bat, command.com, config.sys, kernel.sys, sys.com
>> Un-tarred from freedos FDOEM.144 and copied into folder
>> * Boot into USB drive's grub2 boot menu and try to boot freedos by:
>> menuentry "DOS kernel" {
>>    root=3DUUID=3D8D40-EC8D
>>    chainloader --ebx=3D0x0180 (hd0,1)/boot/freedos/kernel.sys
>>    boot  }
>> gives err msg: "wrong signature". Probably expected, since files being
>> booted are for a "virtual floppy", but I also tried it with the files fr=
om
>> ke386f32 .zip as well.
>>
>> Q: Is what I'm trying to do possible?
>> I don't want to boot into a ram-limited 1.44 or 2.88 virtual floppy. My
>> purpose for this is to be able to make mobo BIOS-updates (place BIOS
>> dosflash.exe + bios.rom files on USB drive, boot into grub2 -> chainload=
 to
>> dos, mount thumbdrive in dos to make files visible, run dosflash.exe)
>>
>
> If I understand correctly what you are trying to do, the following
> should work:
>
> http://sourceforge.net/apps/mediawiki/freedos/index.php?title=3DUSB
>
> It describes how to create bootable FreeDOS USB stick using grub
> legacy which should be trivially extrapolated to grub2.
>
>> I asked this question on the freedos mail list, but they could not help
>> much because of insufficient grub2 expertise. The feasibility of the
>> concept is described here:
>> http://www.novell.com/coolsolutions/feature/3612.html
>> I would appreciate some help on how to get this done, or if someone has
>> ideas on how to flash the BIOS using the grub2 menu, that would also wor=
k.
>> Regards.
>

