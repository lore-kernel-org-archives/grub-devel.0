Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B7E7CCFA1E
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 17:27:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIVf2-00035h-UD; Mon, 10 Nov 2025 12:26:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vIVeh-00031C-Te
 for grub-devel@gnu.org; Mon, 10 Nov 2025 12:26:18 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vIVee-0008UM-Aq
 for grub-devel@gnu.org; Mon, 10 Nov 2025 12:26:15 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AAEgOKH022983;
 Mon, 10 Nov 2025 17:26:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=4Rk4wSA3OYqzZrXMYKS/30X1KPP+LO9pNoZ9SoUE+lg=; b=
 eT4FJEByODQnwpGOKW30QEdvEADLP5ngzgS+LszvPUvrGNjZowiqJN0+AtNcCRuO
 HupX0qAelPlUd2q8ZVwVGV5+reWaeT7f8CUfuIIztg94FtoQySlSfvjiSr7ZeBCO
 Kemyg5zBWuKQkmJUdBRQDcGAPi01Sey/w0gZvtz1hBAjGsh835iSp3KwBOd4lu88
 YE/SUvQ9JAkkseKf6Ral/R/fRLpj/3C401eNrDVWONojwKzRMhF8O1FSZMUs+rCr
 UN05lxu+mUvj9dcX3G8/NPT8C+KR6tFZ8GI6aVes9eVwe6ls7cfxBTQkQMLL7Vf9
 v4KmQjpWOy1bwTYohUMr2w==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4abgwt8jrn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Nov 2025 17:26:07 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5AAH20nX000841; Mon, 10 Nov 2025 17:26:07 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11011047.outbound.protection.outlook.com
 [40.93.194.47])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4a9vaceue8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Nov 2025 17:26:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ur3gMYrSKgxhK6c5SXBmU/+Dm3NGreOIE2jf72Y44KWO2x24TPYLis0iJU4U7GOL0iktxbXC3ohs+M4TxyjUfcNLtxux2aTlBQ+MY3Yj5B+PqS3FCKijBVM6x4Kq9G+WCcykgdCVaPHv2f1n2z8Z4Pi5D1LoQg/bcGROh/FKqzlizTRyvHXeQ6Nej0Ej1S/oEFieteTRbMsUj+8qSvIGHTjGTZJfMFxct7AAjnxxMG2s37LHJ6uu9bcEoBg0WcHLtKUaoRgg7DBIzmBQKmkIP3nHvQVp1AHZhDEYqWLssSc2tJgR1yp64ozRco6tiJ6klLcipy/z1SDL/SS3p66DpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Rk4wSA3OYqzZrXMYKS/30X1KPP+LO9pNoZ9SoUE+lg=;
 b=DnumB0viIk629mtsz/KGlhgEIXE323dAw5KVOBsCRiBALKtN9ldjhtq2xF/br4H1syoQNURGRLh9AZ5JiYhCISK34UfFw0ix2JH6R/REhor9Voe0XEQa8NVAkJ9bXd1B4VeGN5XoB6wrRVOuazjf8LTMnfwNKTsuHimdgTafm+/FYFTwEwn5svVcrsmMPAdUUVU1UkfYwutJdbtLX4w+3sXdqMekZEdeZVX29IjfTpjwR/UduB1fcK2XBT7K/GWHjkoSwM5NRLwGkCuKqiWBmZauu3bilXlnbgZZ8N6/J2vqWKuEX9Dk8nkUZtPZRVJ5PXn9BWIGSLwQi7H9N+TwkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Rk4wSA3OYqzZrXMYKS/30X1KPP+LO9pNoZ9SoUE+lg=;
 b=LeYf0qAuHDVb+5sHFfvNeK6gtIoVuI7XtCuxOc+ZvoBFLyM59zN3CFTrxF91EEHIPRlOx7sbSf9lDWsSfexCBH2VpBtG9l+N9uXZWF1k/aj/V2BZ91MdTs7TsM1N0MixJ11AzSXaxF8nT0LH/3OBpdISigeA2pwogCJywsfguCA=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by PH8PR10MB6598.namprd10.prod.outlook.com (2603:10b6:510:225::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9298.16; Mon, 10 Nov
 2025 17:26:02 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672%7]) with mapi id 15.20.9298.015; Mon, 10 Nov 2025
 17:26:02 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Thread-Topic: [PATCH] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Thread-Index: AQHcUmcWjkD15yv60kiiVLq0qOW+/Q==
