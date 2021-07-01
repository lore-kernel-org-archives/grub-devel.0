Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lyyXA-0003ht-4E
	for mharc-grub-devel@gnu.org; Thu, 01 Jul 2021 11:23:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52200)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1lyyX8-0003hF-6G
 for grub-devel@gnu.org; Thu, 01 Jul 2021 11:23:18 -0400
Received: from mail-db8eur05on2044.outbound.protection.outlook.com
 ([40.107.20.44]:30720 helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1lyyX5-0006cH-8q
 for grub-devel@gnu.org; Thu, 01 Jul 2021 11:23:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1VT0UWUxCx606yKpl09iUwFRSqlxa6reu8MMsfmLbeo=;
 b=wVR0dkg7+HGQdUO69QNvsIOpEFq5f0k3ev+ESuXqX7stZFa21DPME8M/FzPFh4R2lRjjDJ8pMFJWl6w3+rUYKn3mkeow27TYg2ML6AjCGHZaHhCsgRuW3F9JRpcwgOjJKh1KDR0PEoPdGqwTM/xHlhZ+i8SqFKrtinXHr7hIMbE=
Received: from AM6P195CA0070.EURP195.PROD.OUTLOOK.COM (2603:10a6:209:87::47)
 by VE1PR08MB5117.eurprd08.prod.outlook.com (2603:10a6:803:109::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4287.23; Thu, 1 Jul
 2021 15:23:11 +0000
Received: from VE1EUR03FT043.eop-EUR03.prod.protection.outlook.com
 (2603:10a6:209:87:cafe::64) by AM6P195CA0070.outlook.office365.com
 (2603:10a6:209:87::47) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4287.22 via Frontend
 Transport; Thu, 1 Jul 2021 15:23:11 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 63.35.35.123)
 smtp.mailfrom=arm.com; gnu.org; dkim=pass (signature was verified)
 header.d=armh.onmicrosoft.com;gnu.org; dmarc=pass action=none
 header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 63.35.35.123 as permitted sender) receiver=protection.outlook.com;
 client-ip=63.35.35.123; helo=64aa7808-outbound-1.mta.getcheckrecipient.com;
Received: from 64aa7808-outbound-1.mta.getcheckrecipient.com (63.35.35.123) by
 VE1EUR03FT043.mail.protection.outlook.com (10.152.19.122) with
 Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4287.22 via Frontend Transport; Thu, 1 Jul 2021 15:23:11 +0000
Received: ("Tessian outbound f29a5a293366:v97");
 Thu, 01 Jul 2021 15:23:11 +0000
X-CR-MTA-TID: 64aa7808
Received: from 5458b900964e.1
 by 64aa7808-outbound-1.mta.getcheckrecipient.com id
 849D9394-537E-48C2-81E8-6E3E0A4D8651.1; 
 Thu, 01 Jul 2021 15:23:05 +0000
Received: from EUR02-VE1-obe.outbound.protection.outlook.com
 by 64aa7808-outbound-1.mta.getcheckrecipient.com with ESMTPS id 5458b900964e.1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384);
 Thu, 01 Jul 2021 15:23:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AyTpRdVI02nJrHeGTSHmaZMJnDnYlDuiDXRbcajx4T9f2cERNwAyU6f9OKcrMkdWPevCE9z4ibmUoff8x3KGWassoNNoD0IlncyitSFN2e4l25lrmSMkoF7TENwvLRUdSREwX40V2bq5ou726pVV6WMyoODrSIznMDHf9h3LdtElhbSCHFD/D+CvZJMCi7USW9THe2tRmbeve/Myer3sEGzeHJ2Z8oji4lRev1gPoC6+QNArDS1XpbaXIM3XhLnMJ9H95RIXKlJQhuV/35ZOYLNcIrt7yH5HuEqXycCopxujWP7d3z5tBLAWA5tI1QFubV3KNi/zFjwhjx9k2caacw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1VT0UWUxCx606yKpl09iUwFRSqlxa6reu8MMsfmLbeo=;
 b=MaN9asTiYs9ciq/oYXPKXwFubaDJPzzl9lRgXAPcrGy/R31ITHJEPRrwUSUKIaF0QFAcnx/jy152OIw2Vpb9WwYzb3wEbQzGrr/uqahsvjQ1bYhFYNwWdvQ/DNYwPCYWyWoJDvsjDkUB/6wAb26tCK1d4s6zwl4m2Jrq2+rXKrcVrBWwQOV8jCXbDUwYqvMsz66AwlWa78aR7Y5v6mdgX0Nd9HcSP3hXnScZv5ekwxOgrp+kp6WeV1PSgxelFGNB6H8UCNP1ZKx6w6t83uMORt7VLK3xmU4xHFyq/hJz3zvzZFbHGd0akC+ogyCFc8uWdASQ4OUCh1bwUlmwz4z+Dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1VT0UWUxCx606yKpl09iUwFRSqlxa6reu8MMsfmLbeo=;
 b=wVR0dkg7+HGQdUO69QNvsIOpEFq5f0k3ev+ESuXqX7stZFa21DPME8M/FzPFh4R2lRjjDJ8pMFJWl6w3+rUYKn3mkeow27TYg2ML6AjCGHZaHhCsgRuW3F9JRpcwgOjJKh1KDR0PEoPdGqwTM/xHlhZ+i8SqFKrtinXHr7hIMbE=
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com (2603:10a6:803:fb::22)
 by VI1PR0801MB1630.eurprd08.prod.outlook.com (2603:10a6:800:59::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4287.23; Thu, 1 Jul
 2021 15:23:03 +0000
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774]) by VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774%4]) with mapi id 15.20.4264.026; Thu, 1 Jul 2021
 15:23:03 +0000
