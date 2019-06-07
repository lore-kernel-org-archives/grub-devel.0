Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hZ6WK-0007n4-Qm
	for mharc-grub-devel@gnu.org; Fri, 07 Jun 2019 00:30:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35732)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <eric.snowberg@oracle.com>) id 1hZ6WG-0007lZ-Ul
 for grub-devel@gnu.org; Fri, 07 Jun 2019 00:30:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric.snowberg@oracle.com>) id 1hZ6WF-0001Jd-Pi
 for grub-devel@gnu.org; Fri, 07 Jun 2019 00:30:24 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:35590)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
 id 1hZ6WF-0001Cs-Fs
 for grub-devel@gnu.org; Fri, 07 Jun 2019 00:30:23 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x574NNFG143958;
 Fri, 7 Jun 2019 04:30:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=content-type :
 mime-version : subject : from : in-reply-to : date : cc :
 content-transfer-encoding : message-id : references : to;
 s=corp-2018-07-02; bh=gFI0OQ5XVXJD7GlZQcunVre5+yf97tVDJTJA6IqUr9M=;
 b=f29bAQklWg2fjKMr806H1MFfQCtJ5tnFwmGmpNt6ag2NMkp0qGE5r6ivN6I+Lso1AzJx
 1sTU4KifEK/7Py2oi0Ix42bYip1F8Bdq3kJpIg+IvBIhKiJMQjVl3LW+UAzmnutllDkn
 27+nQFTZlA4ETXjYnlBjrK0MQm9xNu4cpfz+d1E5qbDEqrvg581pOuHmMHDgIduD4wpT
 +v1QGRlHzxPQ89S+vmpuRTUOABPwkI0DohF2J4cP+0lwJ2USTkBlq8f4yiFdwwflVIOc
 CAtSaKZ0kGrqkYyQzPs5ZWz/24H8sQoZfmrsP/CYdKc88q2b905SKg83IFdL7bUcb2y2 Hg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 2suj0quxx0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 07 Jun 2019 04:30:18 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x574ShYh019489;
 Fri, 7 Jun 2019 04:30:17 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3030.oracle.com with ESMTP id 2swnhd22vx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 07 Jun 2019 04:30:17 +0000
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x574UGN8013656;
 Fri, 7 Jun 2019 04:30:16 GMT
Received: from [10.39.202.170] (/10.39.202.170)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Thu, 06 Jun 2019 21:30:16 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: Summary: GRUB installed but boot failed on Fujitsu M10-4
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <CAKKxTjQcHCWveT2ST-o1sRNGOUEh1Jn3UBZuBgfSOrYk1nZTPw@mail.gmail.com>
Date: Thu, 6 Jun 2019 22:30:14 -0600
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <A703A0A2-CFAA-45D9-8969-5B49F1B27BDA@oracle.com>
References: <CAKKxTjRbopVHF+EzdLEgAg83gmD6ocAbm8-aLeiOqp6FnmXmMw@mail.gmail.com>
 <046A79BF-2D4C-4310-90D6-8BF6691AA325@oracle.com>
 <CAKKxTjQcHCWveT2ST-o1sRNGOUEh1Jn3UBZuBgfSOrYk1nZTPw@mail.gmail.com>
To: Sonnie Hook <sonnie.hook@gmail.com>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9280
 signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1810050000 definitions=main-1906070030
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9280
 signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
 definitions=main-1906070030
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.85
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 07 Jun 2019 04:30:26 -0000


> On Jun 5, 2019, at 7:54 PM, Sonnie Hook <sonnie.hook@gmail.com> wrote:
>=20
> {0} ok probe-scsi-all
> /pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/storage@1
>   Unit 0   Removable Read Only device    SlimtypeDVD A  DS8ACSH  LC21
>=20
> /pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/hub@2/storage@1
>   Unit 0   Removable Disk     Generic Flash Disk      8.07
>=20
> /pci@8000/pci@4/pci@0/pci@0/scsi@0
>=20
> FCode Version 1.00.56, MPT Version 2.00, Firmware Version 17.00.00.00
>=20
> Target c=20
>   Unit 0   Encl Serv device   FUJITSU  BBEXP            0d32
>   SASAddress 500000e0e0717bbd  PhyNum 14=20
> Target 11e Volume 0=20
>   Unit 0   Disk   LSI      Logical Volume   3000    1169920000 Blocks, =
598 GB
>   VolumeDeviceName 34a35f670ae4a0d9  VolumeWWID 04a35f670ae4a0d9

It looks like there is a SAS expander attached to the LSI,2308_2?

>=20
> {0} ok " /pci@8000/pci@4/pci@0/pci@0/scsi@0 select-dev =20
> {0} ok .properties                                   =20
> Not at a device tree node. Use 'dev <device-pathname>'.
> {0} ok dev /pci@8000/pci@4/pci@0/pci@0/scsi@0
> {0} ok .properties                          =20
> assigned-addresses       81030010 00000000 00000000 00000000 00000100=20=

>                          83030014 00000001 00000000 00000000 00010000=20=

>                          8303001c 00000001 00040000 00000000 00040000=20=

>                          82030030 00000000 00200000 00000000 00100000=20=

> firmware-version         17.00.00.00
> mpt-version              2.00
> local-wwid               50 00 00 e0 e0 47 49 18=20
> compatible               pciex10cf,87
>                          pci10cf,87
>                          pciex1000,87
>                          pci1000,87
> model                    LSI,2308_2
> reg                      00030000 00000000 00000000 00000000 00000000=20=

>                          01030010 00000000 00000000 00000000 00000100=20=

>                          03030014 00000000 00000000 00000000 00010000=20=

>                          0303001c 00000000 00000000 00000000 00040000=20=

>                          02030030 00000000 00000000 00000000 00100000=20=

> version                  1.00.56
> wide                     00000010=20
> device_type              scsi-sas
> name                     scsi
> #address-cells           00000004=20
> port-type                PCIE-Endpoint
> interrupts               00000001=20
> cache-line-size          00000010=20
> class-code               00010700=20
> subsystem-id             0000177f=20
> subsystem-vendor-id      000010cf=20
> revision-id              00000005=20
> device-id                00000087=20
> vendor-id                00001000=20
>=20
> {0} ok " c,0" decode-unit encode-unit type =20
> c,0
> {0} ok " 11e,0" decode-unit encode-unit type=20
> 11e,0
>=20

When a disk is directly attached to a LSA,2308 the canonical name shows =
up in the wwn format, like this:

{0} ok " 9,0" decode-unit encode-unit type
w5000cca01642183d,0

But it looks like it shows up in the target,lun format when attached =
thru an expander.

Could you try out this change:

diff --git a/grub-core/osdep/linux/ofpath.c =
b/grub-core/osdep/linux/ofpath.c
index a6153d3..3f1258a 100644
--- a/grub-core/osdep/linux/ofpath.c
+++ b/grub-core/osdep/linux/ofpath.c
@@ -617,6 +617,9 @@ of_path_of_scsi(const char *sys_devname =
__attribute__((unused)), const char *dev
               }
         }

+      if ((vendor =3D=3D LSI_VENDOR_ID) && (device_id =3D=3D 0x87) && =
(tgt & 0xff00))
+        addressing =3D GRUB_OFPATH_SPARC_TGT_LUN;
+
       if (addressing =3D=3D GRUB_OFPATH_SPARC_WWN_ADDR)
         optr +=3D snprintf (disk, sizeof (disk), "/%s@w%lx,%x", =
disk_name,
                           sas_address, lun);



