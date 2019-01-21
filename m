Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1glXFw-00006u-AA
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2019 05:56:40 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43498)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1glXFq-00006k-PR
	for grub-devel@gnu.org; Mon, 21 Jan 2019 05:56:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1glXFd-0004If-PT
	for grub-devel@gnu.org; Mon, 21 Jan 2019 05:56:23 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:35032)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1glXFX-00047H-Uu
	for grub-devel@gnu.org; Mon, 21 Jan 2019 05:56:17 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43522 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1272383AbfAUK4H convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Mon, 21 Jan 2019 11:56:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 21 Jan 2019 11:56:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Cristian Ciocaltea <cristian.ciocaltea@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] uboot: Add the missing disk write operation support
Message-ID: <20190121105604.ulmrgumdqpq5o2aj@tomti.i.net-space.pl>
References: <20190115145956.21088-1-cristian.ciocaltea@gmail.com>
	<20190116215656.uyv3izw5ls3sffd7@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20190116215656.uyv3izw5ls3sffd7@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Mon, 21 Jan 2019 10:56:39 -0000

On Wed, Jan 16, 2019 at 10:56:56PM +0100, Daniel Kiper wrote:
> On Tue, Jan 15, 2019 at 04:59:56PM +0200, Cristian Ciocaltea wrote:
> > uboot_disk_write() is currently lacking the write support
> > to storage devices because, historically, those devices did not
> > implement block_write() in U-Boot.
> >
> > The solution has been tested using a patched U-Boot loading
> > and booting GRUB in a QEMU vexpress-a9 environment.
> > The disk write operations were triggered with GRUB's save_env
> > command.
> >
> > Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@gmail.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> If there are no objections I will apply this patch in a week or so.

Sorry but at least ARM build breaks in the following way:

disk/uboot/ubootdisk.c: In function =E2=80=98uboot_disk_write=E2=80=99:
disk/uboot/ubootdisk.c:275:42: error: passing argument 2 of =E2=80=98gr=
ub_uboot_dev_write=E2=80=99 discards =E2=80=98const=E2=80=99 qualifier =
from pointer target type [-Werror=3Ddiscarded-qualifiers]
   retval =3D grub_uboot_dev_write (d->dev, buf, numblocks, offset);
                                          ^~~
In file included from ../include/grub/uboot/disk.h:24:0,
                 from disk/uboot/ubootdisk.c:27:
=2E./include/grub/uboot/uboot.h:75:5: note: expected =E2=80=98void *=E2=
=80=99 but argument is of type =E2=80=98const char *=E2=80=99
 int grub_uboot_dev_write (struct device_info *dev, void *buf, grub_siz=
e_t blocks,
     ^~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors

Hence, I am waiting for fixed version from you.

Daniel