Date: Mon, 10 Nov 2025 17:26:02 +0000
Message-ID: <CH3PR10MB6834F6B68862589844A0211EBCCEA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <20251110073813.20146-1-mchang@suse.com>
In-Reply-To: <20251110073813.20146-1-mchang@suse.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ActionId=dace405c-d387-4364-9540-3f587d1375c8;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ContentBits=0;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Enabled=true;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Method=Privileged;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Name=Public;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SetDate=2025-11-10T16:51:27Z;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|PH8PR10MB6598:EE_
x-ms-office365-filtering-correlation-id: 4cc773a6-2838-4e17-9057-08de207e38d6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|38070700021|7053199007; 
x-microsoft-antispam-message-info: =?utf-8?B?Mm84bXJpTzgrdkIyYmhQK05pMTZGZVNDeWUwbE9NUWN6dGhlbjZFZDRTeStX?=
 =?utf-8?B?czRhdXk4MkZoVlpoaWluMlAwMW5jVWlUZ3cvaGdrcyt4RHZWTVpUaDNaNm5j?=
 =?utf-8?B?dllaSEoweTRnY3lOdTFQZ3ZYNk04bHIyV1IzTko5M0NJd09YUis4QW5aWmlw?=
 =?utf-8?B?UVExOEpyekZUVHJoUUNyZW5sMVB6Y1EwN0U5U3B3U3hJc1RDdGY4SXpZZG1a?=
 =?utf-8?B?WkFKVVJHd0JzL210TzBIOVFPY2RZaDQ4WEtQc3BCU1dvOU13b09hZHNINEpm?=
 =?utf-8?B?Yng1V0dJUFNzSjRlOExnbHU2cVZFN3BzaTZVOS91RU1jU2hQU2taNE5YaWxv?=
 =?utf-8?B?K29UdzV1cEsyUVB5TkI3b0pqeG10cmx4WHJLS3h2S0Z4V0dBcE9RSzk2bWpn?=
 =?utf-8?B?amxqeWxhNXJyR2FJcUVzdmUwUERXTlI3amF5Y1RTV1phb0pqbEZ2WGxyRVhX?=
 =?utf-8?B?cldhY2QwL0xkakxqbG9LNkpTMUJBaGxGaWpsYW1QQytwK1duUHRhNnhYTWw0?=
 =?utf-8?B?RzY1T0JoeU5QeXV1cDN6NTZDRjU3cEN1ZHBEVVNjVHhBdURwaWYwVU1rSEQ5?=
 =?utf-8?B?THFwL09PWTJiQ0h3T3J1eWdFNWs4S29pSWV0cGJMcG8vdWlwMEF6Z1RpRzhE?=
 =?utf-8?B?Zk5MWU9qMCtvMzRsRmFrTWV2NTBDV0FZbkN4WmNUOUZKUTlmT1o0a0x5NkNo?=
 =?utf-8?B?aEtvMGUxanFHK3d2cDBkdFkzc3k1SmZLL25mK3NkMlIxU3ZLeElSVmRGN0tD?=
 =?utf-8?B?REdlOEtVV0ZSUmlybEI1ZWMxOEdtMjY5RTlhU3JQL2VEdGlmQ2Q0NmFobmtm?=
 =?utf-8?B?R1Y5TnI3aXdBaklmd3AyL0RBT3RjdncrVm1yYVdtaytkVXBRUnVVaXNIUU9Q?=
 =?utf-8?B?SE01c0ViM21WcFdRelBXK3IvVzNaMWs1cFhVeUpHbkJaT3MzMlNjWGcwVElO?=
 =?utf-8?B?TTFtaVNkcEdOcGtIU0ZkZ1BMdDdnWU9GM1NBVlZkdENQZ0JvVWo0Z0tUYmky?=
 =?utf-8?B?Y0tHUnJ2RGp0ZEpnK3QzNWRBbWlqUzhuallFLzdFdWRBRDB3TzdqUUpzQmQ3?=
 =?utf-8?B?ZnJBRWRScTdzNFBROFV0Y3JFKzMxQXZLclVlaG1XOXlBcitGMU9PZmtzaFhS?=
 =?utf-8?B?YWlJb1d6OEQrdVRseHY3WlBTeVljVEFZWWEzdnZrend4bFFuWjByMElQS0Zv?=
 =?utf-8?B?MHZTMkY5aDBac2taeklRVU44QTRRRDdjSGIwRzRvcGl0bEk4NnhoRU5ROWRO?=
 =?utf-8?B?cU9VbDI4b3dMRjNMZGhlZ0psdGtSVmxNZ21FNTByMTBKSjl0OVJBdEp5T0pD?=
 =?utf-8?B?K0JGaGZXRzhOK1RwbEtqL0JDY3NQVkpvM1JQeUpSWXRQNGdWeE4zVjI0OUlu?=
 =?utf-8?B?RDljck0vbzhIZFNpdThJOU42Tk8rZWIybjZJRWN5ZXJXc0VTM2pWS2NHeHdP?=
 =?utf-8?B?eXp2dEk2ZW5RbzdkcHNzd2xhL3k2eno4YTNldy9ROVZNaUQ1YUpHeFMzOUxp?=
 =?utf-8?B?UkltemVXL3FFdHlnVVYzKy9QcnZva2JEZzdTelk0TDFHSTdSTzlabVo4OEJR?=
 =?utf-8?B?bnNtNjMvNDN3NWY1QmJhVWFSN0lZWVhKcEZqUGV2TFVLUHFXQVRKMVdrN3Vv?=
 =?utf-8?B?RWRibHlmNkdpV1lTL1pnaHhNRVhndDVqdXZIVGxWdURlS0NtUWJmU1lxTVZq?=
 =?utf-8?B?UXpNWitybVlWUE01RHdDZ2h5NC9QWlF5QVYrcGxFN2R3QUhHV2RaT2FTeXNX?=
 =?utf-8?B?ekhRS2JDZGFlOXVYaTlZS1NHNlM5R1ZLYkdqNnJhWlBzdk1DTkV2L2NKWkVp?=
 =?utf-8?B?VXNlWExGbkl6ZnZtcllEM2ttSkg3SWlqRUZXZVBLZ0djVVliMitRTEEwTklI?=
 =?utf-8?B?cHQ4QW9UZ0hZSC9VMjMzUVg1REdoZG8wVXBtVzVlQXZMYk1OM1lxOGhuaytC?=
 =?utf-8?B?RHdhaEE1WjJnOUZPM0ZJd0dybkhZTkpHWEJ0Z0hnREVHVzhxaVJ3Y211VXEy?=
 =?utf-8?B?Q0VxWlZEU3VnPT0=?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(38070700021)(7053199007); DIR:OUT;
 SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y0U1OGVHc2xJM1ZiaHphRURtNzgwWHpnd1pDeGpDSzE2T3JMK1ZneXFhaW5m?=
 =?utf-8?B?WUVnREYvdGYzUDFveXk3eDFTUk83WmFYYXRhdEZ5T2JBYS8rYjVSbEs1Qm1R?=
 =?utf-8?B?Nml2cUxuM0lQTUp0Skcxd2hKckJxSDZJSkhIT2w0a3VlYXFjakFIclh4d2N6?=
 =?utf-8?B?VVdTNUJCMG5XUHJaaXJ1SWNLQnlSeU5aNGFPSmxjRTdTclh1aTZSdmpMbDcx?=
 =?utf-8?B?WnFNSlVQem96S05KNjhabFhEaXFQWjhOTXJ2ZlRhRjVHM0tjZk9QeW52SnVh?=
 =?utf-8?B?WDR6Q1Yyek9WdmhjT1k4dHlMbHY1elJwSUFuSTQ0WnAxaW1Hc2VpRGdwMnVi?=
 =?utf-8?B?c1RJblpSNzdxSGdIOUpEVFB0YTRFaG5SUVQySGNKSEpaWlBzNHZQRWwzbnJu?=
 =?utf-8?B?alRqeldKUlBWMEowMHg1WXdwanpHcW42SFNpcFEwUk1xQjF5YStkeHRya0g5?=
 =?utf-8?B?U3hDZEI2V2VOVGRQekkzbnlxbGd4QUU1RWpVcWt1N3R5STlNZ2tSS0ZISmQ2?=
 =?utf-8?B?VmpiRWpWMnREOUllckdpYjF6Z09ud3IyZ201OUhqVGkvRVcyTXhqSFBka3ZJ?=
 =?utf-8?B?VEFXelB1N3kyVzl4Q3RWdmVWVTYyUDY0RUMra1NPaVJRMjhHak1CMlMzTDJo?=
 =?utf-8?B?azdIWWlFcWhWYWV0cjlPSU5LWEtzNy9kS0lzMEVWY0tFZDRtVm0rUWR1c2Mw?=
 =?utf-8?B?eC9kdk4wWUdlQWZicVVLcUNETFVZaXNmQnhoSmdDb2U4VEY1cEluelY3WUxC?=
 =?utf-8?B?MWdtd2N5M2dwc21VTVllRHU1WDVYcXRNenU1cFpia3VPWGRyM3pjT29NaCs5?=
 =?utf-8?B?MUtwbjBiOHMyby9lcTVOeXZPSjlYd3BOeTE2M1ZUOC9RWWZWSHRiOUROQUk4?=
 =?utf-8?B?dHJsVWZWODBUamx6bTZ5cnRCL3A2L0FqYWpja2llM2hzOXNzWVVERjB5SUgy?=
 =?utf-8?B?NmFJS0w3SFZBNS9RaUpMV2ZrWGNvVEhQcVlUSkJpR1cxOENxL2pMN0YwWGU2?=
 =?utf-8?B?N3lBWE44RlJwZTVIQWFJMU9ibDFCNVZoQXNrRm9oeG94c2JwTE5xUVhBNjJ6?=
 =?utf-8?B?MUh2djVyb0ZQZHhuZE4vZTAyZ3Jab1VXRk1Xa1J2bzlJeTRseURSLzdqb2Vj?=
 =?utf-8?B?M0R4aFRURXhFMzdmMWJ0Yk53RjRUZjM5QjJSWVdYalRYclRoN1ZkNU9OcVlD?=
 =?utf-8?B?YkhNQ3BHa25lbWw1ZlJFYW51aFhJNER0REVmS1hPaUswUWNlS0FZWTNYVllP?=
 =?utf-8?B?YURWN2g0RzBuR2o0U0p3SCtjTUY2dkJ4TXdlN1BSK2c3WnNKcGM5N3ExRXNm?=
 =?utf-8?B?NG5OOTZvWXQzNk45Um1QQkk1M1NUS3hYMEh3RHRsR3YrQ0lJaUlJcE15WkRM?=
 =?utf-8?B?aGlwTy9FY3JmRlIycUp3eGJ6cWdjd0g1ekVrSUJJYXFkaGNkT3cyNDU0aWZV?=
 =?utf-8?B?QlQrUWRSR2pFTVdVWkprbDVyQTVTQStzRHZmdXRhelY4dnVMNnpKWHB0TmVw?=
 =?utf-8?B?RFFaQXBIM01ZNHp6Zk5SV1I1OVVNc3JhakcxRnpCd2VHNjZWVzJIQTBGckhC?=
 =?utf-8?B?TWIxTncwdm1pWHVZdTJDM09uQ1E2SGt6b2o1ZGdySWRML2E3RE1kTmkzcFBD?=
 =?utf-8?B?M3ZoUllXUmNmNU84ekdneEp1a0czR3NIV0s1dkpPZWxUTlVxQmdoamM4a282?=
 =?utf-8?B?Wk1CaXlJSmdWcXhIa0pzQk5COHhmcFVvY280MXVRbmJvK3cyeUFLNGQ5QWI4?=
 =?utf-8?B?aWRQK3ZxV1BCaXNzc1d5ajgzNmxIcHBmbGMxeFJnN0NRZHR4SzlrT05HK1JG?=
 =?utf-8?B?ZHBpZUF6UUtkdHFPMWJqdFhOdXluNzkzSFgxenJONVAxSjBBVi90MGJ5c010?=
 =?utf-8?B?R2d1c2V5RDFoU25YMmJCd3FtRGNHQ0V6Tlh5YWRXNHR1THVtQ1dWNzZ6NGVq?=
 =?utf-8?B?K000L1o3RnRNZ1BVMHZOc2J5V2p1a2sxbENWS1ZRazVUQStYYWsvWktXS0Vm?=
 =?utf-8?B?N2pvSXR2OEszZmlqdFhmMlZuZEtXZnlHdHNlcXBKa1VhTDNQbjNBVkNSV1V0?=
 =?utf-8?B?Z1JZSlA3TzBmSWFzNVNKQzFBU0FIdDk1a2piN0p5V2tMN281RXZ1UlUzcjZ3?=
 =?utf-8?Q?4acRG+9uWq/T5A/5lyRXwIH8X?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: wcCInq7SHDg+lE8JYjpv+iosD1cO59mqjbcQl2id105GC2HgKa2Svo4PwfMwQy1+w6LeYANQvNjJbksWJYXv0kBTsRb4V9yrF1SMXACUoXdPk+PKu7e+z3R6spfXYzAsf7EYrNJHmedRpZtITfHQrZgCyQ5HPybgAsb6Ae2Dvby9eC3Qi3Sl3ZkYstzEN8AAShs5mnB0TXQBwidNYXmCjzHIlhDrSqvxsZmSurlffsw4NS3M+EtmBXMTHeDeO3jZDiDW0FXmcDf9k01mTUCwHOnRFuIaU7YSv7kM2Gd5pDef5vwDDxlRzx1rr9IuTMmab1WdSXqWcOrtGgKTFfTVI2f8bdXni+GuberMF5D9TibpKe2ST5w5R2EE2BDV7RoXp881FYuHvkjQCJiAoCTKjRPrT9Ly7SmfuHcE/pDTxWJ1MEEnxxEL+lKvvkgWeU+BJXfmBkqGXcSJH29gO9nr87aWM+AJSZ9oCmaBSzQHI5nSHJ4GXnvfkdTREfHHZUCJcItKE1UDBDlbzJzUC7hYFjl387V+VdRnkmwpOtT9vuXIrUhO64Oj1r8fknA7m04g1UUBC2Gq5uUe+zziGI9banFWvqRn9PoJgGqx8XaR+8c=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cc773a6-2838-4e17-9057-08de207e38d6
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Nov 2025 17:26:02.4565 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /B80M+v8+MLBJYNHqFTNebCMPVF72zQ5DrUOnM6+lrZreyJjvrvirCwX/5d6pI3plVaCFFfU7HMg/LSi9zRV6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB6598
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-10_06,2025-11-10_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 bulkscore=0 mlxscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510240000 definitions=main-2511100147
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTEwMDExNyBTYWx0ZWRfXyXAvcVxJZujM
 80DdZwvFuddNxAO9mwmN1uzaNalIpnC+cJMLuou/bQV7lKSKzya/4UxVhfvAbnmMXjR5dx8RxzE
 piDHQ7hbe25DthH1m5nJf1M+s4qTXcJbkYaTlsmqvItCU2/kTs/qBzcatDNm1wpuv7eILYeycMW
 lpXcxYUj/gRVhsnE+Wk15nGJAa/m8rwCMqgnsHPKy/p8j9q9I3hu0gfCrqNy2PB3yOMKJJcoe3D
 ubKO5bRhY8iF4uBGdww9KR3/87KEFwOqmDePRgQxMYOJtWXZLDro9Ob1eKaM73QTPRamqo0p+EA
 Mtbx4I84DCUSMjSHOwWhCg6pusCHuTrXSFOIWWhFH0Pbv+I4ifSqHP6qbH1IYl/m6LrVOwjG55c
 QjWkxd9bM7UdgvqrGDDHipLVU+cE6C9EEEdFt8FrfIVvAnm9W58=
