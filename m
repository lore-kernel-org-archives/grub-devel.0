Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hqb4z-0003xi-6X
	for mharc-grub-devel@gnu.org; Thu, 25 Jul 2019 06:34:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34105)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <MChang@suse.com>) id 1hqb4x-0003xT-7w
 for grub-devel@gnu.org; Thu, 25 Jul 2019 06:34:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1hqb4v-000086-Sq
 for grub-devel@gnu.org; Thu, 25 Jul 2019 06:34:31 -0400
Received: from m4a0039g.houston.softwaregrp.com ([15.124.2.85]:38005)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1hqb4v-000051-IL
 for grub-devel@gnu.org; Thu, 25 Jul 2019 06:34:29 -0400
Received: FROM m4a0039g.houston.softwaregrp.com (15.120.17.146) BY
 m4a0039g.houston.softwaregrp.com WITH ESMTP FOR grub-devel@gnu.org;
 Thu, 25 Jul 2019 10:34:21 +0000
Received: from M4W0335.microfocus.com (2002:f78:1193::f78:1193) by
 M4W0334.microfocus.com (2002:f78:1192::f78:1192) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Thu, 25 Jul 2019 10:27:07 +0000
Received: from NAM01-BY2-obe.outbound.protection.outlook.com (15.124.8.10) by
 M4W0335.microfocus.com (15.120.17.147) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Thu, 25 Jul 2019 10:27:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=E+rPBRKDZ9JmfmiNGem+yGC10MBY6KNKAqu28kejapJu72d6P1PaH8tWpi7nWRF0VC7l4O3saXh3ZYgYMBN/dHLDzolWX1naBMu0/pm3y8cEavfTMdq6aLNRFQmVEE02weyrMFzEozXEZ7OvHE8uwzMFx25IYLurcRZwV4iWRFGiIYAv2OA6XDqEtQ7S1BSCVPc3oNPv+VhAnow5/mv3N2uJ6Vf1Tcvgp9wTD03vVX0i2mAeomwhbSKv2qaSsRMJbBg416GpY6VNn9SnXomC9dsQrL8E9VWzwnkrWXH21KnlD0pcuxMo5chh3qIXPtR0mMrZzB41TTwRR6y9xnPWEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2YCWzuVxcBWGZ+JSMSUeXb5F1mS5WJhwstdmD84r604=;
 b=I5OPyd9zwGxRzuVzY/xuHYC/V5hyNZ6fv4o9JMMkSczhBzPCoq2zP+adhTvSCw1ojilIztbWIvmjSW80yVG7tVdW1ytKxgP8kIUbvaM5PzDH9hExSBGkE6wZttaovzsJXrtv6WgwTqifTavoi3/twFdZtsv+bIjxbITzmvehH4JeecmMtg7VQLnX1lOw+zYpalEh/wmbpmAlI9VfKBfOed5WWJ7xRa4bkb8d8fk9Xv1iP4q9eJEP6PL5A3Nqtw9IgRg25sg95eUjqlh3VcvtNPiw9sAgus9cirTcDPvHNxTQYpTYAC00SGxKRC17cz/0dF1awK1It/V202Xv1Dsmhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1;spf=pass
 smtp.mailfrom=suse.com;dmarc=pass action=none header.from=suse.com;dkim=pass
 header.d=suse.com;arc=none
Received: from BY5PR18MB3122.namprd18.prod.outlook.com (10.255.139.11) by
 BY5PR18MB3265.namprd18.prod.outlook.com (10.255.138.22) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2115.13; Thu, 25 Jul 2019 10:27:06 +0000
Received: from BY5PR18MB3122.namprd18.prod.outlook.com
 ([fe80::708f:ba93:987d:c3cb]) by BY5PR18MB3122.namprd18.prod.outlook.com
 ([fe80::708f:ba93:987d:c3cb%7]) with mapi id 15.20.2094.017; Thu, 25 Jul 2019
 10:27:06 +0000
From: Michael Chang <MChang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] 30_os-prober: Provide GRUB_OS_PROBER_DISABLE_DEBUG
Thread-Topic: [PATCH] 30_os-prober: Provide GRUB_OS_PROBER_DISABLE_DEBUG
Thread-Index: AQHVOu+qfIl662MfYUiGdKlMfVF6OKbL3oItgAD7tACAC7x4C4ACmmwA
Date: Thu, 25 Jul 2019 10:27:06 +0000
Message-ID: <20190725102658.GB29785@mazu>
References: <20190715092821.10128-1-mchang@suse.com>
 <20190715162654.GA3712@riva.ucam.org> <20190716072819.GA32066@mazu>
 <20190723184112.GB2857@riva.ucam.org>
