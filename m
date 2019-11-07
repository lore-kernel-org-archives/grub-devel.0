Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSZpX-0003MP-NE
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2019 23:55:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54882)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <MChang@suse.com>) id 1iSZpU-0003LW-Mr
 for grub-devel@gnu.org; Wed, 06 Nov 2019 23:55:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1iSZpS-00017Q-Bk
 for grub-devel@gnu.org; Wed, 06 Nov 2019 23:55:31 -0500
Received: from m4a0040g.houston.softwaregrp.com ([15.124.2.86]:54217)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1iSZpS-000176-51
 for grub-devel@gnu.org; Wed, 06 Nov 2019 23:55:30 -0500
Received: FROM m4a0040g.houston.softwaregrp.com (15.120.17.147) BY
 m4a0040g.houston.softwaregrp.com WITH ESMTP FOR grub-devel@gnu.org;
 Thu,  7 Nov 2019 04:53:46 +0000
Received: from M4W0334.microfocus.com (2002:f78:1192::f78:1192) by
 M4W0335.microfocus.com (2002:f78:1193::f78:1193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Thu, 7 Nov 2019 04:55:14 +0000
Received: from NAM05-CO1-obe.outbound.protection.outlook.com (15.124.8.13) by
 M4W0334.microfocus.com (15.120.17.146) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Thu, 7 Nov 2019 04:55:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=UafT5mT+cpP9rKN2YW4Z/IONtHKWE7tluuvXRWMIUm8ys7ruuoInP3B/+H5HRODvhn34L4O5JJZG9hLQFWCeAHrQ701oIF6kuYxMTFTF4VXlyKrT7xwCdv8aHeADU1eqJAIPRHzzZSp1+aXzy8Vb3G83p3/ZtiGYqvxEJ3KThhSOry93OxsA78nZ+W3o1UkuHQBqChFlgDiFWfdguxOB0PqJHkR9Ul1eIRB9ebi5vig6lGWuBe5LfBWStKkvg77Z/dv8LBswTG7YPLVJIIW09QtM96mKzE5FpEAkvkZF+wmGbls+lROJIhgMHGyk7T8w9O0joNSp+nwgB4nLIF7maw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6LJ4EbU0ZYuRBlUiN6KWwP0SUIz6Lo9UxhbhMXpQ6tM=;
 b=Hw3LFsMnd+k74EPAzXXbsu+/Q9a1teJNtYU9MWuXFvMh9tQsKZ1Lm+V3KbJRj3wKd4Ews8jAR83b/9aBNR0k1quEqm/9ia1l6I82bdO4BvSmXbpo67N9XVhUlrawY6E+B28d7c6Anzl0DicCWBg2+HPaparSqtPTqwb/nLI8fRYj3W/9CXtekKAwinPqfJS0Uq3Gs5s/Oy+axMilDiQ6FWbCrw+8mJXeRVTdV3cLBwYvDMFQDmReMYtbZFAkUFqdRv3ppq/lPcJiySW1bPE1YhZ2iFrAN5MEfJq3DassU2l7RfdodKVJNeti0WMBqlTIZDFArix+mcWCmM/e4lx1DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Received: from BY5PR18MB3122.namprd18.prod.outlook.com (10.255.139.11) by
 BY5PR18MB3186.namprd18.prod.outlook.com (10.255.139.33) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2408.24; Thu, 7 Nov 2019 04:55:12 +0000
Received: from BY5PR18MB3122.namprd18.prod.outlook.com
 ([fe80::297d:fc41:ae2a:13d9]) by BY5PR18MB3122.namprd18.prod.outlook.com
 ([fe80::297d:fc41:ae2a:13d9%5]) with mapi id 15.20.2408.025; Thu, 7 Nov 2019
 04:55:12 +0000
From: Michael Chang <MChang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] btrfs: disable zstd support for i386-pc
Thread-Topic: [PATCH] btrfs: disable zstd support for i386-pc
Thread-Index: AQHVk7oyIbCUx3tbMUWvt7qXiTPxAKd+hYgAgACiDQA=
Date: Thu, 7 Nov 2019 04:55:11 +0000
Message-ID: <20191107045504.GA4084@mazu>
References: <20191105091949.29559-1-mchang@suse.com>
 <CAEaD8JOP8haYS3_ZatzNNGwfvKbHRq08kM1MmX2h4oSAMO_Wtg@mail.gmail.com>
