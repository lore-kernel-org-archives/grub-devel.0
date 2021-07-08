Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m1OAn-0006Lv-2F
	for mharc-grub-devel@gnu.org; Thu, 08 Jul 2021 03:10:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58176)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1m1OAk-0006Lg-SZ
 for grub-devel@gnu.org; Thu, 08 Jul 2021 03:10:10 -0400
Received: from mail-am6eur05on20607.outbound.protection.outlook.com
 ([2a01:111:f400:7e1b::607]:54241
 helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1m1OAf-0003g0-UG
 for grub-devel@gnu.org; Thu, 08 Jul 2021 03:10:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=coSMzdIH0Z1sIBZ35qZdQeAR8PseyWPEpu9KfAz8r4M=;
 b=gR/gAXorOAQWsaeYw5+EuyrNcBUL15wDPLjOwW8rcj7rYp1D05k/zhV3BOLJaMylxOoUU5o6rHXVSv/U0ihXAti9sk6rDFJ950bwYa9X5BsHMMTJlvFvey6R2xrowSoXx3zKb3UM5bYkCi0k71bQIRdSbcdJ2ypm+xL+tsmv08g=
Received: from AM6PR02CA0030.eurprd02.prod.outlook.com (2603:10a6:20b:6e::43)
 by VE1PR08MB5823.eurprd08.prod.outlook.com (2603:10a6:800:1a5::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4242.21; Thu, 8 Jul
 2021 07:04:56 +0000
Received: from AM5EUR03FT031.eop-EUR03.prod.protection.outlook.com
 (2603:10a6:20b:6e:cafe::e8) by AM6PR02CA0030.outlook.office365.com
 (2603:10a6:20b:6e::43) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.20 via Frontend
 Transport; Thu, 8 Jul 2021 07:04:56 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 63.35.35.123)
 smtp.mailfrom=arm.com; gnu.org; dkim=pass (signature was verified)
 header.d=armh.onmicrosoft.com;gnu.org; dmarc=pass action=none
 header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 63.35.35.123 as permitted sender) receiver=protection.outlook.com;
 client-ip=63.35.35.123; helo=64aa7808-outbound-1.mta.getcheckrecipient.com;
Received: from 64aa7808-outbound-1.mta.getcheckrecipient.com (63.35.35.123) by
 AM5EUR03FT031.mail.protection.outlook.com (10.152.16.111) with
 Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4308.20 via Frontend Transport; Thu, 8 Jul 2021 07:04:55 +0000
Received: ("Tessian outbound 770f4ae52989:v98");
 Thu, 08 Jul 2021 07:04:54 +0000
X-CR-MTA-TID: 64aa7808
Received: from 3003c90f766f.1
 by 64aa7808-outbound-1.mta.getcheckrecipient.com id
 DC16B857-7C17-477C-B8DB-78C85EAC0B45.1; 
 Thu, 08 Jul 2021 07:04:48 +0000
Received: from EUR02-HE1-obe.outbound.protection.outlook.com
 by 64aa7808-outbound-1.mta.getcheckrecipient.com with ESMTPS id 3003c90f766f.1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384);
 Thu, 08 Jul 2021 07:04:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lPFgF+V83ouc/qJBb96qIzsrZvSp579PdW91Z86qVHgWk03zMPCg3HzFEi255oqbxQ6/PSXV36lOIQDBVIVv3j/DHFgcDS1yfzkSj6sdQBD9XZneGlWybtmpLLFTwTVa/7zoGvW6u3i7m782jYklLTQZJhP0/LXjJPDF62anPjQ58rKM+EQcmxm2hJi2hDCFqQvablhwBib0Qwkrbzy+KA2nUUu8+jN63YlHwvX20jX8BEsFMW0y+mICvddEW8XtBlImzL2dWQqkLi33pUe+rFI/Cvi4l1A4z25QSjYEInNeYj4QMPjkeWOn5WMwN1+NZndeMCbAl9mfmpf2vxuvwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=coSMzdIH0Z1sIBZ35qZdQeAR8PseyWPEpu9KfAz8r4M=;
 b=UDYlxQUM5tSUJMEEo4zNoBKhOHwp5guPYvzhPzDbEOZiQKEkjDJDaLlgqiX2kkqwzz1puvx9r9u3uKG3GTTti1QDae4DaXJuL07o7Aw2NAQRF1iG/1lR4LsSIz1PgHNJ7h2Uxd9CvRphQjGhvgAa3vBPLqGZGiuTMtyKG6KEFO35tdOQUY+pGStiWLbbPhDBWnIHQ9FcjZia6MfEXxk+1Qru9IZ/JOAIdaAngRdC4d+N8dGO8sLvwm8Gfu+/wRRjsgXtQeWsiM0NMjOwjPAUDfcTWq5w1O3vNBJJabdg9X3NtbIKUt4vZkUwIPC0Fx/zTXHr7YdSevccRph5fxdjLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=coSMzdIH0Z1sIBZ35qZdQeAR8PseyWPEpu9KfAz8r4M=;
 b=gR/gAXorOAQWsaeYw5+EuyrNcBUL15wDPLjOwW8rcj7rYp1D05k/zhV3BOLJaMylxOoUU5o6rHXVSv/U0ihXAti9sk6rDFJ950bwYa9X5BsHMMTJlvFvey6R2xrowSoXx3zKb3UM5bYkCi0k71bQIRdSbcdJ2ypm+xL+tsmv08g=
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com (2603:10a6:803:fb::22)
 by VI1PR08MB5485.eurprd08.prod.outlook.com (2603:10a6:803:138::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4264.19; Thu, 8 Jul
 2021 07:04:46 +0000
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774]) by VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774%4]) with mapi id 15.20.4287.033; Thu, 8 Jul 2021
 07:04:46 +0000
