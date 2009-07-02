Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMTyR-0003US-Jv
	for mharc-grub-devel@gnu.org; Thu, 02 Jul 2009 17:37:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMTyP-0003Sr-8n
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:37:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMTyO-0003SM-9q
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:37:40 -0400
Received: from [199.232.76.173] (port=58912 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMTyN-0003SI-TF
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:37:39 -0400
Received: from ey-out-1920.google.com ([74.125.78.146]:29764)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MMTyN-0003Jz-BL
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:37:39 -0400
Received: by ey-out-1920.google.com with SMTP id 3so447976eyh.36
	for <grub-devel@gnu.org>; Thu, 02 Jul 2009 14:37:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=rElnOU2o07cl70Q97VYcL0BcIHyRnIf+lU5QXl35Syg=;
	b=Cc+akxccSEBEon1ikPzEQ54TNITDR40A5I3MnW4KyAUfNE+yKJNVWnKN31Na9dxBG+
	ZgDr/41LjzcfdHwFowUNSn5mIWxcr/6GYYaHrILNiI3vHMbi559ksOTo47vE8h0aKf4z
	M5sGDzZtQP8gMSoG2YDtTkV0C72RObK8IwBtM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Bi1GA3lMX6qlYwnhaQbyNWq+sjf0Z77yjXSdQ0epoYc3WmjTqoLIEh0lBP83VOj7m2
	UJKJvT0fX/E2pL0ecV6wqiPWaff0ybtXPnLoAZI1fczUbuIdglGaAXwg7/YSfIvMjDzc
	Jy9rRfhJf8dt/7+l5GCrEJu0qvQpOrSld0TlQ=
MIME-Version: 1.0
Received: by 10.210.62.3 with SMTP id k3mr1485725eba.83.1246570658464; Thu, 02 
	Jul 2009 14:37:38 -0700 (PDT)
In-Reply-To: <1246569787.20370.46.camel@mj>
References: <ca0f59980907020148l2028fb3fl706fecc7d8d00f4d@mail.gmail.com>
	<1246557074.30158.20.camel@mj>
	<d7ead6de0907021238j487be835wba581fbb2bc626f5@mail.gmail.com>
	<1246569787.20370.46.camel@mj>
Date: Thu, 2 Jul 2009 23:37:38 +0200
Message-ID: <d7ead6de0907021437j491ce131gf27c48d91f12319a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Some ideas about new features of grub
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
X-List-Received-Date: Thu, 02 Jul 2009 21:37:41 -0000

>> > Hard drives and CD-ROMs are usually large and would take a lot of spac=
e
>> > in memory that would need to remain allocated. =A0I think we need a st=
rong
>> > case to start that effort.
>> >
>> Todays RAM is usually big enough. This feature would mainly be used to
>> boot install images and not normal OSes and install image + memory
>> needed for installer usually fits 1GiB. On the other hand small
>> laptops and netbook usualy have no CD. It would also be possible not
>> to store the image in RAM and read it directly from disk if grub's
>> drivers are left in memory one way or another.
>
> I think keeping the whole GRUB in memory for that purpose would be a
> major overkill. =A0I would probably create a file map on the disk (like,
> sectors 0-10 of the file are in sectors 1000-1010 of the disk etc)
blocklists are unreliable, we both know it even if in this case it may
be less grave. Additionally even if you use blocklists you still need
device driver and keeping in memory device driver or device+fs driver
isn't of much difference. I prefer a clean approach whixh would ensure
that if a driver works in grub it will also work while let to provide
services. That's why I proposed double kernel compilation
> and
> leave a simple interrupt handler that would emulate a BIOS disk by using
> that map.
>
> But I don't see it as priority.
>
Neither do I but I want to ensure if someone implements it it will be
in a clean way
>> > I'd rather see an effort to support CD-ROM and other ATAPI devices
>> > without disrupting BIOS access to the hard drives and floppies.
>> You can't have 2 disk drivers operation on same device without taking
>> some risk.
>
> Floppies are not the same device. =A0Yes, there is some risk accessing a
> CD-ROM while BIOS accesses a hard drive on the same controller. =A0But I
> think GRUB would never do it in parallel.
Even so, drive may have some persistent states and I see this as
potentially unreliable
> Floppies can be supported via int 13 even if the ATA module is in use.
> Or we can use int 40 to be extra safe.
>
Is int 40 a hardware interrupt? If so additional advantage of
implementing it would be coreboot support
>> > =A0We also
>> > need AHCI support.
>> >
>> Isn't it already the case?
>
> I don't see it.
>
I guess you need to test it with ata.mod - perhaps it works
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


