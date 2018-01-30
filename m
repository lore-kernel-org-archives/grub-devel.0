Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1egXgj-0002Cu-Bj
	for mharc-grub-devel@gnu.org; Tue, 30 Jan 2018 10:19:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54136)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1egXgd-0002C3-3b
	for grub-devel@gnu.org; Tue, 30 Jan 2018 10:19:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1egXgY-0006Ux-6Z
	for grub-devel@gnu.org; Tue, 30 Jan 2018 10:19:03 -0500
Received: from relay3-d.mail.gandi.net ([2001:4b98:c:538::195]:46739)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <michel@bouissou.net>) id 1egXgX-0006UW-VT
	for grub-devel@gnu.org; Tue, 30 Jan 2018 10:18:58 -0500
X-Originating-IP: 90.85.188.1
Received: from [10.0.2.15] (unknown [90.85.188.1])
	(Authenticated sender: michel@bouissou.net)
	by relay3-d.mail.gandi.net (Postfix) with ESMTPSA id 0482EA80E5;
	Tue, 30 Jan 2018 16:18:55 +0100 (CET)
Subject: Re: A thread on grub-bug could need attention
To: Thomas Schmitt <scdbackup@gmx.net>, grub-devel@gnu.org
References: <c32f8145-4cd9-4c7d-869e-d67ed0f87b6b@bouissou.net>
	<21287785008382606210@scdbackup.webframe.org>
From: Michel Bouissou <michel@bouissou.net>
Message-ID: <aebd5255-473e-2087-18c2-cf4c391e4ad5@bouissou.net>
Date: Tue, 30 Jan 2018 16:18:55 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <21287785008382606210@scdbackup.webframe.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Content-Language: fr-FR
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
X-List-Received-Date: Tue, 30 Jan 2018 15:19:08 -0000

Hi there,

Le 29/01/2018 =C3=A0 19:53, Thomas Schmitt a =C3=A9crit=C2=A0:
>
> Does this mean that the decisive trick is to use GPT with EFI partition=

> instead of a MBR partition of type 0xEF ?
>
> Or is there something missing in the FAT filesystem images of e.g.
> Debian installation ISOs like
>   https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/debian-9.3.=
0-amd64-netinst.iso=20
> ?
It's probably not related to any specific images, as I could boot no
standard Linux USB install stick made from an ISO image on this machine,
besides Knoppix or Tails.

I have installed a Manjaro with grub onto a blank USB stick, in EFI
mode, and it would boot perfectly on other machines, but not on affected
machine.

But AFAIR the USB partition table was DOS, not GPT.

So might this machine boot only from GPT disks ? Well, then it would'tn
boot a Knoppix ISO image stick. But it does...
> Michel: Does a simple ISO "output.iso" work, when made by
>
>   mkdir ./minimal
>   echo dummy >./minimal/dummy
>   grub-mkrescue -o output.iso ./minimal
>
> and then copied onto the plain USB stick device (e.g. /dev/sdc) ?
> grub-mkrescue produces valid GPT in ISO 9660.
>
I've produced an USB stick per your instructions above and tested it OK
on another machine. I will try to test it tonight on the affected
machine and let you know.

Thanks for your help.

Kind regards.

=E0=A5=90

--=20
Michel Bouissou <michel@bouissou.net> OpenPGP ID 0xEB04D09C



