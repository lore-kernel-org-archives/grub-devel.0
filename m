Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1egBNv-0006O7-R6
	for mharc-grub-devel@gnu.org; Mon, 29 Jan 2018 10:30:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60785)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1egBNl-0006C8-Ex
	for grub-devel@gnu.org; Mon, 29 Jan 2018 10:30:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1egBNg-0004zK-Ee
	for grub-devel@gnu.org; Mon, 29 Jan 2018 10:30:05 -0500
Received: from relay5-d.mail.gandi.net ([217.70.183.197]:47746)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <michel@bouissou.net>) id 1egBNg-0004yJ-7a
	for grub-devel@gnu.org; Mon, 29 Jan 2018 10:30:00 -0500
X-Originating-IP: 90.85.188.1
Received: from [10.0.2.15] (unknown [90.85.188.1])
	(Authenticated sender: michel@bouissou.net)
	by relay5-d.mail.gandi.net (Postfix) with ESMTPSA id 5FAE841C0B7;
	Mon, 29 Jan 2018 16:29:57 +0100 (CET)
Subject: Re: A thread on grub-bug could need attention
To: Daniel Kiper <dkiper@net-space.pl>
Cc: scdbackup@gmx.net, grub-devel@gnu.org
References: <23836782197188415519@scdbackup.webframe.org>
	<20180108124842.GB21935@router-fw-old.local.net-space.pl>
	<b8df70f6-45f0-d1e3-315a-4ae720b7dc39@bouissou.net>
	<20180129124929.GD30244@router-fw-old.local.net-space.pl>
From: Michel Bouissou <michel@bouissou.net>
Message-ID: <391abee1-f1e2-9079-d790-f2956090ff47@bouissou.net>
Date: Mon, 29 Jan 2018 16:29:51 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <20180129124929.GD30244@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Content-Language: fr-FR
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 217.70.183.197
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
X-List-Received-Date: Mon, 29 Jan 2018 15:30:14 -0000

Hello,

Le 29/01/2018 =C3=A0 13:49, Daniel Kiper a =C3=A9crit=C2=A0:
> OK, I have looked through the email exchange. I have not seen any info
> about the UEFI/firmware update. Have you done that? If you have not
> please do.
I have installed the latest HP UEFI/firmware from HP on this machine the
day I got it (last december)

Version is 01.11 (Machine came with 01.09 AFAIR)

>  If it does not help please create bootable USB stick in
> following way.

I created the USB stick per your instructions. I will try to give it a
shot tonight on my son's machine.

For your reference, the machine from which I created the stick is a
Manjaro and grub package version is 2.02.0-4.

After the grub-mkstandalone phase, the /mnt/efi/boot contains :
-rwxr-xr-x 1 root root 12068352 29 janv. 16:19 bootx64.efi

Thanks for your help.

Kind regards.

--=20

=E0=A5=90

Michel Bouissou <michel@bouissou.net> OpenPGP ID 0xEB04D09C



