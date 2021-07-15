Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m45pW-0005K4-AL
	for mharc-grub-devel@gnu.org; Thu, 15 Jul 2021 14:11:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42494)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1m45pU-0005Ju-B1
 for grub-devel@gnu.org; Thu, 15 Jul 2021 14:11:24 -0400
Received: from mail-eopbgr20081.outbound.protection.outlook.com
 ([40.107.2.81]:53250 helo=EUR02-VE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1m45pR-00053P-4p
 for grub-devel@gnu.org; Thu, 15 Jul 2021 14:11:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WXsYHs88Qvon6DCbjSeoOuillgUQor+HJieYGaha2tE=;
 b=Sm8W/23oF/In+k0seohSoHWpOJGE45XHNwb1MH0JjYBF5CypHJ5dp/2RviBcQWzhHdtfwpmvKBtrRI+QDlx7Ym/xnJnIsuW11YdTUdgqYQjsLpG6tW+VKAEMoSL8kWIBZymnlPw3Nl0ZVZpwpdbTxWwOJXJraH3vELRqrAeD0ws=
Received: from AS8PR04CA0175.eurprd04.prod.outlook.com (2603:10a6:20b:331::30)
 by AM0PR08MB3729.eurprd08.prod.outlook.com (2603:10a6:208:fb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4287.31; Thu, 15 Jul
 2021 18:11:17 +0000
Received: from AM5EUR03FT064.eop-EUR03.prod.protection.outlook.com
 (2603:10a6:20b:331:cafe::66) by AS8PR04CA0175.outlook.office365.com
 (2603:10a6:20b:331::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4331.21 via Frontend
 Transport; Thu, 15 Jul 2021 18:11:17 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 63.35.35.123)
 smtp.mailfrom=arm.com; gnu.org; dkim=pass (signature was verified)
 header.d=armh.onmicrosoft.com;gnu.org; dmarc=pass action=none
 header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 63.35.35.123 as permitted sender) receiver=protection.outlook.com;
 client-ip=63.35.35.123; helo=64aa7808-outbound-1.mta.getcheckrecipient.com;
Received: from 64aa7808-outbound-1.mta.getcheckrecipient.com (63.35.35.123) by
 AM5EUR03FT064.mail.protection.outlook.com (10.152.17.53) with
 Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4331.21 via Frontend Transport; Thu, 15 Jul 2021 18:11:16 +0000
Received: ("Tessian outbound b81a99a0393d:v99");
 Thu, 15 Jul 2021 18:11:16 +0000
X-CR-MTA-TID: 64aa7808
Received: from 9f172dd36de9.1
 by 64aa7808-outbound-1.mta.getcheckrecipient.com id
 5D37D175-2B14-4DCD-8DDC-370A00856D55.1; 
 Thu, 15 Jul 2021 18:11:09 +0000
Received: from EUR03-DB5-obe.outbound.protection.outlook.com
 by 64aa7808-outbound-1.mta.getcheckrecipient.com with ESMTPS id 9f172dd36de9.1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384);
 Thu, 15 Jul 2021 18:11:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=R/vVIRBywfwHcC/3ix3QjYOUlMT6KI0DgBL5W7WlOnCHFMP3Nih/Cw9vjPoFj89GQRY0URy3eCKtD0OiPOaKDcRGcKiQomTkclvlFlNLPx+uXwbaRWqLlWbw5tG+8oRrK/z7DjqiP1iINbXOLOBvkRNN/VCEGho3nFkSwUFem08qAwI0103U4qGkEvgfO7wYGFM+leFyPyksSntwZaKVwqyFwPUxsr45o1duAq8sEjwoij1n/jFU86Lnq2+j9sdmoscUTEj8W4BrkeDXXLpy5yYkfzpO7bRM6fhbl5flzHYRBXSH95epnfetYjrsK1mKwWre+SAOidaVHCK/CD2Avg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WXsYHs88Qvon6DCbjSeoOuillgUQor+HJieYGaha2tE=;
 b=RY54sjzX4dINlntFQzLnKwx07vGZc9JeDd+a9d6tt2cIJhb3jIuHuDBg0EDd/QYKxp/cl+1Zu0oOFUzVYSa/0S7XeEr738h2EKhbGJFAjzGQxVYzmyi7C8xJ8GGovjdehuAlHBjNflqd+43B5lTzLmnEZD25p72SHQpheOPOh3VP7dA4eJzUhAXDxaFf3Nl87I5mZHsL6CzjlNoXVsnpg7ixE/jqRaNdQTFUqXRLLiZjILI4B6g4k6jTIpJgPyq+5G5/vm6Os/p25GWf4fRzMY5KqZCyqHy3HhzWK0yGJO8qbt8AOPUSNAzKxuW8JG/YCkphsL7PfogkQxl2912fWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WXsYHs88Qvon6DCbjSeoOuillgUQor+HJieYGaha2tE=;
 b=Sm8W/23oF/In+k0seohSoHWpOJGE45XHNwb1MH0JjYBF5CypHJ5dp/2RviBcQWzhHdtfwpmvKBtrRI+QDlx7Ym/xnJnIsuW11YdTUdgqYQjsLpG6tW+VKAEMoSL8kWIBZymnlPw3Nl0ZVZpwpdbTxWwOJXJraH3vELRqrAeD0ws=
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com (2603:10a6:803:fb::22)
 by VI1PR08MB4478.eurprd08.prod.outlook.com (2603:10a6:803:f7::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.26; Thu, 15 Jul
 2021 18:11:06 +0000
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774]) by VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774%4]) with mapi id 15.20.4308.027; Thu, 15 Jul 2021
 18:11:06 +0000
