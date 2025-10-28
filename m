Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4A55CCF9E0
	for <grub-devel@archiver.kernel.org>; Tue, 28 Oct 2025 12:57:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDjGO-0004bh-69; Tue, 28 Oct 2025 08:57:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sian.qian@sks-tech.com>)
 id 1vDec2-00050n-7Y
 for Grub-devel@gnu.org; Tue, 28 Oct 2025 03:59:27 -0400
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sian.qian@sks-tech.com>)
 id 1vDebv-00007q-A3
 for Grub-devel@gnu.org; Tue, 28 Oct 2025 03:59:25 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZIxjftFqjqMZ0KwXupSAzYACCy+NNVkTpaThBtTatJXdvvqIOtZq03/gudZhf+LX6F+IilHa5FaLGyxQadxgJg6uHrqiihRkq5ZKXehbXqxUklhZrX096uYNDo0Yty0vHND+DbBHKEkUXqgdui3ERITa4hlatz8RpLxkoTbjXbX0KvrRfRaHElEgZ9qq+kzBVZNYOxC10xQadfgSDQbWsOkNyX7+wuJR5MRBLnW2/3GUggWONqa52oGRI+W12dfeJF85xZq3lvfbEHv3mtaA9dIDejaJNGcnEl4MHOec6F4vS7hR18BSu1hGv9sYDna7Nx0WLjIZysNcgldYZHMtGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FsfhteHQuFndTAS8DCpbxXigKPtQVApCfpPIh8Ziz3k=;
 b=QpeAP8q2m1Iw1AxrexL0WVmozyvpJzgIefAYuPBse6xPufA8QboAB30WJ/zV5f3eeJAWjC5EQm0FOuJdsrmUx0wDPXvlwbwSoY12Mbry0IZ6/oxiOnAA5p1kbifZLR3WSeORS1Y0C0hzxviCKbwrmgEloWnvE4bEWMAmD2ECqlkxYI6OA2DVIi+K9RxLLSo47Q/BnvwhpVoW2UevpxERZMANgLyCaiJ5SPPle5VsysNNRNYuC/AuO5lLVHUkAFkxX61+eS0Lt5uzd2KL2OMxudM9O4ux8sS3l/vzthrRtVOK+Sq/AqtUJeR/G2EKd87iWf7qXS1N84s0mPxjJ+z4ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sks-tech.com; dmarc=pass action=none header.from=sks-tech.com;
 dkim=pass header.d=sks-tech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sks-tech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FsfhteHQuFndTAS8DCpbxXigKPtQVApCfpPIh8Ziz3k=;
 b=Ru59a8Kwa3G5s2ME5t5uo7xB7Xw8rYfMTKRCglyLIYGSia4o/IHdDvxIx2IzoiMbiDRMRXH+CjPw0KZZXe1YPeplTjNl7gPzZEZ7USWFc60PB3hkxJg9En9ISrtaGfi2CmaCe2fSLL+XZNEcJ8IOXKjsljfXKLNYMTXB2jCibzRqt8skTWNNpVJF9YWuuWfKakH1qYb+vpy7K1gvCejlKPz8vr1xdOWcBsZwRGs1vNsIeZGJ2ebORVNiS2cHMMv58xeBRKmXVjPiuEwzCFEdArZbhFBkWBc4pVg4miVi2bXJHWgBZWlrAG3R4gjQRWlRYNamPy1a999mD3b07joQTw==
Received: from TYPPR04MB9044.apcprd04.prod.outlook.com (2603:1096:405:385::15)
 by SI2PPFF20E29F74.apcprd04.prod.outlook.com (2603:1096:f:fff6::7f2)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.18; Tue, 28 Oct
 2025 07:54:02 +0000
Received: from TYPPR04MB9044.apcprd04.prod.outlook.com
 ([fe80::e03a:deea:9f80:9dac]) by TYPPR04MB9044.apcprd04.prod.outlook.com
 ([fe80::e03a:deea:9f80:9dac%6]) with mapi id 15.20.9253.017; Tue, 28 Oct 2025
 07:54:02 +0000