In-Reply-To: <20190723184112.GB2857@riva.ucam.org>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-clientproxiedby: HK2PR02CA0210.apcprd02.prod.outlook.com
 (2603:1096:201:20::22) To BY5PR18MB3122.namprd18.prod.outlook.com
 (2603:10b6:a03:1af::11)
authentication-results: spf=none (sender IP is )
 smtp.mailfrom=MChang@suse.com; 
x-ms-exchange-messagesentrepresentingtype: 1
x-originating-ip: [202.47.205.198]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: b6c83958-cd0f-40db-2575-08d710eaa463
x-microsoft-antispam: BCL:0; PCL:0;
 RULEID:(2390118)(7020095)(4652040)(8989299)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(5600148)(711020)(4605104)(1401327)(2017052603328)(7193020);
 SRVR:BY5PR18MB3265; 
x-ms-traffictypediagnostic: BY5PR18MB3265:
x-ms-exchange-purlcount: 1
x-microsoft-antispam-prvs: <BY5PR18MB3265AF716C50A22944B85573ABC10@BY5PR18MB3265.namprd18.prod.outlook.com>
x-ms-oob-tlc-oobclassifiers: OLM:6108;
x-forefront-prvs: 0109D382B0
x-forefront-antispam-report: SFV:NSPM;
 SFS:(10019020)(7916004)(4636009)(136003)(396003)(366004)(39860400002)(346002)(376002)(189003)(199004)(8676002)(6436002)(9686003)(14454004)(6512007)(6306002)(2906002)(81166006)(81156014)(68736007)(8936002)(3846002)(478600001)(6116002)(7736002)(966005)(80792005)(66066001)(33656002)(6486002)(229853002)(6916009)(486006)(316002)(6506007)(52116002)(66946007)(99286004)(186003)(26005)(76176011)(446003)(476003)(11346002)(102836004)(33716001)(6246003)(386003)(305945005)(71200400001)(71190400001)(66446008)(86362001)(1076003)(4744005)(256004)(5660300002)(66476007)(66556008)(64756008)(53936002)(25786009);
 DIR:OUT; SFP:1102; SCL:1; SRVR:BY5PR18MB3265;
 H:BY5PR18MB3122.namprd18.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: suse.com does not designate
 permitted sender hosts)
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam-message-info: jbQtT/iulK90EGX+9IBSzwIxq0d72NEr12RyRgz2Kx0YG64QlS6jWKRtXl583Dt1jrIceyn/rxxlq9olvwN68hIsLWY2lCKHqJZammUptMyrKz6VPBMYK9kOha7iYif7fcydSebHDD2eE9YhsO28krSWnq4fU/Amp3NYyVylk73fRlZHRKOBVlyuBEkdNiHSXXXp+nxIVjDS0C/KcuWJPhWFawb9B4Bl7Xi4hvhiDc8GyVyOjc9YOnQ9guHaNdhT7wQadwHD9w69exIwtqtXs/6/ut8n/h4SNqDSyiOly1SMwjliY8t+MWHr2Oz9vQ52doj/Dp6ScLdjcMjPyv5sLHL4Y5r+cZaF4iQMFxMl9mNHX4gRZRFsn/nKqP6GAzNwK9o4JM5EjRvsiVVhQWGVLSquG/O0UvvQDd75t6jZvDA=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <9DFE1E715E482B40A7D52B805B407056@namprd18.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-Network-Message-Id: b6c83958-cd0f-40db-2575-08d710eaa463
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Jul 2019 10:27:06.4356 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MChang@suse.com
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR18MB3265
X-OriginatorOrg: suse.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Thu, 25 Jul 2019 10:34:32 -0000

On Tue, Jul 23, 2019 at 07:41:12PM +0100, Colin Watson wrote:
> On Tue, Jul 16, 2019 at 07:28:32AM +0000, Michael Chang wrote:
> > What about changing the os-prober default to disable the debug output ?
>=20
> I haven't thought about it in detail, but that seems reasonable enough.
> Could you file a bug report against os-prober in Debian?

I just filed it to Debian. Please let me know if you don't get the copy
of it.

Thanks,
Michael

>=20
> --=20
> Colin Watson                                       [cjwatson@ubuntu.com]
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