In-Reply-To: <CAEaD8JOP8haYS3_ZatzNNGwfvKbHRq08kM1MmX2h4oSAMO_Wtg@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-clientproxiedby: HK0PR01CA0019.apcprd01.prod.exchangelabs.com
 (2603:1096:203:92::31) To BY5PR18MB3122.namprd18.prod.outlook.com
 (2603:10b6:a03:1af::11)
authentication-results: spf=none (sender IP is )
 smtp.mailfrom=MChang@suse.com; 
x-ms-exchange-messagesentrepresentingtype: 1
x-originating-ip: [60.251.47.116]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: b8c47179-e887-4e46-9e62-08d7633eab8c
x-ms-traffictypediagnostic: BY5PR18MB3186:
x-ms-exchange-purlcount: 2
x-ms-exchange-transport-forked: True
x-microsoft-antispam-prvs: <BY5PR18MB3186D190678BAC219010B37FAB780@BY5PR18MB3186.namprd18.prod.outlook.com>
x-ms-oob-tlc-oobclassifiers: OLM:8882;
x-forefront-prvs: 0214EB3F68
x-forefront-antispam-report: SFV:NSPM;
 SFS:(10019020)(4636009)(7916004)(376002)(396003)(39860400002)(346002)(366004)(136003)(199004)(189003)(55236004)(52116002)(66556008)(26005)(64756008)(6116002)(102836004)(3846002)(66946007)(33716001)(386003)(66476007)(2906002)(14444005)(256004)(14454004)(966005)(6436002)(8676002)(25786009)(6306002)(478600001)(316002)(6246003)(9686003)(81166006)(6512007)(81156014)(99286004)(6506007)(186003)(6486002)(8936002)(33656002)(476003)(86362001)(66066001)(486006)(76176011)(1076003)(229853002)(66446008)(446003)(11346002)(5660300002)(6916009)(305945005)(7736002)(71200400001)(71190400001)(80792005);
 DIR:OUT; SFP:1102; SCL:1; SRVR:BY5PR18MB3186;
 H:BY5PR18MB3122.namprd18.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; A:1; MX:1; 
received-spf: None (protection.outlook.com: suse.com does not designate
 permitted sender hosts)
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: Yzqnd67+Cl7QJWjM5kVy5CFvqjyjyFePy8R4tFA1sC4z/wzwXrIfF1Nvb9ws58ldeh0JMY7doxSx00cZwsBpslPxxkMCQn1HVqBDtOdYQ2WvpSQW19C2ShK+Zco3i6paf8voAOEFIw18D/DJz1pc8YBVO5VOIU36TTVqe2pWiQrd44Dp6WlZtcxi/TzVQkI6GaQLWzOts2ICqf1wUZ2skHOZy9HtrT8YzA0oOXo5vec/redurV5whlOEMHItAYwNU2ytHeawZUaCaDl71/eURI5R6GZQBoWj/aYtl81sj/geXifEDWfghRlDseTUtSC8Et8QGRGPsMH7sNa9aysec8cEo9/0LrLhF2ytwX1fJLgwLRK0wm/IQIWlbEtMO3QhVWKqRv16RxiXvXav9DhMYGENo4Ou1WlP4CnPRuh8RL+8IemPX1TTjUcapt3ugXu8QhrFx1TG7p3Six+DDTr2y4S19BqiD6r/yS5coNpP0is=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <716AF4C9B649BC48B5996516E4AB6240@namprd18.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-Network-Message-Id: b8c47179-e887-4e46-9e62-08d7633eab8c
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Nov 2019 04:55:11.7054 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OBPx6OgFf7p/UgzGj7ovqimRXedoKvcS13xo+xtqoDTFIdeLcqGR8/qCx/79CKmE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR18MB3186
X-OriginatorOrg: suse.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 15.124.2.86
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
X-List-Received-Date: Thu, 07 Nov 2019 04:55:34 -0000