From: =?gb2312?B?U2lhbiBRaWFuIMeuyquwsg==?= <sian.qian@sks-tech.com>
To: "Grub-devel@gnu.org" <Grub-devel@gnu.org>
Subject: Inquiry about availability of GRUB 2.14 source code
Thread-Topic: Inquiry about availability of GRUB 2.14 source code
Thread-Index: AQHcR9+G/MN6b9hyUkSMeVxaYtJ2fA==
Date: Tue, 28 Oct 2025 07:54:02 +0000
Message-ID: <TYPPR04MB9044440BAAA70AECA4D67A4EC5FDA@TYPPR04MB9044.apcprd04.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sks-tech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYPPR04MB9044:EE_|SI2PPFF20E29F74:EE_
x-ms-office365-filtering-correlation-id: ba235d32-b6ba-422e-2d79-08de15f72932
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|38070700021|8096899003|3613699012; 
x-microsoft-antispam-message-info: =?gb2312?B?dkc5aWRFUXY0cW96SlhuWXhQNStxYjJXaE4zNmhkOVVFQ1BYc3NNajFQUEpD?=
 =?gb2312?B?aGtFUG5IbG5uOWNVajg4RkVhUk82UlBoZVNkU2FHSStBd1dEUmcvQ3QvZ2JZ?=
 =?gb2312?B?SmZXN0R0V2ZldVZwNXNsNmlYS1NMai9wS3d3RkxSTzQ0Z0pOMjBZMkpmczRt?=
 =?gb2312?B?N0s2WmhUSTRLWU9xZm9vRU4zbGpwVjFJZUpoMnJWUFF6c2c3QkVjZ3FZQjg4?=
 =?gb2312?B?V2hJUTNnVmZXc0JsaHpvejIzMUNqY2c0UUZERlMyelFKcUxwWmN5RmFDNE9V?=
 =?gb2312?B?V2ZpdGp1ZFQwUndlMnJKbm4xUjdUZmp5SGpPTXFpVU9udnd0VzJnZEg5UFhE?=
 =?gb2312?B?eFNzUlBRWkVHQnk3c1ZDODdFRG5oNExPbll5U2g2a2UyUVh3SFVTbzVMNHJy?=
 =?gb2312?B?SGdmeGVnUGFrdTlOaWVnT2t3ZlVDMmMwMUJvaDZ4eE02cnVhZ0dSRVZVNzFI?=
 =?gb2312?B?eFJjajJ1V0JnM0RaQjBjeEo0U0RhbjdOVVdmU0VNNTFSVHZIZStlVmJlUnQ3?=
 =?gb2312?B?WDNMU3ZmcXMwRUY4S3Nzdkt6RmNBbnVLWTdZN1lTWGZPNFdXQThrV3pnbkVh?=
 =?gb2312?B?bTQvN21jS0xqdmozWndRRG8wY0VVRmpUczVlblVwdjkwQy9lcXZIN1pWUm5n?=
 =?gb2312?B?VHJhK1JjQVBGb1d3bjZWZlc4a3NmYk8rZ2d5bDVGSTBMaStPNmI4S2hKNzlo?=
 =?gb2312?B?Qy9kZVZ3YWhabkk1bmIwVldKYlBlUVUwQ0ZDQ2ZuTzhpbUpWRlZFWTd4MUZ2?=
 =?gb2312?B?YlQyeUU3S2hxNHlTWi9id3VSZ040WFZRTjd5SkFDQ3RYVytiUk41WjYvQ0NX?=
 =?gb2312?B?ZkN2VFE5YXZ5aG4zYm5ZYWJ2RXFSQm5RRGdaV1B0QXB6VTRRZEcwSUtqL2pu?=
 =?gb2312?B?TnFTZndPTmpySmtqNE5rUS9QR3dmVVd2d2RhNmJBb2Q4alZLaHhsQTEwWVhn?=
 =?gb2312?B?THFPOHpDRHUvakplcGEwWEdUamowMG5GNUo2RHVNelNSQXJFSndQa3ZNdlNI?=
 =?gb2312?B?cXBleTBGZ3J0a3NDbTZ2SkR4bVpBWmQzYkUvYkhBcytVZTV5VHNTMEhheld0?=
 =?gb2312?B?WDUxQzNlVzN6bS8xdDNXVkhtM2RUY2dsK1l6dng3MjdtSnF3RG9ZeGMyTFk0?=
 =?gb2312?B?TENlUWNEUHplUGdhWFYyT0QvdktaN0Z4V1hIU1NTZ29OTGRFWFdFWkI2N2pZ?=
 =?gb2312?B?Qmo5MFQ5NXhValNxWXlHUXc0dzIwYjVoT0EzUUJjczBEYk5lOTVmT2NpQU14?=
 =?gb2312?B?UDZXdnc3RVNLb3FuNmcyanZNN2RDTXExY0dBbWdUaVBJU1h5cGlBVzduTjdp?=
 =?gb2312?B?S29mRW9wVks2Uiszc21GOHlYNXRSSkJYZ0pabWU5T0laUkl3WElFc2dYeTlt?=
 =?gb2312?B?UnpIUG1HaUpObFdDVklDbG5weVJDcWkwZmYvdFZDclU5UVgyanFETDZKNEs0?=
 =?gb2312?B?UTNIWWZPdXREZzN3LzYveTV4cU5MaWRnMWtZZWtXc3JoSWhmY2hQcXlBMWgw?=
 =?gb2312?B?NkhnbGx2TWIwbzI3dWMrN2ttQ0V3ZXZnQzh2Ujhxa2syeWdEdWFWRmFQZWVj?=
 =?gb2312?B?cUV4T2YzakhNdUl5V0VIYzVCek56MlAvWGlCZDN2d3E0WW5QWXE3NWhreTho?=
 =?gb2312?B?UnZJSWpvUFJNV0NOSnZvTkN0Q3ZXNE00ZGV2WWNmWjc5MlU2U3k3OFNySGFD?=
 =?gb2312?B?TERQaFpReTluVGtRYVFCT1FlajN2RGxHRDBDUUw2Q0lpZmdnNHdFUmZrVXpr?=
 =?gb2312?B?dEdzZE1ad2R2NzBQclVtbk43aldaMkQ1OXF2algxandYV1FkeXJUNm82UzBw?=
 =?gb2312?B?YTdvRFBxKysra2FOZWdRTjllYmNqcmlub3poQ1VpdnZ1QURsQWRMbnZzUCtN?=
 =?gb2312?B?T0FtTDcxRTY4MURtbHdQYkxZV0paMFVOZ1E1T05XU0Ztd2tUTTc5b2ltc2x1?=
 =?gb2312?B?WU1JVitGc2FqRTkxV3FnVnpzaUtRWExTanlhM2s3Tk03NVVrWERaRmZ5clBN?=
 =?gb2312?B?a0xFQUFCM2tucFp5cDJTdFF0MTZlMFVZMlBMdm1tZGpoT0NZOU9UMEluanpu?=
 =?gb2312?B?aDdpYWd5WXFiMi9sQnd6dkhhUzdWMkliS01KUT09?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-cn; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:TYPPR04MB9044.apcprd04.prod.outlook.com; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(38070700021)(8096899003)(3613699012);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?gb2312?B?Y2tuRVJaSHFXWThnZm5xNXFEMmwvcGVMT3pOTVpUQVluUFpmUDQ0N1VHRWpO?=
 =?gb2312?B?RXNxWlRTNlJwSnBOWG1LZG5PSGxHTUZWRUdTWnFkK0xBRGUyb3R0SHZGMjVl?=
 =?gb2312?B?YktaZWNFRElST0pzbmI1Tit5S0l6Zlg0M0RJa3ZQZTMvbGQ5TUtLUEEzK0RY?=
 =?gb2312?B?UVYwaEhlZUlXZ0JGcjJLc3ZzRU9TSnFkZmJ3UTh4S3lpSDFObjhOVlk4Y2FU?=
 =?gb2312?B?R015TG9ERjRyOVZiL1ZHa1ZWay9ITHRUcDFDTGxEanlzbjlIYWJ5U2E0OHV1?=
 =?gb2312?B?eDZ2bHViODBwSzcrOGp6bGpyQ1YybDlCU0JsR1FpcXl3dW1tWmlDVkxreWNu?=
 =?gb2312?B?Q24raktyelVqOWVEd1Jxay92QXNFOHRoY0RqWWY5ZnJJOUdMK1dIZExjcEVW?=
 =?gb2312?B?QXFNSmp1dkp5UDBDYm05WXRYaTlZNHVOdUxEOUVFb0tZMzAzbGlGSWdpRHB2?=
 =?gb2312?B?Q3E4cGM0WCt0SjNuUDhFeS9QSkFJUnFMNGtwbWQxQVdab0ZjcENtZXFLem81?=
 =?gb2312?B?SUFDaXJGdThoYlhKdzZLNXdkRmF4YnFiaXhDUFdvbjNuZVpob2g1eVNRZGxt?=
 =?gb2312?B?bUNZU1ArdEhXWW5ZSGVpRC9wQ1I5K0xWNVVLY0wrL1RQZ09ITytNT1FXeXZF?=
 =?gb2312?B?YlJTMDBmdTJncTRFMXhiQUU5SDlDbVhLbjQ0UkhYWWVCa3FxanBEd3ZKZ29z?=
 =?gb2312?B?allqUVZjeUd2d1hhMXgvRHVqVUtVL251K3E4c21ndlpvSW9jdHgwZzRXekNP?=
 =?gb2312?B?UysrdE5YTEhINVdudEJQZk9EejlzLzI0NVVnWUNuVUJOQnZWZU9rd1RPUDlW?=
 =?gb2312?B?NCs2Tk01L2ppUk1lOEFzS0N6ZjJsVmVQMEtQM3NNWFRXZy85a01NekgvZ2F5?=
 =?gb2312?B?MWl6YnY4VllPVU15NE5rOUIvR2ppeVFuYkMxWXVhRUhwdFIyMXNneEZLYVFo?=
 =?gb2312?B?Q3lIRlZOVXpUanJhMGFyUTBHQ21qZ1lnL3N4RUk5UHdja05XVjBOWm04M2tS?=
 =?gb2312?B?V0hZLzdEZ2QwTFludnNPYkRTbXI3Z3c5RS9qQUhpRHdqZHJuQ3JHdDIrZUhE?=
 =?gb2312?B?UmNhdEdxeEhrUmJncWtDcnJoNCtmVmxYM2k1ZE1xRS85V0daeENDdGRuT3Jh?=
 =?gb2312?B?NFlsdDhjKzRRUEJKYVBiRnpuMFluM2tsUmh5VFZJbFk4a2V0eDZleE5SZ01H?=
 =?gb2312?B?SW50a285YUlpb0tJemFZTm5YMzNqM3RTbUxjQWhtamEycXc1dHc5ZTlMZzFh?=
 =?gb2312?B?QnVTdXlhZUVVNnVkYk8reGxaUGVEY2l2a3gyOW1Od3RKR0RZaVVSNi9WaVhZ?=
 =?gb2312?B?RklxZWdnRit0bXp2ZWNtWUkwRUpISkxhWHhsd1hob0g2d3FQakFEbXRNWHhO?=
 =?gb2312?B?UEFnblZFZ0VnWG5mbGxjK3VsMmxleW40VElBVE9sS0l3YVUxdjV5RG5NbnZH?=
 =?gb2312?B?bVRHMTJINUpDK1Q1QXc3TnJYSERHSGU3TkVmT3JtQzlVbFQzaWRCVm1iNkpN?=
 =?gb2312?B?M0R2Q1NlMXN1VitzR29odkhlTTRSQlEzNjU1VDJzdUlUV2l0MHlDNkMxRWYv?=
 =?gb2312?B?SU1pZFBEYXlURFA1bWFwK3o1VWUrVC9lM1ZxamZPWmdia2djZHgwcDFhTjJk?=
 =?gb2312?B?anNicDRBQkpqV3Y3NWtxNFNIbFBFMlZZc2grQ0NGK3hLbmUyN1FVNFdVNzJu?=
 =?gb2312?B?c2ZYeThnRytmNktwcjFPeFpZZnBvSUVXUVpjcTV0K0JiVlE5ekExRXR5ejlz?=
 =?gb2312?B?ZU5BM3NFM3VjMFlWdm4vakdSby9lNktJcjh4OXBrTVhyckJFUWdKeXByeU1k?=
 =?gb2312?B?Und2eXlXYTJ6UVFXYjZHaG9PbXV6ZGVQRDFIMEhNd1Z1Zk15Y3g1RS95K3FS?=
 =?gb2312?B?WUdLTVBDcGhsMTByQW1CU0FxUlh2YldrVjlUaW1UVmY2UkpONm9pOHNzZHZV?=
 =?gb2312?B?dXV4U1FhN2U4UzUwOFVDTlNXMDErTHVvVHNqZEVzcTkrLzNpNy9jQklJNy9i?=
 =?gb2312?B?cVUyTUdFQ3RwVFBKMnF4UE53L24xek1ZTldzUWlsV1ZucHBSODJoa0I0cFFq?=
 =?gb2312?B?c05tcUpiOGVkak5BbkQxdDB6S3B3aURuODhVRmVJUjFBZS9HWFpWVlFZdW5O?=
 =?gb2312?Q?HkwI5FwMQtHo/4jP2YY3NhzgH?=
