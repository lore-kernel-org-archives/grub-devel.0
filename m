Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZL8b-0000rx-Rm
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 04:49:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZL8Z-0000q9-OO
	for grub-devel@gnu.org; Fri, 07 Aug 2009 04:49:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZL8T-0000lX-T9
	for Grub-devel@gnu.org; Fri, 07 Aug 2009 04:49:19 -0400
Received: from [199.232.76.173] (port=50758 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZL8T-0000lN-OJ
	for Grub-devel@gnu.org; Fri, 07 Aug 2009 04:49:13 -0400
Received: from mail-pz0-f199.google.com ([209.85.222.199]:52722)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MZL8T-0006dO-8s
	for Grub-devel@gnu.org; Fri, 07 Aug 2009 04:49:13 -0400
Received: by pzk37 with SMTP id 37so1555805pzk.26
	for <Grub-devel@gnu.org>; Fri, 07 Aug 2009 01:49:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=WYxn+muY4dYv8oCSO5o92zYV4k+mEd5UdaceTb3GspI=;
	b=E1eD956NmLKqpsHi53QWd89SWmNzhS0ZZcw4v/UTLxFWK6507QRNUu3Q4MfQhQJB4q
	3syGdCal8M8hCT7Y6LOQz7ZDraVESRsLpo4CGTZOrrRiajI/zT80f/2yemtnbA9O+++2
	tq1MEIbtvgQzfwDtCS76j1mbtlyH6eKSDUjQY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=fbobeOn+/kl/D0lFMk3IHdY8Q3vMSD4tqkUBJEu7rAfyUKmXUEejs12U27rARE7G50
	vM2Rr8UVc0Onr9FvyzJ/mSLW7MqRz3LIClv5HrgMf1rIlVkDcFGdTb7NFJ7VO99cP1+j
	HyYQP9telVnq4Kzg3O8NNO78ZksKy20Fjsniw=
MIME-Version: 1.0
Received: by 10.114.26.7 with SMTP id 7mr1287748waz.157.1249634951300; Fri, 07 
	Aug 2009 01:49:11 -0700 (PDT)
Date: Fri, 7 Aug 2009 14:19:11 +0530
Message-ID: <5277f7fa0908070149p21d177f3r71672c7c5970afbb@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: Grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Three question about grub2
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
X-List-Received-Date: Fri, 07 Aug 2009 08:49:20 -0000

Hello list,

I am collecting some toolkits in my usb-stick powered with grub2. I
installed grub2 in this stick from my debian squeeze box. During grub
configuration some question has developed in my mind and I might be
permitted to ask those in this list.

1] I am trying to boot the latest memtest86+ (v2.11) with grub2 as

`````````````````````
menuentry "memtest86+-2.11"
{
set root=(hd0,2)
linux /memtest86+-2.11.bin
}
```````````````````````````

but grub reports

````````````````````
zImage doesn't suppoert 32-bit boot (try with linux16)
```````````````````````

I did some googling with this error but haven't found any solution.
What does it mean and how can I fix it ?

2] In syslinux.cfg we use "TEXT" to display message. How to do the
same in grub2 ?

3] I have seen some distro has keyboard interactive feature in GRUB.
Like "press F2" for help etc. There should be a file with the required
messages to display. But how to bind it with F2 key within grub
configuration to make it work ?

I will be very grateful if someone kindly explain these. Also like to
know if any good doc is available.

Thanks