From: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
To: Javier Martinez Canillas <javierm@redhat.com>, Daniel Kiper
 <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, nd <nd@arm.com>,
 "xnox@ubuntu.com" <xnox@ubuntu.com>, "pjones@redhat.com" <pjones@redhat.com>, 
 "leif@nuviainc.com" <leif@nuviainc.com>
Subject: RE: UEFI Secureboot not succeeding with Grub 2.06 and later version
Thread-Topic: UEFI Secureboot not succeeding with Grub 2.06 and later version
Thread-Index: AddujAttcJOp6dtDRiq/nOgSjaBQgAEpgOyAACU5goAADYZeAADPCFMwAF5A1YAAIc+EYAAMvkkAAAZppNAAAXDTAAAGH/9A
Date: Thu, 15 Jul 2021 18:11:06 +0000
Message-ID: <VI1PR08MB4477B883CA540B66FD23DD5798129@VI1PR08MB4477.eurprd08.prod.outlook.com>
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210708132754.pknmrmxagargolgn@tomti.i.net-space.pl>
 <VI1PR08MB4477F7CF8BFA37C5C2E143B498159@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210714131439.ktsmyquecahencs6@tomti.i.net-space.pl>
 <VI1PR08MB4477BB2A083EEF9A1EE288DA98129@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <023eb9b2-ac39-46e2-ea98-8daf103a1fcc@redhat.com>
 <VI1PR08MB4477DA99C613EC40D5BE46B998129@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <2f6b9426-43be-8c3d-2b29-9b653ec94e47@redhat.com>
