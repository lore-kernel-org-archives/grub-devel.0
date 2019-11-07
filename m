Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSbNL-0005C3-Db
	for mharc-grub-devel@gnu.org; Thu, 07 Nov 2019 01:34:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37962)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <MChang@suse.com>) id 1iSbNJ-0005Bq-AA
 for grub-devel@gnu.org; Thu, 07 Nov 2019 01:34:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1iSbNG-00032M-IE
 for grub-devel@gnu.org; Thu, 07 Nov 2019 01:34:31 -0500
Received: from m4a0039g.houston.softwaregrp.com ([15.124.2.85]:44956)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1iSbNG-000313-4Q
 for grub-devel@gnu.org; Thu, 07 Nov 2019 01:34:30 -0500
Received: FROM m4a0039g.houston.softwaregrp.com (15.120.17.146) BY
 m4a0039g.houston.softwaregrp.com WITH ESMTP FOR grub-devel@gnu.org;
 Thu,  7 Nov 2019 06:33:21 +0000
Received: from M4W0335.microfocus.com (2002:f78:1193::f78:1193) by
 M4W0334.microfocus.com (2002:f78:1192::f78:1192) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Thu, 7 Nov 2019 06:34:14 +0000
Received: from NAM02-SN1-obe.outbound.protection.outlook.com (15.124.8.10) by
 M4W0335.microfocus.com (15.120.17.147) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Thu, 7 Nov 2019 06:34:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Equp6SUHDMugbSgPjJxTaPu2Z3unExuZlIWa8X3Ck8M8wvO5RZparzq9xdnpfokglWd2saoVkYGkAVh1K8U/xf3dQN/pNfER2U6zSG9xaS4kT5TKl0qm+0GG/b/DuN+vmg/MBvnvdzNEFSFcKhQTXOJ6llQoMB9EL2+KA8Schg46fAPu8vQBdzc1eaU98/w9mAc9aXsLZYuboebvtvsyuCnB0gp6+Sz/9QPjDxrd2jCU8w66cmdjh5D+mMqQ5MQ1iK2OCIzj80Czm5gTK+9e23/x1siI/KhP7yiDdwneVQ1Irxs3jCal+CzfQf/Bo1VoDUqEpycPjV7XScn/EV6HvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wUheOCS0SrZ8zgzJbXqOtxcswVUhpr0Dhv+63AxYsQs=;
 b=A5GobyGIPO0Tkkw+mV0Csl/FD6cv20a/KpyqAadDdIj8BtuXelqj/dS0IKujAxJrC64yi0O2ARLxHzWBKuGG4V+oq5JIB0R4dQnGTXVTVUUka535Fp90UcRToP5retc5A9kgMH9xxUP3MrmvvKoK2NjGel26z3icpyBec7zpIF/Nr9nY3yDGRtaE8Sb6RIPB8UJt4hn42mQVcZChukFg+i+TaBHhV85gAhbyaL3wU+b61lOG3yI305A20BcPoPhoZnb/+aOe5UPqeaMAQ1cEpDdEjqdjidF3Wex7fTIL+9npOLdU4Zh9bFVU3YZemzI8778aRnY37RiMUGA21Z90dA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Received: from BY5PR18MB3122.namprd18.prod.outlook.com (10.255.139.11) by
 BY5PR18MB3204.namprd18.prod.outlook.com (10.255.137.151) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2408.24; Thu, 7 Nov 2019 06:34:14 +0000
Received: from BY5PR18MB3122.namprd18.prod.outlook.com
 ([fe80::297d:fc41:ae2a:13d9]) by BY5PR18MB3122.namprd18.prod.outlook.com
 ([fe80::297d:fc41:ae2a:13d9%5]) with mapi id 15.20.2408.025; Thu, 7 Nov 2019
 06:34:13 +0000
From: Michael Chang <MChang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] btrfs: disable zstd support for i386-pc
Thread-Topic: [PATCH] btrfs: disable zstd support for i386-pc
Thread-Index: AQHVk7oyIbCUx3tbMUWvt7qXiTPxAKd+F0oAgAEr9gA=
Date: Thu, 7 Nov 2019 06:34:13 +0000
Message-ID: <20191107063406.GB4084@mazu>
References: <20191105091949.29559-1-mchang@suse.com>
 <20191106124030.GB9344@twin.jikos.cz>
In-Reply-To: <20191106124030.GB9344@twin.jikos.cz>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-clientproxiedby: HK0PR03CA0109.apcprd03.prod.outlook.com
 (2603:1096:203:b0::25) To BY5PR18MB3122.namprd18.prod.outlook.com
 (2603:10b6:a03:1af::11)
authentication-results: spf=none (sender IP is )
 smtp.mailfrom=MChang@suse.com; 
