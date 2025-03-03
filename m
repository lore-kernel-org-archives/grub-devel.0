Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA15FC282C6
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 19:43:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tpBgr-0002ry-Em; Mon, 03 Mar 2025 14:43:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tpBgg-0002oT-7d
 for grub-devel@gnu.org; Mon, 03 Mar 2025 14:42:55 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tpBgX-0000Yd-66
 for grub-devel@gnu.org; Mon, 03 Mar 2025 14:42:47 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 523Jfg21024346;
 Mon, 3 Mar 2025 19:42:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=rq5WL++A9yaKrP9MCsgdxMqs4f1KgXYfcVPx0cVPH/8=; b=
 RojZ0GD+05nQm9vJfWyAkfwkZ+0/Ra8nmaJY53DvNX0rGz1JP9XwbBmb2E4eZ+77
 NX8FzonsQZa4xQqR+eeEL4Imy4mAc5f5eT1mHgYqq/nDTotVTo4+veXf6+XjMcHQ
 ddMUE0VqjDlyMwDrGUFpuOgg54eOKX8R9t84SYM2570aHMwH4gh+p9HaQRxaibXF
 6970W3Y8AwntX6EI+uR4z/2F3+vpFosy0FGZATp+Kq3fExbyfOFdFXQaYcg1yfhn
 B9mQT4egEItP4NySxF1SbBFPxt58gQXKSBEGn07ByZnuRIDR/AlAtbzlJXfd/nKp
 d6NAPHML3VadpBZsg/oH1g==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 453u81ufmj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 03 Mar 2025 19:42:32 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 523JGhXR015777; Mon, 3 Mar 2025 19:42:31 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2047.outbound.protection.outlook.com [104.47.66.47])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 453rp96tcn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 03 Mar 2025 19:42:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T4noLqmp12YDTkun1S6zlbTGtNCBT3TznIjyw//Lj5xzKkrJEhmXM53Jw26XpWaTzFMyTC6y+x84Zm4R7JHA1p0d3k2vB0MFt2s1izX7nsFDg3L0Xey3JiTtUkm3DSqC8nPVfYWi53/IQZboaFTPg/GrPaq64PGC8DUA/DmdrHcbskrIUMMVLnp0VgDn4tFw89bdX5W0Rg67QLDdY4e2v1MAHZNBdnwGKxfPdcfGoU4z9gYyu1x0taXHsI4ShBLcl/nv5zOnNN5hX6yVtnkA1zAp2oQyYYNNhAijAWJDxI2Kx8PGBUSc2hK2AOIM1W+9L8j7tsjTzo4Bto8oFgMtqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rq5WL++A9yaKrP9MCsgdxMqs4f1KgXYfcVPx0cVPH/8=;
 b=FUwNVxhoyNIDkzrNGXXPhx4QOegmEdtg/r/88lR5pQFxLr/jecWMMzLzEu/h5ts6Sn1o49utx6GVmLdqOaHJuUFSnC5MBGNHPi9+nmW4AxVjfUkrPRnujakjTRh0rsCokUCaCGfhnkN8GKymWWg+ZCZyDpvuDtKh/uzOF8QCTRk8dT7QTCXKfmsjqWOn+NlCXP9oL17jooaMk81a36m4e2eqInzWS9QObxImqyHXFGYQHcSx7CNhATA22GJUIV12J9mXvWPR0+ScEm8k+dC0pZK9RF9R5Q61z63nX5SagqyRXwSry3vNfRgyZKbAYHbT2XpWS1WmhY6pPJ7Cj0ooPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rq5WL++A9yaKrP9MCsgdxMqs4f1KgXYfcVPx0cVPH/8=;
 b=UhoS0zGOBghy1QqNfgTxR8jTf7O9ktRUEg1B6UQDLD8PBoNWiw792Sp//V76fBp/rqsAQR77CAEADB7kUtIwwKO2eKwmislteXoTe8252S9YWnKSoAJ96zL1XXnV+jfckrFxvhveOwquuBMtZzps357Xcb+Usvyl2U/fftSGtU0=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 MW4PR10MB6370.namprd10.prod.outlook.com (2603:10b6:303:1eb::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8489.29; Mon, 3 Mar
 2025 19:42:29 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%4]) with mapi id 15.20.8489.025; Mon, 3 Mar 2025
 19:42:29 +0000
