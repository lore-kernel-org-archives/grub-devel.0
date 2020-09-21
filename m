Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kKMTP-0004TM-M6
	for mharc-grub-devel@gnu.org; Mon, 21 Sep 2020 10:07:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58814)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wasim.khan@nxp.com>)
 id 1kKHZf-0002ac-2V; Mon, 21 Sep 2020 04:53:27 -0400
Received: from mail-db8eur05on2051.outbound.protection.outlook.com
 ([40.107.20.51]:20252 helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wasim.khan@nxp.com>)
 id 1kKHZc-0005EL-VR; Mon, 21 Sep 2020 04:53:26 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=N87T0hn6UPnPACb7cUA5j6wRbBGrrIFZDz3CdC52orqXCFwdFK8XXT5b0kvPjYfjzJLvJOq3B61JoMF25lrDPZ3cSN7u7vYwuZkggAA0GwFYdtFD4+V0ZFFNDKfuJj5rKOk3JfBoWxfunUFLA0NdEu2ae41KQW17hvtLsHydP2bWZy+qDLvSs4byTbD/rhPj23LGMws1MG6EluLd2olRqdeiKg5foFT8c5ziLuHzVrNO7BdM+dlL0zPkLymGchgc0SskGmC3z/xOoiadnyzqB6s1o4HDvhzVRJnQbfxuTFVTkfDzJ8KfW9KvwGFedBvjEi3hFTFpvmjRwVMgAx5yzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Chaa3au/DuGE3KbWot6FrZp6Uw0X4zYzH8gKc47ypvs=;
 b=hsv36V/f+9gG/YhC5VAYMiQe5CHDwMQZZTkVX95ZTJOrF+tzOD9557+oe/hXerQ9fVcYdN+oujJ9Hkfftk7BYCH596nfwcCgo0yeT66DC6PnchSobejPhGOwO5JE1o7PE9HAQrYr1AFXeq1FgQUdE59+LcmRHzan16Er//cL0FTNEMfjDnddzFSuuXyS518eZ4r0xHcezIFj3XiAEowwbYqt47z3SarHTByBhzKm1PT4Nkyu0ee7lGfjTX57fw46SP1m1z5Wn7GqksgtXuNA9HgeAxmchngzcTqrjMrxZ8xe3Hf3przsndxzK99iV9NMFvMJQ49zCzsJCimrHhmGJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector2; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Chaa3au/DuGE3KbWot6FrZp6Uw0X4zYzH8gKc47ypvs=;
 b=Gb+SVS0x9PYiCS7EkfQ/A+ETY0A/RGi/HNbU+KQeHD2ulUnhBQycBIdl0gCSroEWOdBoTu34IWP5HJ1kdFKSnMr0DxP86G2jJLxmGWZLaVl8c+982Xtk3ACqWsczZL27xwg59rkATylBmylzauev/R+LuqKJnsil4JqZ0rNcS/I=
