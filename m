Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OQ0CU-0005yV-H4
	for mharc-grub-devel@gnu.org; Sat, 19 Jun 2010 11:43:18 -0400
Received: from [140.186.70.92] (port=39153 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OQ0CQ-0005yD-L2
	for grub-devel@gnu.org; Sat, 19 Jun 2010 11:43:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OQ0CP-0005wW-4R
	for grub-devel@gnu.org; Sat, 19 Jun 2010 11:43:14 -0400
Received: from mail-yw0-f192.google.com ([209.85.211.192]:56232)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OQ0CO-0005wM-VN
	for grub-devel@gnu.org; Sat, 19 Jun 2010 11:43:13 -0400
Received: by ywh30 with SMTP id 30so2001897ywh.24
	for <grub-devel@gnu.org>; Sat, 19 Jun 2010 08:43:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=Wu/OQzwtX83Aeo6zXTRVcMDJTP1V5pGQAAixQuvPYLY=;
	b=f80boiU09dil4q5rbYKwcLMngIr8sq02Ly4gIz7fsH1++HJ9371IheO+5DuWA7PBxv
	maGDCjKzl532l3It6sfGuwuQJ1w1NWr25iLQmVlh+FFCGokkJ1FRyAn8A59tXFYBpUh9
	ZJRz2RDeUStZAqJmzHCQT7OmgbTM3KRbCxC4I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=rFuo4AnmOVqT31C72phxSaDyC1fnUxW9t2lCTvJGqP15XKzN6UjmZPlVepOTaLourx
	RrK5flJ45KMDIcKqputO7cmfPTjFjAloJedFrlGsCY/JMBf3DAWqa9zEe8U7n5IFtOc5
	MWlTA547PSe/XxGL4OqWvnSP2Y6MqkJ+iNvc8=
Received: by 10.220.62.68 with SMTP id w4mr883806vch.112.1276962191158; Sat, 
	19 Jun 2010 08:43:11 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.220.159.148 with HTTP; Sat, 19 Jun 2010 08:42:51 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sat, 19 Jun 2010 21:12:51 +0530
Message-ID: <AANLkTilXmxOcnE9sQB66BLg4TuFJX5KjP0gSFLI0wS4e@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Changes needed in grub-mkimage for UEFI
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
X-List-Received-Date: Sat, 19 Jun 2010 15:43:16 -0000

The bzr rev 2372 which unified grub-mkimage command has lead to a
generated grub.efi not being portable. I have to use the following
command to generate a working grub2.efi

./grub-mkimage -d . -o <EFI SYSTEM PARTITION>/efi/grub2/grub2.efi -O
x86_64-efi -p /efi/grub2 <My_Long_List_of_modules>

No efi based boot-loader I know of, stores hard-coded paths for its
supporting files. Without the "-p /efi/grub2" parameter , the
generated grub2.efi fails to load the /efi/grub2/grub.cfg menu and if
the normal module is not included in the efi app, launches into the
rescue console. Before the grub-mkimage change, no prefix parameter
was needed while generating grub2.efi . The old grub2.efi file
automatically determined the path from which it was launched and
loaded the grub.cfg file successfully. Thus the old grub2.efi was
portable as any path can be used to store the modules, grub2.efi,
grub.cfg files and even if the folder was renamed, it would still
work. The new grub2.efi needs a hard-coded prefix path to work
properly. Please revert back this requirement alone (mainly for UEFI).

I have one more feature request :-

Is it possible to specify which config file should be read by grub
instead of a hard-coded grub.cfg ? For example :- If I have a <EFI
SYSTEM PARTITION>/efi/grub2/ folder with grub1.efi grub2.efi grub3.efi
(each having different set of modules with normal and other basic
modules included) etc., and I have grub.cfg grub5.cfg grub4.cfg, I
want grub1.efi to use grub.cfg, grub2.efi to use grub5.cfg and
grub3.efi to use grub4.cfg (the config file name can be user choice).
One efi app should not load any other cfg file even if many cfg files
are present in the prefix folder.

I noticed an option of embedding a config file in grub-mkimage .
Instead of embedding, I just want the generated image to load a
different config file with a filename of my choice which can be
specified as a parameter in grub-mkimage. Is this possible? This can
also be an option for core.img of grub2 BIOS, but this option is more
useful for UEFI where multiple grub efi apps can be created.

Finally, just a matter of interest, what non-Apple UEFI (2.x spec, not
1.1 spec) systems do you guys use primarily for developing grub2 UEFI?
Any Intel Motherboard or some UEFI based laptop (HP Elitebook or Sony
Vaio) or USB based Tianocore EDK or EDK2 DUET (the firmware I use)?

Regards.

