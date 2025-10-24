Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77FBFCCF9E0
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 20:58:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCOqv-0005s8-6y; Fri, 24 Oct 2025 16:57:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vCOqi-0005nY-4d
 for grub-devel@gnu.org; Fri, 24 Oct 2025 16:57:25 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vCOqd-00057V-R9
 for grub-devel@gnu.org; Fri, 24 Oct 2025 16:57:23 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59OINCrb019974;
 Fri, 24 Oct 2025 20:57:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=mbHE79zapQqNmvH/JR
 f5MfWhqll5gSO1XAFOhWU79uo=; b=V50KqdCh+9VCHR80/y9qoTYvYPRPXuURCS
 pSyOx+aRewtgP/KzcWxR0TzoyLI29yDVB1DLQwRXXxWI7rRQB4pPrvydMdvpdEvM
 PO7BQISolMyHzSw4K5lQ27nx9kcmEgmAHtCGjTxfQZvmqOoOFcxPdP3u5dLfz53j
 R8qE/gT1UuAQR0juDVYNIMPWy+E2P68f8j9H636iDfEgXYWroGog2FQn1zpl1am8
 eWhot9irZXfbMK+Am6U/Xvm0UUbnsrgpZDaWr8tpwX1I4H/emXzWCWJqDBbqcnpM
 LljkiFYRIFiuoXQuIiTHQQ5Z86uFUGmbnZhNa62UZWef+SN3dQig==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49ykah3c6w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 20:57:17 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59OKBBb0007623; Fri, 24 Oct 2025 20:57:16 GMT
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010038.outbound.protection.outlook.com [52.101.85.38])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49v1bgn7ar-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 20:57:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rmP0EBNJXXq3Le4W9xUTDTrAZ+15Q0dDYaJUsSz2z/U7+0sxAe+ESINwx4MHxW4OSVKJeTYUDr6GGeElmo396jEDWy7904AetuqCGHMZK4L8iMwrqT9kygAOTyL5krCeuH3Un4ApgYdr97Q6yaGBwwRm0tcwJM6+SFilYyQFY6ANZwAGo5AQ9AVBcFMDS8srIZxOqHbrmX0vWJBd+eutXyM6PHHecoCaj8JeghQScrHSF6aBl4SkbgyNtR+4bcbndx3NEWmeE0ZZAA7x/IGrJKFI4OsvuYwlTmNoRFEm6yYAlaaU5JNQc4ioVzq0JIkONb0wS3FMCIyB3F3j3Z2C5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mbHE79zapQqNmvH/JRf5MfWhqll5gSO1XAFOhWU79uo=;
 b=kW4ZvbiSDFpDygIMf+lYD10RfY0wXfuVuZRozqkHzOOFeDxOnnNBfW1RZC+AnwHdXyI47aV/4Rj4TSwACDYUklgE/u66qjPGbyBII6MGid8VhEdXWf4bwTHXaO1BwlFAZgF7/yHD3TIWQTw50nGgbJ7RKTbBI0lgCl7j9YG4UPSYZF7PT2prOrA21+Q5Dzs2DkMWlfYibdgV2BlPb50x9Gmt4L96Ey/s7fNyw/fjvQkzwMSKPpLvvJa787A5SxNDGbpHNS1jgNlJc8tZ+vL/9bhq4or4dU7PsiB40tQ3NNkGLXWT8Kf1eT6ASSdpJkugc55xemWlEzxAD73DnlkQlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mbHE79zapQqNmvH/JRf5MfWhqll5gSO1XAFOhWU79uo=;
 b=DTwzn30YcmWJeHWvRwsaHeJVrAnT05XTmd7rsbzoV+Sn0nO8IFc4axRFVAoOtWxeWIRCmt/zfS3Zok8YQJ5KG4a7kxRsbcLy+v93WuyXqwjthuKn/DvDBjIa96MNRfOVGgTp00Mjz0rxWBdWJGXbd5dZyimPDqNZ6Xm6U8qQljA=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CO6PR10MB5556.namprd10.prod.outlook.com (2603:10b6:303:143::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.13; Fri, 24 Oct
 2025 20:57:13 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9253.011; Fri, 24 Oct 2025
 20:57:10 +0000
To: grub-devel@gnu.org
Subject: [PATCH 3/3] build: Add appended signatures header file to EXTRA_DIST
Date: Fri, 24 Oct 2025 22:56:32 +0200
Message-Id: <20251024205632.15108-4-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20251024205632.15108-1-daniel.kiper@oracle.com>
References: <20251024205632.15108-1-daniel.kiper@oracle.com>
X-ClientProxiedBy: BE1P281CA0238.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:8c::11) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CO6PR10MB5556:EE_
X-MS-Office365-Filtering-Correlation-Id: af35f4d8-ccb4-4c0f-9734-08de133fe627
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?N3Ks3V/hzk5To5wPcPvlFGf+qCdU661xMsiZjAtlpul/6trIlyygZNPViw9A?=
 =?us-ascii?Q?5LsjFlLKFlxFAjV6nw2oTJMZXqekjcHYIM+L4/Ie+ZUBF62YvGGpsiWLTTFR?=
 =?us-ascii?Q?abMBGW0eT7AhGkk5J0Jh+ijCF3fLM+uHXDGSc5art9m8sEp/GNGauhdOvgE2?=
 =?us-ascii?Q?L3OB8Kx+0haKIMlFHpPsXgDWKXsxM0sb1jle0t6qMZFHVxwibsX6S5Bi73El?=
 =?us-ascii?Q?d38Is1w1YwrEkktzG55cttD0h125j56GDRYJzyztgrzpWOmTN9bqrrmIa3ug?=
 =?us-ascii?Q?Ib46sU4O06tPXpzP1v5/56DU0EV3DC5ME2FLq+QVgR0qqzzgL5sAyMpprQYG?=
 =?us-ascii?Q?6b9Gv/3O8vE6jnkldIC5N1c3GfxvpGHN3UV115RS3mqEXCzOH8JiorXGM/Gn?=
 =?us-ascii?Q?0K/HK6fxGuqKL2craf/AJITuYwUU9NOXB34XM5EQi8KvJdpkYXHeX2WOz+JM?=
 =?us-ascii?Q?h4g0dmKrkb8+RANB6g5ppa7YmsC3+ee1A4e51WGQi7xcGubptOFd0PC5yAcg?=
 =?us-ascii?Q?xz6JJq1z53ofXm2glj2mBkQ5zyzfxeC38oGKUndDnaUCY6Gl/qOL/ypEgNVg?=
 =?us-ascii?Q?EfNyhaehP+yAulCknF92byFWT/IGK9Gu4f4sarcHp4vajjapKhPnaNlniy7+?=
 =?us-ascii?Q?8VziyIud2XDFa6/vXSqFzLRWrK6Q8IjD8EIC6zErst5i0FKJqd167xT2nUnh?=
 =?us-ascii?Q?1+gnq32zbpIX24nFeHDjKPxTG8OQ6pPyv/fmHvIgQzX87x1X4TtcVHZ9dbrh?=
 =?us-ascii?Q?049I53lnTV2br+KBQ9lpwMSMbG/y2AHjQH/Jtu5jfeX8Il3QQkP8+3pNfgTl?=
 =?us-ascii?Q?/xyvo/CG3rr9GCpY8VnHfrrJFn+cwiuViXttaS7SiMCXYzy/CZsIR/1/8igT?=
 =?us-ascii?Q?hWmzEuDOc+8GPfwKFmWvSQBcoV5LNvErfKrZItzWiF7Fol9YTkBVzdwnYTpq?=
 =?us-ascii?Q?o4mtvnrjG8rWYRczWmmYjRHPvs4Md/KkT1+AGZ1pn44fN4KRpzmzQOCbUesv?=
 =?us-ascii?Q?zvD8dA07fBaWDea+9civNh85xFwHScbthEEBsNodLZNjtauI1MerSF2dtmU0?=
 =?us-ascii?Q?fYGJFVGWv88UpfDViToTf0kXyvMxFf+/ekfzESkm17Wo9a0ulUlFonX5yM/R?=
 =?us-ascii?Q?BYbtBP4Xc17uLjJKmc8pjxnuppzcCbTCB/FE0uKgCfhTSAzMh9ju6C1wL6O1?=
 =?us-ascii?Q?925eqwcmIZfvwHWxAtH/9/pqQpZKgiRwCsTEbsgUP7UT5S84zqao5HJhLi/B?=
 =?us-ascii?Q?bgYAiQX7sRevKaMU9rkQOs8fYdjWI2BWYF4cKdad46MiN4NDEgITYPeP7wd0?=
 =?us-ascii?Q?tTSoAiLqwcftDQNFh3d4YyuLK57sbAztMxJa9YsD4dY3RNHIPqcGTeKAYuqU?=
 =?us-ascii?Q?2GDlhlr3lHjtl2C+msaY2ybDe70+H7MJxPHHocibIdDHsGwiQjeLqfdMgvRy?=
 =?us-ascii?Q?XcTDY1d53HWARiEuwhuDu8n5KbNn1M/c?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MXXTGI4INkzy4i4LVmbOmXk5s6Fw1oHpfanz48QlkH/9kNHT6QjPVA0RA7Dj?=
 =?us-ascii?Q?0LXoxsqyRhe7M+fU2m2alwR/LqKKCQoBuyB2ICcxeIx6XF7sjF8qViG93TGu?=
 =?us-ascii?Q?KYcqg+gfkdJIh/KkjhcoVZBV4hgMSsST/YQ/WQLIKzXLO02HuljwhV8zxrC0?=
 =?us-ascii?Q?tp2GXZ5FxoNq3jojfzgB8/OsC8sIJHux8rZnCP7YXRIv141bIEWMOlkoNgEX?=
 =?us-ascii?Q?VRDXebhdW3At8LRfjYgWmpsGcLL9Qi9zpWyipTfztxS38wBEn9fGWkET9WAf?=
 =?us-ascii?Q?CWslqiYiDMRfX9x4zrXIa5+urq0/xHOfJcJEwbg4vnNPLklZc3LC6xT6hLpg?=
 =?us-ascii?Q?YDFjUfbVofR+4t49wXWgHk4zoTpmnE/abJJEWPm2RZnPkN6RZD2gBw7hq8Jz?=
 =?us-ascii?Q?RAKqKBUPc5ICP+I0GBKOH75mRI8CokZlEgIZsj9o0WXfDUIL0NmHEs61UvXi?=
 =?us-ascii?Q?ajt6DynxD8mIA1nfapKDFH00juJ2Bsrm+iEW5nei/iegkVvHBl893MSbImap?=
 =?us-ascii?Q?W0jPr/LsMLRgdEm3eXznVqiyujEy6CbPxKePSUbFT0DIAWU62aVGm3TAiv98?=
 =?us-ascii?Q?y5H3ucaRq1iGCLi3WbZ3kd85KwmfWO1JxTzBi1KkX+lm52947/9bYrrC968a?=
 =?us-ascii?Q?9DL5LPvqYXIWr758QkUBz25awQMPm0j40dhtZY1ml3imAPyxbx1FuPbGB5cA?=
 =?us-ascii?Q?xLz7zHW0172EgSmZLjIgxWLOYImxIyzm7/R5P6PY9d7WLTjwORdTP82k9R9I?=
 =?us-ascii?Q?M5lBXLVv3axfx43pCZsqbyY1/DpUxRVuPRmhXJLzeNojRM6hL6kcS5GQxV0e?=
 =?us-ascii?Q?1o5H+ySP2Wsfb3+HUD1pwPUjn+Dss4VUjnnGANI+f0bkSF+QdwQ1Xn+DgpAB?=
 =?us-ascii?Q?atH1tHcSELGzeTpNPQ6loJdgfVNSSzsnAq/uvTfnTdee04ljNmTwcOgOIzB3?=
 =?us-ascii?Q?34HzMtZ/q5VHylwoEyICU0JnYTLKk8JjpazmXxQLOspTOMmXGBtDV4YztIOd?=
 =?us-ascii?Q?sGFrDBqS9iI/9xkxPpnCx8MIcx80VZz/+rh3BmDatR7P+nEhc8I4PWtyjKWD?=
 =?us-ascii?Q?qwcvPr/9FDag5KqkLP5XRvx6DgsFY4Gb/rIZi55qNrUgzk0CMdUvpEs2bIDw?=
 =?us-ascii?Q?BJKcMg5kLzhgNIVXJ/7iYkm/CVPRnjr++Y08qTLPd0eRdzY3DOvd4UII7G1C?=
 =?us-ascii?Q?8L10yUM/eV11WyiRqiGxZ7SC877jVS+us4dj62j9rPrHTZWYgPoS9LpWWQDs?=
 =?us-ascii?Q?eoFERvwBLXTE+d+HlZ3kc8CQtgFgff1t5rHdmvDp3o9qg/wFOAH7rjZXzutP?=
 =?us-ascii?Q?cBdSneoxqvT7iuHh3sC5Bz9d1F9mlR8Nq0OBwJQ/kkfH4Ny2EDsMC+/zJ65W?=
 =?us-ascii?Q?tI1i2Wqxh0caOYEuqwQ7SdATcCsVTZBhRG2JnDY8mESFHSaI7yTrzdHoZsHN?=
 =?us-ascii?Q?IxBjahneTBTROoMM3GoWjyIEC4JD9ZzN13H2n5fSyoiecLxcHt2ACyzSWGWv?=
 =?us-ascii?Q?DYlkrBgH8Nkg4UNcMlR4uHWXg8an1rTl5ZkEnTFdlcXPMF2kkN/fFQonFNAy?=
 =?us-ascii?Q?YHDmk3I4AFSoDZvUgPp8MvuLAqtRjZrOlal19sTo?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: uJ5fN+z0RPdR4eHY/L64D/JVI9Ez4eSAEWjJXCMyrLRQ2fxNFcH8qIANSmjp50HGPA98qBRLVwSH1Xr40XqrXUkkpgWl6CYAe343FJULvNG+1vmCndvmNhOeN/Oq1QJmnGB95qUNXB4Sskhvh6fr3tBJb09Of5B72VScdCjyzlfUvNVJgmCLvungk5/aps06NfqUUF0qXK7tpjq2fz7guvDhYoE/NF9sptiVQ+WvQoEp0Dw+L9oFgZi/np1zrH93pwzddayzVnS5sq25/RXrl6GB9OoU8g1iN87jtBfzmXZNISMMUbl7DN8jOd8je1LJ2ncGMYvDlIRw6CrbHCcMYQJwjYhTCb88gWUIXRPCm3/dGDF+OYPiDZ6LrIpTJql14OyLf8vvtQZ3RjltQ0AmgRD9Wnf0MHT8CrdR6H+XX/ZAvoI9ghntPgsI+vftcb7YeG6jAIuw63lahbUrRCikHZ0ZA5ZQ59pn+qnuODXQawqtU5y9ZqoSt58VILn2c5SHXI5Zp4j2WdkTGTLjvhxO7r2spYSWIY2+vggWfaL7/yzKDXPwct30qeTl25OTC7H38GPwzVK0H7Y+Hz12wzWcbh2c11GFgHmwUP5vUg9aguM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af35f4d8-ccb4-4c0f-9734-08de133fe627
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Oct 2025 20:57:09.9403 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KTn4M5c+FvOlT1VXkMqcKkNrW2VxvVXXHRMrCAEJvhq0EI2qtglXofgJeDJ6D26QI3zBWAPfVLBi9zAse+RfUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5556
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-24_04,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 suspectscore=0
 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510240189
