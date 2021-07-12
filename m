Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m2ygF-0001gh-1w
	for mharc-grub-devel@gnu.org; Mon, 12 Jul 2021 12:21:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39442)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1m2ygD-0001gX-GT
 for grub-devel@gnu.org; Mon, 12 Jul 2021 12:21:13 -0400
Received: from mail-eopbgr10076.outbound.protection.outlook.com
 ([40.107.1.76]:42811 helo=EUR02-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1m2yg9-00060O-P8
 for grub-devel@gnu.org; Mon, 12 Jul 2021 12:21:12 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=loHd/AMIIpvWTkIB0HamNJP5IUXARWCNTg4tBfwf+4Y=;
 b=SqUpzZe5QVSz94k6q2tTnuIKyHUqxKu8gs948Dd6JKgOTi/lodTPxuWv/+nTBvSFmprLqOZ+fZWdlFLSLkInpjMYKP29+a6ombE5lOn0Lg37wIOKxE9B+lhabgfAftEnTFuMvnsejbWWsZpTLRp+Ng7p5V45QNSChp9Sr5i2vmY=
Received: from DB6PR1001CA0021.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:4:b7::31)
 by DBBPR08MB6041.eurprd08.prod.outlook.com (2603:10a6:10:206::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.23; Mon, 12 Jul
 2021 16:21:05 +0000
Received: from DB5EUR03FT037.eop-EUR03.prod.protection.outlook.com
 (2603:10a6:4:b7:cafe::f) by DB6PR1001CA0021.outlook.office365.com
 (2603:10a6:4:b7::31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.20 via Frontend
 Transport; Mon, 12 Jul 2021 16:21:05 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 63.35.35.123)
 smtp.mailfrom=arm.com; gnu.org; dkim=pass (signature was verified)
 header.d=armh.onmicrosoft.com;gnu.org; dmarc=pass action=none
 header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 63.35.35.123 as permitted sender) receiver=protection.outlook.com;
 client-ip=63.35.35.123; helo=64aa7808-outbound-1.mta.getcheckrecipient.com;
Received: from 64aa7808-outbound-1.mta.getcheckrecipient.com (63.35.35.123) by
 DB5EUR03FT037.mail.protection.outlook.com (10.152.20.215) with
 Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4308.20 via Frontend Transport; Mon, 12 Jul 2021 16:21:05 +0000
Received: ("Tessian outbound 17c2a40a31ce:v98");
 Mon, 12 Jul 2021 16:21:05 +0000
X-CR-MTA-TID: 64aa7808
Received: from 85b140813fd1.1
 by 64aa7808-outbound-1.mta.getcheckrecipient.com id
 40FFB7DA-C9D3-4B50-83A8-9CCBFB2F5977.1; 
 Mon, 12 Jul 2021 16:20:59 +0000
Received: from EUR04-HE1-obe.outbound.protection.outlook.com
 by 64aa7808-outbound-1.mta.getcheckrecipient.com with ESMTPS id 85b140813fd1.1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384);
 Mon, 12 Jul 2021 16:20:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dDs11R5fFBisFiP3Sk+ejVQHihD1MP12ATjZTyzxOxhpz9TrdSbxRKHOaQrAgTuN+hpCJmmGI0nnkpcNO8zK7rMkqNMjFgRI1U3/hchQHsSg59TS7g78G933QKhdip1fGs7teZ9WopH3yFQOo9nsd8EcKDtB7fyJLgxz3Y6zE75QIZ/j2HhDxbOFOhTjTgmCUGAh66pVl24CGdBA5D+IcgcPEwcT0kVUDODWWieypONHuOo9rX3M3u1URXRl/2jud4G96PfA2G4Yxq3Lxna+4U4zQuu2BaKu/uJ5/dK4IWqrrdzzDAGcJFXaMj88Zq4bfzT92Lqn9i+9qVd/HanjhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=loHd/AMIIpvWTkIB0HamNJP5IUXARWCNTg4tBfwf+4Y=;
 b=eM3Xo9yagN0eiWnkF1gofHycDnZ8ETNHajiDdLnkWlhMhjtGVoskSRdMWzJqOvSq9ZrIuv8dSuD0MKrtuUlvJhZ97pq4OqgnJShMoVU8vfEMx7IxOSFGYLHJXD9IASE/LJ7IT/RvYNnovshftrSLaIhcInmAzuQCruI2h8nindMuPI2Z3i8E9EdhMUKOs3cvWTc3VH0z9gYNwj/1cVuwu1ZeXq2hZ8KMIkmblEi+f2ymo9G9TUYZTy4Y2HRfL3ZONXZMlRuygDvU7td3Pjv8yx6Ct71kGh6SzIrA3RSOrr5iR9OAttr+bSHG+gvvAx8LBqri2fETep/dJCQMgAAW7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=loHd/AMIIpvWTkIB0HamNJP5IUXARWCNTg4tBfwf+4Y=;
 b=SqUpzZe5QVSz94k6q2tTnuIKyHUqxKu8gs948Dd6JKgOTi/lodTPxuWv/+nTBvSFmprLqOZ+fZWdlFLSLkInpjMYKP29+a6ombE5lOn0Lg37wIOKxE9B+lhabgfAftEnTFuMvnsejbWWsZpTLRp+Ng7p5V45QNSChp9Sr5i2vmY=
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com (2603:10a6:803:fb::22)
 by VI1PR08MB2766.eurprd08.prod.outlook.com (2603:10a6:802:1a::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.20; Mon, 12 Jul
 2021 16:20:56 +0000
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774]) by VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774%4]) with mapi id 15.20.4308.026; Mon, 12 Jul 2021
 16:20:56 +0000
