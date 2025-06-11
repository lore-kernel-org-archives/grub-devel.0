Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5A0B1C61DB2
	for <grub-devel@archiver.kernel.org>; Wed, 11 Jun 2025 01:20:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPA8G-00028y-7Q; Tue, 10 Jun 2025 21:20:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uPA8D-00028l-9b
 for grub-devel@gnu.org; Tue, 10 Jun 2025 21:19:57 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uPA8B-0003uf-G4
 for grub-devel@gnu.org; Tue, 10 Jun 2025 21:19:57 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55B1BjH2000869
 for <grub-devel@gnu.org>; Wed, 11 Jun 2025 01:19:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=/d56AupXlUvCugbmDAmY3SzBGYI6fu4Eh+hj+bEBHAI=; b=
 FEsm1qAlJuAMNqanTOJGGZk2BscyeKu06WQlyhpcSo2SyqnKFVjhYJJGEh/m3vgA
 7UI7m644OsCDvK4IA1a/ec8umr3HIQL3MSmhDQAq9TEE9+1M9hCHykKyd7M+EN0g
 9fRj8HDpnVR8n/TtZ3Wdcyw/kB3R1ukJGHmZI5md0IuZdvpeipIU4HU+vkuAdGBJ
 7+A8MoWvdA8arAa3r+Cz60HWuSNg+nJEwgXfU5RbU6L7hgoiMUxZaARPCuD2r6WY
 pJzUnNs1PehAYYcu9n9o+twu2ZApBn2d/Yzz49D1WUEH/Xl3IWI433bVDkLpFRCq
 +yWDzzwUQK8W0pvbRQtRJA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 474c74wd5y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 11 Jun 2025 01:19:53 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55B1BGqA020717
 for <grub-devel@gnu.org>; Wed, 11 Jun 2025 01:19:53 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10on2068.outbound.protection.outlook.com [40.107.93.68])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 474bva6s7h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 11 Jun 2025 01:19:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WSyLnDK0FMf4/7JcWwosxhpOwP8FW+0P9bTj2H/4ETlzAH0A/DCzJq4QKxqtmk1yrUrk5/NwFdamiS4PHLrwQIvHRhl6SVUbP3bGnVzcZsp8gSM7A+VDNCqq8r73XkHcQ0V2kVhjnbq8oC93+9ViJ6KLnVzh+fE8qVoTiDmaXumiAdGzdLXPiGPHSEQ4e6Ggdf3bjjCHNAHACGjwR7JPOljq7oZsyeFS/1LkzCJFOdcYbhqHLYw7ryJvizsBWAQZxSxbh5ZsjJ5Kn3D60fIXlee73aPF5NearOZLaMjdmhvGzm+NC4peGtKWqsjeIR5Q7jlX+pkEhLQujpq/aLB23g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/d56AupXlUvCugbmDAmY3SzBGYI6fu4Eh+hj+bEBHAI=;
 b=AANW58WDtD4eSdcddh/gg18k7j16nb62JI+97xLj0z4J147I08loUznwrhIjxignjy3Gvh+mlGycjcU/Ob2sQaKxJaNc41XN8UA366RZwec/cnIK0kfWn7jpMCDTvmfoC6vCGSF5twA4nXUsrprd4kgpZ44y2fjpBWq/shEMu5t5QZlAfsiMgT/uFLbqdTTw0sGWS+kRfow7a416ejx8uchB2qQ0MQKjdn/arZ5VgNPRlnlem0SJ0b7PfRT9QfZTIgrXdudGgNxSdUm85vYCj/sCL8o3S6t+VODWoVvXvEjgkarMzMEbLrlzNQKKeD6TdQSvb3rEGVWWnQsKaXWx0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/d56AupXlUvCugbmDAmY3SzBGYI6fu4Eh+hj+bEBHAI=;
 b=kunVZBo+dc8xsbHpBSFtIfM9bRjw18XEkzWh4FHFg555mkimtw0cYdMkArGlauGaeUCmiybR0K0Hx5R5w3koTm+sIJAmIvQiAxd7ZPPJ4b5lM5WC0AGToWFH5HCDSyJV/VczSj46CgFZE5+txSLqrRGgTLmjr6xkx+M5JGzy4qs=