X-Proofpoint-ORIG-GUID: SHssK8eY1MdNQb9ykUA8sXR8us7kB5ag
X-Authority-Analysis: v=2.4 cv=XJc9iAhE c=1 sm=1 tr=0 ts=68fbe82d cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=x6icFKpwvdMA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=MhPTagYGnTI18MIhtn4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDIzMDEwMiBTYWx0ZWRfX5Xk7o25UD+T1
 Vnk4Bngtq58FBmayAZvJtRrqVE+trXqxofITxjmEXdfHoqN7qx32BMCvOFI/7XkxyT1UOGx85CP
 emmFrLfOy7MoqcBtpqIliyyU7v7ZR/IdA4499J/bdhQGoTMjWP33RT26/qnXU7Pv2/41qIQzuZG
 xC2H3kmYZMvKqZqiapDEEqr5WoIai85dJrEhP/txO+qZ5KD7aEgiXYwiswnN2pSk2EzwWyugFEY
 jDCa+a4lOtX1Dfpvb2XHhcZfPNGDCTVFzeYx8jfEAy1Lys8J+fIMUlRb39XJ0Oqws+fmIPPR7fI
 QHdGrhWuuBO3e2n21g+ygA2xQl5Ew6ph84C4PqyCuL2ZlbbXaTHJ6UAOGeROI0IicEl5w8SO8am
 izYZzlfCQq4h01qc5kaF9OErNFC4OQ==
