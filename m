Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77681CF9C6F
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 17:05:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssmUb-0007re-4X; Mon, 23 Sep 2024 13:04:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1ssmUX-0007rB-GW
 for grub-devel@gnu.org; Mon, 23 Sep 2024 13:04:53 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1ssmUV-0005A9-Oi
 for grub-devel@gnu.org; Mon, 23 Sep 2024 13:04:53 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48NFtaYO015469;
 Mon, 23 Sep 2024 17:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=kDB+yHnvamW0JABxMLwocamUPm4AKnvUWrUTYG2g3EU=; b=
 RD0NSxHnQBxDPeEMgqqk4+iG4UjQfxjS75g+gscqaM/eylSOmhJxs9fT18hO6v+m
 Y6vNM23nuw+MF9ovyujIvCLGqC+maPwk4PFkjpdGjgAh+Cvquwlmr8Dn3P1e2JO8
 yATO4+fdv4TEUtIp2AACzeFnov9eghiUIh2U01KgoW/h2fmB36UzX/dZ9hKRyu+q
 jNYemvlccYPrKqJ2eNjczUgRAMgGs2K+F087VTnGU6cMrRWKIzhE/QT3B2+9ZB7y
 6IYWZnSSmGr5Sj5Q+D/9omDOt9slunEzFJu6sJKtYIJ8PGQi1srEqfvraBRy4Ob6
 D3LussaKHskUhUNjlfcU3g==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41sn2cnccj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Sep 2024 17:04:41 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48NFuedd024278; Mon, 23 Sep 2024 17:04:39 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2174.outbound.protection.outlook.com [104.47.59.174])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41smk82yj0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Sep 2024 17:04:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KC3w1KWwrrTlS7eyrwSSxC2kmvV43MGAR4F1WDfC0+ipF5hPjo6IG6rFG9ACZRTcalmzmkqfohHarD7QUARLqJ+XXpa4WdVnBjvzm6u3Whn/bG7OLFhCtsi2MynX97eLoaW/nDZaFSj0MiVsPWiPQbSWAJchmTT0KO9o6h9/pY0SiQwcndhprF+B+wguR7bZK5IBugrrx66GaN4VZlF4RtNLCYDsalQehsr4/U0nBLi4w82TD7wOUyJqD1O8DvCENuJZuV8pkvzhdNlwb/+mx2f6Z9BhYNpTWwQ34lo1IxbZbus9xxRTDkXusaGrS8+J5UECAeTqElne4lKeq02w8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kDB+yHnvamW0JABxMLwocamUPm4AKnvUWrUTYG2g3EU=;
 b=Rac/sE0NUa3yLhi8PZij8mj4ciUiP7Gbrd4DLvACSYuBwz/rSVWAIrqQKSqpNI1Rn07Ir5mGm3+xmgR/E6Qd237VBsJDue1uJP0+KQln4ZNa0x9VF/G1UGG2PispwTUG5C0pkTUZw0qCz0Hgpv+cP2FDkMLjHaVl2EHWPgXcwvtgKoKBx+7om67mWpKsJrG0Fn0jQEkx+BcRCUH5wtaotSrAN90tjmCIXnpcUO0BAvEEgye44KwkcoE1IjnMNu5zgjs6JZCji+1vTHkPh9sde2KTCilYt9oQbLZ8OrVzTAQmRLCGFetV5Y1KBq+ay24HqCrJaUuM6pNZbKMr7mSIwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kDB+yHnvamW0JABxMLwocamUPm4AKnvUWrUTYG2g3EU=;
 b=fcWGqbYVmnQAnGvC0Btl057CiaaVDd8azFKTpdr2HBoyBKkA8hRAvnQijOU4SUMJBu46rPE3CWWq1DLs+ma4j1bpyWfEC5S4dP/4MlH2rB/JK3oUxAmUA36Jv7SrgSkValfWMuQT7opBjiEBw0p/qWHVRmENP3AbsrGkx4x0Uv0=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CH0PR10MB4987.namprd10.prod.outlook.com (2603:10b6:610:c1::12) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.8005.13; Mon, 23 Sep 2024 17:04:37 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Mon, 23 Sep 2024
 17:04:37 +0000
