Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hJanw-00014B-Lp
	for mharc-grub-devel@gnu.org; Thu, 25 Apr 2019 05:36:32 -0400
Received: from eggs.gnu.org ([209.51.188.92]:40135)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hJanv-000144-20
	for grub-devel@gnu.org; Thu, 25 Apr 2019 05:36:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hJant-0007xh-NY
	for grub-devel@gnu.org; Thu, 25 Apr 2019 05:36:30 -0400
Received: from pelzflorian.de ([5.45.111.108]:34884 helo=mail.pelzflorian.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pelzflorian@pelzflorian.de>)
	id 1hJant-0007uk-54
	for grub-devel@gnu.org; Thu, 25 Apr 2019 05:36:29 -0400
Received: from pelzflorian.localdomain (unknown [5.45.111.108])
	by mail.pelzflorian.de (Postfix) with ESMTPSA id 2E8FE36007F;
	Thu, 25 Apr 2019 11:36:27 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=pelzflorian.de;
	s=mail; t=1556184987;
	bh=26iRj5B3P2Dr4Ay9pxWhtIqAzwoPvEOwNugBdRA3nJM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ypzLPqBEBQa4FNuSd+d4Iv+2nVcigy5UGnSz7uEIP15axwk8e+Cn+ALPxNbye+nxE
	onFHMVeUkB70QOj+g8zqae/gbrPsiUeSkTvqltcrr+gcJH9MF3kMI2E5I8675IYBzP
	0+kqUVCyvjNgf2a/A+4RNu4qcwZRN/0orEwp0n4g=
Date: Thu, 25 Apr 2019 11:36:27 +0200
From: "pelzflorian (Florian Pelz)" <pelzflorian@pelzflorian.de>
To: Thomas Schmitt <scdbackup@gmx.net>
Cc: grub-devel@gnu.org
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Message-ID: <20190425093626.lctxbskcctcvy42b@pelzflorian.localdomain>
References: <20190424203208.5kxbktos4daf2v6y@tomti.i.net-space.pl>
	<3163677660284636776@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <3163677660284636776@scdbackup.webframe.org>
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
X-List-Received-Date: Thu, 25 Apr 2019 09:36:32 -0000

On Thu, Apr 25, 2019 at 10:18:08AM +0200, Thomas Schmitt wrote:
>   wget https://dev.lovelyhq.com/libburnia/libisoburn/raw/master/fronten=
d/grub-mkrescue-sed.sh
>   chmod u+x grub-mkrescue-sed.sh
>=20
>   export MKRESCUE_SED_MODE=3Dmbr_hfs
>   export MKRESCUE_SED_IN_EFI_NO_PT=3Dyes
>=20
>   grub-mkrescue --xorriso=3D./grub-mkrescue-sed.sh  \
>                 -iso_mbr_part_type 0x83 -partition_offset 16 \
>                 ...your usual options to grub-mkrescue...
>=20

This works (with -o mbrhfs.iso as the usual options).  I can select
between =E2=80=9CEFI Boot=E2=80=9D and =E2=80=9CGRUB 2.02=E2=80=9D which =
both boot fine into a GRUB
console.  Without --xorriso=3D./grub-mkrescue-sed.sh the boot process
gets stuck before showing a boot drive selection screen.

Regards,
Florian

