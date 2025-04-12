Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C0664C369A1
	for <grub-devel@archiver.kernel.org>; Sat, 12 Apr 2025 03:46:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u3Roe-00066z-Vx; Fri, 11 Apr 2025 23:46:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1u3Roc-00066l-3P
 for grub-devel@gnu.org; Fri, 11 Apr 2025 23:45:58 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1u3RoZ-0005rh-Uk
 for grub-devel@gnu.org; Fri, 11 Apr 2025 23:45:57 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 53C3W3mu007747;
 Sat, 12 Apr 2025 03:45:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=4Ojyl0A6a1BrXc4AASfD6IZGQ3rq/4OBewcELMZJfFo=; b=
 bhOkFJ0sFXDMP0/XElJEkRaBN+Son1Q6d/0U+4agSE1jyHZKSZFNLKw9VuGM9+Aa
 i4oNPOYSqGhvJzP2Kbwg9v/nlQMLDuRHV3Gc8cP3o8PEQRQdCnURwevi/UQKdlOY
 g+618U+YA8Gz40YN5HrgPRTm9oFTrsgmAcVp5AUMHA8X/R/mB03D+rqRW+6f1OXE
 g5QFMoRA1dD3JTLSTjhnM+ykT2bIF1dW4pwt4XH1yJ+taGzuh9Lz8t/LzJqxGM2B
 uqgAxyA+ksI0QYjRgq1EjSh8uO63+2yOZr9R5SQ79jVgM4ltLD42ApARaeY9i+PC
 tdgzmB1HpGF359TxC8mQYg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45ydjkr3px-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 12 Apr 2025 03:45:38 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 53C3hjC5009732; Sat, 12 Apr 2025 03:45:36 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazlp17012010.outbound.protection.outlook.com
 [40.93.14.10])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45yemc9yq2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 12 Apr 2025 03:45:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eou19Ul44Z2pCg2uiebn7+RJkZ1IDJey/REbCLa6+nhFQ6X/0d1lZFitNwb03hToUF7d/+O0tRUlhWyYWJCki+Cfe2l3rsdfxq5pJoJufysc2LLlHiFRoQzhZXs09OOHtYme93DMF8hgQXNWBl99t3q8JBzjHSGsv5VBML+GHbgfY17bcLf6Zee4Tx5PUWfnfim3SQ/mKoQUL4zsncHY5WL2YPsbWu/fx7osp0WsweOsbTt10MT1I3vM4SCf0AtsDRilA154EH3vOx5e4LjSZgI2ueTxRZvMU97JLLdyL5HKg1Hasdt46pP6fmUBx6rYAu8lJymPFBdHvCPaEkZv0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Ojyl0A6a1BrXc4AASfD6IZGQ3rq/4OBewcELMZJfFo=;
 b=usGKYXedqtp3cPKd9yCtTr7yJfU/eLxpEvZVQAfJvdOBB5LI+KIKkRbRSzqjJvHJLs/ZMciZg6svBnL2K9X1Rlkd5sSIqwmisvyU8DcABcVu+ba2gYpjAL6RUcL4tgt3+1+rsjf5cu7gcu3EK+myvsp/4wMeY6R88wBJIE+skLBxb0oSxrYuH98e5ZhCUlieuVncKxVhU/Q01Cg4o2kSDx/VC5gw9V2rHpzF65bayPQp1/VCK3ny3hOsiKQKrR1TE0ovW49Fl5F573jZYHW4bZfPSJsgsdklNgRzWvzypn7URMdaC/g9vZizvTVaGIYvINwOC2yriGVGutZpq7ZWQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Ojyl0A6a1BrXc4AASfD6IZGQ3rq/4OBewcELMZJfFo=;
 b=yf1y3LD2tu/xpCVQ5EzdwFc/V4Y3Usu23+bXMQ9lToHjFpq0YoqoheNhpttI6zkrR+2z7jer4jxOEVF8N6D0MpuGLa4jxeamGyqNu42uGc6WtqA4fAjLBYymHO10MqS5NE+IutIg/FYDrqGqqcVWT0OJEkjzLvd3evqYfMMaXQM=