From: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: nd <nd@arm.com>
Subject: UEFI Secureboot not succeeding with Grub 2.06 and later version 
Thread-Topic: UEFI Secureboot not succeeding with Grub 2.06 and later version 
Thread-Index: AddujAttcJOp6dtDRiq/nOgSjaBQgA==
Date: Thu, 1 Jul 2021 15:23:03 +0000
Message-ID: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ts-tracking-id: 9FBFAF7614EEE24488482B7721C9ED68.0
x-checkrecipientchecked: true
Authentication-Results-Original: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=arm.com;
x-originating-ip: [49.37.82.50]
x-ms-publictraffictype: Email
X-MS-Office365-Filtering-Correlation-Id: 172e47b2-44a5-423e-db98-08d93ca42370
x-ms-traffictypediagnostic: VI1PR0801MB1630:|VE1PR08MB5117:
X-Microsoft-Antispam-PRVS: <VE1PR08MB511771B5AE71D2CC4C673EB398009@VE1PR08MB5117.eurprd08.prod.outlook.com>
x-checkrecipientrouted: true
nodisclaimer: true
x-ms-oob-tlc-oobclassifiers: OLM:9508;OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam-Untrusted: BCL:0;
X-Microsoft-Antispam-Message-Info-Original: r5DlDAGDa8nxzv4hQ7sTmdyZTGIMrK8KYNAAayNftLNKUIlezWs8/fPZ1IzNXieCO6IZ6NSKqaFWGxhJeUjVUbPSJjoOt3WDrD9hiGmJB8YrVQLwN+184mhMTxtcoo7MdBylvaspUHdTVy+cFpiGxsOO+uKoXoWSe/uZolshuScPCgpA/+Ryky899yaylZnLIXkzDGmOnRMxd0HN/fM0Zm90V/dVrihW+R74FcUkcKOc7D4PFqZ/qV3bf7HH1Au95k7k+WC+cUdAsvmQ6QKb0VzZif8bxTr445zii9BPhoBYUYA651B7E5paKLsFKKuppI0ht0C1BalUGWu2b/qPB1VrVLOQtsedIRtW80exxvcRWrlAKJ/5PvL55JyHqE4X2qkl2e5d5unZJnBZ10QKJtxm8EXXyAO6qNomkuMvCr8p99zqBXWHSITWj9LdGs0LQPZ0GmcEgC/ib2RbZZZ7J17djKkGCijBzqD5rcngGJxWNtGHpuQy4LCUdf8MksoJ7x/iNDrG2QpcWA4PKPVeanWbQO24zPeu8KlFRLqL2ln5Z73V0Dq+kses9ISJViMjMqPCkW/2o+6R5g2rmQLPz4QDC8GGk6lwLIBD59ATs4O5KntePDk9fTYMD3EKSjX7olfZC4kkcKyPKJxzCEj/fiDAULQynY47W2a5ithYqUjip0lnSkuKLnQp12DgI0WM5r7/l8KvHbpEFA9uwme1bWcy2bkMb3wVz3COK6Gg2hitAacw9Y5KxzDXniXqsCT8
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:VI1PR08MB4477.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(4636009)(396003)(346002)(376002)(136003)(366004)(39860400002)(83380400001)(4743002)(71200400001)(478600001)(55016002)(52536014)(9686003)(6916009)(26005)(8936002)(186003)(6506007)(7696005)(66946007)(4326008)(76116006)(86362001)(2906002)(316002)(33656002)(38100700002)(5660300002)(122000001)(64756008)(8676002)(66556008)(66446008)(66476007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?guMmcmLe0EROCDD8SrLw/4h4F8h2irpfr8G0q6jRNoK+gnOBJS3YqJYsYi4u?=
 =?us-ascii?Q?8Rxknqi+PoonGc/S4pnyBEpDeS8FKUPdiJxMia9Cv++4BaoKZyN0Y3GCMAul?=
 =?us-ascii?Q?W07Npp5OgE8OLmqbqwMrWBVRwvV3YeVidteg9ELIF+vp5kQv3wInXYa7KXlY?=
 =?us-ascii?Q?VGGok8si5etP7nZcSZ+md190Y4T/k7snxOVbkFcymNcKZykatkdFLCuLfVJW?=
 =?us-ascii?Q?gHqur15TUVGwcRcC1QnfMy1W6aqWDOLfTd3ZH38qge0Ujr0BbohiqbXM0cEC?=
 =?us-ascii?Q?hIlpVwwl0KAbcdNeYN+okWsFpYmCtJUiv3RGf401SBeQeGIBIvQQc2RjETvD?=
 =?us-ascii?Q?OZlAnuW9iSFOJi8fb0FLt8vgj/Jbtd+fkYpGoLOTFgBszBOvwOBMdhQTL3Ef?=
 =?us-ascii?Q?5P4uR1MQjyXE8H7QMdJdN9AKZTHVd8EqDZlW51ndfz9eTq6TDV3i3esc2Sll?=
 =?us-ascii?Q?A+OhtjaZTrnqb3DZbY7/V7FOaBsuPsbjvcsBzXUmP8N/mvvYh86UPTNBkWcy?=
 =?us-ascii?Q?bD+NBPJJ+ta49/qLcHLqDKkSfav2urT2JVcyxpoxDpptQnSJur/MJDf+1gCS?=
 =?us-ascii?Q?W/5mnYOahK7vMWYlpV9HTGFHcza84E/UGdGduMiNGT6BcrARH5ILhzhcOCu/?=
 =?us-ascii?Q?YDyLgLEePSgpVXgLZ1C2rWVOuwN3cQ2Poxh6NtToODZ3rmHH0e+sfYNT9mtW?=
 =?us-ascii?Q?Lu7rOEzL8Lvt/72d/yVtqFrUQALCeDjF9rt0t8azsdT/E/Kgj4Ncqd+K0gvI?=
 =?us-ascii?Q?WghOXemQSiEsarJdZg9RtchR538ZjbmGlYO4wnZsHyETeENgQ7dGy2+l2Cwx?=
 =?us-ascii?Q?CPdfCYOZEpAPfPhpT4pCzIlmltDcVFLUkAd2XPBQHo3NOCp8rzNXPJBuW2YB?=
 =?us-ascii?Q?aI5MCQBtL5YqYIttnEokClnpqmLQjSOwOv5fgrB9b1QJ8O1sGuEM2Bm/2jmr?=
 =?us-ascii?Q?nOrEnW2vBKqDLD9pwIBYdl6v3mj2892N6EaCXb+bKbdevGRR/xSmngaNNavP?=
 =?us-ascii?Q?2NBA5Cb6Lkw1QVUVwrhu4Bted/ulUxBdfBUv0AV5CzVdiUHyHxxaxAm2vuRZ?=
 =?us-ascii?Q?N0b0Wq2UViJ5jcjAk9RBvbkVgyGivWXcdLTPdEUJn+jSx3o4wK5w/pmdKyBb?=
 =?us-ascii?Q?sZ7qlIwq4t+vQmmj+a2YImsudGqfzGcNZZoUNTRl8NNqhYSx9rGdP1h09vvf?=
 =?us-ascii?Q?gAR2u0cYXdxyIzehZExxaPVtXZei5gUcA0ifTXYH1+/ibKYsSOoP2tenqgtq?=
 =?us-ascii?Q?MrC4W8GZLFpe4RAzKLfAHrncI6WwO5qVgw1o27/eNWvVXaLlI1yLjLSH3fRq?=
 =?us-ascii?Q?+7s=3D?=
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR0801MB1630
Original-Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=arm.com;
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: VE1EUR03FT043.eop-EUR03.prod.protection.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs: cd13c630-d271-48ed-39ad-08d93ca41e76
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: qDAz+lAKqYSnLUGs+GudwYchNqCx2Tj6TLM8NBopX/e4JlAZjpIUexS9oUgs2en+workJOLlbU9YV1ieV0Ci1gVDgNm+Uz9LRlGBWFee5EGUotjjudrBUfKVEqpIeB1JgnKIqk5POuVAU3Cdp8yvtfZN0CQB0c6IAPGWHtnGtrQRldrhcqlueCLFrhJUBTIPD4uejH7X3jvr26uGyruU7TPnj2LYCiR2ga7N2g5pSSwZ1oEF7hoj2eRdQGABVdp7gSQpYAg5MMivT7oHlV43WDOSo8znEMOvDq3J82CkrLePjtVsCG0JBwMSvhnSyp4baPIYHtgRvibTA6F/LX0uh7I9+t912i3tJG/rNKhscsF9nGIgUIdSfO2bG1D0ysLUh0AB/xGJKUTZDhpKCAW4xoXqbqjFJXIXSd7Q2Mr0NmIk4GhQwcIXODaqSS9AtXTAc2UiI3oH9vxCP1F6k5jXyRSIrheLk3CbTsBsRKS5RIeZNz6EtUoNr+qkDpEJsymZHSjM1VVt/SQmKjx+TeOTwhH3dNk5nG3Q9sGmwyZjjHT+NM/RfXOyzqd1tsq+BJHn70Zvm0XylU+3SB/8mC+vEZaTlcWlXQuzfwmoN5yYF2C8HK0T6ovnhxDnP6X69z1Pjhe91kiot//To2LS/jHsG/NK5vrIvzx+fY7f0BCbKV7HOtO+/F/YOFcf5gNpqxaLOfW3m5Rt12fPv5YIPmX4OegOE89aiJyBZCq/32XRy/Xv/gfc2Rg/kkZNML5VODMRpGaUo6TO0XrbKlzY3S1YqeSTBQt0bHec+p9y7rABvkv344aJG84qB45lBGDdVQnZ
X-Forefront-Antispam-Report: CIP:63.35.35.123; CTRY:IE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:64aa7808-outbound-1.mta.getcheckrecipient.com;
 PTR:ec2-63-35-35-123.eu-west-1.compute.amazonaws.com; CAT:NONE;
 SFS:(4636009)(46966006)(36840700001)(55016002)(33656002)(9686003)(2906002)(4743002)(70206006)(47076005)(8936002)(70586007)(4326008)(86362001)(81166007)(186003)(356005)(6916009)(83380400001)(7696005)(8676002)(498600001)(36860700001)(52536014)(5660300002)(26005)(336012)(82310400003)(6506007);
 DIR:OUT; SFP:1101; 
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jul 2021 15:23:11.5348 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 172e47b2-44a5-423e-db98-08d93ca42370
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[63.35.35.123];
 Helo=[64aa7808-outbound-1.mta.getcheckrecipient.com]
X-MS-Exchange-CrossTenant-AuthSource: VE1EUR03FT043.eop-EUR03.prod.protection.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5117
Received-SPF: pass client-ip=40.107.20.44;
 envelope-from=Sayanta.Pattanayak@arm.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 01 Jul 2021 15:23:18 -0000

Hi All,
I am new to grub and UEFI secure boot and so a beginners question. UEFI sec=
ureboot on a Arm64 platform works fine with Grub 2.04 version. The linux ke=
rnel image is authenticated and loaded. But the same with Grub 2.06 version=
 does not progress - following error messages are displayed.

error: shim_lock protocol not found.
error: you need to load the kernel first.

With reference of "https://www.mail-archive.com/help-grub@gnu.org/msg05375.=
html", created Grub image with "--disable-shim-lock" option. This change so=
lved the "shim_lock" error but then the following error message started app=
earing-

error: verification requested but nobody cares: /Image.
error: you need to load the kernel first.
Press any key to continue...

A large set of patches addressing bootHole vulnerability (https://lists.gnu=
.org/archive/html/grub-devel/2021-03/msg00007.html) have been merged in the=
 Grub 2.06 version. Does this change the way images are signed or is there =
any other change introduced that required UEFI secure boot to be handled di=
fferently on the platform.

Request any suggestion that would help validate UEFI secure boot with Grub =
2.06 and later version.

Thanks,
Sayanta