From: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, nd <nd@arm.com>,
 "javierm@redhat.com" <javierm@redhat.com>, "xnox@ubuntu.com"
 <xnox@ubuntu.com>, "pjones@redhat.com" <pjones@redhat.com>,
 "leif@nuviainc.com" <leif@nuviainc.com>
Subject: RE: UEFI Secureboot not succeeding with Grub 2.06 and later version
Thread-Topic: UEFI Secureboot not succeeding with Grub 2.06 and later version
Thread-Index: AddujAttcJOp6dtDRiq/nOgSjaBQgAEpgOyAACU5goAADYZeAADPCFMw
Date: Mon, 12 Jul 2021 16:20:56 +0000
Message-ID: <VI1PR08MB4477F7CF8BFA37C5C2E143B498159@VI1PR08MB4477.eurprd08.prod.outlook.com>
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210708132754.pknmrmxagargolgn@tomti.i.net-space.pl>
In-Reply-To: <20210708132754.pknmrmxagargolgn@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ts-tracking-id: C243857CA236D949B48C1C7CFAF58954.0
x-checkrecipientchecked: true
Authentication-Results-Original: net-space.pl; dkim=none (message not signed)
 header.d=none; net-space.pl;
 dmarc=none action=none header.from=arm.com; 
x-ms-publictraffictype: Email
X-MS-Office365-Filtering-Correlation-Id: 2be553f3-ba8a-44ca-6573-08d945510c5f
x-ms-traffictypediagnostic: VI1PR08MB2766:|DBBPR08MB6041:
X-Microsoft-Antispam-PRVS: <DBBPR08MB6041BEF0F3F49E3D3D9E31E298159@DBBPR08MB6041.eurprd08.prod.outlook.com>
x-checkrecipientrouted: true
nodisclaimer: true
x-ms-oob-tlc-oobclassifiers: OLM:8882;OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam-Untrusted: BCL:0;
X-Microsoft-Antispam-Message-Info-Original: 9sXtFxh4ctw78sonfnGq/tn2XET+OIIoTTkHkdiEGihVsv5hjrFAWQp/AobTV22xDP+utcpM0qZEbKWm4x7E+0FaReCZMMCAEOWv4bnbiBP2Wky+DVQlIMkW1Uq6ss7yFW4xerLYFJrKR+GYuvYDbvO26dbo+lnRu6IpvsnN2xO7KxWV5WA4avobxE4nYQ1E4vaH1uduX3N4du0EobAmB3dnqaYDKziN27pvh1sY5KdMImbHy+/X2ESeQgomsXRpL/TxR853PJZX62H9vUkG1bvD4jYCuIe4lB+B1eqP1tdQhM6rwIVY9a3tx6hfi5F61uEUcp6K3/SCUPx4ymzg5QzYcKyiVxRrn0MX8dGKeu+eeFDcP4v4MqgSKZzerrYBZPmaeUOYhQiPsJTLWfowvGwI4Zljp9Fg1bTUgFjf8+LqCccWr+AIjcJMQ/l8bsY9NxTbmMyAAudMK8meeDRpsFWNXvbgn/ULSBGH69I4Z3/P+XBS1mtLqpDi0nY0zcKkpNLYCS53JA/5L947IXY2nJjFAoEV9WVFb66N0Z57IlySLF7BFYNbtbS/+NPFnq8PYUCpQ33R19B3HcZiEjLlsNHaMDV7ufNa5T7oLPJmqXXBnQsxSzIDKqUOt4s/23cIW9W7TRPC9GxijXO+gs2a2A==
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:VI1PR08MB4477.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(4636009)(376002)(346002)(396003)(136003)(39840400004)(366004)(6916009)(316002)(8936002)(86362001)(4326008)(66946007)(55016002)(83380400001)(66476007)(54906003)(71200400001)(5660300002)(7696005)(66556008)(64756008)(33656002)(19627235002)(8676002)(9686003)(2906002)(76116006)(122000001)(478600001)(66446008)(52536014)(38100700002)(6506007)(186003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?VAve0bCEap6e1ocFWlMnPcCLVZF+4MJdStStRBeGlZGh1MPHolvA2lhCLiuz?=
 =?us-ascii?Q?4NAFJxqL0kMpGt8VT35OTcdivE5+ZFLF/6ZUS4U7RJAnMhTUmUvChnuQaEWe?=
 =?us-ascii?Q?wlurGe1d1YPitVn845SO8Ej4X3LwjtbipZSR7BrHOzpyey2uBXde7/jWWqjI?=
 =?us-ascii?Q?X0cN5v0uNsab5DBSVgD4lk4ROngfYnI7fpVTjTpoBGjKLwG5FR9ix+Fuhn0H?=
 =?us-ascii?Q?tgIzvq0Kc3u+kHDwTs0A0ozXzmUOUhOah321nBfwMChsJYlfE9WVgvlNq3T2?=
 =?us-ascii?Q?1eLF+LyYAnTd56z/pFq6+SuTljvG8W0Ai7tjAlWz6R8kCI4+yPWy0CkKdTe7?=
 =?us-ascii?Q?jAO8byECL/6jmKQtn/BWyScqBRtC9ZwGJW1TbITsscBKxbNKX4kc0tLTfkh3?=
 =?us-ascii?Q?t/CGsjASMVx0IVVzeb38czYUlcsbZHhVv4vUe1DjaadJhbg7dGIxg80sx+bV?=
 =?us-ascii?Q?AoVvNWmsIbM4x/YJTs0LmJUoVqU1iVzW+Fuc5xhGu/QPUvDTmDPpScK2A+NW?=
 =?us-ascii?Q?jEqem8AKWX0pq6GMWcac/EDR3ir+xymEo1DLVc6nELADGvaGq8r3EWAyA2TR?=
 =?us-ascii?Q?2q98wocoCyLsI4S9rckPH3qJQ0rfqEJq7QpvnRQSPp5LB57OrUc/4HyHYhL1?=
 =?us-ascii?Q?y3CaSEf6c61OvF+l/q2jQfmqI91dEeFtnsfh84tewhlhiSmDKbB/Yp7wsXew?=
 =?us-ascii?Q?cIwu7LhWcDeaxaCP6J5ZNFwjvlAW5FvJQiJURVWsSsjRrJNQNia8EE/+DbVL?=
 =?us-ascii?Q?AMF9jq+4RdT7eupRbi4foc4q1yoHKQ7LzjBRUUkT8x4wRgL54T1FQBYukmx5?=
 =?us-ascii?Q?dIVt1VrjQTbyjQ9QxENbdUg8etmWOYoIJJHLMxid9t65SvjR7dvq/znH7oaG?=
 =?us-ascii?Q?0BpEmFaRrDveUht98wLMFXEZtfrN5qKcvWuckE9J1lhJtVCZ+MK3mX8cZwt5?=
 =?us-ascii?Q?EfRyny2q//aae2uATd52HJytSU8cmGXS+ayI6LemnNMSDxXCpsCWDImz/+Bh?=
 =?us-ascii?Q?cru4P9ABK/0jj9A1BNBgCfxK9pXMb6PbApF6bxDn7W3XgZ+7/2EoZajhAbPh?=
 =?us-ascii?Q?Tc7LGU5ih6BfN/ZjhTqbO5uLFxZhG2bSOEG/FsW8oqv4NFX5nHqeVfDZuDba?=
 =?us-ascii?Q?/e0B2Rlu3j6jjJzJHzrwxJzJwA16/20rhLvxmb4249tBYEfUczCPkYaCrhWd?=
 =?us-ascii?Q?6iAiIZGyCf+3x0RDehw4wjEb6KltpKxVjPFIreSvsL64YEs8ZIBSsShPA3uT?=
 =?us-ascii?Q?c8ovrTRrDShTY7NyJA4RccsTz5jQjdHXJjIT+jkIFWrwTr214x0dTM/vJW0J?=
 =?us-ascii?Q?Cl4lV6Z0jDeC9aqvsCcLxMee0p3ErvbLni4YAzn4SBbz/26GK4nQ+fIcPl2B?=
 =?us-ascii?Q?YtlciDe4edp3538jMSbhpS1ZAShP?=
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB2766
Original-Authentication-Results: net-space.pl; dkim=none (message not signed)
 header.d=none; net-space.pl;
 dmarc=none action=none header.from=arm.com; 
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB5EUR03FT037.eop-EUR03.prod.protection.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs: 8bc38072-e43c-4a59-e1a6-08d945510711
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: s5najCcadmxyhwoFU62hIOfvQ+0yAI8ILyGCTYnerZU6acgIZgQUQOEJMIiNjvPulKc8X5K22SBYYWROPQfoVRyYB+gMVimZREdBJQsuGWoS31qSh3qtak822HZqbrNUaojjjZQWzYeTiYUETHjleOAvYiQXWhAkoLBRy6Z0dVWUFLI2ngZ6CUs3uTpsgtVYUeYOmd24tW70NL6jBS44GVerPqu27+ZRsuC78rF7mVilusw8bwjdCDQnsReINa1ATxakiuAwZxwWy/CqusO4/3edQNQCMLq+rZlGuPlish01hQrMO2AEt4b3l9kl20qBMcSPdx0btx/lT9UAv2SXXGIcNwdfuNFPyN+rKnk7WQSf2HxIeFAgHjR3BDFYGyvD7uWKpsEoS4+Niaqsw4X4ErIb+I/xK7vHghSiktvylHlfKvT2Zooiv8gditqZw9VbBzyZVozJzTXoeYosxBqu4Y/hpbsgK8n7mf2pWIk1pxn0mQVb+klvhtE6MCmff6+KhSh1NdTFbd6kTKG7ffvpZZ5TJeG4/EYYWIFD5WytbjOSvomnF/Ao2IXPjSIFygp1g+YwWar/fJ1nfG88UIXPvOFln3z/1VDIw7Z29X8ZnmBKi9b5dEtrXBsM7rShSEUavBdGvum0+mrDaYgK0lYN7njC5h5RkGDl6vbbpGIRehZGtWLWAi3+s4zx8E8m3CE2B/ygwiw5UO5K68ieeqUjzA==
X-Forefront-Antispam-Report: CIP:63.35.35.123; CTRY:IE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:64aa7808-outbound-1.mta.getcheckrecipient.com;
 PTR:ec2-63-35-35-123.eu-west-1.compute.amazonaws.com; CAT:NONE;
 SFS:(4636009)(376002)(39840400004)(346002)(136003)(396003)(46966006)(36840700001)(81166007)(52536014)(356005)(83380400001)(4326008)(336012)(2906002)(36860700001)(54906003)(186003)(6862004)(107886003)(6506007)(9686003)(33656002)(70586007)(8936002)(7696005)(316002)(478600001)(55016002)(5660300002)(70206006)(8676002)(26005)(82310400003)(19627235002)(86362001)(47076005);
 DIR:OUT; SFP:1101; 
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Jul 2021 16:21:05.1811 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2be553f3-ba8a-44ca-6573-08d945510c5f
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[63.35.35.123];
 Helo=[64aa7808-outbound-1.mta.getcheckrecipient.com]
X-MS-Exchange-CrossTenant-AuthSource: DB5EUR03FT037.eop-EUR03.prod.protection.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB6041
Received-SPF: pass client-ip=40.107.1.76;
 envelope-from=Sayanta.Pattanayak@arm.com;
 helo=EUR02-HE1-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Mon, 12 Jul 2021 16:21:13 -0000

Hi Daniel,

Secureboot worked fine with the change(GRUB_FILE_TYPE_LINUX_KERNEL -> GRUB_=
FILE_TYPE_NONE) you suggested.

disk/efi/efidisk.c:531: opening hd0 succeeded
partmap/gpt.c:93: Read a valid GPT header
partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
kern/fs.c:56: Detecting ext2...
kern/verifiers.c:88: file: /Image type: 0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc40 from hd0
loader/arm64/linux.c:61: UEFI stub kernel:
loader/arm64/linux.c:62: PE/COFF header @ 00000040
loader/arm64/linux.c:316: kernel file size: 34054136
loader/arm64/linux.c:318: kernel numpages: 8314
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc80 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xccc0 from hd0
....
loader/efi/fdt.c:63: allocating 1155 bytes for fdt
loader/arm64/linux.c:89: Initrd @ 0xf6e20000-0xf6fffa00
loader/efi/fdt.c:97: Installed/updated FDT configuration table @ 0xf71d0000
Loading driver at 0x000F4D10000 EntryPoint=3D0x000F650EDD8
Loading driver at 0x000F4D10000 EntryPoint=3D0x000F650EDD8=20
loader/arm64/linux.c:144: linux command line: 'BOOT_IMAGE=3D/Image acpi=3Df=
orce
console=3DttyAMA0,115200 ip=3Ddhcp
root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait verbose deb=
ug'
loader/arm64/linux.c:159: starting image 0xfca9a798
EFI stub: Booting Linux Kernel...
EFI stub: EFI_RNG_PROTOCOL unavailable
EFI stub: UEFI Secure Boot is enabled.
EFI stub: Using DTB from configuration table
EFI stub: Exiting boot services and installing virtual address map...

We understand LoadImage() interface is used in our platform, but if the err=
or scenario is not expected with LoadImage() interface then we need further=
 investigation. We are trying to look into it.

What can we infer from the change you suggested and that it worked? Do we n=
eed to make certain changes in our platform?

Thanks,
Sayanta

>-----Original Message-----
>From: Daniel Kiper <dkiper@net-space.pl>
>Sent: Thursday, July 8, 2021 6:58 PM
>To: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
>Cc: grub-devel@gnu.org; nd <nd@arm.com>; javierm@redhat.com;
>xnox@ubuntu.com; pjones@redhat.com; leif@nuviainc.com
>Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later versi=
on
>
>On Thu, Jul 08, 2021 at 07:04:46AM +0000, Sayanta Pattanayak wrote:
>> Hi Daniel,
>>
>> Thanks for your reply and hope you had a great vacation.
>
>Yeah, I had nice time.
>
>> We use Upstream 2.06 tagged version. Mentioning below the Build
>Commands and Console Output.
>
>Thanks! Please look below.
>
>[...]
>
>> kern/disk.c:196: Opening `hd0,gpt2'...
>> disk/efi/efidisk.c:482: opening hd0
>> disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block si=
ze =3D 200, io
>align =3D 0
>> disk/efi/efidisk.c:531: opening hd0 succeeded
>> partmap/gpt.c:93: Read a valid GPT header
>> partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
>> partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
>> kern/fs.c:56: Detecting ext2...
>> kern/verifiers.c:88: file: /Image type: 3
>
>If you use LoadImage() interface this should not happen.
>
>I think the following code in grub-core/loader/arm64/linux.c is a culprit:
>
>  285 static grub_err_t
>  286 grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
>  287                 int argc, char *argv[])
>  288 {
>  289   grub_file_t file =3D 0;
>  290   struct linux_arch_kernel_header lh;
>  291   grub_err_t err;
>  292
>  293   grub_dl_ref (my_mod);
>  294
>  295   if (argc =3D=3D 0)
>  296     {
>  297       grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
>  298       goto fail;
>  299     }
>  300
>  301   file =3D grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);
>This ---------------------------------> ^^^^^^^^^^^^^^^^^^^^^^^^^^^
>
>You can do test and replace GRUB_FILE_TYPE_LINUX_KERNEL with
>GRUB_FILE_TYPE_NONE.
>
>Daniel