Message-ID: <916a1cb4-fc2e-426f-a34b-3f4b1f5324f2@oracle.com>
Date: Mon, 3 Mar 2025 11:42:27 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] lib: Fix clang Build - Remove Duplicate Typedef in TSS
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Andrew Hamilton <adhamilt@gmail.com>
References: <20250302165404.93711-1-adhamilt@gmail.com>
 <20250302165404.93711-2-adhamilt@gmail.com>
Content-Language: en-US
In-Reply-To: <20250302165404.93711-2-adhamilt@gmail.com>
X-ClientProxiedBy: BYAPR02CA0030.namprd02.prod.outlook.com
 (2603:10b6:a02:ee::43) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|MW4PR10MB6370:EE_
X-MS-Office365-Filtering-Correlation-Id: ff63d727-757c-4f57-d998-08dd5a8b881b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?SWd6cnl1WjQ0MjUvamFHWEVKMWU2bUIwZXgwTktvTyt4RnF6Sm5VUVJhaGs3?=
 =?utf-8?B?Kzd1M01EYSsrLzEyTWFxa2JSeUdDMmNFWVJBbjJic0hVa09kd3RDcXNvZ0h0?=
 =?utf-8?B?bTVkaFRjenc2M3ZvbldsZnlHbkNzZXdoSlJOZm1hQjYyRlFKTXdGUEh2Tm02?=
 =?utf-8?B?Qkh6VmZ2MkQzdEhYWTlSbUdLMTBoOXI3dGE1bVFyUU9Ga2RIT1pyUWJKcExM?=
 =?utf-8?B?a3Z2bmJlRmo5cFdlSnRJUHRJQXFQZ3V2MDdVZGFKNWFCUU15dHB0NEE2akVF?=
 =?utf-8?B?ZUtkbW9ZNjRjdWloV05CczdXK0FkR3VMVWJLdkxRYTFwYXIzVlVDUlo4Q3JL?=
 =?utf-8?B?b1FBWWJFRmNYbCtJYkx4OXFTU2w5d2dHclQ1bHZ2c08wWFdpMktBa0N1a2xo?=
 =?utf-8?B?WUExTjljMW5qQW5rb1UxcGZPeHdzRVVIMHA2a3lYSFY5UUxlTWpEcVNCa2dY?=
 =?utf-8?B?bkxIQzRYR29NN2E2cVo2Y2huWUhSUG9wcTE4MVNJV21VVkZ6QWpNNDB6ZHhw?=
 =?utf-8?B?SCtIRGNlOEhmNXNmdHBrU2sxSUhSeTg1cXFWK2tkMkNMckRzZWZpSEtVaW9F?=
 =?utf-8?B?YkVVRXpoRkwrWHM3YU8yUGZFYmNZaitMRTdYZXQ3UTZ2ZFp0SnFramg0SWZz?=
 =?utf-8?B?ZWVNakNGYUQ1cVpZM0d1RTE5bUJaakt5RTNrb1RlMHg4d2s5eXlzN2FjcjA3?=
 =?utf-8?B?ZUNoYjVrSlpGU2FROG1pMkplcFNoU1IvK2JqcHVuYnRQakpsVys2RHF6K2VV?=
 =?utf-8?B?WitXL2NyS1kwVUZmT1QvUGw5Z3pla1R3TENTUGVsWU5VOW5Ec2wrbnR2WmlL?=
 =?utf-8?B?eFlRRzFvL28vOVB0azdGbTNtNnE3Ni9JN3pzdTVhR2Z6WDcrVy91bExuVzN5?=
 =?utf-8?B?RnpFYVRCQzB5Z0x0dzFEd3c1QjdDVVhMN05KOWllSUs5Q0sxWGdVNDRMQU9J?=
 =?utf-8?B?MUROYS9BNXdyV1doWFNBandqZXlvM05XYnJvdi84anNtT2pVcFF2Nk92Y0x4?=
 =?utf-8?B?MTdTYm5VYTloNW1RUm1EcUNoZXRSN1dZSlRQamRBMUR3dkJUTTliSE0zbHMw?=
 =?utf-8?B?dThSN3JVTG5IbDFoaWJBa0NvVGYzNEhqUVRrbjZxRVNjR0xYOFZFL1o0YjBw?=
 =?utf-8?B?SVh4NElqdE1sTlMwL3R5cWF1N0ErT3YvM3VXRDFPcW4wbTRHKzJsUTlETFRX?=
 =?utf-8?B?NlFSVDdlaHVxWkdvZ0xNa09FZFJwdkpaVHBTaDNUcVA3RGZudndDTUJqdXha?=
 =?utf-8?B?ZXVzOWF3S2NKSFdTZXh5VDNtQjlOUDN4L2lqVTc3K050WXFBeUZqZ3p4UEFT?=
 =?utf-8?B?Z09uR0hNS3I3Q1owcGJqYlNMRXBHTzNwa3FPVEJ6bkZUdGJIaU1SWFlRbHRk?=
 =?utf-8?B?ZTdoNlpmc2FDc1puOTJQV2ZMUWlRd0I5eDlHc0pmdUE5VmNFSlNxcm15V2pX?=
 =?utf-8?B?OU1Qa1kwUVZzekZKT3psUWN2UWpJcEIwK1ZKL1RkZ24vS0FMOTkxV2F4VFZX?=
 =?utf-8?B?TUFqYlpxQnBVdmN5UW9SOWMvS0Q4bmJQa0twaXFGVHh3OEY3ckZBc3I3Nldy?=
 =?utf-8?B?SUZIYWNja1FWZUxOMFgvVFdESHp4NTd4czlGeVZnLzVoMERaSFhyYmlVTXJD?=
 =?utf-8?B?SkxhQXFIeDBmVTU4UFVhSUIxczhDOHp2d2tFTWtsMVhLazBocEgySTgwRUts?=
 =?utf-8?B?Mk1PQTBxMGtnZmE3WWsxQXorKzBYUmpsa2oyT1FrVW1QVDg5ME5PelBCWFY3?=
 =?utf-8?B?MUxsdjhrREdHKzM0cGl0ak56cC82U2NERlMvZjZORXJJcXF3R1h5STJKZ0l1?=
 =?utf-8?B?VnJEaGxBTmVYUzdkeWxxSnpaSXhUYytsTHVMeFJuSmptY05uSFd0dzU3Q2tH?=
 =?utf-8?Q?BL/807czDlkfS?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OTZuUkZlcjNhSHE0Y2NIM3U1T0NZV2plNjN4N3N6djJxeGcxVVEvWTErUmpG?=
 =?utf-8?B?THRvYjRaWStjdXk0SDk0RG15UzU2VDJrWUZnR3pnTGdFUTYybTVzNDY4SXlx?=
 =?utf-8?B?d1Y1UUttNENzU2gvWU9XU25JZ1hLQlZKSWczL2dTMm9zMHhoM2pRbDZ6SnZ2?=
 =?utf-8?B?bkh2TGluTEtObEV4R0pDYittOHpjRE1tN2MzcllsUUoxNUlvOGU5NVczTnBJ?=
 =?utf-8?B?NGljSTJBQThzL01ZNG4xQ3daRElDRG1zOTN2Yk5OdU8xZXhack1ibDZkVC9B?=
 =?utf-8?B?bTNmTnZVY2xpOHJ5bnRUUlA5RFV0MHh6STZQQ1JZOWVJK0Y2RWxtZXJEMGsy?=
 =?utf-8?B?SjZFK2FSN0ZFbFh5eGpLWHdmQ1haQ2s4OEdCcm1mOHZ6clpqWUgzRmJMaGxC?=
 =?utf-8?B?NHFFYkJPV2Fab0M0SnVnN01SRm56R3lPd2syc0g2cS9BSEtKbHphckIzdmpS?=
 =?utf-8?B?NE90WlVZYlZLbEVZRmt2b3ZSWkd5Mm0zTnoyMWNBVG9zeWlPaUZKVytLbmdK?=
 =?utf-8?B?dWl0TGlNODU2b2xBemd5cVdDN1pUZUxkMkVIbDRoMlR4cmZ5cjRublQ3VUhD?=
 =?utf-8?B?S0xNTDFJSE44NmlhOWp5OWNRbWdCTmVkWjJQZmViLzZzWG9PNFljNUJNdU85?=
 =?utf-8?B?Rk9RSzZXZnJUaXFFeldyRW5zbnN6S1lBd0hndEkxdVczdUdsRW05MkZhSmY3?=
 =?utf-8?B?ZjlxQkZHb3JSeWYrb3dCczI4WHJnc3JtTis0d1lPSzZqbjVCOEpsZmhuTFBL?=
 =?utf-8?B?YXZLT05pQ3hZTk1jUXlVY0JKdmdMT1FBYmcxbG9oRXQ4bENUSlB4c2g3NElP?=
 =?utf-8?B?dXhrVVBSZWJIWUZsZW5ON000WVBIeXVTc3VhRm9yQkRZaUZraElqWmtyZG9D?=
 =?utf-8?B?TFRHZ2dqODdlYm9IcGt2czYybnF2NGtVQ3BpZkZSVjhNVElZTDc3dUJKUGdL?=
 =?utf-8?B?MlJZeExKVHhPYTN6VHR1djVMNVpHd2ZOMXJlTzBlR04zTzZIQWdudzB2YlN0?=
 =?utf-8?B?Z3UzNHdvcDBCVEtEODZJYm12NGM2bmY0cUR1YXVSSjV2Slo0dFYwa0UyZ0hi?=
 =?utf-8?B?aHoxL0FYMDJZajVYVVoweVpRQkxhd0loc3E2THQ0ck93Y2h4RjJtRkVGYllJ?=
 =?utf-8?B?K1c5cnk4dmc5TUwyV2dPSFREUkViR2ViUUNSZWVoNTc5Y3dEMTdxc01JNjZZ?=
 =?utf-8?B?d2E1ZnZNSnJpUzZ3QkxnUVhSbFNHR2FqcWNHdzVMZHBTb2RSZzkvTnRSRWV6?=
 =?utf-8?B?cHAzd1luWkdMUkpZQjFlRE95TGRROGtabTJUNXhXd3FLaGw5ZnV3bE13NkRk?=
 =?utf-8?B?aFJmWnZqTy95MGVBYzFVUVphTkFVLzg0MURZY1lJVGpWd3B6dE1lYTRrQzNO?=
 =?utf-8?B?ODVyZFlLZmpWdFVBT0F0alExZ25IMFh4MkZlOXpJaHVGTmJFdTU1SjZLR29i?=
 =?utf-8?B?UVVHWmhoUmZUR21pZVhsRWlsd1FrRFgvejdmajdObXFIM29jeG5qdlRVUUIw?=
 =?utf-8?B?aWFITU81VUdDUVF2R1YrRi95dEszRkJSM3dqZnBkSlVEL2F5SUs4eUplN1RT?=
 =?utf-8?B?eUJBdGJxNXJjQnh0ZzFKZ0VEYkpKTGt2ZWt1NHAzc3BieWtRdHE2SDJJUUJv?=
 =?utf-8?B?R2ZrWXJIQ2RDL0hrSTh0dkVrNXhSUys5ZHpsRFkwNWI2RDZxYmtyZ1pHSnZy?=
 =?utf-8?B?UU1nUStSNWNJU2dNbm1HR3ZHNFd1THo1WkFhakw5a1J1SG0vbFByWXVhSWpn?=
 =?utf-8?B?bk94dUsvRXRjWE5KL1gvaWJ3YXl0ZzBBVG1KK1kxVjJydS9jb1hXK2xEaW0r?=
 =?utf-8?B?R0dFQWVIYUpQQTdqb2RrVlZPdnVVV3hHM1E4ZHdROXp4cjRUbFhWelZkUC9n?=
 =?utf-8?B?SjV4NllDN3RNOXo5V0dkZU44K1Yzazc5R2ZPSVZpQmxOZmVwakx2ZTY3eEsv?=
 =?utf-8?B?OUlrenRNazZ5UHlrdU0zWWtIMTBkRzhteUtmeXQ0OUwvOGliVDNUaWUrdVBO?=
 =?utf-8?B?S3A0NzUxV01LbWVkRUJkcTd1Rnd6YlF2RjVoc2k2V2cxSzFaazV2VmJicmV4?=
 =?utf-8?B?Z3NvV1c1dE1kdEFrUm0vbWRRREdrQzYreU8yRWkyQnB3Lys1SW9xenFQYUtH?=
 =?utf-8?B?SktsYkFrbDIzRko0VHlLcE9lc0xXZTlQTGQzVHQ4cXcvSStxeSs1RUl4Q3R3?=
 =?utf-8?B?L2c9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ZFfykc1+JDmrnZGRTY71pMHDvLuxjJldU4pNSgWrIcTlwP7sBO227/pv6u56A2httdmir7rNpXHSrFI1K1gE89xmae04ThTEtii9c5XKbKUgajE42KhAglRvBkq5QSIg8KjLqz92YOb97YuulPogQRdLiUNNGSLvDdZiDECD/ziUUtpT2wgBCWHZrEswqNecLKZwSBXrEJubHlyNy2+617F+GgZfkj4hrCxnaOF05HA4fv2F7PkwA2KHkGFDsOU411OvAjBg49FUNLnXEUEem/fsbsKay0pL1b2frfEMiSiHFmL08UqXCNOMHBDup7sPh5HlEsbeocd9eawiKllu75enCooQPhd3Rv3z/FMY05M8QSsAxv1twKOVTGzrrd0vlEeIa6Zt/cN1CWhr1FdNUeGOMKOoaXOa48ShYrZBVWWG8V/7CxApjuNjcVtSIcim4IHs2TPDa8AEXThnRPI09VShZ3tn1exQhT4uNq99PmT5u+UVJJHqa81SJRigjtMf+dOGP28cBgVl8E8LOuZmLebSLaGV0/m4oojOUFt1t5JEt/krTSEEWml+dZRf+wNaZCzcnBanI/XWGpRR/X55RsM7yWt6SV6kg4TLzjx5TwM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff63d727-757c-4f57-d998-08dd5a8b881b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Mar 2025 19:42:28.9593 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DoKAhy5UrvcGPtinV3AtoDf040qtDspJRaZqlxBG5wO+KJDmCgzdsHgtkksVVRGFVIrRDgdwpqIXA9pACclpy6NxR0568pDW45KOQqeIX94=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6370
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-03_09,2025-03-03_03,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 suspectscore=0 phishscore=0
 adultscore=0 mlxlogscore=999 malwarescore=0 spamscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502100000
 definitions=main-2503030150