X-Proofpoint-GUID: SHssK8eY1MdNQb9ykUA8sXR8us7kB5ag
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 phcoder@gmail.com, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBmaWxlIHdhcyBub3QgYWRkZWQgdG8gRVhUUkFfRElTVCBkdXJpbmcgdGhlIGFwcGVuZGVk
IHNpZ25hdHVyZXMgbWVyZ2UuCgpGaXhlczogM2U0ZmY2ZmZiIChhcHBlbmRlZCBzaWduYXR1cmVz
OiBQYXJzZSBBU04xIG5vZGUpCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPgotLS0KIGNvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCB8IDIgKysKIDEg
ZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9jb25mL01ha2VmaWxl
LmV4dHJhLWRpc3QgYi9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKaW5kZXggODQ2ZDQ1MzQxLi5k
Y2IwYmVkMDcgMTAwNjQ0Ci0tLSBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAorKysgYi9jb25m
L01ha2VmaWxlLmV4dHJhLWRpc3QKQEAgLTc2LDYgKzc2LDggQEAgRVhUUkFfRElTVCArPSBncnVi
LWNvcmUvdGVzdHMvYXNuMS9hc24xX3Rlc3QuaAogRVhUUkFfRElTVCArPSAkKHNoZWxsIGZpbmQg
JCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvdGVzdHMvYXNuMS90ZXN0cyAtbmFtZSAnKi5oJykKIEVY
VFJBX0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2NvbW1hbmRz
L3RwbTJfa2V5X3Byb3RlY3RvciAtbmFtZSAnKi5oJykKIAorRVhUUkFfRElTVCArPSBncnViLWNv
cmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuaAorCiBFWFRSQV9ESVNUICs9IGdy
dWItY29yZS9saWIvTHptYURlYy5jCiAKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2ZzL2NwaW9f
Y29tbW9uLmMKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
