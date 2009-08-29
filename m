Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MhIxA-0006Lb-Kw
	for mharc-grub-devel@gnu.org; Sat, 29 Aug 2009 04:06:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MhIx8-0006Kt-M8
	for grub-devel@gnu.org; Sat, 29 Aug 2009 04:06:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MhIx3-0006Jj-U1
	for grub-devel@gnu.org; Sat, 29 Aug 2009 04:06:26 -0400
Received: from [199.232.76.173] (port=53233 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MhIx3-0006Jd-Cd
	for grub-devel@gnu.org; Sat, 29 Aug 2009 04:06:21 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:41651)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MhIx2-00042l-Qa
	for grub-devel@gnu.org; Sat, 29 Aug 2009 04:06:21 -0400
Received: by fxm26 with SMTP id 26so2391599fxm.42
	for <grub-devel@gnu.org>; Sat, 29 Aug 2009 01:06:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=hwfx/dvB8HUFNLspoFRg0ScxjIAepSQhdcmWDyI0B24=;
	b=avof7wIfOP6M20RsPeBWtSMtAnyZSTkVOFuLdzJG93LsUPUU80XCs81PFL2LYj3/W5
	IqH3NXUb51RrFQLAhR0RZKHYhMVbCld360/NtuIdZp6UEIh/ZJ+yDYNVzZKniFooxRTR
	Baoi1JNtAbSZ3CzW736VSvLC9lpprUjqpcprA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=v/QcSa0a7rk7cmd10DG08sT6KXXRt+n5c8MjyZWqxtQkqo8sdspj2sTjsdWPUc8hxh
	n/ZwUqodEPiEa6pDujMzLyUnvqtmfx93JA1LIWsxWXlzafVFcV3VJQm7oOsUSx9EY8Na
	Dp8tAa9DAv7vjVeeNcgZ+1QQtK4NBNNNhCZHw=
MIME-Version: 1.0
Received: by 10.204.11.9 with SMTP id r9mr1802112bkr.34.1251533179333; Sat, 29 
	Aug 2009 01:06:19 -0700 (PDT)
In-Reply-To: <ca0f59980908290053v1f9ba93cjbfe779916ad35192@mail.gmail.com>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
	<48f46e890904182151t55ad5e29sd7a280c62574ba40@mail.gmail.com>
	<d7ead6de0904190350k385a507al76d5211fed3db832@mail.gmail.com>
	<48f46e890904190626l78773fdbp17f4ddd18566cdec@mail.gmail.com>
	<d7ead6de0904190714n67079392g4b4e7b085d393f8d@mail.gmail.com>
	<a5d587fb0908281559k56d6d65bsafc1925f2986351c@mail.gmail.com>
	<ca0f59980908282048w768f9224ua805c517d8647152@mail.gmail.com>
	<d7ead6de0908282327x46dd0eb9lab8c641aabf843ab@mail.gmail.com>
	<ca0f59980908290053v1f9ba93cjbfe779916ad35192@mail.gmail.com>
Date: Sat, 29 Aug 2009 10:06:19 +0200
Message-ID: <d7ead6de0908290106t1c207b22ud85b4a0ba9bec9d6@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bless command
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
X-List-Received-Date: Sat, 29 Aug 2009 08:06:27 -0000

> Hi,
>
> After more testing, I believe the booting process works like this:
>
> One important difference between openfirmware and efi is that
> openfirmware stores file path in nvram, while efi stores device path.
> The default boot file for openfirmware is like this:
>
> device:\\+tbxi
>
> Which means the files which +tbxi attribute in the blessed directory.
>
> But efi only store the boot device (uuid), so it needs to use the
> blessed file to boot.
>
> So to distinguish these two situation, we can have too options for bless:
>
> bless [--bootinfo PATH_TO_BOOTX] [[--bootefi PATH_TO_BOOTEFI]
>
> --bootinfo set the blessed directory plus +tbxi, while --bootefi set
> the blessed file, this way we could specify different boot files for
> openfirmware and efi, something like this:
>
> bless --bootinfo /grub.elf --bootefi grub.efi
The --botinfo and --bootefi in this case are independent. I don't see
why it would be stuffed in the same command. What about:
blessefi - change blessed file
blessofw - change blessed directory +tbxi
blessdir - change blessed directory
>
> --
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