Received: from DM3PPFFAF8DF58B.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c5a) by BN0PR10MB5173.namprd10.prod.outlook.com
 (2603:10b6:408:127::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8813.28; Wed, 11 Jun
 2025 01:19:50 +0000
Received: from DM3PPFFAF8DF58B.namprd10.prod.outlook.com
 ([fe80::35f7:4918:fc1c:e44]) by DM3PPFFAF8DF58B.namprd10.prod.outlook.com
 ([fe80::35f7:4918:fc1c:e44%6]) with mapi id 15.20.8813.024; Wed, 11 Jun 2025
 01:19:50 +0000
To: Ross Philipson <ross.philipson@oracle.com>
Subject: Re: [PATCH] lib/LzmaEnc: Validate 'len' before subtracting
Thread-Topic: [PATCH] lib/LzmaEnc: Validate 'len' before subtracting
Thread-Index: AQHb2i/F4YPof5pzGE60b2RAsVP/S7P8sn4AgAB274A=
Date: Wed, 11 Jun 2025 01:19:50 +0000
Message-ID: <B2A482B2-BFE1-438D-9382-C184536DAA1F@oracle.com>
References: <20250610174742.3320770-1-lidong.chen@oracle.com>
 <bee9d5c0-5283-457c-afd0-47a4dcce0d49@oracle.com>
In-Reply-To: <bee9d5c0-5283-457c-afd0-47a4dcce0d49@oracle.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3826.600.51.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPFFAF8DF58B:EE_|BN0PR10MB5173:EE_
x-ms-office365-filtering-correlation-id: eaf949c5-d544-4436-3e41-08dda8860feb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|10070799003|376014|38070700018; 
x-microsoft-antispam-message-info: =?utf-8?B?UVNpZnN0bkd5NGJlaEx2ZnhIN0wreTRWeW5GN1oxcEp5aW1zK0h5QlJuQ1R6?=
 =?utf-8?B?ZUt1NDBYQ2p3Tk9UNHMycTYrcnhFMitnVWNBRHRyQ2Z2OUlieDZOTW8zdDg0?=
 =?utf-8?B?WXJRT24ya0Rxb2tTc1ZhUGNxTlpOaE1jb0lKZ25xU0l4QjdYeGdlVDNWRHlO?=
 =?utf-8?B?YUVZV2hBWFZsTmJKRWZRTWVpRTZzSWVCZWxxUWd1cTViSnZPU20zTWJIbllL?=
 =?utf-8?B?TkdrUkpkcVlUVmx6MmxWZ21aZTEzOStjdUJ6UERhT2FBajZvajY0bjFheDRT?=
 =?utf-8?B?VmJFQnpGQVRDNzZidDFqcU5lQWZXWW5WNDFSOGV4NkVvaXM5bm8xNDJKZ2dx?=
 =?utf-8?B?bUhzUmxvdjVHRmdkeHpUeGlKZTRFRkVyeVlENUw2cytLSTF0ZXVXZmNrUFV0?=
 =?utf-8?B?Z3VPNGNsNkZnL2J2V3NWaUYwOGRPSVJIK0dJWVFSOXNjMEVOcUliUkh5TFVj?=
 =?utf-8?B?WWhEQzUxZlRZRERHYi91RVAvWVArTmtVZSs3K2xNRkZPWm93YXlxbkRjTGNJ?=
 =?utf-8?B?QUJXSko0eUI3VElCTnd4eFVQRGZBWDlWdHVqelFpVExBdTY0dm5KbjNtQjVX?=
 =?utf-8?B?blAzNXdxSEk1SnU3YjdsVndld3VhcTBBY0ptR1JYTVgxV1M2NlVrVjE0a09U?=
 =?utf-8?B?a2J0bzRtbWRod2NUU3dMcVpla2JvMUVBL1k2YW1VS0RzZDV2dlAvK0lJMkE2?=
 =?utf-8?B?NGt3dEVSYjkwSDhSTFpxWkFBL3hNTE1jbUJTalRRMnNHaE5mTHFyMXBiL2py?=
 =?utf-8?B?aEVKMk00OFZ6VEVpUTZiL1JZeG1udlZ6cEQ1RWhkUUMybHRtdmZZYllUV0pa?=
 =?utf-8?B?T1R6Q014TTU5WWRTMFIxNXFPb0pPS2tpcTBtV3ZPV0owR3hKT2dkc1kweVpm?=
 =?utf-8?B?aTZvK3JJZmZWN2VtTWJJWGZSWS9GeFp3aExRd3dnT3BUMkVnUUk2T3ZTc3BX?=
 =?utf-8?B?eHg0RmZHeVM3SHhEYnVzNWtqTEhYNjdVL3lnRW52a3VWakdqa0xRb08ybGo0?=
 =?utf-8?B?YVBwc3hmb1R6K3h5NHpzWkN0azFtWG8vMlY3RnlqZzVCZ3JkWXF0cnAvSE9B?=
 =?utf-8?B?V2V3ODhxWVFqa1BwYVNwM1oyb1dJVStVNUNMZGpaWGlFcVZyZGZwdWs5RE1X?=
 =?utf-8?B?cUNqTFVuTFNpekV5ajhBQ0c4Y3BRRGtuSXJUNkp4c2pNWjhlVVVxc1NQR0ph?=
 =?utf-8?B?NGRIN1RMMXdRVlU2T3lUd1BiWE4vcERMdTRGdEFMRnNKdHEwL3AyNW9YWmpn?=
 =?utf-8?B?ZzVOZXhFZkRYaWpWNUtsd1pmU2s5TW4xdVlhVlV1Z1h4eW00aUUzd0Y5Zks0?=
 =?utf-8?B?enNQWkVOOGhucnJmaFZWUEdPSjRGNXFMdjlVNWdFeG12VmloRjZndHFyYW9H?=
 =?utf-8?B?cm1sbklnS2tmZU1BdHY3cTBycUYyeWUwUmVrSjlTOEp1VHpVZ1hUK1pka05N?=
 =?utf-8?B?RE9KZVROaE5NcHpQcTlwdU5PRjcxcTd5SURxQTRSbm5TUjJzVExRcnkxcUZw?=
 =?utf-8?B?RXZFSERma0JLUUZvTEMrYXpoVVdaK1JyTkIwSnFKQytyWnQ4OUlGdkd3ZllK?=
 =?utf-8?B?aDRVa1ZZaXNqeHFwaVRHaitBRmFJSFFBdUxQSTI4OEZmbzV3SFI0WTQxcUFP?=
 =?utf-8?B?QTEyZ0xQSmEzRWppTEpQQ3lPL09lQ2NnTks1VGpiWGVaNmhHUWtyKyt0blIx?=
 =?utf-8?B?SW5PNHk4czNza0RlcVZpNkZncmNzZTFLTTZvKzg0dUw5S2lVcVBjSzF1dXNM?=
 =?utf-8?B?TUZVMVd4cUVUN2tiajlEOHZqMEFZc1lqS1gwd1Y4TWo4ZFJYUmVlSWl0RTdu?=
 =?utf-8?B?aVBCL2dnWTE4NFhQRjRuRVcyQ3U4UDJBQnpZVGJyaGhCc2NQMzBYQU4rT2d6?=
 =?utf-8?B?cnV6akRhQTZJcGhZQWdkRFcxSUppUGxDK1dPVkV4aEdxVFY5ZTJHWUhQcnFR?=
 =?utf-8?B?SVJHYXpNWUFSK0Qyb1lmMDgyTHh6OTY4czNCVmY2ZXFEOGcxdS8wRWs4cTE3?=
 =?utf-8?Q?N7DUdL1aZpDtpoeJpylwRf5nyruIQw=3D?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPFFAF8DF58B.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(10070799003)(376014)(38070700018); DIR:OUT;
 SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bDVaNWdsNEZJTjhoZmphVThTcXk3TTlsQXRhUEluaGF0OEowY1FuOXU3Y3U1?=
 =?utf-8?B?dHFGVTlneUpxeEtucUd6ODFlb1RKMHF5aUNiSXFRUUEreEQxTzBDNldPTGU5?=
 =?utf-8?B?WWo2QWVkdVAyajZ0VXJ1a1JrY3dwcEUrTWlIZCtsRVVJbTJZZGEwY2F1UmxG?=
 =?utf-8?B?NzBXaHhvemV5NVBnOUxCRnBUdUlpUG5RNm42ZzdPL3A0dXBQQU1oMWwvTHRv?=
 =?utf-8?B?MXk5ME9wZmduSm1JUTlJNjErVHhtSmY4SWxxcE1WUEs3MFh6WWYzbHNQMHhr?=
 =?utf-8?B?eG4wVlhOcysvMXR4bGpUT3pxNHpmVHY0RDA4b0ZkTENtMkRnZ3UwbjByR0FE?=
 =?utf-8?B?Sk85WlZiSlNML0NRRVdrQ1Y2eEpnUHFodUtqT0dabi9nTXY1VkEvV3hQSUpq?=
 =?utf-8?B?ajR1d2lXaHh4cCs3V3pyL0hpUWNqZUZNeSt0K0d6WEk5UzdHYWRiNjhuZERJ?=
 =?utf-8?B?WFZkNTQvUWZzMDJnRGhwQjdENWkvZ29lZjJSL0JWZXpaRHQyK0tLVmNMM0pH?=
 =?utf-8?B?TVB1R2NQOVUyYldKTGVybnptVHA0Q3RQUlFnYlBPVVhtK0xydS9UbHpqMnhB?=
 =?utf-8?B?VmZVSGRpYmF4SkEwNmZoYmxpVW8xM3pFK1hNaVA5L2JCWmFsV0dTMUtZYlNK?=
 =?utf-8?B?NHVGTGxBSytIMUx5L29KLzF0ZU13YVhab0xhNzRzaTJuRVRhWXBEYThaeENt?=
 =?utf-8?B?ZnprZVUwcGMzZzhEdkpmYWpGVWkxSjNoUkFwVyt1b0xSYTBxYVpXeTlzaml3?=
 =?utf-8?B?ckZHZDl3cVk4cXVUT29tNzJaRVFJUVNUOE5uRG1qRmJIUXB1YVN3ek92SVh0?=
 =?utf-8?B?TlF5WGpPSjk2WEpvWUp3ODlyVmhDNlpwSzNoQlhGNS9wc0tXSkJPNGZZbU1i?=
 =?utf-8?B?a2ZOOGc5WDRxSGdkRmhuY3B2enJRVy9aUDQ0VEhzdDQ2NVRrZjJtVzNvY1M3?=
 =?utf-8?B?RlNZUDd4a21qR3BPcjFPUVdJbk1vc2w3Y0hmZG1tdEdMa2p5cmo2aEdEYTdO?=
 =?utf-8?B?bU1nTmQxSktxQ21KYVorTFFLUHVjMFNKZWJqQS96V1RpS0JDZzRkUitvUjcw?=
 =?utf-8?B?bHJQYXRNZUtXY3hSQVNKZUlqOEtuWFcxaEtRR3ozUUgrYzViSU1PVi9tVWJB?=
 =?utf-8?B?WTdqNWRlTzVKMU1kVHlWKytBNUxPKzZyS2d5YmJxaXZtL3N3WXBTZDNZT09y?=
 =?utf-8?B?ZXhiTEM1VVc4YVcveUNZNU9TV2lDVlgrM05YN05TNEp4TW9JanUvak9GOGN3?=
 =?utf-8?B?aWg2VWZPakFSMzkydTBhWnRNR1JrM3FwZHRjZ05tNmwySnZ5T1ZEUEROTjht?=
 =?utf-8?B?Y2VUdTQydC95Wmp4cXIvM09vMCtQV29iN1g0blNlTUlwWlBVR2hYb29oY1py?=
 =?utf-8?B?am5VbEptRzNWQ3RFc3FXRDVhQTVQbm95bXJSeHQxSFBpZmNnU2pFRDFGUmdm?=
 =?utf-8?B?c1JoY2pCV1NmazVSUEVTeGpYTzhhSW1PY1dPWWpEckc2Q200NmtVMEkvejBV?=
 =?utf-8?B?dy9zL0oxbWl2UWZLeHdXbmpJYldUMjk2RDBkR3FNMTB0NEN6R0Zna0dxMFBv?=
 =?utf-8?B?d0dPQnFNZ1I5U0lJcWJoeFYxVlhNWWtnNzF5ZjhYY2FrdzZxSkp6WEgxUDlN?=
 =?utf-8?B?K2Y0RDJtWnBzZkZxT0FzL0c3WjZua3ZJMkRuNE4wMFppaUJ4dHg0MDBuV1pB?=
 =?utf-8?B?aDEwaEVtQ2ZVYkFLYVBMZkpBQnkvZ01ZQnZJRVFscTRReFhDSWoxc0U1TXox?=
 =?utf-8?B?SmxqTnVyalZERFVhczdVdnYvYnZTalNKeTBkaXQ1bnBBRW84dlVqSXRQOTFU?=
 =?utf-8?B?VStJbmZjelE4Y2t4SGNmTVBNQmZiMzhjLzNtU3dSMHhvblV0Y2xCWE5SNGd1?=
 =?utf-8?B?dVpEMitqTG1tTFIyL3hvT21LdzdlRDluay9MN2dpQUhsVnVaa2dYLzh6MVFB?=
 =?utf-8?B?cmxOeWpnckY0SzloZW1mN014OFMvSjRXeEcvbFlrajJXc1N3R2RVdC82R1lt?=
 =?utf-8?B?VlpWK1dLbk1obnRXMU5nenB2MG5xdzE5YW82ZFJpeFNhaDdmVzl3QTl5aUZi?=
 =?utf-8?B?SURveHNtTW12T3pldm5KTmwxUXpwdDcrSTVWYlp3b2dDSEl1TWJ3WTRTc2Yx?=
 =?utf-8?B?YmNGVENnTGJ6VWtsNnlhTExuRXJYOWpmYzBnNjE5Q0NnbzR0OGlPT3pxalIv?=
 =?utf-8?B?Uk9Kd3FCZFJ1TURxTm0yNGlCM29KSHRnQU1sME1LQkJqdWxJbWV4R0hhTTB4?=
 =?utf-8?B?L0dZRGg4OFRwbnVVYmhTWXZpR2lnPT0=?=
Content-ID: <75DC4E3784D4564C919C41F8DD83306B@namprd10.prod.outlook.com>
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: v5WTWvqZ732gqcyd0gIox+gHRe8smP07I6gelDIfEDxX0SD/Czhsi4cZYthyIFzYjDV5Nl8Xl+ewXSuRny2DHFMzMgK1LZ4zdiPoVHKDiUYveY19FF9T44K9WAFpzuJgwUZ4RnnNtaxT7ok+XWDtpQ0mzk3AAgUKK6CL28eBYMbRzpZEq8VHkIwcwlsnB3Ii9fm83qtphzUOiXIIkiImW5+6OY18ZSqC+n9mdJvIORcGA+EyQpYAizhAhC6qMUVfA+O6Rxeha9he/gUo3N0UpKP4w7KbgwyxRoDMNBM2d7vOt5VCV3QslJVG3dPW5y0x3F+ZP/1/jL6Ij0MVPSxYc3c07O6gsFdSNtSN8gCxwXVEPIrnIR7zJX93NxhrRuWDCoIn8cOqVXuvkMUr9+wVtsTq6OAbA6l/cQfUcFnK0Glc5M45oGE8IIAfs8pbq1AhAV2ZxSpxQ2aAcUrtkIFPDd2HVmtXsXNSfW81ukbDNZgeSDpMTnPU3lxEQSxoNhZp7k20kg/TmrqXBZWrBlHaQ5qCIWSXOqAbpbAEfnGjd+NrHETWqu6yX2763efCveSeHo7WPH7ZsIuEJ4SMdJrPtX/ZVIWa3u745JuA+wb1K+8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPFFAF8DF58B.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eaf949c5-d544-4436-3e41-08dda8860feb
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Jun 2025 01:19:50.1981 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sCwS90idHif4gXYkl7MYYfXImcCgP5Cba1J4hQJopkiH4nmn7T8WbdYXn3xuq8fFYcynmfrgPtpQUWDZH2N0+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5173
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-11_01,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 bulkscore=0
 malwarescore=0 suspectscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506110010
X-Authority-Analysis: v=2.4 cv=LIpmQIW9 c=1 sm=1 tr=0 ts=6848d9b9 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10
 a=yPCof4ZbAAAA:8 a=U1kkEMxuYbAvsPqtHMYA:9 a=QEXdDO2ut3YA:10 cc=ntf
 awl=host:13206
X-Proofpoint-ORIG-GUID: rcy2unJayXRMDAX4gqkTJ7nzKwErMzaz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjExMDAxMCBTYWx0ZWRfX3nayUjNEmkYp
 X0izBaOZSxeyu+B+yzUFLio7udzVhjc1XQ47oTMuThkST5t1c6LC58BMk08FiaiPbT41Y/zAQku
 JIb3NWudnr4I4r4YBQsKGGc/UZQnOiiEqjw0VKzJehY347aPxJizRGWLhNR8p7pw+bwT+DIF9Uu
 4FNZ05R9bTHsbAypaspNAffAZRJ2reWXODWjPy/qIKSCi2GERK7HJolvoCyRfybd2RZiKwKBxa5
 rgNPPC2E5lxrhqr+OhDBvjo7iv2dzkBLKx1vit3xxiBM0cDlUbdcMdyhs/NyiLs81qFH67pW7Jj
 df1ZngNtTiOmvALpvzU/wByR1HECgB9I6Bgj3fEdd4pcQonseGTeALvJCjdQXRV4c0KEvyRbdQ/
 2hI3HiaoaNq/BFPIKdMEHyuq5lyGL2HKArPT4GV0zQV8hgkhy3rOHjwYDIqMkm0yuJ7OQK/x
X-Proofpoint-GUID: rcy2unJayXRMDAX4gqkTJ7nzKwErMzaz
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Lidong Chen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lidong Chen <lidong.chen@oracle.com>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

DQoNCj4gT24gSnVuIDEwLCAyMDI1LCBhdCAxMToxM+KAr0FNLCBSb3NzIFBoaWxpcHNvbiA8cm9z
cy5waGlsaXBzb25Ab3JhY2xlLmNvbT4gd3JvdGU6DQo+IA0KPiBPbiA2LzEwLzI1IDEwOjQ3IEFN
LCBMaWRvbmcgQ2hlbiB3cm90ZToNCj4+IEluIEx6bWFFbmNfQ29kZU9uZUJsb2NrKCksIGJvdGgg
R2V0T3B0aW11bUZhc3QoKSBhbmQgR2V0T3B0aW11bSgpDQo+PiByZXR1cm5zIGEgdmFsdWUgb2Yg
Z3JlYXRlciBvciBlcXVhbCB0byAxLCB3aGljaCBpcyBhc3NpZ25lZCB0bw0KPj4gJ2xlbicuIEJ1
dCBzaW5jZSBMWk1BX01BVENIX0xFTl9NSU4gPT0gMiwgJ2xlbicgc2hvdWxkIGJlIHZhbGlkYXRl
ZA0KPj4gYmVmb3JlIHBlcmZvcm1pbmcgImxlbiAtIExaTUFfTUFUQ0hfTEVOX01JTiIgdG8gYXZv
aWQgdW5kZXJmbG93DQo+PiB3aGVuICdsZW4nIGVxdWFscyB0byAxLg0KPiANCj4gSXQgc2VlbXMg
b2RkIHRoYXQgdGhlc2UgaW50ZXJuYWwgY2FsbHMgd2lsbCBwcm9kdWNlIHZhbHVlcyBmb3IgbGVu
IHRoYXQgdGhlIGNhbGxpbmcgY29kZSBjYW4ndCB1c2UgYW5kIGl0IGVuZHMgaW4gYW4gZXJyb3Iu
IERvZXMgdGhpcyBoYXBwZW4gd2hlbiB0aGUgaW5wdXQgZGF0YSBpcyBiYWQvbWFsZm9ybWVkL2V0
Yz8gSXMgaXQgY29uc2lkZXJlZCBhbiBlcnJvciBjb25kaXRpb24gZG93biBpbiB0aG9zZSBmdW5j
dGlvbnMgd2hlbiB0aGV5IHJlc3VsdCBpbiBsZW4gYmVpbmcgc2V0IHRvIDEgb3IgMj8NCg0KSXQg
bG9va3MgdG8gbWUgdGhhdCB0aGUgY2FsbCB0byBHZXRPcHRpbXVtKCkgb3IgR2V0T3B0aW11bUZh
c3QoKSByZXR1cm5zIGFuIGVuY29kaW5nDQpkZWNpc2lvbiwgbm90IHRoZSBjb25kaXRpb24gb2Yg
dGhlIGlucHV0IGRhdGEgKGxpbmUgMTg0MCAmIDE4NzEpLiAgDQoNCiAgICBpZiAocC0+ZmFzdE1v
ZGUpDQogICAgICBsZW4gPSBHZXRPcHRpbXVtRmFzdChwLCAmcG9zKTsNCiAgICBlbHNlDQogICAg
ICBsZW4gPSBHZXRPcHRpbXVtKHAsIG5vd1BvczMyLCAmcG9zKTsNCg0KICAgIGlmIChsZW4gPT0g
MSAmJiBwb3MgPT0gMHhGRkZGRkZGRikNCiAgICB7DQoxODQwICBwLT5zdGF0ZSA9IGtMaXRlcmFs
TmV4dFN0YXRlc1twLT5zdGF0ZV07DQogICAgfQ0KICAgIGVsc2UNCiAgICB7DQogICAgICBpZiAo
cG9zIDwgTFpNQV9OVU1fUkVQUykNCiAgICAgIHsNCiAgICAgICAgICAgaWYgKGxlbiA9PSAxKQ0K
MTg3MSAgICAgIHAtPnN0YXRlID0ga1Nob3J0UmVwTmV4dFN0YXRlc1twLT5zdGF0ZV07DQogICAg
ICB9DQogICAgICBlbHNlDQogICAgICB7DQogICAgICAgIExlbkVuY19FbmNvZGUyKCZwLT5sZW5F
bmMsICZwLT5yYywgbGVuIC0gTFpNQV9NQVRDSF9MRU5fTUlOLCBwb3NTdGF0ZSwgIXAtPmZhc3RN
b2RlLCBwLT5Qcm9iUHJpY2VzKTsNCiAgICAgIH0NCiAgICB9DQoNCg0KVGhhbmtzLA0KTGlkb25n
DQoNCg0KPiANCj4gVGhhbmtzDQo+IFJvc3MNCj4gDQo+PiBGaXhlZDogQ0lEIDUxNTA4DQo+PiBT
aWduZWQtb2ZmLWJ5OiBMaWRvbmcgQ2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4NCj4+IC0t
LQ0KPj4gIGdydWItY29yZS9saWIvTHptYUVuYy5jIHwgNSArKysrKw0KPj4gIDEgZmlsZSBjaGFu
Z2VkLCA1IGluc2VydGlvbnMoKykNCj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL0x6bWFF
bmMuYyBiL2dydWItY29yZS9saWIvTHptYUVuYy5jDQo+PiBpbmRleCA1MmIzMzE1NTguLmQ3NGU5
NjMwMyAxMDA2NDQNCj4+IC0tLSBhL2dydWItY29yZS9saWIvTHptYUVuYy5jDQo+PiArKysgYi9n
cnViLWNvcmUvbGliL0x6bWFFbmMuYw0KPj4gQEAgLTE4ODAsNiArMTg4MCwxMSBAQCBzdGF0aWMg
U1JlcyBMem1hRW5jX0NvZGVPbmVCbG9jayhDTHptYUVuYyAqcCwgQm9vbCB1c2VMaW1pdHMsIFVJ
bnQzMiBtYXhQYWNrU2l6ZQ0KPj4gICAgICAgICAgVUludDMyIHBvc1Nsb3QsIGxlblRvUG9zU3Rh
dGU7DQo+PiAgICAgICAgICBSYW5nZUVuY19FbmNvZGVCaXQoJnAtPnJjLCAmcC0+aXNSZXBbcC0+
c3RhdGVdLCAwKTsNCj4+ICAgICAgICAgIHAtPnN0YXRlID0ga01hdGNoTmV4dFN0YXRlc1twLT5z
dGF0ZV07DQo+PiArIGlmIChsZW4gPCBMWk1BX01BVENIX0xFTl9NSU4pDQo+PiArICB7DQo+PiAr
ICAgIHAtPnJlc3VsdCA9IFNaX0VSUk9SX0RBVEE7DQo+PiArICAgIHJldHVybiBDaGVja0Vycm9y
cyhwKTsNCj4+ICsgIH0NCj4+ICAgICAgICAgIExlbkVuY19FbmNvZGUyKCZwLT5sZW5FbmMsICZw
LT5yYywgbGVuIC0gTFpNQV9NQVRDSF9MRU5fTUlOLCBwb3NTdGF0ZSwgIXAtPmZhc3RNb2RlLCBw
LT5Qcm9iUHJpY2VzKTsNCj4+ICAgICAgICAgIHBvcyAtPSBMWk1BX05VTV9SRVBTOw0KPj4gICAg
ICAgICAgR2V0UG9zU2xvdChwb3MsIHBvc1Nsb3QpOw0KPiANCg0KX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