From: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, nd <nd@arm.com>,
 "javierm@redhat.com" <javierm@redhat.com>, "xnox@ubuntu.com"
 <xnox@ubuntu.com>, "pjones@redhat.com" <pjones@redhat.com>,
 "leif@nuviainc.com" <leif@nuviainc.com>
Subject: RE: UEFI Secureboot not succeeding with Grub 2.06 and later version
Thread-Topic: UEFI Secureboot not succeeding with Grub 2.06 and later version
Thread-Index: AddujAttcJOp6dtDRiq/nOgSjaBQgAEpgOyAACU5goA=
Date: Thu, 8 Jul 2021 07:04:46 +0000
Message-ID: <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
In-Reply-To: <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ts-tracking-id: 8066253CCCCAB84781DDF343A6B0F4A1.0
x-checkrecipientchecked: true
Authentication-Results-Original: net-space.pl; dkim=none (message not signed)
 header.d=none; net-space.pl;
 dmarc=none action=none header.from=arm.com; 
x-ms-publictraffictype: Email
X-MS-Office365-Filtering-Correlation-Id: 3ee29fd1-5a9f-4729-26f8-08d941deb098
x-ms-traffictypediagnostic: VI1PR08MB5485:|VE1PR08MB5823:
X-Microsoft-Antispam-PRVS: <VE1PR08MB5823AFE1FD2BC1E82DE5BF6198199@VE1PR08MB5823.eurprd08.prod.outlook.com>
x-checkrecipientrouted: true
nodisclaimer: true
x-ms-oob-tlc-oobclassifiers: OLM:8882;OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam-Untrusted: BCL:0;
X-Microsoft-Antispam-Message-Info-Original: JeqBqWoJ6QyNlSqy44uhZSFfQbHOW1i+P/iAnsGf1M3vi0mgU3WAtv38k33Z9qWh6WPF5bmbyxQTcFSIRyTLxYxe7hPTl5G3vm7Ujp/5SIlL4EBXKWy5/JRIVzfBMsECgijJ/ZvDWTUppeoFP0eZ9sVG/rgwM0+YzKA/9ftNNOrEcJdYBSn5Ptp4BH6JTquAQ7tSmHVYJ/NvV5o3iDOQzDdEwIeZnnt15DqHFkdxRJYh1PqaRaWLD2bl94d0dDPuVlMU/JPdNWr7FsJbGOoD3ZfJXawVcUQO0mcvb82cENN9KyndU7yRPErnaDwCD9sOHvQhPZoB2VepDKythpYH654mUylSfxz4hhSx9NUMG1XcHxIq9qVMc4I9/QwByqRnQiykoaguX44WJISMk9FfDrhPShBJ5IhHjZ08VflLcEE0oh1W/H2M6PHi4BzIwm4YeLAJN6UD72K0ueWsnL3JQYO7grqNqH+jXcc11pecFgH/yF1NKmDd1Yk/HlrxZq9pxMPgFXt7SqwfbrZ7KhC2uV3zyWyEn3Db0epozYypZC3JThsqyr5uwy7au9x3mj28XQjrFRKKpqk88NVz1i3h5VWI6VrIKFKGjkW74s3RaEP5jDNPRE8Euci+evR7BZFrvx7yoAT/m7p9o6Zri0vtWnDb6MvJUpF12c/EbGCpJCOejgHAALOo2aEkWkt9sDA+i152Yk9tVKSHo7AphTS/9Zr11a37acFNxfNiKUhxrnY=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:VI1PR08MB4477.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(4636009)(366004)(39840400004)(346002)(136003)(396003)(376002)(55016002)(4326008)(54906003)(66446008)(478600001)(66556008)(9686003)(8676002)(19627235002)(64756008)(83380400001)(86362001)(66476007)(6506007)(2906002)(26005)(5660300002)(122000001)(7696005)(38100700002)(6916009)(316002)(66946007)(30864003)(33656002)(186003)(8936002)(76116006)(71200400001)(52536014)(579004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eTYklfRF+57ERNzpHiG4aAMyRLBjgBzrmmWAKsy18a9RtzyO0OQYUmvaNIvi?=
 =?us-ascii?Q?NkMu7fEbsrmTndqa5SbEUYRv02CrkyJDGiIuBw4Wo1ckTT/YEkdwEOd/D1yG?=
 =?us-ascii?Q?vqhLfSjDMXXx+8LPZ1wcXm31mtzoxN59MSRvWPGFE2/jyg+DoV8iG1Rf73n/?=
 =?us-ascii?Q?XfK/7WPqwQoVHWTELJbiAPvVLJloBBNnQws87Hne3jqDdGNNjmD1mLxwlHEX?=
 =?us-ascii?Q?VRwwdsNxKyEQGW0uQ7kQ41Q977FaqiDOamjCaWleNz5bR7HA5ETeerNLMDZ0?=
 =?us-ascii?Q?67bsYdPChgaeOFfEgjQuH9yOt5VS0jjyV191B5K5ND4L5qNkEj5PmSo0cepY?=
 =?us-ascii?Q?fPwBvUmtOIbxBH/FRYApjjo3RQ9nCgg1YaXy51YiLzpHrM8SkQNTrl+03hI/?=
 =?us-ascii?Q?Pef6NsNueQBYEfmM/RM5kWqtbTgm1H3mYewJLu9/kXt+9bTEgZ3+cuhR+xHu?=
 =?us-ascii?Q?GucKbIY5y9RKBSs9S8lr2zosGfLcLHPB1Vw0uqZME7L7jtNAsv2xS/nzxGlk?=
 =?us-ascii?Q?2eTMnF5iCb/gjuIDuJB5EicrE3O+ERrcVNlJr4+acggyjxr2pSFaj7Z+SXS1?=
 =?us-ascii?Q?XuvQQVQeT3/httjm3fgK94/Lv5yc6o9ySg9dREzKMy8XxUMy0Q2nuPhyJLQK?=
 =?us-ascii?Q?vjqrisNVS98oRaHoHNYOqIVNoKHkyo8WC+qwL0eWT1ms/+DHqAilxZHpFed8?=
 =?us-ascii?Q?Pf8P1FSAh7lc1uybelsWFy8LNQJCswT8nyjRBOBcA5sCED/rSyuy9yDymfrf?=
 =?us-ascii?Q?zP/uquxszL3FnXmxEnnJyKXBSDPuXl5uvsrv2z3HGC34wg/G4jUTSV182q1M?=
 =?us-ascii?Q?oIeO+5FXLoXDT1pAFCOWMTdgqx2WTugfqdd6T7GZCQsvMQdKbB/v9Nkps5Be?=
 =?us-ascii?Q?JfB0oxTBQBZpB6VzUe/NBRGoc8yZrHb94GEYC6I/Zhz5h7zC10OkSguKZJMI?=
 =?us-ascii?Q?GV+eGKaElk3X2/3GlCdcdobPY5qAX6dV8p86bpcrAKShn1YP+HdK6n49iyLL?=
 =?us-ascii?Q?rCpCDMiK2lKTYbJQ9QODYLLptDuLHrSIEYPhnmVfgzxbuun7VpPKYkDm0+FP?=
 =?us-ascii?Q?6WO5oxouUp6w77xDWlEATY7ScUjQmlt1bERQBwqyEPHvGp7H6yMuZpNI8sRK?=
 =?us-ascii?Q?Pud5kUakGrZBO+T603UnM63oyWoriN1qvPa0Vf4NZoDOsoUSEoOh6qKjfJRj?=
 =?us-ascii?Q?IDsthRzBJpAEG0FKccThJBLpPVnQWEeBAjKuy58FnFP22yuvfJuz+yr7AOMY?=
 =?us-ascii?Q?Zi3AyDWQ/FM+riKdslruns7yYGcJlIay0QG6vRVBZTPFKgnPcb1u4qRGeQ+J?=
 =?us-ascii?Q?EGk=3D?=
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB5485
Original-Authentication-Results: net-space.pl; dkim=none (message not signed)
 header.d=none; net-space.pl;
 dmarc=none action=none header.from=arm.com; 
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM5EUR03FT031.eop-EUR03.prod.protection.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs: 169b09c6-9b61-4314-df2a-08d941deab5f
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: T5uxjJmPfatvOU5E3W8xfWmARcBl8TclYEW9eFtM5kviKaN2ysQNVHcrxOikiSSnLcgGHjWSal79LeI66A8LDUnSUcX43Cn4r05cOTxvYclO5YIW8wrPetUIWRDD9WrtPX7qOeXiWu508YIpH+c84wQg7+HNxeKd0myHf6So/uJ3mn89NTMGSf33pX/I/tsfHeJxwx9IMZFYSGeclkKueOUZ0/NYG6TMKfm3oLIhbsAbqpg6j0r3s5hIY6Pz8mTGaR7/pAaovosIS+HRATIQEW0CmLxjpes597udiujR58Gug4hkgOFI71+PE8QU5Oo2WisYfMg2Jmgdm5wS1yScrF8swVrA7pBubgSsE5F/F0Kjm0i6k0CB/Yp+l7RqGXO6xWcBzzXIKP+43rR3drm3jrUDLN3m5sgO/I28g5pFOpiEfMGadlMGIsKXsRvRyTxZM1qz0aVIMD/k2kFbpAwhIbEVxFWLjuBgW1GUHjto/JPRru2HpnvZ09EvVDNFbgXeH5L1D7B11E6kVYbCrIYarjANwW++jkU9OIAbON2U0zh8x9EUgetvFJj5JO+nDrxRSn4pKClzASi4geuD6LiL+xx2Sdg5ej1qv+Ocm8UOdU3l7w5xzPCjaohHrmxEhIY6bPHdhEd74kaG6WwIHEuqxQ==
X-Forefront-Antispam-Report: CIP:63.35.35.123; CTRY:IE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:64aa7808-outbound-1.mta.getcheckrecipient.com;
 PTR:ec2-63-35-35-123.eu-west-1.compute.amazonaws.com; CAT:NONE;
 SFS:(4636009)(136003)(39840400004)(376002)(346002)(396003)(46966006)(36840700001)(83380400001)(356005)(186003)(54906003)(6506007)(478600001)(36860700001)(9686003)(81166007)(55016002)(82310400003)(33656002)(47076005)(86362001)(2906002)(6862004)(19627235002)(7696005)(4326008)(26005)(8676002)(336012)(107886003)(316002)(52536014)(30864003)(70586007)(8936002)(70206006)(5660300002);
 DIR:OUT; SFP:1101; 
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Jul 2021 07:04:55.0242 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ee29fd1-5a9f-4729-26f8-08d941deb098
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[63.35.35.123];
 Helo=[64aa7808-outbound-1.mta.getcheckrecipient.com]
X-MS-Exchange-CrossTenant-AuthSource: AM5EUR03FT031.eop-EUR03.prod.protection.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5823
Received-SPF: pass client-ip=2a01:111:f400:7e1b::607;
 envelope-from=Sayanta.Pattanayak@arm.com;
 helo=EUR05-AM6-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 08 Jul 2021 07:10:11 -0000

Hi Daniel,

Thanks for your reply and hope you had a great vacation.
We use Upstream 2.06 tagged version. Mentioning below the Build Commands an=
d Console Output.

>-----Original Message-----
>From: Daniel Kiper <dkiper@net-space.pl>
>Sent: Wednesday, July 7, 2021 6:45 PM
>To: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
>Cc: grub-devel@gnu.org; nd <nd@arm.com>; javierm@redhat.com;
>xnox@ubuntu.com; pjones@redhat.com; leif@nuviainc.com
>Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later versi=
on
>
>Hi Sayanta,
>
>Sorry for late reply but I am just recovering after vacation...
>
>CC-ing Javier, Dimitri, Peter and Leif.
>
>On Thu, Jul 01, 2021 at 03:23:03PM +0000, Sayanta Pattanayak wrote:
>> Hi All,
>> I am new to grub and UEFI secure boot and so a beginners question.
>> UEFI secureboot on a Arm64 platform works fine with Grub 2.04 version.
>> The linux kernel image is authenticated and loaded. But the same with
>> Grub 2.06 version does not progress - following error messages are
>> displayed.
>>
>> error: shim_lock protocol not found.
>> error: you need to load the kernel first.
>>
>> With reference of
>> "https://www.mail-archive.com/help-grub@gnu.org/msg05375.html",
>> created Grub image with "--disable-shim-lock" option. This change
>> solved the "shim_lock" error but then the following error message
>> started appearing-
>>
>> error: verification requested but nobody cares: /Image.
>> error: you need to load the kernel first.
>> Press any key to continue...
>>
>> A large set of patches addressing bootHole vulnerability
>> (https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00007.html)
>> have been merged in the Grub 2.06 version. Does this change the way
>> images are signed or is there any other change introduced that
>> required UEFI secure boot to be handled differently on the platform.
>>
>> Request any suggestion that would help validate UEFI secure boot with
>> Grub 2.06 and later version.
>
>Do you use GRUB 2.06 upstream or a Linux distribution variant? If upstream
>could you provide us commands used to build the GRUB and console output
>when debug is enabled, i.e. "set debug=3Dall"?
>


Commands used -

./autogen.sh
./configure STRIP=3Dgcc-arm-10.2-2020.11-x86_64-aarch64-none-linux-gnu/bin/=
aarch64-none-linux-gnu-strip --target=3Daarch64-none-linux-gnu --with-platf=
orm=3Defi --prefix=3Dgrub/output/ --disable-werror
Make
make -j $PARALLELISM install
output/bin/grub-mkimage -v -c ${GRUB_PLAT_CONFIG_FILE} -o output/grubaa64.e=
fi -O arm64-efi -p "" part_gpt part_msdos ntfs ntfscomp hfsplus fat ext2 no=
rmal chain boot configfile linux help part_msdos terminal terminfo configfi=
le lsefi search normal gettext loadenv read search_fs_file search_fs_uuid s=
earch_label



Following is the console output when "--disable-shim-lock" Not used -

[2J[04D[=3D3h[2J[09DPress ESCAPE for boot options ...........[Bds]Booting U=
EFI Non-Block Boot Device [Bds]Booting UEFI Misc Device [Bds]Booting UEFI M=
isc Device 2 Installed Fat filesystem on FE6E9318 Loading driver at 0x000F9=
264000 EntryPoint=3D0x000F9265000 Loading driver at 0x000F9264000 EntryPoin=
t=3D0x000F9265000 [0m[30m[47mWelcome to GRUB!

[0m[37m[40mscript/script.c:65: free 0x81fff49d60
script/script.c:65: free 0x81fff49da0
script/script.c:65: free 0x81fff49de0
script/script.c:65: free 0x81fff497c0
script/script.c:65: free 0x81fff49820
script/script.c:65: free 0x81fff49860
script/script.c:65: free 0x81fff498c0
script/script.c:65: free 0x81fff49920
script/script.c:65: free 0x81fff49b40
script/script.c:65: free 0x81fff49960
script/script.c:65: free 0x81fff499a0
script/script.c:65: free 0x81fff49a00
script/script.c:65: free 0x81fff49a40
script/script.c:65: free 0x81fff49c20
script/script.c:65: free 0x81fff49c80
script/script.c:65: free 0x81fff49cc0
script/lexer.c:336: token 288 text [set]
script/script.c:50: malloc 0x81fff49cc0
script/script.c:50: malloc 0x81fff49c80
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49c20
script/lexer.c:336: token 289 text [term=3D]
script/script.c:50: malloc 0x81fff49a40
script/script.c:50: malloc 0x81fff49a00
script/lexer.c:336: token 289 text [vt100]
script/script.c:50: malloc 0x81fff499a0
script/script.c:50: malloc 0x81fff49960
script/lexer.c:336: token 289 text []
script/script.c:50: malloc 0x81fff49900
script/script.c:50: malloc 0x81fff498c0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49860
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff49800
script/script.c:50: malloc 0x81fff497c0
script/script.c:198: cmdline
script/script.c:50: malloc 0x81fff49760
script/lexer.c:336: token 0 text []
script/script.c:50: malloc 0x81fff49de0
script/script.c:50: malloc 0x81fff49da0
script/script.c:294: append command
script/script.c:50: malloc 0x81fff49d60
kern/verifiers.c:212: string: set term=3Dvt100, type: 2
script/script.c:65: free 0x81fff49d60
script/script.c:65: free 0x81fff49da0
...

script/script.c:294: append command
script/script.c:50: malloc 0x81fff49d60
kern/verifiers.c:212: string: set timeout=3D1, type: 2
script/script.c:65: free 0x81fff49d60
...

script/script.c:65: free 0x81fff49cc0
script/lexer.c:336: token 288 text [search]
script/script.c:50: malloc 0x81fff49de0
script/script.c:50: malloc 0x81fff49c60
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49c00
script/lexer.c:336: token 289 text [--set=3Droot]
script/script.c:50: malloc 0x81fff49a20
script/script.c:50: malloc 0x81fff499e0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49980
script/lexer.c:336: token 289 text [--fs-uuid]
script/script.c:50: malloc 0x81fff49920
script/script.c:50: malloc 0x81fff498e0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49880
script/lexer.c:336: token 289 text [535add81-5875-4b4a-b44a-464aee5f5cbd]
script/script.c:50: malloc 0x81fff496e0
script/script.c:50: malloc 0x81fff49680
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49620
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff495c0
script/script.c:50: malloc 0x81fff49580
script/script.c:198: cmdline
script/script.c:50: malloc 0x81fff49520
script/lexer.c:336: token 0 text []
script/script.c:50: malloc 0x81fff49d80
script/script.c:50: malloc 0x81fff49d40
script/script.c:294: append command
script/script.c:50: malloc 0x81fff49d00
kern/verifiers.c:212: string: search --set=3Droot --fs-uuid 535add81-5875-4=
b4a-b44a-464aee5f5cbd, type: 2
disk/efi/efidisk.c:413: iterating hd0
kern/disk.c:196: Opening `hd0'...
disk/efi/efidisk.c:482: opening hd0
disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block size =
=3D 200, io align =3D 0
disk/efi/efidisk.c:531: opening hd0 succeeded
kern/fs.c:56: Detecting ext2...
kern/fs.c:78: ext2 detection failed.
kern/fs.c:56: Detecting fat...
kern/fs.c:78: fat detection failed.
kern/fs.c:56: Detecting hfsplus...
kern/fs.c:78: hfsplus detection failed.
kern/fs.c:56: Detecting ntfs...
kern/fs.c:78: ntfs detection failed.
kern/disk.c:295: Closing `hd0'.
disk/efi/efidisk.c:540: closing hd0
kern/disk.c:196: Opening `hd0'...
disk/efi/efidisk.c:482: opening hd0
disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block size =
=3D 200, io align =3D 0
disk/efi/efidisk.c:531: opening hd0 succeeded
partmap/gpt.c:93: Read a valid GPT header
partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
partmap/msdos.c:184: partition 0: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/msdos.c:184: partition 1: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/msdos.c:184: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/msdos.c:184: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xa800 from hd0
kern/disk.c:295: Closing `hd0'.
disk/efi/efidisk.c:540: closing hd0
kern/disk.c:196: Opening `hd0,gpt2'...
disk/efi/efidisk.c:482: opening hd0
disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block size =
=3D 200, io align =3D 0
disk/efi/efidisk.c:531: opening hd0 succeeded
partmap/gpt.c:93: Read a valid GPT header
partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
kern/fs.c:56: Detecting ext2...
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xaa00 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xac00 from hd0
kern/disk.c:295: Closing `hd0'.
disk/efi/efidisk.c:540: closing hd0
script/script.c:65: free 0x81fff49d00
script/script.c:65: free 0x81fff49d40
...

script/script.c:65: free 0x81fff49de0
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff49cc0
script/script.c:50: malloc 0x81fff49c80
script/lexer.c:336: token 0 text []
script/script.c:50: malloc 0x81fff49de0
script/script.c:50: malloc 0x81fff49da0
script/script.c:65: free 0x81fff49da0
script/script.c:65: free 0x81fff49de0
script/script.c:65: free 0x81fff49c80
script/script.c:65: free 0x81fff49cc0
script/lexer.c:336: token 288 text [menuentry]
script/script.c:50: malloc 0x81fff49cc0
script/script.c:50: malloc 0x81fff49c80
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49c20
script/lexer.c:336: token 289 text []
script/script.c:50: malloc 0x81fff49a40
script/script.c:50: malloc 0x81fff49a00
script/lexer.c:336: token 289 text [SGI-575 BusyBox]
script/script.c:50: malloc 0x81fff499a0
script/script.c:50: malloc 0x81fff49960
script/lexer.c:336: token 289 text []
script/script.c:50: malloc 0x81fff49900
script/script.c:50: malloc 0x81fff498c0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49860
script/lexer.c:336: token 266 text [{]
script/script.c:50: malloc 0x81fff49800
script/script.c:50: malloc 0x81fff497c0
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff49640
script/script.c:50: malloc 0x81fff49600
script/lexer.c:336: token 288 text [linux]
script/script.c:50: malloc 0x81fff494e0
script/script.c:50: malloc 0x81fff494a0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49440
script/lexer.c:336: token 289 text [/Image]
script/script.c:50: malloc 0x81fff49320
script/script.c:50: malloc 0x81fff492e0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49280
script/lexer.c:336: token 289 text [acpi=3Dforce]
script/script.c:50: malloc 0x81fff49220
script/script.c:50: malloc 0x81fff491e0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49180
script/lexer.c:336: token 289 text [console=3DttyAMA0,115200]
script/script.c:50: malloc 0x81fff49120
script/script.c:50: malloc 0x81fff490c0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49060
script/lexer.c:336: token 289 text [ip=3Ddhcp]
script/script.c:50: malloc 0x81fff49000
script/script.c:50: malloc 0x81fff48fc0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff48f60
script/lexer.c:336: token 289 text
[root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94]
script/script.c:50: malloc 0x81fff48da0
script/script.c:50: malloc 0x81fff48d20
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff48cc0
script/lexer.c:336: token 288 text [rootwait]
script/script.c:50: malloc 0x81fff48c60
script/script.c:50: malloc 0x81fff48c20
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff48bc0
script/lexer.c:336: token 288 text [verbose]
script/script.c:50: malloc 0x81fff48b60
script/script.c:50: malloc 0x81fff48b20
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff48ac0
script/lexer.c:336: token 288 text [debug]
script/script.c:50: malloc 0x81fff48a60
script/script.c:50: malloc 0x81fff48a20
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff489c0
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff48960
script/script.c:50: malloc 0x81fff48920
script/script.c:198: cmdline
script/script.c:50: malloc 0x81fff488c0
script/script.c:294: append command
script/script.c:50: malloc 0x81fff48880
script/lexer.c:336: token 288 text [initrd]
script/script.c:50: malloc 0x81fff48720
script/script.c:50: malloc 0x81fff486e0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff48680
script/lexer.c:336: token 289 text [/ramdisk-busybox.img]
script/script.c:50: malloc 0x81fff48620
script/script.c:50: malloc 0x81fff485c0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff48560
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff48500
script/script.c:50: malloc 0x81fff484c0
script/script.c:198: cmdline
script/script.c:50: malloc 0x81fff48460
script/script.c:294: append command
script/lexer.c:336: token 267 text [}]
script/script.c:50: malloc 0x81fff48300
script/script.c:50: malloc 0x81fff482c0
script/script.c:50: malloc 0x81fff481e0
script/script.c:50: malloc 0x81fff49760
script/script.c:50: malloc 0x81fff48100
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff48040
script/script.c:198: cmdline
script/script.c:50: malloc 0x81fff47fe0
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff47f80
script/script.c:50: malloc 0x81fff47f40
script/lexer.c:336: token 0 text []
script/script.c:50: malloc 0x81fff48400
script/script.c:50: malloc 0x81fff483c0
script/script.c:294: append command
script/script.c:50: malloc 0x81fff47f00
kern/verifiers.c:212: string: menuentry SGI-575 BusyBox {
        linux /Image acpi=3Dforce console=3DttyAMA0,115200 ip=3Ddhcp
root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait verbose deb=
ug
        initrd /ramdisk-busybox.img
}, type: 2
script/script.c:65: free 0x81fff47f00
script/script.c:65: free 0x81fff483c0
script/script.c:65: free 0x81fff48400
script/script.c:65: free 0x81fff47f40
...

script/script.c:65: free 0x81fff49440
script/script.c:65: free 0x81fff494a0
script/script.c:65: free 0x81fff494e0
script/script.c:65: free 0x81fff49600
script/script.c:65: free 0x81fff49640
kern/disk.c:295: Closing `hd0'.
disk/efi/efidisk.c:540: closing hd0
[0m[30m[40m[2J[01;01H[0m[37m[40m[02;30HGNU GRUB  version 2.11

[01C/----------------------------------------------------------------------=
------\[05;02H|[76C|[06;02H|[76C|[07;02H|[76C|[08;02H|[76C|[09;02H|[76C|[10=
;02H|[76C|[11;02H|[76C|[12;02H|[76C|[13;02H|[76C|[14;02H|[76C|[15;02H|[76C|=
[16;02H|[76C|[17;02H|[76C|[18;02H\-----------------------------------------=
-----------------------------------/[19;02H[20;02H     Use the ^ and v keys=
 to select which entry is highlighted.         =20
      Press enter to boot the selected OS, `e' to edit the commands      =20
      before booting or `c' for a command-line.                           [=
05;80H=20
[0m[30m[47m[05;03H*SGI-575 BusyBox                                         =
                   [0m[37m[40m[01D[06;03H                                  =
                                          [01D[07;03H                      =
                                                      [01D[08;03H          =
                                                                  [01D[09;0=
3H                                                                         =
   [01D[10;03H                                                             =
               [01D[11;03H                                                 =
                           [01D[12;03H                                     =
                                       [01D[13;03H                         =
                                                   [01D[14;03H             =
                                                               [01D[15;03H =
                                                                           =
[01D[16;03H                                                                =
            [01D[17;03H                                                    =
                        [01D[02C
[05;78H[23;01H   The highlighted entry will be executed automatically in 1s=
.                 [05;78H[23;01H   The highlighted entry will be executed a=
utomatically in 0s.                 [05;78H[0m[30m[40m[2J[01;01H[0m[37m[40m
  Booting `SGI-575 BusyBox'

script/lexer.c:336: token 288 text [setparams]
script/script.c:50: malloc 0x81fff4a6a0
script/script.c:50: malloc 0x81fff4a660
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff4a600
script/lexer.c:336: token 289 text []
script/script.c:50: malloc 0x81fff4a420
script/script.c:50: malloc 0x81fff4a3e0
script/lexer.c:336: token 289 text [SGI-575 BusyBox]
script/script.c:50: malloc 0x81fff4a380
script/script.c:50: malloc 0x81fff4a340
script/lexer.c:336: token 289 text []
script/script.c:50: malloc 0x81fff4a2e0
script/script.c:50: malloc 0x81fff4a2a0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff4a240
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff4a1e0
script/script.c:50: malloc 0x81fff4a1a0
script/script.c:198: cmdline
script/script.c:50: malloc 0x81fff4a140
script/lexer.c:336: token 0 text []
script/script.c:50: malloc 0x81fff4a7c0
script/script.c:50: malloc 0x81fff4a780
script/script.c:294: append command
script/script.c:50: malloc 0x81fff4a740
kern/verifiers.c:212: string: setparams SGI-575 BusyBox, type: 2
script/script.c:65: free 0x81fff4a740
script/script.c:65: free 0x81fff4a780
...

script/script.c:65: free 0x81fff4a660
script/script.c:65: free 0x81fff4a6a0
script/lexer.c:336: token 288 text [linux]
script/script.c:50: malloc 0x81fff4a7c0
script/script.c:50: malloc 0x81fff4a5c0
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff4a560
script/lexer.c:336: token 289 text [/Image]
script/script.c:50: malloc 0x81fff4a380
script/script.c:50: malloc 0x81fff4a340
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff4a2e0
script/lexer.c:336: token 289 text [acpi=3Dforce]
script/script.c:50: malloc 0x81fff4a280
script/script.c:50: malloc 0x81fff4a240
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff4a1e0
script/lexer.c:336: token 289 text [console=3DttyAMA0,115200]
script/script.c:50: malloc 0x81fff4a180
script/script.c:50: malloc 0x81fff4a120
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff4a0c0
script/lexer.c:336: token 289 text [ip=3Ddhcp]
script/script.c:50: malloc 0x81fff4a060
script/script.c:50: malloc 0x81fff4a020
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49fc0
script/lexer.c:336: token 289 text
[root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94]
script/script.c:50: malloc 0x81fff49d00
script/script.c:50: malloc 0x81fff49c80
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49c20
script/lexer.c:336: token 288 text [rootwait]
script/script.c:50: malloc 0x81fff49bc0
script/script.c:50: malloc 0x81fff49b80
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49b20
script/lexer.c:336: token 288 text [verbose]
script/script.c:50: malloc 0x81fff49ac0
script/script.c:50: malloc 0x81fff49a80
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49a20
script/lexer.c:336: token 288 text [debug]
script/script.c:50: malloc 0x81fff499c0
script/script.c:50: malloc 0x81fff49980
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff49920
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff498c0
script/script.c:50: malloc 0x81fff49880
script/script.c:198: cmdline
script/script.c:50: malloc 0x81fff49820
script/lexer.c:336: token 0 text []
script/script.c:50: malloc 0x81fff4a760
script/script.c:50: malloc 0x81fff4a720
script/script.c:294: append command
script/script.c:50: malloc 0x81fff4a6e0
kern/verifiers.c:212: string: linux /Image acpi=3Dforce console=3DttyAMA0,1=
15200 ip=3Ddhcp root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 root=
wait verbose debug, type: 2
kern/disk.c:196: Opening `hd0,gpt2'...
disk/efi/efidisk.c:482: opening hd0
disk/efi/efidisk.c:511: m =3D 0xfe6e8dc0, last block =3D 6efff, block size =
=3D 200, io align =3D 0
disk/efi/efidisk.c:531: opening hd0 succeeded
partmap/gpt.c:93: Read a valid GPT header
partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
kern/fs.c:56: Detecting ext2...
kern/verifiers.c:88: file: /Image type: 3
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc40 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc80 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xccc0 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd00 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd40 from hd0 =
...

disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1db80 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dbc0 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc00 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc40 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc80 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dcc0 from hd0
disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dd00 from hd0
kern/disk.c:295: Closing `hd0'.
disk/efi/efidisk.c:540: closing hd0
error: shim_lock protocol not found.
script/script.c:65: free 0x81fff4a6e0
script/script.c:65: free 0x81fff4a720
script/script.c:65: free 0x81fff4a760
script/script.c:65: free 0x81fff49820
...

script/script.c:65: free 0x81fff4a560
script/script.c:65: free 0x81fff4a5c0
script/script.c:65: free 0x81fff4a7c0
script/lexer.c:336: token 288 text [initrd]
script/script.c:50: malloc 0x81fff4a660
script/script.c:50: malloc 0x81fff4a620
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff4a5c0
script/lexer.c:336: token 289 text [/ramdisk-busybox.img]
script/script.c:50: malloc 0x81fff4a3e0
script/script.c:50: malloc 0x81fff4a380
script/script.c:163: arglist
script/script.c:50: malloc 0x81fff4a320
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff4a2c0
script/script.c:50: malloc 0x81fff4a280
script/script.c:198: cmdline
script/script.c:50: malloc 0x81fff4a220
script/lexer.c:336: token 0 text []
script/script.c:50: malloc 0x81fff4a780
script/script.c:50: malloc 0x81fff4a740
script/script.c:294: append command
script/script.c:50: malloc 0x81fff4a700
kern/verifiers.c:212: string: initrd /ramdisk-busybox.img, type: 2
error: you need to load the kernel first.
script/script.c:65: free 0x81fff4a700
script/script.c:65: free 0x81fff4a740
script/script.c:65: free 0x81fff4a780
...

script/script.c:65: free 0x81fff4a660
script/lexer.c:336: token 259 text []
script/script.c:50: malloc 0x81fff4a6a0
script/script.c:50: malloc 0x81fff4a660
script/lexer.c:336: token 0 text []
script/script.c:50: malloc 0x81fff4a7c0
script/script.c:50: malloc 0x81fff4a780
script/script.c:65: free 0x81fff4a780
script/script.c:65: free 0x81fff4a7c0
script/script.c:65: free 0x81fff4a660
script/script.c:65: free 0x81fff4a6a0

Press any key to continue...

>Daniel

Thanks,
Sayanta