X-Proofpoint-ORIG-GUID: 1cLPE8jvfk-aYf1z1XMzX0tfmFCnVtZw
X-Authority-Analysis: v=2.4 cv=DpVbOW/+ c=1 sm=1 tr=0 ts=6912202f b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=uherdBYGAAAA:8 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=Zvr4G4lDhkFOgemIcjsA:9 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22 cc=ntf
 awl=host:13634
X-Proofpoint-GUID: 1cLPE8jvfk-aYf1z1XMzX0tfmFCnVtZw
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBOb3YgMTAsIDIwMjUgYXQgMjozOCBBTSwgTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1
c2UuY29tPiB3cm90ZToNCj4gVGhlIGdydWJfc3RydG9sKCkgY2FsbCBpbiBibHN1a2lfaXNfZGVm
YXVsdF9lbnRyeSgpIGNhbiBzZXQgZ3J1Yl9lcnJubw0KPiB0byBHUlVCX0VSUl9CQURfTlVNQkVS
IGlmIHRoZSBpbnB1dCBzdHJpbmcgY2Fubm90IGJlIGNvbnZlcnRlZCBpbnRvIGFueQ0KPiB2YWxp
ZCBkaWdpdHMuDQo+IA0KPiBUaGlzIGVycm5vIHZhbHVlIGlzIGN1cnJlbnRseSBsZWZ0IHVuY2xl
YXJlZCwgd2hpY2ggY2FuIGxlYWQgdG8NCj4gdW5leHBlY3RlZCBiZWhhdmlvciBpbiBzdWJzZXF1
ZW50IGxvZ2ljIHRoYXQgdGVzdHMgdGhlIHJlc3VsdCBvZiBhDQo+IGZ1bmN0aW9uIGJ5IGNoZWNr
aW5nIGdydWJfZXJybm8uDQo+IA0KPiBDbGVhciBncnViX2Vycm5vIGFuZCByZXR1cm4gZmFsc2Ug
d2hlbiBHUlVCX0VSUl9CQURfTlVNQkVSIGlzIHNldCwgYXMNCj4gdGhpcyBzcGVjaWZpYyBlcnJv
ciBzaG91bGQgYmUgaWdub3JlZCBpbiB0aGlzIGNvbnRleHQuDQoNCmdydWJfc3RydG9sKCkgY2Fu
IGFsc28gc2V0IGdydWJfZXJybm8gdG8gR1JVQl9FUlJfT1VUX09GX1JBTkdFLiBXb3VsZCBpdCBt
YWtlDQpzZW5zZSB0byBjaGVjayBmb3IgdGhhdCBhcyB3ZWxsPyBXZSBkbyByZXR1cm4gZmFsc2Ug
aWYgZGVmX2lkeCBpcyBuZWdhdGl2ZQ0Kb3IgbGFyZ2VyIHRoYW4gR1JVQl9JTlRfTUFYLCBidXQg
SSBkb24ndCBrbm93IGlmIHdlIHdvdWxkIHdhbnQgdG8gc3VzdGFpbg0KR1JVQl9FUlJfT1VUX09G
X1JBTkdFIGluIGdydWJfZXJybm8gcGFzdCB0aGlzIGZ1bmN0aW9uIHNob3VsZCB0aGUgImRlZl9l
bnRyeSINCnBhc3NlZCBpbnRvIHRoaXMgZnVuY3Rpb24gY29udGFpbiBhIGJhZCB2YWx1ZSB0aGF0
IGNhdXNlcyBncnViX3N0cnRvbCgpIHRvIGdpdmUNCmFuIGVycm9yLg0KDQpBbGVjIEJyb3duDQoN
Cj4gDQo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4NCj4g
LS0tDQo+ICBncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgfCA2ICsrKysrKw0KPiAgMSBmaWxl
IGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9j
b21tYW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYw0KPiBpbmRleCAy
MWQ3NjdmMDUuLmRmMjViNmZiYyAxMDA2NDQNCj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Js
c3VraS5jDQo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYw0KPiBAQCAtMTUxMCw2
ICsxNTEwLDEyIEBAIGJsc3VraV9pc19kZWZhdWx0X2VudHJ5IChjb25zdCBjaGFyICpkZWZfZW50
cnksIGdydWJfYmxzdWtpX2VudHJ5X3QgKmVudHJ5LA0KPiBpbnQNCj4gICAgICByZXR1cm4gdHJ1
ZTsNCj4gDQo+ICAgIGRlZl9pZHggPSBncnViX3N0cnRvbCAoZGVmX2VudHJ5LCAmZGVmX2VudHJ5
X2VuZCwgMCk7DQo+ICsgIGlmIChncnViX2Vycm5vID09IEdSVUJfRVJSX0JBRF9OVU1CRVIpDQo+
ICsgICAgew0KPiArICAgICAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7DQo+ICsgICAgICBy
ZXR1cm4gZmFsc2U7DQo+ICsgICAgfQ0KPiArDQo+ICAgIGlmICgqZGVmX2VudHJ5X2VuZCAhPSAn
XDAnIHx8IGRlZl9pZHggPCAwIHx8IGRlZl9pZHggPiBHUlVCX0lOVF9NQVgpDQo+ICAgICAgcmV0
dXJuIGZhbHNlOw0KPiANCj4gLS0NCj4gMi41MS4xDQo+IA0KPiANCj4gX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QNCj4gR3J1Yi1kZXZlbEBnbnUub3JnDQo+IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMvX19o
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLQ0KPiBkZXZlbF9fOyEh
QUNXVjVOOU0yUlY5OWhRIVBUMDdWZGFacEJ4d2FJZm9yTjBpWFJMMU9HMnZDNnhPVjJTUTZjZ241
ZVZRdkh4R0ZwRXR4M2M5ZU5XX0FwVDRpbWw2Rm5vag0KPiBGTmpWeGFydkN1MUMkDQpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
