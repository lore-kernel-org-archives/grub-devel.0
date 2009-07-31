Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWncJ-0003w3-5r
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 04:37:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWncH-0003vl-BG
	for grub-devel@gnu.org; Fri, 31 Jul 2009 04:37:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWncB-0003vY-Tu
	for grub-devel@gnu.org; Fri, 31 Jul 2009 04:37:28 -0400
Received: from [199.232.76.173] (port=59567 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWncB-0003vV-Mi
	for grub-devel@gnu.org; Fri, 31 Jul 2009 04:37:23 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:53712)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <yannick.battail@gmail.com>) id 1MWncB-0004KX-4z
	for grub-devel@gnu.org; Fri, 31 Jul 2009 04:37:23 -0400
Received: by fxm26 with SMTP id 26so127037fxm.42
	for <grub-devel@gnu.org>; Fri, 31 Jul 2009 01:37:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=HwLlHPymDTQxTjO259B647pXEYdTU5ta0QuEm+mjlv0=;
	b=J6jkH58KPOOhOZ1h9W77R1VwEVTMcktIC72VE+eo78/ATyaT4R1/J20qabkQhxUXOJ
	LxEtlc4uABZ/4PMxFXS3OM2bGgd7FaT/XuBLrp4T1bmzne/E2NBzp/OT6I/LUbSiQ7jn
	sFh0KihcJS14Qh0zalIuqxzCuUQBdaaJ2E9no=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=DeBq6oU+yUij8TI2uAPkQnXW4gHS9Idb42YgrcS+VhFSmx4QRklwDBe6xYf+L72czD
	RXkCfHFO2lHlwuRJqD+nyKicogfrBQTSxiL0lyPY5/d9g9/JC+RO0TDDvazmwduVWwOK
	4NDEYmngTGXGKKrtF9TxFE5t/SxrX0dGN0xJI=
MIME-Version: 1.0
Received: by 10.204.62.68 with SMTP id w4mr28617bkh.122.1249029440780; Fri, 31 
	Jul 2009 01:37:20 -0700 (PDT)
In-Reply-To: <4a72a4e8.a353f10a.36ee.ffffd7c8SMTPIN_ADDED@mx.google.com>
References: <4a72a4e8.a353f10a.36ee.ffffd7c8SMTPIN_ADDED@mx.google.com>
Date: Fri, 31 Jul 2009 10:37:20 +0200
Message-ID: <275d99b10907310137t3ca4bed2j6a149005fff75e34@mail.gmail.com>
From: Battail Yannick <yannick.battail@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub-devel Digest, Vol 65, Issue 108
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 31 Jul 2009 08:37:29 -0000

> Am Donnerstag, den 30.07.2009, 11:45 -0400 schrieb Pavel Roskin:
>> On Thu, 2009-07-30 at 15:05 +0200, adrian15 wrote:
>> > Felix Zielcke escribi=C4=82=C5=82:
>> > > I think the currently under development part can be now removed.
>> > > Or would it be better to wait for the 1.97 release? (which hopefully
>> > > comes before December)
>> > That would be nice because Debian freezes at December.
>>
>> I don't see anything wrong with being "under development". =C2=A0I hope =
that
>> GRUB 2 will be under development even after the 1.97. =C2=A0I don't see =
how
>> Debian can have any problem with that.
>>
>
> Well to me it just sounds that isn't at all usable for an average user
> and not that it's actively developed.
> IIRC Colin Watson from the debian-installer team even told me this when
> I asked first about changing the grub2 instead of grub-legacy template
> in grub-installer. That says still that grub2 is experimental software.
> But okay if we want to keep it and d-i team refuses to change that just
> because of that part in the grub2 website, then I just accept that.
>

We should say that version 1.97 is stable and version 1.98 is in developmen=
t.

Why GRUB two is in version one dot ninety seven not version two dot ... ?


