Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OQL4q-00052o-2A
	for mharc-grub-devel@gnu.org; Sun, 20 Jun 2010 10:00:48 -0400
Received: from [140.186.70.92] (port=55020 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OQL4n-0004zv-4x
	for grub-devel@gnu.org; Sun, 20 Jun 2010 10:00:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OQL4l-0000xQ-Vd
	for grub-devel@gnu.org; Sun, 20 Jun 2010 10:00:45 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:42701)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OQL4l-0000xM-RY
	for grub-devel@gnu.org; Sun, 20 Jun 2010 10:00:43 -0400
Received: by vws14 with SMTP id 14so420541vws.0
	for <grub-devel@gnu.org>; Sun, 20 Jun 2010 07:00:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=o4dz6y12J2qC0SWYT+GmLqjJnDVgDEZh3/XRB38JjZY=;
	b=X0Bwu08yLgnG9f3ksUNZfcUXzPPo7Vvl64pQHL97IjpJ5PAKdjd7vtnNuMGWfE+xcK
	GyCHAn7bztx2xefK4l2kQXjczmk+2n36e+HZWw+r4IWANkhPpPBXnXQonM5jXpUl0xK1
	suUwUPkfcK4DjQLkkvYXtlExFUnSAOQ0eoSzw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=XeI/hSQsKuEu//tuj9HrgH78jGZvfgOR5vdNh3gr3lYA/iGdIzrD5MEmhcDcjjmQfZ
	B0fpPmlDalsH15cCDzuUStj8VjzM+xOV4QKeS/j4sGV9jZn4RE6NO4Z7BaD+sGSgt0H5
	656bYtDEtVp3KVgx6A1LE6glzZiVSM3pyzOf8=
Received: by 10.220.124.153 with SMTP id u25mr1285083vcr.66.1277042443114; 
	Sun, 20 Jun 2010 07:00:43 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.220.159.148 with HTTP; Sun, 20 Jun 2010 07:00:23 -0700 (PDT)
In-Reply-To: <4c1dde25.137adc0a.3bce.ffffd24eSMTPIN_ADDED@mx.google.com>
References: <4c1dde25.137adc0a.3bce.ffffd24eSMTPIN_ADDED@mx.google.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sun, 20 Jun 2010 19:30:23 +0530
Message-ID: <AANLkTilbbDVN3Ovr2DnOjOEUB599EY0t6YTEtbhvQz9K@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub-devel Digest, Vol 76, Issue 30
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 20 Jun 2010 14:00:46 -0000

Thanks. A blank prefix parameter fixed the problem.

> On the contrary. Now we use the same defaults on all platforms which
> simplifies maintaining and packaging. To get old behaviour add
> -p ""
> to grub-mkimage line

What about this request? Is this feasible?

>> I have one more feature request :-
>>
>> Is it possible to specify which config file should be read by grub
>> instead of a hard-coded grub.cfg ? For example :- If I have a <EFI
>> SYSTEM PARTITION>/efi/grub2/ folder with grub1.efi grub2.efi grub3.efi
>> (each having different set of modules with normal and other basic
>> modules included) etc., and I have grub.cfg grub5.cfg grub4.cfg, I
>> want grub1.efi to use grub.cfg, grub2.efi to use grub5.cfg and
>> grub3.efi to use grub4.cfg (the config file name can be user choice).
>> One efi app should not load any other cfg file even if many cfg files
>> are present in the prefix folder.
>>
>> I noticed an option of embedding a config file in grub-mkimage .
>> Instead of embedding, I just want the generated image to load a
>> different config file with a filename of my choice which can be
>> specified as a parameter in grub-mkimage. Is this possible? This can
>> also be an option for core.img of grub2 BIOS, but this option is more
>> useful for UEFI where multiple grub efi apps can be created.
>>
>> Finally, just a matter of interest, what non-Apple UEFI (2.x spec, not
>> 1.1 spec) systems do you guys use primarily for developing grub2 UEFI?
>> Any Intel Motherboard or some UEFI based laptop (HP Elitebook or Sony
>> Vaio) or USB based Tianocore EDK or EDK2 DUET (the firmware I use)?
>>
>> Regards.

The only place where the config file name is hardcoded to be
"grub.cfg" is (grub2-source)/normal/main.c

config = grub_xasprintf ("%s/grub.cfg", prefix); (line 519)

Can this be made as a grub-mkimage option instead of hardcoding or
even embedding a config file in the generated image. Although it is
possible to replace the filename in the mentioned line and compiled, I
need something that can be defined while creating the grub2 boot image
or the efi app.

Regards