In-Reply-To: <2f6b9426-43be-8c3d-2b29-9b653ec94e47@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ts-tracking-id: 6774600E32E44B4E8667248EE8EB8AD4.0
x-checkrecipientchecked: true
Authentication-Results-Original: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=arm.com;
x-ms-publictraffictype: Email
X-MS-Office365-Filtering-Correlation-Id: e48fd33f-7db1-429d-5296-08d947bbf051
x-ms-traffictypediagnostic: VI1PR08MB4478:|AM0PR08MB3729:
X-Microsoft-Antispam-PRVS: <AM0PR08MB372920A4F417BBAD92805BAD98129@AM0PR08MB3729.eurprd08.prod.outlook.com>
x-checkrecipientrouted: true
nodisclaimer: true
x-ms-oob-tlc-oobclassifiers: OLM:10000;OLM:10000;
X-MS-Exchange-SenderADCheck: 1
x-ms-exchange-antispam-relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
X-Microsoft-Antispam-Message-Info-Original: U+V4xyV4z+tAcUdiNuFfaCew8QAm1SsmNy7eKxficC0rSBhhhJ37JXqxWfrKTQnhOwZ+3RCFZrjzrD0vSTh8WMvsft6IadNuHXjjEdFFldiRGGvrqExrY8x3oLrJl3qEXHeTHwytMyh9uqonz7OiU06qCst6XbcfVA6y2uPcL5bGgAzF6zNfz8ZplUSExPHERtdculB5Yr/mBTeN4LDOPcfO3W9VglEoYnIOKqLu60uo/w4QpEfnoT9ZRfEfiQ6pNFyedm9RTW4JkReapO+ZMBVSg+s/frFHZz4itRPXk2eVXNNnhdgKthwr3pIKp4goh5eE1hGSEFpsSFAp3PZP2HPVHJhsix7UD5gclTPj989QSEhzSbZHGOrjz4vW5+M1bzAIlJJRsEXH8OH1E3FQ+22PiIR2HLzp1+BfzLKzQrgo34xpId6KYYW7PKqmC4xLc7cG+EQOvGykJn6t4rAFh9O68CVgH2WSlr+oQIgCXr0SmcTtZA+zGuiJmg5nP7GuPzFVTujf6GkIXTk9Zci35AIJmK3jX3+1AqUN87ubLtWulZvgoV9myT/myLeAyi6ysnqLakEUdVTAJ6gSHllFJCASmu3l2wQl9wkE12wnWjRw3twZXVg7T38iWQwmBWp01N8CNeYxXyYQIiBAMmQ8T2P2SXpNo19PH5g6RTC3pvmYsDfcMH3rNgB16Xalp1F7S2f3NZMjs9VGllhLpj5i3Q==
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:VI1PR08MB4477.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(4636009)(366004)(66946007)(6506007)(4326008)(7696005)(8936002)(83380400001)(66446008)(110136005)(64756008)(86362001)(76116006)(54906003)(186003)(66556008)(9686003)(2906002)(55016002)(38100700002)(316002)(478600001)(66476007)(8676002)(33656002)(52536014)(71200400001)(5660300002)(122000001)(38070700004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M0VpOEYvMFFnR2lMbDZnQmp3L2MwbVpMN2kydEdIUVRaVHhOUnUveHJWaE9P?=
 =?utf-8?B?R2JsdlZoWGYzUERrTkhabXROenczQkY2Q0orc1JNek5zOVJCdHN0RmVha1hN?=
 =?utf-8?B?bmZEVGw1dHVVSmQ5bEppUlpWSURpSGtEemo5WkxvWk5uZmtlYndaZ1JWcXZI?=
 =?utf-8?B?Q1FxNytLblZVRXFZbFBYNjlxUXBZNnlqcGhDWmFCZHVXS0RWd0dseCs1dGhD?=
 =?utf-8?B?ckJWVW9wTHgvK0J5T1lhemM3UDBhM2xMMHFjNktQNTFmWGpEOTd1VUFEUGFi?=
 =?utf-8?B?NldqWnI5RkpwOGsvTEgwV3k1b0NVSTdYK0U3SmF3d2UwZ2NsYmNDenVYdElx?=
 =?utf-8?B?YzNmQ2haS1g0TEJvSzdSdUxOVUh3czloazM4MCthRWV2cXBkeVJoSXRWaUtz?=
 =?utf-8?B?d0lSdmR2T1ZpMWdnOGgxVjNUdXJUeHcvY2MzMVo4b2ZXai84S3VQakJJcm5x?=
 =?utf-8?B?TXd2c0JvV0UzUWMyRDFXYnVjdlZ3SnVMbXlIU3FFYnEvZU9rWk54WUdJRmlC?=
 =?utf-8?B?Q2ZCQ1ZHbUNIUmM3UHZuaHdYb3JCMzN2bEk3WVB0dFEwS0sraTg1V2p5ZVkr?=
 =?utf-8?B?MVhITXZGZnFjV2N6eTFDRFV4VFRiY2lXYzgyc2VtNU93OHIwOFdreVRabVVo?=
 =?utf-8?B?TERYd3JHdnFTSlRmOFJxRzRJbUhCblhrQURqMjVpUTlhaHNFS1YzbjRydGJL?=
 =?utf-8?B?TFBwK0Y3TjFsS2hOWmdGaVFtU09meVdUbExBaVNoZVJQK1EwWFZPZzVIUlp0?=
 =?utf-8?B?ZjI3NjhzbG4vemx6dE1rb1A4V2N4MWgwMFpxR0xuckZMdjVvQ1BmMEZZN3hC?=
 =?utf-8?B?SHJNdHNMem94akkxL2diVE1ib3pMOThZdDhNS2VERXFVREhIMkxFMi9heWNm?=
 =?utf-8?B?aGh1T0lnbE5pSVQ2UTVQcktTanA4VDRwTzhlU1JiMEY5VVo3QTRkcXBERjNO?=
 =?utf-8?B?SlFxNnpVQzVybVpEbUdydWJ0UEgwMDloWTRybk9ERkpUcVA3YVFxWWxjbVpL?=
 =?utf-8?B?VDdZVnJKNlNwM0h4d2xtZkJvWU8vRFJGY2RlN1Q2TmptZ2c0c2s5bE1DaTdr?=
 =?utf-8?B?SUZlVWUwSkxhQTY4ZlNveXpTbkRtd1ppV0VZZE9XVlYwWER4MHpCRHdPTEtW?=
 =?utf-8?B?OXNsMmZib3FaRDdUaTRlUHFDRWZmaVN5V2JsSk5TOFhYQkN2WTE5a0x1QzNh?=
 =?utf-8?B?VW81RW0wM081enZZRTNKc3BuaDRJN0RIOGUyTVdIQTF2dzJ0aTBBcGRMRmJG?=
 =?utf-8?B?SDdVbUxvbFhvdHlDNkRGTy9BU1YxbklzMEM2SldXakhSWlVDVXg2d2xaaklX?=
 =?utf-8?B?Z0wwek1wTTRQUnBOMitJcnRMd1hZemthTEJ6YzdZUVlaTGlISEQvWVZNY0Va?=
 =?utf-8?B?Y3hWUmZ4TXRhamJSRTVDdytNakNGWWhLSWxIRm0zK0NEZ01BT0ZMTVBoajhj?=
 =?utf-8?B?V1lobEhqa1JaU1VUQS9Wc24vcHI5amtRVU12eDE5QlB5TVRleGd2TGVNdXVj?=
 =?utf-8?B?R0J3QjYzT3J6RGdoTE9pM0hudXBKR29LeGcrM0dsMitCckt6UTRjbXFyMEk5?=
 =?utf-8?B?bm1nTVF0MjQ0dkpRZEVCSWhSbVZyQ1l3aTRSSkJhTnNsNDdlQVdCMmNmU25y?=
 =?utf-8?B?bHB4WkZCUUY3b3R3ZE1EY3BMY0ZJSzM0RThTQ2JJekpaUGN4QWJSeVhPSTMy?=
 =?utf-8?B?ZUZBSGlhdWRxRWhhOG4ySllic2YxSkVZMUlIVGM5NW5DTFpleForR3kyclZp?=
 =?utf-8?B?aTdUWENtaDJDRUp4K0dZbWN3Ym8yb2tZMmZIY0I4RUp1WDUwSFZsMXhIcXRq?=
 =?utf-8?B?UzZNaUc4K1VKNTkrQ2dnZndGQWs1aWlMTFYrTTlPTWsxTEROYnVnUTZZK1Fv?=
 =?utf-8?Q?Ylfw1T20BsuJs?=
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB4478
Original-Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=arm.com;
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM5EUR03FT064.eop-EUR03.prod.protection.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs: a798a5ad-c54e-4b3e-c0d6-08d947bbea72
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 59SfugpR3YjMJQmASv9+yRS7m6Ap6tbzITsz9jA/7KE5yIdqiuPZVkX8CS8VYm0tGyZyHP9f7hwNBOQFEub1EpHlLmFQraWEqlQAHdZz/bvFufa6TbiNgRq6vw7y4wy8EAMMUxV+fVWwUNQ63NFqnMn9TRguDE12/+SbtLXYakelfsPiNRVdWcuuhQa+O62AT0cOJ0skYYGvxvP5XTpKyMznUAEbnS2tmrsOj4uUqrzOF4v6K6jtzdLv9ygtgTzY69312g1L8xvJFusxPRV8XaZM4TAjAqtbFdBYSk/VPoBrHPy47WyFS7RopMD4bmEs4ortf1daxr1ixxLlRHqmcloDZ2HQb7XmF8RuQA0/yRDPD0xlE4PJInmWm7KqgbiBQKja9hs75bYV5JS9J69EQVAUWhFx9QPQwK9R//OGUG0gwuvrV9CTMFVCvJ5EKZRKAb2Ux9ruDYboDFv7DYc2gS7AgGnqR5qB6vImDuFLmokQeHMw4EaSQlIcDf/E6QxjhsvLa3lV2xXK1JcnBiY1o03jkHFERiaDt+DWDyiPcWkmbKzyycuQ2IW2VI9qDM2vb7TrOwKsmfaHkXUrW4ogofJ3BLTb+v91QAhttGxHCpHki5aXPnzu21myhDLFv5iJpYMfIAwJtEb6/bZpUhPPEmj6SJj8cldBUJ1Bkgnykk/5ffP2NZH6weQ1oxIpEebNIhuwcvUykcWmW0LzP5eonw==
X-Forefront-Antispam-Report: CIP:63.35.35.123; CTRY:IE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:64aa7808-outbound-1.mta.getcheckrecipient.com;
 PTR:ec2-63-35-35-123.eu-west-1.compute.amazonaws.com; CAT:NONE;
 SFS:(4636009)(346002)(136003)(39840400004)(376002)(396003)(36840700001)(46966006)(81166007)(7696005)(36860700001)(8676002)(2906002)(33656002)(9686003)(26005)(5660300002)(478600001)(336012)(83380400001)(356005)(47076005)(52536014)(6506007)(8936002)(55016002)(110136005)(82310400003)(316002)(70586007)(107886003)(186003)(54906003)(4326008)(70206006)(86362001);
 DIR:OUT; SFP:1101; 
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Jul 2021 18:11:16.5174 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e48fd33f-7db1-429d-5296-08d947bbf051
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[63.35.35.123];
 Helo=[64aa7808-outbound-1.mta.getcheckrecipient.com]
X-MS-Exchange-CrossTenant-AuthSource: AM5EUR03FT064.eop-EUR03.prod.protection.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR08MB3729
Received-SPF: pass client-ip=40.107.2.81;
 envelope-from=Sayanta.Pattanayak@arm.com;
 helo=EUR02-VE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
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
X-List-Received-Date: Thu, 15 Jul 2021 18:11:24 -0000

VGhhbmtzIGZvciB5b3VyIHF1aWNrIHJlc3BvbnNlLg0KSSBkaWQgdHJ5IHdpdGggdGhlIGxhdGVz
dCBjaGFuZ2UsIGJ1dCBzdGlsbCBvYnNlcnZpbmcgICJzaGltX2xvY2sgcHJvdG9jb2wgbm90IGZv
dW5kIiBlcnJvci4gIEZvciAiIGdydWItbWtpbWFnZSIsIHRoZSBvcHRpb24gIiAtLWRpc2FibGUt
c2hpbS1sb2NrIiBpcyB1c2VkLg0KDQpkaXNrL2VmaS9lZmlkaXNrLmM6NTMxOiBvcGVuaW5nIGhk
MCBzdWNjZWVkZWQNCnBhcnRtYXAvZ3B0LmM6OTM6IFJlYWQgYSB2YWxpZCBHUFQgaGVhZGVyDQpw
YXJ0bWFwL2dwdC5jOjExNTogR1BUIGVudHJ5IDA6IHN0YXJ0PTIwNDgsIGxlbmd0aD00MDk1OQ0K
cGFydG1hcC9ncHQuYzoxMTU6IEdQVCBlbnRyeSAxOiBzdGFydD00MzAwOCwgbGVuZ3RoPTQwOTU5
OQ0Ka2Vybi9mcy5jOjU2OiBEZXRlY3RpbmcgZXh0Mi4uLg0Ka2Vybi92ZXJpZmllcnMuYzo4ODog
ZmlsZTogL0ltYWdlIHR5cGU6IDMNCmRpc2svZWZpL2VmaWRpc2suYzo1OTM6IHJlYWRpbmcgMHg0
MCBzZWN0b3JzIGF0IHRoZSBzZWN0b3IgMHhjYzQwIGZyb20gaGQwDQpkaXNrL2VmaS9lZmlkaXNr
LmM6NTkzOiByZWFkaW5nIDB4NDAgc2VjdG9ycyBhdCB0aGUgc2VjdG9yIDB4Y2M4MCBmcm9tIGhk
MA0KDQouLi4NCg0KZGlzay9lZmkvZWZpZGlzay5jOjU5MzogcmVhZGluZyAweDQwIHNlY3RvcnMg
YXQgdGhlIHNlY3RvciAweDFkY2MwIGZyb20gaGQwDQpkaXNrL2VmaS9lZmlkaXNrLmM6NTkzOiBy
ZWFkaW5nIDB4NDAgc2VjdG9ycyBhdCB0aGUgc2VjdG9yIDB4MWRkMDAgZnJvbSBoZDANCmtlcm4v
ZGlzay5jOjI5NTogQ2xvc2luZyBgaGQwJy4NCmRpc2svZWZpL2VmaWRpc2suYzo1NDA6IGNsb3Np
bmcgaGQwDQplcnJvcjogc2hpbV9sb2NrIHByb3RvY29sIG5vdCBmb3VuZC4NCnNjcmlwdC9zY3Jp
cHQuYzo2NTogZnJlZSAweDgxZmZmNGE2ZTANCg0KPi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0t
DQo+RnJvbTogSmF2aWVyIE1hcnRpbmV6IENhbmlsbGFzIDxqYXZpZXJtQHJlZGhhdC5jb20+DQo+
U2VudDogVGh1cnNkYXksIEp1bHkgMTUsIDIwMjEgODo0MyBQTQ0KPlRvOiBTYXlhbnRhIFBhdHRh
bmF5YWsgPFNheWFudGEuUGF0dGFuYXlha0Bhcm0uY29tPjsgRGFuaWVsIEtpcGVyDQo+PGRraXBl
ckBuZXQtc3BhY2UucGw+DQo+Q2M6IGdydWItZGV2ZWxAZ251Lm9yZzsgbmQgPG5kQGFybS5jb20+
OyB4bm94QHVidW50dS5jb207DQo+cGpvbmVzQHJlZGhhdC5jb207IGxlaWZAbnV2aWFpbmMuY29t
DQo+U3ViamVjdDogUmU6IFVFRkkgU2VjdXJlYm9vdCBub3Qgc3VjY2VlZGluZyB3aXRoIEdydWIg
Mi4wNiBhbmQgbGF0ZXIgdmVyc2lvbg0KPg0KPk9uIDcvMTUvMjEgNDo0MyBQTSwgU2F5YW50YSBQ
YXR0YW5heWFrIHdyb3RlOg0KPj4gSGkgSmF2aWVyLA0KPj4NCj4+IEkgdHJpZWQgd2l0aCB5b3Vy
IHN1Z2dlc3RlZCBjaGFuZ2UsIGJ1dCBvYnNlcnZpbmcgRXhjZXB0aW9uIGFzDQo+PiBmb2xsb3dp
bmcgLQ0KPj4NCj4NCj5UaGFua3MgZm9yIHRlc3RpbmcuDQo+DQo+W3NuaXBdDQo+DQo+Pg0KPj4g
U3luY2hyb25vdXMgRXhjZXB0aW9uIGF0IDB4MDAwMDAwMDBGOTI2OTlEQyBTeW5jaHJvbm91cyBF
eGNlcHRpb24gYXQNCj4+IDB4MDAwMDAwMDBGOTI2OTlEQw0KPg0KPkhtbSwgSSBmb3VuZCBhbm90
aGVyIGJ1ZyBpbiB0aGUgcGF0Y2ggc2luY2UgdGhlIGVycm9yIHdhcyByZXR1cm5lZCBpbnNpZGUN
Cj50aGUgZm9yIGxvb3AgYW5kIG5vdCBhZnRlciB0aGF0LiBTbyBtYXkgbGVhZCB0byBhIE5VTEwg
cG9pbnRlciBkZXJlZmVyZW5jZQ0KPmVycm9yIGlmIG5vdCB1c2luZyB0aGUgLS1kaXNhYmxlLXNo
aW0tbG9jayBvcHRpb24gYnV0IGJvb3Rpbmcgd2l0aG91dCBzaGltLg0KPg0KPltzbmlwXQ0KPg0K
Pj4NCj4+IEFub3RoZXIgZG91YnQsIHNob3VsZCB0aGUgSW1hZ2UgYmUgZGV0ZWN0ZWQgYXMgIlVF
Rkkgc3R1YiBrZXJuZWwiLCBhcw0KPmhhcHBlbmVkIHdpdGggZXhwZXJpbWVudGFsIHN1Z2dlc3Rp
b24gYnkgRGFuaWVsPw0KPj4NCj4NCj5JIGRvbid0IHRoaW5rIGlzIG5lZWRlZCBidXQgSSdsbCBs
ZWF2ZSB0aGF0IHRvIERhbmllbC4NCj4NCj4+IE9uZSBtaW5vciBhZGRpdGlvbiBpbiB5b3VyIHBh
dGNoLCBhZGRlZCBiZWxvdy4NCj4+DQo+DQo+VGhhbmtzIGZvciB0aGF0LiBUaGF0IGhhcHBlbiB3
aGVuIEkgd3JpdGUgYSBwYXRjaCB3aXRob3V0IGV2ZW4gYnVpbGQgdGVzdGluZw0KPml0Li4uLg0K
Pg0KPkNhbiB5b3UgZ2l2ZSBpdCBhIHRyeSB0byB0aGlzIG9uZSBub3c/IEkgYnVpbHQgdGVzdGVk
IHRoaXMgdGltZSBidXQgc3RpbGwgY291bGRuJ3QNCj50ZXN0IGl0LiBJIHNob3VsZCBiZSBhYmxl
IHRvIGRvIHRoYXQgYnV0IG5vIGVhcmxpZXIgdGhhbiBuZXh0IHdlZWsuDQo+DQo+RnJvbSBhN2My
MDVmYWVmNzJkZjRkZDZkZWNiMTE0YjM1YjUzOTQxYzE3MDE0IE1vbiBTZXAgMTcgMDA6MDA6MDAg
MjAwMQ0KPkZyb206IEphdmllciBNYXJ0aW5leiBDYW5pbGxhcyA8amF2aWVybUByZWRoYXQuY29t
Pg0KPkRhdGU6IFRodSwgMTUgSnVsIDIwMjEgMTM6MDg6MTEgKzAyMDANCj5TdWJqZWN0OiBbUkZD
IFBBVENIIHYyXSBrZXJuL2VmaS9zYjogQWxsb3cgdmFsaWRhdGlvbiB0byBiZSBkb25lIGJ5IHRo
ZSBVRUZJDQo+ZmlybXdhcmUNCj4NCj5UaGUgc2hpbV9sb2NrIHByb3RvY29sIGlzIHVzZWQgdG8g
ZGVsZWdhdGUgdGhhdCBQRTMyKyBiaW5hcmllcyBoYXZlIGJlZW4NCj5zaWduZWQgd2l0aCBhIHRy
dXN0ZWQga2V5LiBUaGlzIGlzIGRvbmUgYmVjYXVzZSBHUlVCIGN1cnJlbnRseSBsYWNrcyB0aGUN
Cj5hYmlsaXR5IHRvIGRvIHRoZSB2YWxpZGF0aW9uIGl0c2VsZi4NCj4NCj5CdXQgaW4gY2VydGFp
biBjb25maWd1cmF0aW9ucyBhIHVzZXIgbWF5IG5vdCB3YW50IHRvIHVzZSBzaGltIGZvciB0aGlz
LCBhbmQNCj5laXRoZXIgZGVsZWdhdGUgb24gYSBkaWZmZXJlbnQgdmVyaWZpZXIgKGkuZTogcGdw
KSBvciBqdXN0IGxlYXZlIGl0IHRvIHRoZSBVRUZJDQo+ZmlybXdhcmUuIFRoZSBsYXR0ZXIgY2Fu
IGJlIGRvbmUgaWYgYm90aCBHUlVCIGFuZCB0aGUgTGludXgga2VybmVsIGhhdmUNCj5iZWVuIHNp
Z25lZCBieSBhIGtleSB0cnVzdGVkIGJ5IHRoZSBVRUZJIGZpcm13YXJlLg0KPg0KPlRoZXJlJ3Mg
YW4gZ3J1Yi1ta2ltYWdlIC0tZGlzYWJsZS1zaGltLWxvY2sgb3B0aW9uIHRoYXQgY291bGQgYmUg
dXNlZCB0bw0KPmF2b2lkIHVzaW5nIGhlIHNoaW1fbG9jayBwcm90b2NvbCBhbmQgcmVseSBvbiBh
bm90aGVyIHZlcmlmaWVyLCBidXQgdGhhdCB3aWxsDQo+bm90IHdvcmsgZm9yIHRoZSBsYXR0ZXIg
Y2FzZS4gU2luY2UgdGhlIGxvY2tkb3duIHZlcmlmaWVyIGRlZmVycyBpdCB0byBhbm90aGVyDQo+
dmVyaWZpZXIgYnV0IG5vIHZlcmlmaWVyIHZhbGlkYXRlcyB0aGUgTGludXgga2VybmVsIGltYWdl
cy4NCj4NCj5UbyB3b3JrYXJvdW5kIHRoYXQsIGxldCdzIG1ha2UgdGhlIHNoaW1fbG9jayB2ZXJp
ZmllciBhbHdheXMgdmFsaWRhdGUgYSBrZXJuZWwNCj5maWxlIHR5cGUgaWYgdGhlIC0tZGlzYWJs
ZS1zaGltLWxvY2sgb3B0aW9uIGhhcyBiZWVuIGVuYWJsZWQuDQo+DQo+UmVwb3J0ZWQtYnk6IFNh
eWFudGEgUGF0dGFuYXlhayA8U2F5YW50YS5QYXR0YW5heWFrQGFybS5jb20+DQo+U2lnbmVkLW9m
Zi1ieTogSmF2aWVyIE1hcnRpbmV6IENhbmlsbGFzIDxqYXZpZXJtQHJlZGhhdC5jb20+DQo+LS0t
DQo+IGdydWItY29yZS9rZXJuL2VmaS9zYi5jIHwgMjIgKysrKysrKysrKy0tLS0tLS0tLS0tLQ0K
PiAxIGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKSwgMTIgZGVsZXRpb25zKC0pDQo+DQo+
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9zYi5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZp
L3NiLmMgaW5kZXgNCj5jNTJlYzYyMjZhNi4uNDc5ZjRhZGNiYTQgMTAwNjQ0DQo+LS0tIGEvZ3J1
Yi1jb3JlL2tlcm4vZWZpL3NiLmMNCj4rKysgYi9ncnViLWNvcmUva2Vybi9lZmkvc2IuYw0KPkBA
IC0xNDEsMTAgKzE0MSwxOSBAQCBzaGltX2xvY2tfdmVyaWZpZXJfaW5pdCAoZ3J1Yl9maWxlX3Qg
aW8gX19hdHRyaWJ1dGVfXw0KPigodW51c2VkKSksICBzdGF0aWMgZ3J1Yl9lcnJfdCAgc2hpbV9s
b2NrX3ZlcmlmaWVyX3dyaXRlICh2b2lkICpjb250ZXh0DQo+X19hdHRyaWJ1dGVfXyAoKHVudXNl
ZCkpLCB2b2lkICpidWYsIGdydWJfc2l6ZV90IHNpemUpICB7DQo+KyAgc3RydWN0IGdydWJfbW9k
dWxlX2hlYWRlciAqaGVhZGVyOw0KPiAgIGdydWJfZWZpX3NoaW1fbG9ja19wcm90b2NvbF90ICpz
bCA9IGdydWJfZWZpX2xvY2F0ZV9wcm90b2NvbA0KPigmc2hpbV9sb2NrX2d1aWQsIDApOw0KPg0K
PiAgIGlmICghc2wpDQo+LSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQUNDRVNTX0RF
TklFRCwgTl8oInNoaW1fbG9jayBwcm90b2NvbA0KPm5vdCBmb3VuZCIpKTsNCj4rICAgIHsNCj4r
ICAgICAgLyogc2hpbV9sb2NrIGlzIG1pc3NpbmcsIGNoZWNrIGlmIEdSVUIgaW1hZ2UgaXMgYnVp
bHQgd2l0aCAtLWRpc2FibGUtc2hpbS0NCj5sb2NrLiAqLw0KPisgICAgICBGT1JfTU9EVUxFUyAo
aGVhZGVyKQ0KPisgICAgICAgIHsNCj4rICAgICAgICAgIGlmIChoZWFkZXItPnR5cGUgPT0gT0JK
X1RZUEVfRElTQUJMRV9TSElNX0xPQ0spDQo+KyAgICAgICAgICAgIHJldHVybiBHUlVCX0VSUl9O
T05FOw0KPisgICAgICAgIH0NCj4rICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0FD
Q0VTU19ERU5JRUQsIE5fKCJzaGltX2xvY2sgcHJvdG9jb2wNCj5ub3QgZm91bmQiKSk7DQo+KyAg
ICB9DQo+DQo+ICAgaWYgKHNsLT52ZXJpZnkgKGJ1Ziwgc2l6ZSkgIT0gR1JVQl9FRklfU1VDQ0VT
UykNCj4gICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfU0lHTkFUVVJFLCBOXygi
YmFkIHNoaW0NCj5zaWduYXR1cmUiKSk7IEBAIC0xNjIsMjAgKzE3MSw5IEBAIHN0cnVjdCBncnVi
X2ZpbGVfdmVyaWZpZXINCj5zaGltX2xvY2tfdmVyaWZpZXIgPSAgdm9pZCAgZ3J1Yl9zaGltX2xv
Y2tfdmVyaWZpZXJfc2V0dXAgKHZvaWQpICB7DQo+LSAgc3RydWN0IGdydWJfbW9kdWxlX2hlYWRl
ciAqaGVhZGVyOw0KPiAgIGdydWJfZWZpX3NoaW1fbG9ja19wcm90b2NvbF90ICpzbCA9DQo+ICAg
ICBncnViX2VmaV9sb2NhdGVfcHJvdG9jb2wgKCZzaGltX2xvY2tfZ3VpZCwgMCk7DQo+DQo+LSAg
Lyogc2hpbV9sb2NrIGlzIG1pc3NpbmcsIGNoZWNrIGlmIEdSVUIgaW1hZ2UgaXMgYnVpbHQgd2l0
aCAtLWRpc2FibGUtc2hpbS1sb2NrLg0KPiovDQo+LSAgaWYgKCFzbCkNCj4tICAgIHsNCj4tICAg
ICAgRk9SX01PRFVMRVMgKGhlYWRlcikNCj4tCXsNCj4tCSAgaWYgKGhlYWRlci0+dHlwZSA9PSBP
QkpfVFlQRV9ESVNBQkxFX1NISU1fTE9DSykNCj4tCSAgICByZXR1cm47DQo+LQl9DQo+LSAgICB9
DQo+LQ0KPiAgIC8qIFNlY3VyZSBCb290IGlzIG9mZi4gRG8gbm90IGxvYWQgc2hpbV9sb2NrLiAq
Lw0KPiAgIGlmIChncnViX2VmaV9nZXRfc2VjdXJlYm9vdCAoKSAhPQ0KPkdSVUJfRUZJX1NFQ1VS
RUJPT1RfTU9ERV9FTkFCTEVEKQ0KPiAgICAgcmV0dXJuOw0KPi0tDQo+Mi4zMS4xDQoNCg==