On Wed, Nov 06, 2019 at 11:15:04AM -0800, Vladimir 'phcoder' Serbinenko wro=
te:
> Please don't do it this way. The right solution is to move it to separate
> module and include zstd module when needed.

I fully agree to work out a proper solution, but before that I think it
is necessary to stop it from spread out going forward, as the running
system upgrading to new version could be affected and the consequence is
fatal - an unbootable system, qualified to be show stopper imho.

> Not everybody uses btrfs
> embedded area. I recommend not to use it. Using mbr gap or BBP is the
> recommended way.

The problem here is existing installation would fail to update to new
grub version if it is using btrfs bootloader area. For new installation
certainly we could recommend them to do so. or btrfs zstd support will
be disabled if using a btrfs bootloader area.

Thanks,
Michael

>=20
> On Tue, 5 Nov 2019, 01:25 Michael Chang, <MChang@suse.com> wrote:
>=20
> > The zstd support in btrfs has dependenciy to zstd module and core.img
> > grows its size significantly to 75KB on my system. The resulted image
> > cannot be installed into btrfs bootloader area in the size of 64KB and
> > eventually fails with following message.
> >
> > /usr/sbin/grub-install: warning: your core.img is unusually large.  It
> > won't fit in the embedding area.
> > /usr/sbin/grub-install: error: filesystem `btrfs' doesn't support
> > blocklists.
> >
> > The patch disabled the zstd support of btrfs in pc-bios platform to
> > avoid the regression. The resulting size is 56KB, albeit a bit too clos=
e
> > to the 64KB but works. This is simple workaround until a proper fix
> > landed upstream.
> >
> > Signed-off-by: Michael Chang <mchang@suse.com>
> > ---
> >  grub-core/fs/btrfs.c | 18 ++++++++++++++++++
> >  1 file changed, 18 insertions(+)
> >
> > diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> > index 48bd3d04a..8f98892d3 100644
> > --- a/grub-core/fs/btrfs.c
> > +++ b/grub-core/fs/btrfs.c
> > @@ -17,6 +17,7 @@
> >   *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> >   */
> >
> > +#ifndef GRUB_MACHINE_PCBIOS
> >  /*
> >   * Tell zstd to expose functions that aren't part of the stable API, w=
hich
> >   * aren't safe to use when linking against a dynamic library. We vendo=
r
> > in a
> > @@ -24,6 +25,7 @@
> >   * functions to provide our own allocator, which uses grub_malloc(), t=
o
> > zstd.
> >   */
> >  #define ZSTD_STATIC_LINKING_ONLY
> > +#endif
> >
> >  #include <grub/err.h>
> >  #include <grub/file.h>
> > @@ -35,7 +37,9 @@
> >  #include <grub/lib/crc.h>
> >  #include <grub/deflate.h>
> >  #include <minilzo.h>
> > +#ifndef GRUB_MACHINE_PCBIOS
> >  #include <zstd.h>
> > +#endif
> >  #include <grub/i18n.h>
> >  #include <grub/btrfs.h>
> >  #include <grub/crypto.h>
> > @@ -56,8 +60,10 @@ GRUB_MOD_LICENSE ("GPLv3+");
> >  #define GRUB_BTRFS_LZO_BLOCK_MAX_CSIZE (GRUB_BTRFS_LZO_BLOCK_SIZE + \
> >                                      (GRUB_BTRFS_LZO_BLOCK_SIZE / 16) +=
 64
> > + 3)
> >
> > +#ifndef GRUB_MACHINE_PCBIOS
> >  #define ZSTD_BTRFS_MAX_WINDOWLOG 17
> >  #define ZSTD_BTRFS_MAX_INPUT     (1 << ZSTD_BTRFS_MAX_WINDOWLOG)
> > +#endif
> >
> >  typedef grub_uint8_t grub_btrfs_checksum_t[0x20];
> >  typedef grub_uint16_t grub_btrfs_uuid_t[8];
> > @@ -229,7 +235,9 @@ struct grub_btrfs_extent_data
> >  #define GRUB_BTRFS_COMPRESSION_NONE 0
> >  #define GRUB_BTRFS_COMPRESSION_ZLIB 1
> >  #define GRUB_BTRFS_COMPRESSION_LZO  2
> > +#ifndef GRUB_MACHINE_PCBIOS
> >  #define GRUB_BTRFS_COMPRESSION_ZSTD 3
> > +#endif
> >
> >  #define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100
> >
> > @@ -1229,6 +1237,7 @@ grub_btrfs_read_inode (struct grub_btrfs_data *da=
ta,
> >    return grub_btrfs_read_logical (data, elemaddr, inode, sizeof (*inod=
e),
> > 0);
> >  }
> >
> > +#ifndef GRUB_MACHINE_PCBIOS
> >  static void *grub_zstd_malloc (void *state __attribute__((unused)),
> > size_t size)
> >  {
> >    return grub_malloc (size);
> > @@ -1318,6 +1327,7 @@ err:
> >
> >    return ret;
> >  }
> > +#endif
> >
> >  static grub_ssize_t
> >  grub_btrfs_lzo_decompress(char *ibuf, grub_size_t isize, grub_off_t of=
f,
> > @@ -1494,8 +1504,12 @@ grub_btrfs_extent_read (struct grub_btrfs_data
> > *data,
> >
> >        if (data->extent->compression !=3D GRUB_BTRFS_COMPRESSION_NONE
> >           && data->extent->compression !=3D GRUB_BTRFS_COMPRESSION_ZLIB
> > +#ifndef GRUB_MACHINE_PCBIOS
> >           && data->extent->compression !=3D GRUB_BTRFS_COMPRESSION_LZO
> >           && data->extent->compression !=3D GRUB_BTRFS_COMPRESSION_ZSTD=
)
> > +#else
> > +         && data->extent->compression !=3D GRUB_BTRFS_COMPRESSION_LZO)
> > +#endif
> >         {
> >           grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> >                       "compression type 0x%x not supported",
> > @@ -1535,6 +1549,7 @@ grub_btrfs_extent_read (struct grub_btrfs_data *d=
ata,
> >                   !=3D (grub_ssize_t) csize)
> >                 return -1;
> >             }
> > +#ifndef GRUB_MACHINE_PCBIOS
> >           else if (data->extent->compression =3D=3D
> > GRUB_BTRFS_COMPRESSION_ZSTD)
> >             {
> >               if (grub_btrfs_zstd_decompress (data->extent->inl,
> > data->extsize -
> > @@ -1544,6 +1559,7 @@ grub_btrfs_extent_read (struct grub_btrfs_data *d=
ata,
> >                   !=3D (grub_ssize_t) csize)
> >                 return -1;
> >             }
> > +#endif
> >           else
> >             grub_memcpy (buf, data->extent->inl + extoff, csize);
> >           break;
> > @@ -1581,10 +1597,12 @@ grub_btrfs_extent_read (struct grub_btrfs_data
> > *data,
> >                 ret =3D grub_btrfs_lzo_decompress (tmp, zsize, extoff
> >                                     + grub_le_to_cpu64
> > (data->extent->offset),
> >                                     buf, csize);
> > +#ifndef GRUB_MACHINE_PCBIOS
> >               else if (data->extent->compression =3D=3D
> > GRUB_BTRFS_COMPRESSION_ZSTD)
> >                 ret =3D grub_btrfs_zstd_decompress (tmp, zsize, extoff
> >                                     + grub_le_to_cpu64
> > (data->extent->offset),
> >                                     buf, csize);
> > +#endif
> >               else
> >                 ret =3D -1;
> >
> > --
> > 2.16.4
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