MIME-Version: 1.0
X-OriginatorOrg: sks-tech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYPPR04MB9044.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba235d32-b6ba-422e-2d79-08de15f72932
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Oct 2025 07:54:02.5021 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d604e054-ff9c-4e29-85b5-9fab7dc8f534
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8/z8XeB8Mms8gcT6FD8RbidbSMQ+6K3LRmy9QiitGKQZSDK22Jo53pnVHnrk6PYKV0pyN7GHA47BT7vbCPMbhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PPFF20E29F74
Received-SPF: pass client-ip=2a01:111:f403:c40f::6;
 envelope-from=sian.qian@sks-tech.com;
 helo=SEYPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: 11
X-Spam_score: 1.1
X-Spam_bar: +
X-Spam_report: (1.1 / 5.0 requ) BAYES_00=-1.9, CHARSET_FARAWAY_HEADER=3.2,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 28 Oct 2025 08:57:17 -0400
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1558034442802619990=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1558034442802619990==
Content-Language: zh-CN
Content-Type: multipart/alternative;
	boundary="_000_TYPPR04MB9044440BAAA70AECA4D67A4EC5FDATYPPR04MB9044apcp_"

--_000_TYPPR04MB9044440BAAA70AECA4D67A4EC5FDATYPPR04MB9044apcp_
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64