Message-ID: <cb606bab-4532-4d23-82f9-b58207434672@oracle.com>
Date: Mon, 23 Sep 2024 10:04:35 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 6/8] i386/memory: Define GRUB_PAGE_MASK and
 GRUB_PAGE_{UP,DOWN} macros
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
 <f56255d40870e72fcb869673f90c8bc8abb142cd.1727025231.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <f56255d40870e72fcb869673f90c8bc8abb142cd.1727025231.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: BY5PR17CA0009.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::22) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CH0PR10MB4987:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b1e1699-9627-44dc-c45c-08dcdbf1ce4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?OXQ5K2UwM3AvSVFCb0xDYkpycnFuYmt1M2F6ajBSSkZ1dnVDMTBiOE1sQUxx?=
 =?utf-8?B?b1RPMDJoc1pQOWNWMDYzWDFmNGRxNkJUd0ZOVmlIWTI4NjhTSUxhUlJWS0xH?=
 =?utf-8?B?RHJEbUFVQ3ZsdGRycjJUOFc4YkhJbjh1SGk1VjRhdTBPUzVYM3dwelNINWNp?=
 =?utf-8?B?ZXMxMzhvektONmlmWTFTQ2daaStQRm9kaUhsazlOMGVkdHI4WnNncFpvMTNy?=
 =?utf-8?B?TFg3V3pvSjc4aDlDaVhiQUpmQ01jN0tUYmtTVGduNmVXNGxIV0lLV05kcldk?=
 =?utf-8?B?WDJKVzJYWDQ3TEd4aEo0bm9QNVc3R3BoWW1GMTdMbEFQUFUzcnZod2wrWE9G?=
 =?utf-8?B?NFU5K2RPZ1JSa084cEY1V2djN29acVJpb1VSZ2Ntb25MSFdwaUlyUU5MVk9P?=
 =?utf-8?B?eFZPeEthWHVUR1BIcWdTajQ4c0lmQU0rSVRwV2hUN28yNWdUSFVRa1dVa00y?=
 =?utf-8?B?VzZ1TktXVmxZbVc5NVNZMTk3OG5sR3lsa2FsZllkdGFCRlZHd2NnNDBWdm5a?=
 =?utf-8?B?d2RzT0lXV1JCRDd4SzNNc0lBNWhRVzhMSXBMUHMrTG4yL25rSlBORGVJOXE1?=
 =?utf-8?B?dDhhRzBtTmNNekJNeE9ySDZpYng5N1FjNmNPT0Z1aWNHbXVKdXBVV2J6WERB?=
 =?utf-8?B?V3NQcXIzN2grZkt5UlNzeVBsYjNXbWViNGlnZ0o2VUM1MVN3UXhqTUdvL1p6?=
 =?utf-8?B?cXZWbG1GeUJOUDV5VlZQdzRjeENidmlmTktsTmZsVXhjOSttVG1SR1ZGd0t5?=
 =?utf-8?B?eVRLbHFrTkFvb3lpR09uOTlpaUFDZnZrUmltN2g3aXFtcXJ5MEdnTUwrd3Ur?=
 =?utf-8?B?cnhtT0lBb0g2d2tScE5LNFFwQ05Yd2JsSXdUbWhweFExRTB3ZnlBUXViUXhz?=
 =?utf-8?B?RmF0Yi80dkVlVE9VTFd5SWFDV1FqYWlvRk5UMWZVOGdkOU0wbkZnN0dwcmFC?=
 =?utf-8?B?UmIvTXRTUFNWMWp6ZWpvZ3plUTgvUmh6Qng1TjJhSlFnQ2IvdHovVUVHL1dk?=
 =?utf-8?B?dmlTQW1LeW5HREJ6VlVYUjRHZENHREhSU2IwcWRUZ3hVMlZqYmFMVGwzYU93?=
 =?utf-8?B?bFhzUmQzeVFFZldpMnlXUEJUUExiSndGd0lJU09TRHN3SlEvalhrUWRDTzFQ?=
 =?utf-8?B?bTRJaW5yYU0yMFBCb2kzeXJRUjRiM2tKTU1WdWUvUTdHL1JZNTRIcTk3MHRR?=
 =?utf-8?B?SzdMZEc5KzdRbHpIekpocEh6SHQwUnc4Umx4YzUxSElFc2VhaTA1WmcrQ1RY?=
 =?utf-8?B?Ti90QXgvUDI1ZTNBQ3VwbDhBMXZTRTdNSGo3K0xXVFRCQXhzbmdzSk4xUmhn?=
 =?utf-8?B?aHlnVmk5b3NRRXZqZC93ZW9XSm9VTjBDUHRBOVRNR1FCbkt5WGpZYXBGSEJW?=
 =?utf-8?B?OEdPRVFCaGQvTWhic2NaMFRuZzRtZ2oya0Z0WU1kZEd6TVpONWFia0w5alVG?=
 =?utf-8?B?R0xWelVndDJWMGREQ0tLd0Y2Z0VXelNHSThseTJDNE9ONEYrMjdGS3RQeERz?=
 =?utf-8?B?Z1R4dEJJRDNENC83MUZLY0I5NEsza2Frb2NUSVpEeEdqcTVQTFV4Mld1ZThV?=
 =?utf-8?B?cTZqKzVscUZUeDZGcHZRTDNmVHI2bE1DY28xL2JQVWZPNHBuandwMVpDT3Bq?=
 =?utf-8?B?VGwxUk9EMzlXRW4vY0Zlbk1jSldOL0o2RkY5N1FlZkszODdpQTAzbkduRHFS?=
 =?utf-8?B?L2dQVXpYTSsxYkp5RHlXTUgzb1BEL0wrWVJDL2RwU1NvdjFHYzF6MXJBPT0=?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bDIyaHA2UnlWODg0a2tjQTNuSGlxMzkzRFgrWlE4QzFqZExObUU1YjJZVlNQ?=
 =?utf-8?B?KzN2M2g2aTFPcFR3MFBzU3YrVk9NQVQyMm9OdS9LSXRuLzdRQ2FMcm53Y21I?=
 =?utf-8?B?M0ZOSTlQbGNVZG5adTRGTlJ2U2RPZSt0OS9OQjFnc0ZrbWMrclBZOWU5dFFo?=
 =?utf-8?B?NS9URDBGNjM3Tlk2RC9tNmtBbkZSemNxNU1qRmVXcVc4VjV3bzI4Ym9ud2Q3?=
 =?utf-8?B?NjRSMTFPYkhNd0tFb1ExamkzNHZDYWtrdSs1SXRwbFFBQ0ZmcXpRZlBxWFN3?=
 =?utf-8?B?R3lleHlxMUJySDhHQjI4eHQwSkNjQmRWenJaRjJHZEkxVEJhT2xiVUJGd1JE?=
 =?utf-8?B?ek5lRmVoOXlWNWc5THVuM3lOWmVsWFZxdnYxRTBUMnRVcTNuVDhLWGxNVDZl?=
 =?utf-8?B?THQ5cWhrWVVObzdzRW5rWmhZblkxVUtMWkcrTk5XVHB4dGs0Z1ZCQ0xBMzBm?=
 =?utf-8?B?V1dtVlBtbTNiYXRKUDdDN0o3NktwVERjaWhremtHWnEyQXV6VHJmMVR0YWd5?=
 =?utf-8?B?K21jUlMzYWdudkV4M2hRcGM5dHhQZHhIdjUrNk9wU2hXNDBrU1ltMVQxTUpo?=
 =?utf-8?B?STBYYUJVaTJlQUdrVy9aODdRSlFNUGFxNTdhcGpZQlVZanR4ekd6YmNoSDNk?=
 =?utf-8?B?dFZmVHE2WWZ2UXJnV01ia2FSYkFVZVdlQ0YySGhNYjJNZGZBRGRBejlDMWVy?=
 =?utf-8?B?em1rR3JrRDVtRFpIcklDVHhjd0VzQzRBTVY3SVp0U2duZFgweVpnMmhYYUcw?=
 =?utf-8?B?V2tacEE2L3Q3Y05MaGRzNUVFY2hpSERiVzJLMTN6MU01bFhoTEJ2UGZXVkR2?=
 =?utf-8?B?ZUZQd0VocVZZSm5aQTFwQ3VqRXRSV2xFRjg2cWtTZlVLM3hVbXdSTC9YamJO?=
 =?utf-8?B?OXVsK2NSSmJXWmhMc2o5dVhOaFE5MWlaNFJ4V1FXYjA0bGZxbGJWMGw2aDNQ?=
 =?utf-8?B?MWVpZEpyRG9oTkQ5M0p6YWo3NWdGMDZobHZNTlFnMHRkMFhuR2haUFJKdFdm?=
 =?utf-8?B?UFhXODVCay9LZEcxOEdNdW5HUXNEK1FyV3NzK25IN0JMcjgyNXdiQXJ2N2Jw?=
 =?utf-8?B?ZEhPUWlkU2tGSHlFRlFFVnlDb1VWL2hzZ0Y3bXd4dGlYVVBQak1uQytCU1lk?=
 =?utf-8?B?c2wrclRqR0c5dkNBTjdtS3ZiVzkvQzY2VzlsdjN1KzVzYUtrbGxZWFZyNnNW?=
 =?utf-8?B?Z3NrWjBxYUhoVTM4Sm93K2MxakRkUSs0V3h6cElMWS81Tkd2OTlNVmhQVVNC?=
 =?utf-8?B?RlEyUDV0Nno2dEtsOXBUeXEycjQzSWVWZ0xDdEpQUld0KzRaN3N4UEw5dzRC?=
 =?utf-8?B?SmJEYUVyYWJKdWVXdGtjMXZPVE1LQXZtNzFMcmZxRzlwN0dKNkowU1RXNGdT?=
 =?utf-8?B?cTFPTnJETXJJME5ZaUE1TVJuWCtTb1RJRkpwS3F3K0xXcEx3Z3UzMm4xeWti?=
 =?utf-8?B?U1EvNk1DL3pRQkZzaXhOdkYybmNWMGlNTUhvbTgxZ0dPbi8rSnpnRGZPN1h1?=
 =?utf-8?B?eTFaN1V5ZDhITkhJdjB0Tk85RWQxTUJTemw5MDN1QUdVU3Y5cGhxVGpxVXNi?=
 =?utf-8?B?dFBZWTJtOERveGFvMmpROHVqNUs2SlIyb1J1QmYwbHhWMGZMN1ZrVm83Tmsy?=
 =?utf-8?B?bWVlZ3llQ2UrL0ZSWmlNYjVFc2NXNGRrZFBudDRaZzRMck1VYVhSKzB6THFh?=
 =?utf-8?B?Q3pCK0IybFVmbitZcWZOT2lMVTVyZVJBVHNzV1plZWNTM1pUZmVUd3lMb3JU?=
 =?utf-8?B?b0h6eUhROUhzc1hvU2o4MzBDWmtpaDFCNkVlUG9PNThvOUhiOThaalJ6dDZu?=
 =?utf-8?B?bmdITUx0UENqNTk5UDQrUWpYVmI1ZWh5Y0hWQTJUNUl5Uy80QldaU240dW9S?=
 =?utf-8?B?bDY4Z2t2V0VlTkcwUWsvdDdsanRSUTFBZ0I2eTNtT1ozcHk4TmdBbTFYendV?=
 =?utf-8?B?Z0NUOW50TTRIOUtqY2x4SGVrTHdibnN0dWlsOTRBN2VhYWJKclYvaForUzg5?=
 =?utf-8?B?TVVVYmtVU2U5c1p4KzdONVlWVlpzVmQxakhMdU5BT1JzUHZGbEp6L3RTd2dy?=
 =?utf-8?B?b1ZNZjZmSkJVZlRkRUhpVlBSOU9pRlNxYi84bmlFb1RDSVR1WkpMRXVENXIz?=
 =?utf-8?B?WUtKT1k5NFZmdm5lV0thMS9YUnlDMW01QlJiemx5ZzhZYzkrekxsQ3hrc0Rj?=
 =?utf-8?B?anc9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: bc0A7ymgfhU5C+xLe52gRunFyEgpoSsNnwGSgS/RW8yWSJm8P4tntcP4xq4D/Up5ucfUxbHo8qyebz5cT0CZT9W2LAuqtGJ3omnrdSFsRLnfEfaX/G8wJt4vMK/0KsCBi3XPhQxoC96w57Nl82mFg5LElgHbgAeGb36YQyQjdoXq2KB2s3PImeAs0xOJUwp1O+DgL+gcuA33yyulu3OkKLjCOVlVYs8TQy3hE6oOxGEsObpLepnnaCV42/Kal9ZGKD7P/jWnIZlaNN6kLx99znXoKnV23pxwXgbFCai1+9wDr0E/WyEmc2pBgvQXk+9R6WNaqgKMyOwzUHSP6g6sa/wC/WDsobh5xkyjCNNWKy/4D4kGfBspzSuwQH0C3R0UpqA1wI9gFz9biJLhsF3Og4pQAswHRnSNFgCDgASLv2re3mGGuknur8kyHg7ONpbz6N1bX5qbq1EoGUKauZDYuzPkgusqqoLOxfBExcwWxr4YdbULfsYRrVUL4TLVjoDMHl4w3AKSQPMIFT0PtDZiNwy3MZKCjGLsGgVKDj5d8Jwpm+AAA/3G0Khj5hFqw3aVar/J/Zuebag9HvaB4q2+8v+CWfC49NCV6ZTOtJA7bnI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b1e1699-9627-44dc-c45c-08dcdbf1ce4a
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Sep 2024 17:04:37.5993 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aMvGLcJjJWZ4CJ8iDKFr+gv2Ng37lRhMtoWHRPS0aYG69UbR4r/yAClg2+NDTuExFcqDVTfd44U//p0/AQuzZHITh9E2dvuQ+asC3hh7LJE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB4987
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-23_13,2024-09-23_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 suspectscore=0
 mlxlogscore=999 adultscore=0 mlxscore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2409230127