x-ms-exchange-messagesentrepresentingtype: 1
x-originating-ip: [60.251.47.116]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: e64c7470-1824-4208-d536-08d7634c8163
x-ms-traffictypediagnostic: BY5PR18MB3204:
x-ms-exchange-purlcount: 1
x-ms-exchange-transport-forked: True
x-microsoft-antispam-prvs: <BY5PR18MB320457362BBAB5A9116BB995AB780@BY5PR18MB3204.namprd18.prod.outlook.com>
x-ms-oob-tlc-oobclassifiers: OLM:9508;
x-forefront-prvs: 0214EB3F68
x-forefront-antispam-report: SFV:NSPM;
 SFS:(10019020)(4636009)(7916004)(346002)(136003)(396003)(39860400002)(376002)(366004)(189003)(199004)(52116002)(8676002)(5660300002)(6512007)(99286004)(476003)(81156014)(66066001)(64756008)(66556008)(66476007)(26005)(6306002)(9686003)(66946007)(81166006)(66446008)(1076003)(386003)(229853002)(6506007)(11346002)(2906002)(76176011)(486006)(33716001)(186003)(6246003)(446003)(33656002)(102836004)(966005)(80792005)(6436002)(478600001)(6486002)(256004)(14444005)(14454004)(316002)(8936002)(86362001)(55236004)(6116002)(305945005)(6916009)(7736002)(71190400001)(3846002)(71200400001)(45080400002)(25786009);
 DIR:OUT; SFP:1102; SCL:1; SRVR:BY5PR18MB3204;
 H:BY5PR18MB3122.namprd18.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: suse.com does not designate
 permitted sender hosts)
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: KAzpv1Bw8h0fWTvyC32KzJvaEHqjh17usfimhpB5hUqiZp2hBPLB8a+2FGNWxKmbiOlQ4w2wKcUY5MEfUIARBhZqUuJDoS5VqUXDraOqV7TNiqf7OhZwmCigaL6Lk5OgnEJlO4M2f5cgFTOQy0cJ+vzdXkQAwRM487ixJNUoEMJc+UaB/QneIfOZzJQGbGGUHvrJZU0S9nGyrXq5L6LOA1H8zv11hFUD7WMlBmkxOiq597q8jq30sP4mKNuniuBWyblSo4EKwToDX0tath8YsC7UMfijvCtpW2AIVOcKY8Hb+zidB0ci7X1XrTsFBJvnUIjl5hFP1E3Ak86N2XKBflVlk4aN4l7z3c5ke9iYIOcdxLSmCMX//X+YJ2jYWwAkh1/zNaokeq5TsozeUbSLkNLXIjSuFPKFCOr2vmfZjA8lbipD5MCnLkG2lYSxbgC0Qd3kT1pxN18lYLK7RJClbWkniGTl1I+91k4NzpAudj4=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <5BD5D262DCE182439B95EC8FFCC69B8F@namprd18.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-Network-Message-Id: e64c7470-1824-4208-d536-08d7634c8163
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Nov 2019 06:34:13.8010 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4q3Hv86YDVmye7z9PPeUwHlxajNj1SqTjNq7Tr5RotwX4xdD6Wom3q9kImbpImE+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR18MB3204
X-OriginatorOrg: suse.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 15.124.2.85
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
X-List-Received-Date: Thu, 07 Nov 2019 06:34:34 -0000

On Wed, Nov 06, 2019 at 01:40:30PM +0100, David Sterba wrote:
> On Tue, Nov 05, 2019 at 09:19:59AM +0000, Michael Chang wrote:
> > The zstd support in btrfs has dependenciy to zstd module and core.img
> > grows its size significantly to 75KB on my system. The resulted image
> > cannot be installed into btrfs bootloader area in the size of 64KB and
> > eventually fails with following message.
> >=20
> > /usr/sbin/grub-install: warning: your core.img is unusually large.  It
> > won't fit in the embedding area.
> > /usr/sbin/grub-install: error: filesystem `btrfs' doesn't support
> > blocklists.
> >=20
> > The patch disabled the zstd support of btrfs in pc-bios platform to
> > avoid the regression. The resulting size is 56KB, albeit a bit too clos=
e
> > to the 64KB but works. This is simple workaround until a proper fix
> > landed upstream.
>=20
> So combination zstd+btrfs+i386-pc never worked?

It works for mbr gap, however we used to encounter some system shipped
by Microsoft Windows still having its mbr gap aligned to cylinder
boundary, which is usually 63 sectors. Therefore we could only fallback
to btrfs bootloader area if mbr gap is found to be too small and now
that the solution is no longer appropriate.

> Removing support for
> zstd could lead to unbootable system, but if that has never worked
> before it'd be ok to make the build conditional.

So far didn't have the request to enable btrfs zstd compression for the
root filesystem. But with new grub supporting it, the request might come
up in the future and hope we could have solution for i386-pc at that
time.

>=20
> Looking at zstd code, does not seem to be easy to squeeze the asm to
> something like 64-56=3D8K.

Another solution from Vladmir is making the zstd support a separate
module and loading on demand. I personally think it is better than
reducing the size as the same situation could still come up in the
future.

Thanks,
Michael

>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