SGVsbG8gR1JVQiBkZXZlbG9wZXJzLA0KSSByZWFkIGZyb20gdGhlIG1haWxpbmcgbGlzdCB0aGF0
IHRoZSBHUlVCIDIuMTQgcmVsZWFzZSBpcyBjdXJyZW50bHkgYmVpbmcgcGxhbm5lZC4gSSB3YW50
IHRvIGV4cGxvcmUgc29tZSBvZiB0aGUgbmV3IGZlYXR1cmVzIG1lbnRpb25lZCBmb3IgMi4xNCBh
bmQgd291bGQgbGlrZSB0byBrbm93IHdoZXRoZXIgdGhlIGNvcnJlc3BvbmRpbmcgc291cmNlIGNv
ZGUgaXMgYWxyZWFkeSBhdmFpbGFibGUgaW4gYW55IHB1YmxpYyBicmFuY2ggb3IgcmVwb3NpdG9y
eS4NCklmIHNvLCBjb3VsZCB5b3UgcGxlYXNlIGFkdmlzZSBob3cgdG8gYWNjZXNzIGFuZCBjb21w
aWxlIGl0IG9yIGlkZW50aWZ5IHdoaWNoIGJyYW5jaCBjb250YWlucyB0aGUgY3VycmVudCAyLjE0
IGRldmVsb3BtZW50IHdvcms/DQpPciBzaG91bGQgSSB3YWl0IHVudGlsIGl0IGlzIG9mZmljaWFs
bHkgcmVsZWFzZWQ/DQpUaGFuayB5b3UgZm9yIHlvdXIgdGltZSBhbmQgaGVscC4NCkJlc3QgcmVn
YXJkcywNClNpYW4gUWlhbg0KDQo=