X-Proofpoint-GUID: IMySNla6oMhgMyU8X4MviJDElC3BCmoy
X-Proofpoint-ORIG-GUID: IMySNla6oMhgMyU8X4MviJDElC3BCmoy
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com, trenchboot-devel@googlegroups.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gOS8yMi8yNCAxMDoxNyBBTSwgU2VyZ2lpIERteXRydWsgd3JvdGU6Cj4gRnJvbTogS3J5c3Rp
YW4gSGViZWwgPGtyeXN0aWFuLmhlYmVsQDNtZGViLmNvbT4KPiAKPiBHUlVCX1BBR0VfTUFTSyBp
cyBpbnRlbnRpb25hbGx5IHNpZ25lZCB0byBtYWtlIHVzZSBvZiBzaWduIGV4dGVuc2lvbi4KPiAK
PiBTdWJzZXF1ZW50IHBhdGNoZXMgd2lsbCB1c2UgdGhlbS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBL
cnlzdGlhbiBIZWJlbCA8a3J5c3RpYW4uaGViZWxAM21kZWIuY29tPgo+IFNpZ25lZC1vZmYtYnk6
IFNlcmdpaSBEbXl0cnVrIDxzZXJnaWkuZG15dHJ1a0AzbWRlYi5jb20+CgpSZXZpZXdlZC1ieTog
Um9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9yYWNsZS5jb20+Cgo+IC0tLQo+ICAgaW5j
bHVkZS9ncnViL2kzODYvbWVtb3J5LmggfCA1ICsrKysrCj4gICAxIGZpbGUgY2hhbmdlZCwgNSBp
bnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5o
IGIvaW5jbHVkZS9ncnViL2kzODYvbWVtb3J5LmgKPiBpbmRleCBjNjQ1Mjk2MzAuLmNhNDUwOTQ5
NyAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9tZW1vcnkuaAo+ICsrKyBiL2luY2x1
ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oCj4gQEAgLTIyLDYgKzIyLDcgQEAKPiAgIAo+ICAgI2RlZmlu
ZSBHUlVCX1BBR0VfU0hJRlQJCTEyCj4gICAjZGVmaW5lIEdSVUJfUEFHRV9TSVpFCQkoMVVMIDw8
IEdSVUJfUEFHRV9TSElGVCkKPiArI2RlZmluZSBHUlVCX1BBR0VfTUFTSwkJKH4oKDFMIDw8IEdS
VUJfUEFHRV9TSElGVCkgLSAxKSkKPiAgIAo+ICAgLyogVGhlIGZsYWcgZm9yIHByb3RlY3RlZCBt
b2RlLiAgKi8KPiAgICNkZWZpbmUgR1JVQl9NRU1PUllfQ1BVX0NSMF9QRV9PTgkJMHgxCj4gQEAg
LTQzLDggKzQ0LDEyIEBACj4gICAKPiAgICNkZWZpbmUgR1JVQl9NTUFQX01BTExPQ19MT1cgMQo+
ICAgCj4gKyNpbmNsdWRlIDxncnViL21pc2MuaD4KPiAgICNpbmNsdWRlIDxncnViL3R5cGVzLmg+
Cj4gICAKPiArI2RlZmluZSBHUlVCX1BBR0VfVVAocCkJCUFMSUdOX1VQIChwLCBHUlVCX1BBR0Vf
U0laRSkKPiArI2RlZmluZSBHUlVCX1BBR0VfRE9XTihwKQlBTElHTl9ET1dOIChwLCBHUlVCX1BB
R0VfU0laRSkKPiArCj4gICBzdHJ1Y3QgZ3J1Yl9lODIwX21tYXBfZW50cnkKPiAgIHsKPiAgICAg
Z3J1Yl91aW50NjRfdCBhZGRyOwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