Received: from IA1PR10MB6830.namprd10.prod.outlook.com (2603:10b6:208:426::13)
 by DM3PR10MB7928.namprd10.prod.outlook.com (2603:10b6:0:44::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8606.35; Sat, 12 Apr 2025 03:45:32 +0000
Received: from IA1PR10MB6830.namprd10.prod.outlook.com
 ([fe80::434d:c2c8:9c63:41f9]) by IA1PR10MB6830.namprd10.prod.outlook.com
 ([fe80::434d:c2c8:9c63:41f9%6]) with mapi id 15.20.8606.033; Sat, 12 Apr 2025
 03:45:32 +0000
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: RE: [PATCH v2 3/3] blsuki: Add uki command to load Unified Kernel
 Image entries
Thread-Topic: [PATCH v2 3/3] blsuki: Add uki command to load Unified Kernel
 Image entries
Thread-Index: AQHbnVW0f2PMFfvTpUSlL4Ry/SaQMbOFLFKAgAJJ8BCABzKjgIAQzSuw
Date: Sat, 12 Apr 2025 03:45:31 +0000
Message-ID: <IA1PR10MB68307FE56A7B95CA4BC8681FBCB12@IA1PR10MB6830.namprd10.prod.outlook.com>
References: <20250325071516.1239583-1-alec.r.brown@oracle.com>
 <20250325071516.1239583-4-alec.r.brown@oracle.com>
 <CAEaD8JN+RzUGxY3q_9kpUgmSNxCjsWC6q=fweRVKNNYAnduQYQ@mail.gmail.com>
 <IA1PR10MB68301BE778ED45723089760FBCA12@IA1PR10MB6830.namprd10.prod.outlook.com>
 <CAEaD8JOyLp-yvy1cB+m8RMgytJK_QyOjJkqGtX-Njvh_pcrM9g@mail.gmail.com>
In-Reply-To: <CAEaD8JOyLp-yvy1cB+m8RMgytJK_QyOjJkqGtX-Njvh_pcrM9g@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR10MB6830:EE_|DM3PR10MB7928:EE_
x-ms-office365-filtering-correlation-id: 97084324-4bdf-4f0f-ffcc-08dd797479bf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|38070700018|7053199007; 
x-microsoft-antispam-message-info: =?utf-8?B?VDcwL1hveFJ0WGZQcTNwR01kWmxUQVd4cTByZVZqTHN6Z1c2REdoRGdyYnh3?=
 =?utf-8?B?b3pXVWVXRWpRZWhSRzdKYnpNRVVBOVgxVXZsdTNjQ2NsZzIzeHN1Nm1oZ1hM?=
 =?utf-8?B?ZHVleUhLNndlTFhCeVArKzVPTEpWZ3IzS2s1dWRLaElqSjdVNDA0dE9hTnRR?=
 =?utf-8?B?Mzh3TzZUWnJ6dkpjdTBxQ1BUSTMxKzhBT2ZYUW1EemdKd0Z1QlV1aUIrWWhV?=
 =?utf-8?B?R2lOOTVPaVdiQS9FbC9neE4xQTY3eExVNWZZMjVLVFdudk5IZ3dhcWhpdmJN?=
 =?utf-8?B?eTJkSzFjTmFGUVlMNjY0N1Z3VXViUjQ4N0ZqNGZXT1hnVXE5b01saTAzSW9D?=
 =?utf-8?B?cU5oNGt5QUMvVXJDUkZJd1k5OFkxYkxQeDdDNnZ5WXhoek4wbm14VnNmaTM3?=
 =?utf-8?B?RVlBZXVyZzVoOXlrNnBDWjFGUW56Q01UY1kzbzlFakxDY2xaenpWblVLN1pQ?=
 =?utf-8?B?TjdNcGEzUWJleFl4dEhlYmtoTTJuY2ZHY05oU21XT3RGaGxTWnh3RlVyVThy?=
 =?utf-8?B?SmNEUUFoa3pzMXR3dHFPcHlZVXNBY0xUZWpnOXduTDJ5cTJFc3RRbXdpN3lx?=
 =?utf-8?B?UWlObk1kTXpZdjk5S0M4bWVtN1MrUzdaN3F6NGdRZFRSNEdsVmRMQ0ptaEFl?=
 =?utf-8?B?dHp5WjROZE1Cck5DZWIyVTU2TDRyTjNFeThKWXdVaFRrTnQxaFp3TVVWaVJk?=
 =?utf-8?B?M0FQbG9IalRTOXFxYzExNkx6M090U3FxUnRlaTh2Umg0UzNzODROYXFIT3d4?=
 =?utf-8?B?ZVNLNjlRL0kvM0xZT2VqVGdNN1A3czVZOTRIZ0NUNzBYcU00SjhHVTUwWDlG?=
 =?utf-8?B?UjhlWEo5d2hJNjdLakNVVU43cGFaS0lkSi9EWGpvWGlTSXIxUU0xbk9IVkFk?=
 =?utf-8?B?U0VvUVFydUhqazM4bXlYV00zcENvU2h0TjdISnI5YUZuTWdySHFZV09JVGpN?=
 =?utf-8?B?VU10R3NocTlZc2xHVXo4cUxIeUxFLytEVXkwZUNhRXhsbFNNTFRtU2N2Z0lm?=
 =?utf-8?B?aXpMV0dUUXpXc2ZzSGpyTjBpVjd6Z3EwdkpYZTBtZnVCQVVaT0p4MHo2MjRu?=
 =?utf-8?B?OGhIb0pPUStkRS9GZXpDSHVlMStvUFBwclJpRk01YjFCaWFSVHNnT2VKYURM?=
 =?utf-8?B?UFhPeWVuTVZZMWJ5QWR3QnE0bDlTOUhoT0xEaC9qUGh6bktiM2NYZUZyODN0?=
 =?utf-8?B?ZEdWdlhIOEJMRW5iMUVBakQ4cnJOQ2NHUGRqZFNDWHJENEl1MkhsT1dvWm9p?=
 =?utf-8?B?WHg5MHk5eEE1Y0FBTnVBSjViKzZ4S0xkQk9sTUNMQ3I4aFFSaVMrU2xhVHp6?=
 =?utf-8?B?RCt2a2VsbzM4ZGNxM25KekljTzRhek56T3BOMmExVTUzOEluWUpFaGhWSnN0?=
 =?utf-8?B?bFBlMGRNZGtWM2ZQYi9KdFdUc2o2ajdZNG9MVWVCd0theFlWbUgrY0FVdWZr?=
 =?utf-8?B?TXRMUEtVRDZPd0R2ZjRZWkJjWEFhTXpFWTM3enpjbmlNRDhEVGpoVkc2T2RH?=
 =?utf-8?B?TWpqbjI0UlRVR05TVzNpckpHUmFSY0R3NElORzRZS0tPRFhqdUZjR0RaNnRz?=
 =?utf-8?B?TUhFQUlaSkI2amVaNi9YektnZHZKY1g4SVVKczVMUmVSWldNb3NERzdmaHU2?=
 =?utf-8?B?VXBaVU5EUHkvUldDK2J1eGVtVGR2VDA5d1NtdXU1SHdWM1FvRWFqcjVtNG9t?=
 =?utf-8?B?WEgvdU5Jd0krbFJTTnJNRzlEbHFNSS9uK1A1Z2ExQ25zOHNvSVZiNmRZTXNN?=
 =?utf-8?B?akNwL1dUZER5TEVrUUhHbHcwUkZtSU1yb0FtUzc4SlZzT3o0RU5DZ0U3OXRT?=
 =?utf-8?B?Y0FQSWxzc1pLQVRpa255WWF2b1RGRmFvZkkvTTNmbCtaWlZuZWhnNEl3U3o2?=
 =?utf-8?B?QmxnMk9xeHFJQlAxTHNZRDJjVExSQ1VYZ3JkOWdJWVRvQUt0elNNa2hYSG1i?=
 =?utf-8?B?ZUFoL2ZTdHpkRDN6RjhXVG1za3BUa2FBRlYyZk1PbGQrOS9JakdUMzJDVmJ6?=
 =?utf-8?Q?EWD8d/ad78KG0gWvlY/eY2YjdNMUPM=3D?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR10MB6830.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(38070700018)(7053199007); DIR:OUT;
 SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MFVTNGJUR2RjSDc2SEtXcFFnb2FteDZJa1dDTWZhQ1FDZi9MUVFqeVFEaUVX?=
 =?utf-8?B?MXVrV25JZlhkYUo0UXNpRTc4bURncVNMSkUzL1NQRzB5NUhvRGsxRGJ5dkhl?=
 =?utf-8?B?VEJ2VkhweU9zeWRxK0d5ZFUvMG1jbEozSGlWZjlEaTlwS0VvcFloR0xHSXhL?=
 =?utf-8?B?ekh4Snc2dDg2cWtBdTlnT0xpeWN2aXdtWWFOOWhFYTJFVVphdVZXZ24zUTds?=
 =?utf-8?B?Y2tyTm5iNFoyR1hmYms2bnN6TWI5R3orTEFEaHZEcnVXMEpYYXhHd2VqakRK?=
 =?utf-8?B?bVViM2QwY1I0OWJPSVdtUWdpRGNtUFZZYXZGaDZHVXZuU0toVkV2T2JlcFUy?=
 =?utf-8?B?bjhsVGFnblN0SEpoOWlzdHJ5QjJNcVhvTEo5WUdkdWljMm9vVFlNVHJ2TjAz?=
 =?utf-8?B?M3BXZlVWOE40UjBMV1crK3g3RWxBSGxJeHlEaXI2ejc5M0Q0YjlhUncwNWE2?=
 =?utf-8?B?VUZTUzJUd1djZjFOUEI5NDRLMGQyU0wycTdLSWxvZVhHazdGMzZwOTVGKzRv?=
 =?utf-8?B?b1lRV1dMMzlLRWd1UFd5R3MrYmorRmQzVlRnRFpHUldYeDNmUUlSeUxHSGdV?=
 =?utf-8?B?UEtJN044Qk5uUTNYL3JCNnlHTDdIZ1QrMzBuTTE2bHlFOWtEakplVEtwSFdL?=
 =?utf-8?B?N2lmT1l4TzVoV25Td2pKdnRvSURzckhHVUhvaEVmR3B2VUtMY0xxeE05c0lD?=
 =?utf-8?B?WEZscDFEOWVsNURYRGlCb21DM2xmZnptamVTeURlQyt1dmtYek11WHZHTW5Y?=
 =?utf-8?B?VWtobEp4MGlVWGNuNVhOUkJXRkhQWmdJa0VmQTMxQkhWQTVxY1YzZG5peWZt?=
 =?utf-8?B?UDRvbENueWovQXhYTzRHaEpHNVA4bjNOT2w3V0lVRkwxV3pZNmVBdFZGUVhY?=
 =?utf-8?B?VmZaVUpIc2FXOXpJTldSUkdMRmg3Y3k5Mnh2SWMvQkR2STdnRXp1YzE5QzJi?=
 =?utf-8?B?VVVwbDhNeHpmMG1OQWdMMGVMaWp5WVZpMjNuS0tmQUdWU1ZoYzhkcEU1eVdM?=
 =?utf-8?B?WFk3eW0zRXovUFVBdmNsYTIvMlFzbDhwTEJxQzNmL0RyamdtM2YwdVl5M01l?=
 =?utf-8?B?K0Z0TW1nT0FuYnUrNVFwZ0xMYmt0MHNpU09seTVmYnByRVBoTjE4NUZwMlgr?=
 =?utf-8?B?cnZHdExXKzRRUFhsTUs3bk9ZYTlyS3JrV2txOGpTOHB1NFBqZGZ2eE9WVVhV?=
 =?utf-8?B?dGJ4WXNreXJuRkZ2MUdXUXM1VzBqQXpiVkh1c3A1cE85d1NIUnFSanR4TWdq?=
 =?utf-8?B?SlF3b2dRaldVQWd3OUNCRXJBOFpObjZnVExxZy9zRXV5RmVEWXhueCtyc05E?=
 =?utf-8?B?TGJFanlwaWJaWVdKZzc4a0VRVVIvWkxnd0lTVFdqVjVoUWpaZktVZmJUeXNx?=
 =?utf-8?B?d3psNHpyeVpXQTRXNFpON1RNb0FyNTZJRzVYa3dscHJaaFdCOEhIVFJEU3Iz?=
 =?utf-8?B?cS9zV2Q5akZsL0VtY2w3R0MxZ0NBaTRnaURucDJBQWdMRjRVb0JCbzI0L2R1?=
 =?utf-8?B?TW1JU0lBcmpPQlNXMVFZSjZKam1pV1M3dnRMSFNzalQzLzFOb1RDNGJULzg0?=
 =?utf-8?B?WUN4ckdydlhPTkpqUXVhY2dTQmNYTzdkVGNjNWlRY250QWZPUkF2aUlZL214?=
 =?utf-8?B?SU1kcEVqY2x2UzJSaTBkaDFlV0d6Y29CWkhmQkR0ZTcrcklobG9nNmdDK1F4?=
 =?utf-8?B?YStTYVUycTd6WklmMVp0anE0YUtNMEl6YmFtcTc0WlgwdmhYSXFEcWk4WkY5?=
 =?utf-8?B?K0pmbUhOSloyMGoyMnl4NHdyeExobExvR0V0Yk9DWU9tS20veXVZZjNKaFUx?=
 =?utf-8?B?aWdnVTlGU2tVdkxCZnZHeldkR3kyMFBaS1VrRExmSVdSUk1yZFRLSysxZUl1?=
 =?utf-8?B?OEV5QkZCYUpqVzFyVTFyWFNGanZoOThSbFFIdU4vOFA4a0pNUnp4UXNZanl3?=
 =?utf-8?B?c0IwNnlWZzdJM3FtUmNxSHY4RFhuand3R041UFY5cFRkWTRDaHFqeGxReDNQ?=
 =?utf-8?B?aUJnRzVqYTJTNzBRY1NhdzdpZ2Y1UG5Mb1ZFa0JlejhGRXJXcWRjV0pCWkRS?=
 =?utf-8?B?Ym8vdERKc0pLb1BMbW05Zy9nRVFaM3c5d05kc2gzNG00dGZpSkNaY2tpb1FD?=
 =?utf-8?Q?bmYH+UIR/ugBNV4P28F5jJUPa?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ACtdM5IcKgyXa08SF61B4gpz6nfAS0gV1U+YzRrFSzQA+MLrNeJjLVPd/UtUTmVuwbkCiYg4iD8Vz4WNTG47C+eHYVKkuqjU+vx3h3zDqzNyleV8YRcXjgl5pAynrMTRLizvVKGbjs3eEbrT2leRyWrnke2JUSxXXL8p/rwe537F55AuEuqm0FwsgN5AXOvrP/kcERUHRdbky0VlkMxzYg8N1V4cjQ2Sn5Dy11mqAWs9w9Z9xFA/x2n5oo487htzH68aBNNr+6rgxyJpt4y4vHw0TItYhkZdkY/GZE3uu/qXC6Hqib0tGNDrvsVqz3vXFgxP6HaRC1GMtxwUks7cwQJ7THyjQsxV8pG29vNGDlpB9lplUP3xYuyIC093bpKtO/OZWbFMXy8qC3f8sWFQtBAiMF2WUy1tc8g8Yhi0WQnKPNcoSlr0HjRRA+yVr9GotlOsQPVd83+GKzj2pZmXlzDZif9lBViZD+EtQg+qSSOPgeF7mcfZpHsI8EvvM7uxMjJlXrHfWnaVjDGI41UuRNBSeLpUJZewhVmmvlUWPCKZFz+tqFFCPaX3ylbmR2l4V69gxV8ZdYbSxDz8f8ZvPpFKAeSz7OZtKK9BKGBin9w=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR10MB6830.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97084324-4bdf-4f0f-ffcc-08dd797479bf
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Apr 2025 03:45:32.1890 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: METzhCmwWE53Cj2KLOcT8C4nn34tPt0NjJN7gtQ5ItbU1Jr9of5fGQ0ViojSLH0Ynq4//hY2vCQ9kK/fhZC4WQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR10MB7928
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-12_01,2025-04-10_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 spamscore=0
 mlxlogscore=999 suspectscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2504120025
X-Proofpoint-GUID: Zlh0EjbemftG1zCifa10dHQM5WGcDMGD
X-Proofpoint-ORIG-GUID: Zlh0EjbemftG1zCifa10dHQM5WGcDMGD
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Cc: Alec Brown <alec.r.brown@oracle.com>,
 The development of GRUB 2 <grub-devel@gnu.org>,
 "christopher.obbard@linaro.org" <christopher.obbard@linaro.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Ross Philipson <ross.philipson@oracle.com>,
 "93sam@debian.org" <93sam@debian.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBcHIgMSwgMjAyNSBhdCA2OjM1IEFNLCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmlu
ZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+IHdyb3RlOg0KPiBMZSBqZXUuIDI3IG1hcnMgMjAyNSwg
MjM6NDQsIEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPiBhIMOpY3JpdCA6DQo+
DQo+PiBPbiBXZWQsIE1hciAyNiwgMjAyNSBhdCA1OjQzIEFNLCBWbGFkaW1pciAncGhjb2Rlcicg
U2VyYmluZW5rbyA8DQo+PiBwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6DQo+PiA+Pg0KPj4gPj4N
Cj4+ID4+DQo+PiA+PiArI2lmZGVmIEdSVUJfTUFDSElORV9FRkkNCj4+ID4+ICsjaW5jbHVkZSA8
Z3J1Yi9lZmkvZWZpLmg+DQo+PiA+PiArI2luY2x1ZGUgPGdydWIvZWZpL2Rpc2suaD4NCj4+ID4+
ICsjaW5jbHVkZSA8Z3J1Yi9lZmkvcGUzMi5oPg0KPj4gPj4gKyNlbmRpZg0KPj4gPj4gKw0KPj4g
Pj4NCj4+ID4gQ2FuIFVLSSB3b3JrIHdpdGhvdXQgRUZJPyBJIHRoaW5rIG9mIHNjZW5hcmlvIG9m
IHB1dHRpbmcgZS5nLiBFRkkgZGlzaw0KPj4gaW50bw0KPj4gPiBjb3JlYm9vdCBvciBCSU9TIG1h
Y2hpbmUuDQo+Pg0KPj4gTm8gVUtJIG9ubHkgd29ya3MgRUZJIHN5c3RlbXMuDQo+Pg0KPg0KPiBD
YW4gR1JVQiBwYXJzZSBpbWFnZSBhbmQgZ2V0IGtlcm5lbCBhbmQgaW5pdHJkIG91dCBvZiBpdCBh
bmQgbG9hZCBsaWtlDQo+IExpbnV4PyBXaGF0IHByZXZlbnRzIGFkZCBkb2luZyBzby4gVGhpcyBp
cyBub3QgYSBwcm9ibGVtIGZvciB0aGlzIHBhdGNoIHBlcg0KPiBzZSBidXQgSSB3YW50IHRvIHVu
ZGVyc3RhbmQNCg0KSWYgd2UgYXJlbid0IHV0aWxpemluZyB0aGUgRUZJIHN0dWIgaW4gdGhlIFVL
SSwgd2UgY291bGQgcGFyc2UgdGhlIGtlcm5lbCBhbmQNCmluaXRyZCBmcm9tIHRoZSBzZWN0aW9u
IGRhdGEgYW5kIGxvYWQgaXQgZnJvbSB0aGVyZS4gSW4gdGhhdCBjYXNlLCBJIHN1cHBvc2UNCml0
IHdvdWxkIGJlIHBvc3NpYmxlIHRvIGxvYWQgaXQgZm9yIGEgY29yZWJvb3Qgb3IgQklPUyBtYWNo
aW5lLg0KDQo+DQo+Pg0KPj4gPj4NCj4+ID4gV2hhdCdzIHRoZSBwdXJwb3NlIG9mIGZhbGxiYWNr
PyBJdCdzIG5vdCB3aGF0IHVzZXIvc2NyaXB0IGhhcyByZXF1ZXN0ZWQuDQo+PiBJdA0KPj4gPiBu
ZWVkcyB0byBiZSBhdCB2ZXJ5IGxlYXN0IGRpc2FibGVhYmxlDQo+Pg0KPj4gVGhlIGZhbGxiYWNr
IGNvZGUgd2FzIGZyb20gc29tZSBvZiB0aGUgb2xkIGJsc2NmZyBjb2RlIEkgd2FzIHdvcmtpbmcg
d2l0aA0KPj4gYW5kDQo+PiBJIGFkZGVkIHRoZSBVS0kgZGVmYXVsdCBkaXJlY3RvcnkuIEknbGwg
YWRkIGFuIG9wdGlvbiBpbiBjYXNlIHRoZSB1c2VyDQo+PiB3YW50cw0KPj4gdGhpcyBiZWhhdmlv
ci4NCj4+DQo+PiA+DQo+PiA+Pg0KPj4gPj4NCj4+ID4+ICsgICAgICAgfQ0KPj4gPj4gKyAgICAg
IGVsc2UgaWYgKGNtZF90eXBlID09IEdSVUJfVUtJX0NNRCkNCj4+ID4+ICsgICAgICAgew0KPj4g
Pj4gKyNpZmRlZiBHUlVCX01BQ0hJTkVfRUZJDQo+PiA+PiArICAgICAgICAgZ3J1Yl9lZmlfbG9h
ZGVkX2ltYWdlX3QgKmltYWdlOw0KPj4gPj4gKyAgICAgICAgIGltYWdlID0gZ3J1Yl9lZmlfZ2V0
X2xvYWRlZF9pbWFnZSAoZ3J1Yl9lZmlfaW1hZ2VfaGFuZGxlKTsNCj4+ID4+ICsgICAgICAgICBk
ZXZpZCA9IGdydWJfZWZpZGlza19nZXRfZGV2aWNlX25hbWUgKGltYWdlLT5kZXZpY2VfaGFuZGxl
KTsNCj4+ID4+ICsjZW5kaWYNCj4+ID4+DQo+PiA+IFRoaXMgdXNlcyBncnViIGltYWdlIGxvY2F0
aW9uLiBXaGF0IGFib3V0IGEgc2NlbmFyaW8gd2hlbiBib290ZWQgZnJvbQ0KPj4gPiBleHRlcm5h
bCBkcml2ZSBhbmQgSSB3YW50IHRvIGJvb3QgaW50byBpbnN0YWxsIG9uIHByaW1hcnkgZGlzaz8N
Cj4+DQo+PiBNYXliZSBJIG1pZ2h0IG5vdCB1bmRlcnN0YW5kIHRoaXMgc2NlbmFyaW8gdmVyeSB3
ZWxsLCBidXQgd291bGQgaXQgYmUNCj4+IGJldHRlcg0KPj4gdG8gbG9hZCB0aGUgVUtJIGRpcmVj
dG9yeSB1c2luZyB0aGUgIi0tcGF0aCIgb3B0aW9uPyBUaGlzIGJpdCBvZiBjb2RlIGlzDQo+PiB0
cnlpbmcgdG8gbG9jYXRlIHRoZSBFRkkgc3lzdGVtIHBhcnRpdGlvbiBvZiB0aGUgZGVmYXVsdCBk
aXJlY3RvcnkuIEknbSBub3QNCj4+IGVudGlyZWx5IHN1cmUgdGhlIGJlc3Qgd2F5IHRvIGZpbmQg
dGhlIGRlZmF1bHQgZGlyZWN0b3J5IGlmIGl0IHdlcmUgdG8gYmUNCj4+IG9uDQo+PiBhIGRpZmZl
cmVudCBkcml2ZS4NCj4+DQo+IERvZXMgLS1wYXRoIGRpc2FibGUgZGVmYXVsdCBwYXRoIHNjYW5u
aW5nPw0KDQpJbiB0aGlzIHZlcnNpb24sIGl0IGRvZXMgbm90LiBCdXQgaW4gdGhlIG5ld2VzdCB2
ZXJzaW9uLCBJJ3ZlIGFkZGVkIGFuIG9wdGlvbg0KdG8gZW5hYmxlIG9yIGRpc2FibGUgYSBmYWxs
YmFjayB0aGF0IHdvdWxkIHNjYW4gZm9yIHRoZSBkZWZhdWx0IHBhdGguDQpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
