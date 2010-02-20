Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nir5u-0002v7-K7
	for mharc-grub-devel@gnu.org; Sat, 20 Feb 2010 10:18:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nir5t-0002uX-9l
	for grub-devel@gnu.org; Sat, 20 Feb 2010 10:18:09 -0500
Received: from [140.186.70.92] (port=53367 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nir5s-0002u9-B0
	for grub-devel@gnu.org; Sat, 20 Feb 2010 10:18:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1Nir5r-0001Lr-9K
	for grub-devel@gnu.org; Sat, 20 Feb 2010 10:18:08 -0500
Received: from fg-out-1718.google.com ([72.14.220.157]:36225)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1Nir5r-0001Ld-2G
	for grub-devel@gnu.org; Sat, 20 Feb 2010 10:18:07 -0500
Received: by fg-out-1718.google.com with SMTP id l26so151984fgb.12
	for <grub-devel@gnu.org>; Sat, 20 Feb 2010 07:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=/mQI8FHr21vhciWy2qMgXhgY7f+/4egzeC6fPZonDLs=;
	b=jOVyhvIuh9zykbak7WaQ54u7PBS//Zxg3He1ITpwBZ87Bh/1aSBgrT73jdIawXYvHk
	F50ELKYdylHmOYoWps2xGV8IEj5F9fR7eJEeU52/DlZP9Eo8C5nc3bPZtdx0lKz7QxxN
	+EcslDrJF+ss7ACb5R5Yk4riMKsEJ/mLckq20=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BIrkMnxm1KWzwWKhfeVSR3Uj5oDCTypspqfpg2kds7imvOp55lb/nKRuBQPzEcs0pH
	ibZUjnhW9x/FV1CceVbEVaak57fkNm5tYBn3mp9Wiaf7MwXutsOK6Nx2tsihp+9DMbo9
	+JZ39VORRgNiaUABb/MtoaWZUOu/aKBJxiRnM=
MIME-Version: 1.0
Received: by 10.239.189.137 with SMTP id t9mr1390354hbh.176.1266679085716; 
	Sat, 20 Feb 2010 07:18:05 -0800 (PST)
In-Reply-To: <4B7FBA9D.7020202@gmail.com>
References: <fecbf8581002180224id69f632h25de19c656c4f8e0@mail.gmail.com>
	<4B7FBA9D.7020202@gmail.com>
Date: Sat, 20 Feb 2010 09:18:05 -0600
Message-ID: <2e59e6971002200718h2b7741c2l1b2ecb2992aab23c@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Lead-up message 'Welcome to GRUB!' inverted text printed
	lowlevel via BIOS ?!?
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
X-List-Received-Date: Sat, 20 Feb 2010 15:18:09 -0000

2010/2/20 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Robo L wrote:
>>
>> I mean, that Grub print via lowlevel printig (int 0x10) with
>> proprietary string data.
> It's true that most BIOSes are proprietary and we're against non-free
> firmware. Unfortunately, however, most motherboards around aren't
> supported by any free firmware so we have to cope with what we have. We

How is any of this relevant to the OP's question?  I think it is,
somewhat, but you haven't made the connection.

Also, the OP doesn't appear to be looking for a better way to print
the welcome message, or to understand why the welcome message is
printing via int 0x10, but actually to remove the welcome message.

About the only legitimate case I can think of is if the BIOS is
redirecting output to a serial port and the presence of a welcome
message confuses an automated system on the other end of the serial
link that isn't expecting it.


> encourage you to use motherboards with free firmware. I'm aware of 3
> categories of such:
> 1) Coreboot has made a great job in freeing x86-based mobos. You can
> consult their list here: http://www.coreboot.org/Supported_Motherboards
> 2) Touchbook by always innovating
> http://alwaysinnovating.com/home/index.htm claims to use U-Boot and
> supply the complete sources. I haven't checked this claim however
> 3) Yeeloong by Lemote http://www.lemote.com/english/yeeloong.html. It
> uses PMON, soon GRUB will work as firmware on it too (big parts are done)
> On BIOS grub uses its interrupts by default because this interface
> usually supports the hardware user has and on coreimg stage it allows to
> shave off few bytes. However we move to using our own drivers since
> firmware interface is often buggy and/or incomplete.
>>
>> Please can You tell me what is a reason? How is a solution? Is it a
>> correct by the licence?
> GRUB doesn't link with BIOS
>>
>> Many thanks
>>
>> Robo
>>
>> --
>> -----------------------------------------
>> E=3Dmc2
>> ------------------------------------------------------------------------
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


