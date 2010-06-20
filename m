Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OQMT8-00031A-Fk
	for mharc-grub-devel@gnu.org; Sun, 20 Jun 2010 11:29:58 -0400
Received: from [140.186.70.92] (port=40001 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OQMSi-0002yl-It
	for grub-devel@gnu.org; Sun, 20 Jun 2010 11:29:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OQMSJ-0002LU-Eu
	for grub-devel@gnu.org; Sun, 20 Jun 2010 11:29:08 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:55137)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OQMSJ-0002LK-B2
	for grub-devel@gnu.org; Sun, 20 Jun 2010 11:29:07 -0400
Received: by vws14 with SMTP id 14so486973vws.0
	for <grub-devel@gnu.org>; Sun, 20 Jun 2010 08:29:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=xpbNHxt795ZOm3+HSzuBqmgRyRuXDk+LjhWHaxdKJuI=;
	b=tbj/LssqMMbmWdQU+4mrVkzx02fBjWBQ7YLUpKyeIX6Dtl1Mrr9/hzCMHExaWhYIrX
	hPPiNK9bp40hvJ2fhEdWvC/oW1KOch2BXv0UQdfpNswJKXZl/00LSxz03dY10V4VtX77
	FSlxK0Ru40S4t6zV71XuoJMp7MYteRCx0f8D8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=ZsS/+SwNdBoMR5g/3joZ73WdDrb2bdT3RrNFcyVgvqwYXsgC1Fikn1JFX0+KnpG9h1
	rFL9uMgKluBbG/03C8wyBPOQh9NOJqVtCKyx6uq1LEUAYLZvlDNETtX2sSsvDDrhnIoL
	PDLm+5bSKeWr3iKNQMp1Ke2TiRSk2hpiwOnY8=
Received: by 10.220.48.152 with SMTP id r24mr1292022vcf.214.1277047746196; 
	Sun, 20 Jun 2010 08:29:06 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.220.159.148 with HTTP; Sun, 20 Jun 2010 08:28:46 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sun, 20 Jun 2010 20:58:46 +0530
Message-ID: <AANLkTinnc6_omknLzx0vGJ1oM-L8pZQI28fojfl_1G9u@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Changes needed in grub-mkimage for UEFI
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
X-List-Received-Date: Sun, 20 Jun 2010 15:29:57 -0000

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

The only place where the config file name is hardcoded to be
"grub.cfg" is (grub2-source)/normal/main.c

config = grub_xasprintf ("%s/grub.cfg", prefix); (line 519)

Can this be made as a grub-mkimage option instead of hardcoding or
even embedding a config file in the generated image. Although it is
possible to replace the filename in the mentioned line and compiled, I
need something that can be defined while creating the grub2 boot image
or the efi app.

Regards