X-Proofpoint-GUID: hiumNXz22R_mFeX9Swk8GacrNga0MP43
X-Proofpoint-ORIG-GUID: hiumNXz22R_mFeX9Swk8GacrNga0MP43
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.01,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_PASS=-0.001, T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com, daniel.kiper@oracle.com, glin@suse.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMy8yLzI1IDg6NTQgQU0sIEFuZHJldyBIYW1pbHRvbiB3cm90ZToKPiB0c3MyX3N0cnVjdHMu
aCBjb250YWlucyBhIGR1cGxpY2F0ZSB0eXBlZGVmIGFzIGZvbGxvd3M6Cj4gdHlwZWRlZiBUUE1T
X1NDSEVNRV9IQVNIX3QgVFBNU19TQ0hFTUVfS0RGMl90Owo+IAo+IFRoaXMgY2F1c2VzIGEgYnVp
bGQgZmFpbHVyZSB3aGVuIGNvbXBpbGluZyB3aXRoIGNsYW5nLgo+IFJlbW92ZSB0aGUgZHVwbGlj
YXRlIHR5cGVkZWYgd2hpY2ggYWxsb3dzIHN1Y2Nlc3NmdWxseQo+IGJ1aWxkaW5nIEdSVUIgd2l0
aCBjbGFuZy4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdt
YWlsLmNvbT4KPiAtLS0KPiAgIGdydWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVjdHMuaCB8IDEg
LQo+ICAgMSBmaWxlIGNoYW5nZWQsIDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xpYi90c3MyL3RzczJfc3RydWN0cy5oIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJf
c3RydWN0cy5oCj4gaW5kZXggZTUzOTBhYjU2Li4yZWVmYmE4N2MgMTAwNjQ0Cj4gLS0tIGEvZ3J1
Yi1jb3JlL2xpYi90c3MyL3RzczJfc3RydWN0cy5oCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi90c3My
L3RzczJfc3RydWN0cy5oCj4gQEAgLTI3NSw3ICsyNzUsNiBAQCB0eXBlZGVmIFRQTVNfU0NIRU1F
X0hBU0hfdCBUUE1TX0VOQ19TQ0hFTUVfT0FFUF90Owo+ICAgdHlwZWRlZiBUUE1TX1NDSEVNRV9I
QVNIX3QgVFBNU19TQ0hFTUVfS0RGMl90Owo+ICAgdHlwZWRlZiBUUE1TX1NDSEVNRV9IQVNIX3Qg
VFBNU19TQ0hFTUVfTUdGMV90Owo+ICAgdHlwZWRlZiBUUE1TX1NDSEVNRV9IQVNIX3QgVFBNU19T
Q0hFTUVfS0RGMV9TUDgwMF81NkFfdDsKPiAtdHlwZWRlZiBUUE1TX1NDSEVNRV9IQVNIX3QgVFBN
U19TQ0hFTUVfS0RGMl90Owo+ICAgdHlwZWRlZiBUUE1TX1NDSEVNRV9IQVNIX3QgVFBNU19TQ0hF
TUVfS0RGMV9TUDgwMF8xMDhfdDsKPiAgIAo+ICAgLyogVFBNU19TQ0hFTUVfSE1BQyBUeXBlICov
CgpZZXMgSSBjYW4gc2VlIHdoeSB0aGF0IHdvdWxkIGNhdXNlIHByb2JsZW1zLi4uCgpSZXZpZXdl
ZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9yYWNsZS5jb20+CgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
