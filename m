Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OyUoE-0000z9-IR
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2010 15:16:50 -0400
Received: from [140.186.70.92] (port=60597 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OyUoB-0000yq-VQ
	for grub-devel@gnu.org; Wed, 22 Sep 2010 15:16:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <wpdster@gmail.com>) id 1OyUoA-0007vf-W9
	for grub-devel@gnu.org; Wed, 22 Sep 2010 15:16:47 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:61760)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <wpdster@gmail.com>) id 1OyUoA-0007vY-Rp
	for grub-devel@gnu.org; Wed, 22 Sep 2010 15:16:46 -0400
Received: by fxm10 with SMTP id 10so731839fxm.0
	for <grub-devel@gnu.org>; Wed, 22 Sep 2010 12:16:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=V6zBgTyGFKnUCiAmKO+vyZwjhkz7COCZIdz+d6/vNCw=;
	b=MCPrWDfoF08isfGXi33J6f3H6RcNvAhYHBeW8aWnaLa4g5SVRxXMENCoT7VmCogIWX
	iYpYROD48U9PDw0UiTxJSnbzhsdDT1U1RMY97L2QBPE/MkMBJQQzUQMVa/dMU3vcVY26
	vOipW4x1PmYAWB30VgIGeQfrDo8oqMXH+lJjQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=oxuklP/64R6EUAr7LLrEt3KNr5xpaEV2614e3fcu29B2CYgCxZB7CpKo0MF+6+xeEt
	k746ijS+2vQT6uQp0oE1sig3YYI4Zoqc6pnx8k7C6mx7zAfPCrvGxlGXfNY8CB+qzktT
	k5nkZv9b8u38d6NSn6c7AmcQKcsMqZLPRFZfU=
Received: by 10.223.105.71 with SMTP id s7mr893096fao.8.1285183004861; Wed, 22
	Sep 2010 12:16:44 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.223.30.3 with HTTP; Wed, 22 Sep 2010 12:16:24 -0700 (PDT)
From: Patrick Doyle <wpdster@gmail.com>
Date: Wed, 22 Sep 2010 15:16:24 -0400
Message-ID: <AANLkTimuK6NoJ_a48PumUM5KJCCufnNeK7cMiaC3D4p-@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Booting 64-bit Linux on a Macbook5,2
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
X-List-Received-Date: Wed, 22 Sep 2010 19:16:49 -0000

Help,
I don't know where to turn here.  It seems that every thread I've
found that describes this ends with "and now it works", but I can't
seem to get there.

I have installed 64-bit Ubuntu 10.04 on a Macbook5,2.  I would like to
boot this without the acpi=off parameter that is currently required.
Once, in the past, I installed grub-efi in the /efi folder and was
able to boot a 32-bit Ubuntu installation on this hardware.  But I
have since installed the 64-bit version and can no longer get it to
boot.  It gets as far as displaying the message about loading initrd
and stops there.

Can anybody help me figure out where to go from here?

--wpd

