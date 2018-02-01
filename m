Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ehMsU-0003HU-VL
	for mharc-grub-devel@gnu.org; Thu, 01 Feb 2018 16:58:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60862)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1ehMrP-00034N-O8
	for grub-devel@gnu.org; Thu, 01 Feb 2018 16:58:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1ehMqL-0007Ec-P0
	for grub-devel@gnu.org; Thu, 01 Feb 2018 16:57:35 -0500
Received: from relay3-d.mail.gandi.net ([2001:4b98:c:538::195]:46098)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <michel@bouissou.net>) id 1ehMqL-0007DH-DL
	for grub-devel@gnu.org; Thu, 01 Feb 2018 16:56:29 -0500
X-Originating-IP: 88.191.131.7
Received: from [192.168.1.133] (unknown [88.191.131.7])
	(Authenticated sender: michel@bouissou.net)
	by relay3-d.mail.gandi.net (Postfix) with ESMTPSA id 13C3EA80C2;
	Thu,  1 Feb 2018 22:56:26 +0100 (CET)
Subject: Re: A thread on grub-bug could need attention
To: Thomas Schmitt <scdbackup@gmx.net>, grub-devel@gnu.org
References: <e6d91d77-57bd-d66a-ec42-54acef93012b@bouissou.net>
	<24646785871403433912@scdbackup.webframe.org>
From: Michel Bouissou <michel@bouissou.net>
Organization: Me, Myself and I
Message-ID: <4cc95338-8da7-e953-ff55-175b554771b8@bouissou.net>
Date: Thu, 1 Feb 2018 22:56:26 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <24646785871403433912@scdbackup.webframe.org>
Content-Type: text/plain; charset=utf-8
Content-Language: fr-FR
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2001:4b98:c:538::195
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Feb 2018 21:58:41 -0000

Hi,

Le 01/02/2018 à 01:02, Thomas Schmitt a écrit :
> Michel - on his way to India - could zeroize 512-byte block 1 of the
> Debian Live ISO and then try to boot it from USB stick
> 
>   dd if=/dev/zero conv=notrunc bs=512 seek=1 count=1 of=...image.or.stick...
> 
> where "...image.or.stick..." mabe either something like debian-live-*.iso
> or /dev/sdc.
> This would further deface the GPT and possibly de-confuse the firmware.

I made it (with latest debian-gnome 9.3 live), and tested it OK on
*another* machine.

But on the machine where the problem is, it does *NOT* boot.

It does display the key brand/model (instead of "Windows boot manager")
but when selecting it, the punishment is as usual : black screen with
cursor, game over.

No grub message or output of any kind.

ॐ

-- 
Michel Bouissou <michel@bouissou.net> OpenPGP ID 0xEB04D09C

