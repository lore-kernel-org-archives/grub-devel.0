Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hPXR5-00021v-Kw
	for mharc-grub-devel@gnu.org; Sat, 11 May 2019 15:13:31 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47343)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hPXR3-00021p-H6
	for grub-devel@gnu.org; Sat, 11 May 2019 15:13:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hPXR2-0006r4-Mz
	for grub-devel@gnu.org; Sat, 11 May 2019 15:13:29 -0400
Received: from pelzflorian.de ([5.45.111.108]:36862 helo=mail.pelzflorian.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pelzflorian@pelzflorian.de>)
	id 1hPXR2-0006qX-8S
	for grub-devel@gnu.org; Sat, 11 May 2019 15:13:28 -0400
Received: from pelzflorian.localdomain (unknown [5.45.111.108])
	by mail.pelzflorian.de (Postfix) with ESMTPSA id BF6AF360038
	for <grub-devel@gnu.org>; Sat, 11 May 2019 21:13:01 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=pelzflorian.de;
	s=mail; t=1557601981;
	bh=AobfedenUq3pbfrBYkS7z3YoloXm0Y4GM5VDrWypOLQ=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=YfFqcmDCy6z+isBRnLM8kqqXXWMOU+ax1K54PPNi4Hi/sp0tGwvbLwHSGyid8bzfE
	4WpbM3Fbdi8c3Un33F3Dz+zaZzZzezKC8cOqaPmY767FAPyNOtmqFSYhPRT4IxILVG
	8px5XgN+Lj8S4nobGoEbkWHtHGXf0+hP39TfXXho=
Date: Sat, 11 May 2019 21:13:01 +0200
From: "pelzflorian (Florian Pelz)" <pelzflorian@pelzflorian.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Message-ID: <20190511191301.pgpmmpuyuavd3ock@pelzflorian.localdomain>
References: <20190511142010.wwddbacurjzi542i@pelzflorian.localdomain>
	<205716785714791002879@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <205716785714791002879@scdbackup.webframe.org>
User-Agent: NeoMutt/20180716
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 5.45.111.108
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
X-List-Received-Date: Sat, 11 May 2019 19:13:30 -0000

I guess this is off-topic and we cannot learn anything about the
permissibility of mformat -k from Windows?

Michael Schierl already explained everything, but still:

I reinstate the Windows 10 USB installation medium=E2=80=99s content.

On Sat, May 11, 2019 at 07:31:23PM +0200, Thomas Schmitt wrote:
> > I do not know how to verify on Windows if the boot used UEFI.
>=20
> You could zeroize the x86 machine code in the MBR:
>=20
>   dd if=3D/dev/zero bs=3D1 count=3D446 of=3D/dev/sdb
>

After this dd it still boots.

> Then BIOS/CSM legacy mode should not have anything to start with.
> (It would be interesting to know whether there is useful machine code
>  in the MBR at all.)
>=20
> Similarly you could rename the efi/boot directory in order to hide the
> EFI start-up programs and thus to prevent EFI booting.
>=20
>

Renaming bootx64.efi to bootx64.efi.bkup makes the Windows 10 install
medium no longer appear in the boot device selection menu.

Regards,
Florian