--_000_TYPPR04MB9044440BAAA70AECA4D67A4EC5FDATYPPR04MB9044apcp_
Content-Type: text/html; charset="gb2312"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dgb2312">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div style=3D"margin-top: 1em; margin-bottom: 1em; font-family: Aptos, Apto=
s_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-s=
ize: 12pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
Hello GRUB developers,</div>
<div style=3D"margin-top: 1em; margin-bottom: 1em; font-family: Aptos, Apto=
s_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-s=
ize: 12pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
I read from the mailing list that the GRUB 2.14 release is currently being =
planned. I want to explore some of the new features mentioned for 2.14 and =
would like to know whether the corresponding source code is already availab=
le in any public branch or repository.</div>
<div style=3D"margin-top: 1em; margin-bottom: 1em; font-family: Aptos, Apto=
s_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-s=
ize: 12pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
If so, could you please advise how to access and compile it or identify whi=
ch branch contains the current 2.14 development work?<br>
Or should I wait until it is officially released?</div>
<div style=3D"margin-top: 1em; margin-bottom: 1em; font-family: Aptos, Apto=
s_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-s=
ize: 12pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
Thank you for your time and help.</div>
<div style=3D"margin-top: 1em; margin-bottom: 1em; font-family: Aptos, Apto=
s_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-s=
ize: 12pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
Best regards,<br>
Sian Qian</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);" clas=
s=3D"elementToProof">
<br>
</div>
</body>
</html>

--_000_TYPPR04MB9044440BAAA70AECA4D67A4EC5FDATYPPR04MB9044apcp_--


--===============1558034442802619990==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1558034442802619990==--

