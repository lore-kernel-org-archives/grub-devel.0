Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8dTx-00080z-3y
	for mharc-grub-devel@gnu.org; Wed, 10 May 2017 22:05:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34873)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1d8dTu-00080s-NO
	for grub-devel@gnu.org; Wed, 10 May 2017 22:05:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1d8dTr-0003iR-Ii
	for grub-devel@gnu.org; Wed, 10 May 2017 22:05:30 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:23896)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1d8dTr-0003hv-6S
	for grub-devel@gnu.org; Wed, 10 May 2017 22:05:27 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v4B25OfU010584
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 11 May 2017 02:05:25 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v4B25OJs016769
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Thu, 11 May 2017 02:05:24 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v4B25Nle013909
	for <grub-devel@gnu.org>; Thu, 11 May 2017 02:05:24 GMT
Received: from dhcp-adc-twvpn-3-vpnpool-10-154-122-126.vpn.oracle.com
	(/10.154.122.126) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 10 May 2017 19:05:23 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH 02/15] sparc64: Add blocklist GPT support for SPARC
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <CAEaD8JM+J79SLoRELhxyPgbcG_5Dcub04h+J46APMkk2UPQtpw@mail.gmail.com>
Date: Wed, 10 May 2017 20:05:22 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <CC5336C5-97E6-4416-BC10-29C2F31E0D26@oracle.com>
References: <cover.1467232724.git.eric.snowberg@oracle.com>
	<96643090207a64ea6be92fe09f17db96e2a8fff9.1467232724.git.eric.snowberg@oracle.com>
	<CAEaD8JPYuiPA4DJzpd=Ab2T=ZsApX6oXQ+bEPhqzg+TnWBV7PA@mail.gmail.com>
	<F4D9FC48-DAB3-45BB-86BF-FF86A62F8E1C@oracle.com>
	<CAEaD8JOdtOo2KaA-851cFWGFPm0vrMs4+1F6HtB3aNkQLeG7AA@mail.gmail.com>
	<CAEaD8JM+J79SLoRELhxyPgbcG_5Dcub04h+J46APMkk2UPQtpw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Thu, 11 May 2017 02:05:32 -0000


> On May 10, 2017, at 6:40 PM, Vladimir 'phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
>=20
>=20
>=20
> On Thu, May 11, 2017, 02:37 Vladimir 'phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
>=20
>=20
> On Thu, May 11, 2017, 01:21 Eric Snowberg <eric.snowberg@oracle.com> =
wrote:
>=20
> > On May 10, 2017, at 4:42 PM, Vladimir 'phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
> >
> >
> >
> > On Wed, Jun 29, 2016, 23:47 Eric Snowberg <eric.snowberg@oracle.com> =
wrote:
> > Add block-list GPT support for SPARC.  The OBP "load" and "boot" =
methods
> > are partition aware and neither command can see the partition table. =
Also
> > neither command can address the entire physical disk. When the =
install happens,
> > grub generates the block-list entries based on the beginning of the =
physical
> > disk, not the beginning of the parition. This patch fixes the =
block-list
> > entries so they match what OBP expects during boot for a GPT disk.
> >
> > T5 and above now supports GPT as well as VTOC.
> >
> > This patch has been tested on T5-2 and newer SPARC systems.
> >
> > Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> > ---
> >  grub-core/osdep/linux/blocklist.c |    5 +++++
> >  util/setup.c                      |   12 +++++++++---
> >  2 files changed, 14 insertions(+), 3 deletions(-)
> >
> > diff --git a/grub-core/osdep/linux/blocklist.c =
b/grub-core/osdep/linux/blocklist.c
> > index c77d608..caf8d4e 100644
> > --- a/grub-core/osdep/linux/blocklist.c
> > +++ b/grub-core/osdep/linux/blocklist.c
> > @@ -58,6 +58,11 @@ grub_install_get_blocklist (grub_device_t =
root_dev,
> >    struct fiemap fie1;
> >    int fd;
> >
> > +#ifdef __sparc__
> > +  if (grub_strstr (container->partmap->name, "gpt"))
> > +    container_start =3D 0;
> > +#endif
> > +
> > This makes ifdef conditional on platform of the tool, not of the =
binaries and they can be different.
>=20
> Exactly, they are different, that is why the ifdef was added for =
SPARC.  The tool was putting the wrong value into the binary.
> No. What I mean is that someone with x86 cpu fan prepare a disk for =
sparc64. He would compile tools for x86 and binaries for sparc64. With =
your code tool will end up with wrong offsets.
>=20
> > Also there are several implementations of blocklist retrieving for =
different platform. This condition needs to be detected and adjusted for =
in the caller (setup)
>=20
> How do you recommend I adjusted it in the setup when container_start =
is obtained from grub_partition_get_start?
> Just subtract partition offset in save_blocklists or its caller
> Sorry, I meant *not* its caller

Ok, I=E2=80=99ll make that change and send an updated patch.

>=20
>=20
> >    /* Write the first two sectors of the core image onto the disk.  =
*/
> >    grub_util_info ("opening the core image `%s'", core_path);
> >    fd =3D open (core_path, O_RDONLY);
> > diff --git a/util/setup.c b/util/setup.c
> > index 8aa5a39..5908498 100644
> > --- a/util/setup.c
> > +++ b/util/setup.c
> > @@ -721,15 +721,21 @@ unable_to_embed:
> >    {
> >      char *buf, *ptr =3D core_img;
> >      size_t len =3D core_size;
> > -    grub_uint64_t blk;
> > +    grub_uint64_t blk, offset =3D 0;
> >      grub_partition_t container =3D core_dev->disk->partition;
> >      grub_err_t err;
> >
> >      core_dev->disk->partition =3D 0;
> > +#ifdef GRUB_SETUP_SPARC64
> > +    {
> > +      if (grub_strstr (container->partmap->name, "gpt"))
> > +        offset =3D grub_partition_get_start (container);
> > +    }
> > +#endif
> >
> >      buf =3D xmalloc (core_size);
> >      blk =3D bl.first_sector;
> > -    err =3D grub_disk_read (core_dev->disk, blk, 0, =
GRUB_DISK_SECTOR_SIZE, buf);
> > +    err =3D grub_disk_read (core_dev->disk, blk + offset, 0, =
GRUB_DISK_SECTOR_SIZE, buf);
> >      if (err)
> >        grub_util_error (_("cannot read `%s': %s"), =
core_dev->disk->name,
> >                        grub_errmsg);
> > @@ -748,7 +754,7 @@ unable_to_embed:
> >         if (cur > len)
> >           cur =3D len;
> >
> > -       err =3D grub_disk_read (core_dev->disk, blk, 0, cur, buf);
> > +       err =3D grub_disk_read (core_dev->disk, blk + offset, 0, =
cur, buf);
> >         if (err)
> >           grub_util_error (_("cannot read `%s': %s"), =
core_dev->disk->name,
> >                            grub_errmsg);
> > --
> > 1.7.1
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