Received: from VE1PR04MB6702.eurprd04.prod.outlook.com (2603:10a6:803:123::13)
 by VI1PR04MB5294.eurprd04.prod.outlook.com (2603:10a6:803:5a::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3391.19; Mon, 21 Sep
 2020 08:53:20 +0000
Received: from VE1PR04MB6702.eurprd04.prod.outlook.com
 ([fe80::1dce:f6ac:a750:5ed0]) by VE1PR04MB6702.eurprd04.prod.outlook.com
 ([fe80::1dce:f6ac:a750:5ed0%6]) with mapi id 15.20.3391.017; Mon, 21 Sep 2020
 08:53:19 +0000
From: Wasim Khan <wasim.khan@nxp.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>, "bug-grub@gnu.org"
 <bug-grub@gnu.org>, "help-grub@gnu.org" <help-grub@gnu.org>,
 "commit-grub@gnu.org" <commit-grub@gnu.org>
Subject: grub-mkstandalone Error
Thread-Topic: grub-mkstandalone Error
Thread-Index: AdaP9CzISvV9o4jXQ2yT7oRkUkFYnw==
Date: Mon, 21 Sep 2020 08:53:19 +0000
Message-ID: <VE1PR04MB67027E976A4DC0DF84F0E337903A0@VE1PR04MB6702.eurprd04.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=nxp.com;
x-originating-ip: [157.37.155.72]
x-ms-publictraffictype: Email
x-ms-office365-filtering-ht: Tenant
x-ms-office365-filtering-correlation-id: 9ff00cc6-693a-4b09-513a-08d85e0bc9fd
x-ms-traffictypediagnostic: VI1PR04MB5294:
x-microsoft-antispam-prvs: <VI1PR04MB52944FA1A39F497EC63EFC42903A0@VI1PR04MB5294.eurprd04.prod.outlook.com>
x-ms-oob-tlc-oobclassifiers: OLM:7219;
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: BQasJ8YCaoNHFGOlTsGzac26cOQ6u0TyijdRIfZdIpInhPh6js08l5jxnuG6y+ADGNHU+0cXDdHVlnBmk7HfZWdYEjq+xcpnx2Avk89O6tTqDyE8UKfOTnxSG+MwVGQyYpjYsz/sQzydTY0mg6rQUt8vI3ACxCZU5a6NFwqzzUcYEQxuHNjtBGQwJmjHk0rLQd9Dj65e8un/Vjh87/HphFOvOta/bX8Qh+f5L/TJ/GaNLE5qZzH8xRJBbQIbeM3x6xb4owymeZYG+j8dZfVufKTEoVfqrMeMzg2J3madZk5DK+UHCfym1SFS16sKe4saba2EdxQmCtJ4JSsXFdoO2A==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VE1PR04MB6702.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(4636009)(136003)(396003)(39860400002)(376002)(346002)(366004)(33656002)(478600001)(6506007)(7696005)(8936002)(55016002)(9686003)(2906002)(450100002)(8676002)(26005)(3480700007)(64756008)(66556008)(66446008)(52536014)(76116006)(186003)(5660300002)(66476007)(71200400001)(66946007)(110136005)(316002)(44832011)(4744005)(86362001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata: ayXpTZcHfKR2ZlHMrWUNoq9fU9jSfbgAetnZ4oqPZo8xsI0OVQv6dCi56KiPgmbVwiNrgtV8MgQUPuQWUwY0qYBjYirJIJIjjaxWEFN6dD8OoRN5k1Hq9bYS7qDQeAzVZyDdySpsc8vkSrePk7Y4HT0DiH/Kcike0YLOv2Uq8btUraysyP3XQyTCh+ZFyuJXxW7q3q2NbLqxHFNwBk9e8FAeNRIU9oK5CWonMxHpf25zGIUdyRO6NIi+cZTfI72+4Fbip+1u1YS7saMlkAA/GAXDT5/gnQgLZqLM4k8gZ16C6j+v0xXTllk2YjtZEug6HWZ1dQUyRDaLzbT3fRXS6s6+TMJh36GPrLFZ1SC6bnIWNwPNZI4NCgrZoId4mm/epWUDmXSQscm+7qf6slVRy6lD1GtxzUaXHiX+xCX0/BFWp1J5jq0XtouHNMhQ1QePOWZjTAM9UQ/F4zVMEmb2cR9Q1QreBO+mfpG9urb6URWmzAtQDFR7ivM8l8l2ZcTMq/ZnF1mhQZbbZ3LZpKhgmd0IuEWjL870A9bmjJVistgFJPyASc5sD0O/vIJlqLwqpveotJbuzmA676LbF/WuX2lcJq8ux2P+cPO35pS27bcnuWS0Zqxj6zhltGTVzXUhaUe5CFZkq99YrlRazJ7bDA==
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB6702.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ff00cc6-693a-4b09-513a-08d85e0bc9fd
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Sep 2020 08:53:19.7959 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YtRv9/KY80WL/QXIQergVNf+KMa5oBHV6oofHoValrruxjo/XyHCG5nQR8GyvYpuNkzBNjdonTG1sHwTsI+Zng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB5294
Received-SPF: pass client-ip=40.107.20.51; envelope-from=wasim.khan@nxp.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/21 04:53:21
X-ACL-Warn: Detected OS   = Windows NT kernel [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Sep 2020 10:07:18 -0400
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
X-List-Received-Date: Mon, 21 Sep 2020 08:53:27 -0000

Hi,

I am facing below error while generating standalone image if I use Linaro G=
CC 7.4-2019.02 toolchain.

$ grub-mkstandalone --directory=3D./grub-core -O arm64-efi -o grub.efi --mo=
dules "tftp net efinet gzio linux efifwsetup part_gpt part_msdos font gfxte=
rm all_video" /boot/grub/grub.cfg=3D./grub.cfg
grub-mkstandalone: error: relocation 0x113 is not implemented yet.

Above command works fine if I use linaro-5.4.1 toolchain.
Can somebody please help to know why the issues is coming with newer toolch=
ain (like GCC 7.4-2019.02) and any fix for that ?


Regards,
Wasim

