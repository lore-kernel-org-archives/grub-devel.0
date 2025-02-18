Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 69C5FC021B0
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyL-0003vz-UW; Tue, 18 Feb 2025 13:05:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRyC-0003Mg-TB
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:21 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRyB-0005oA-23
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:20 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMbK3010598
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=Ui5li+DJf+2tkANuGJ
 J6GQMSltrZhafAWxleGXDn0rA=; b=jzyymxzhWcPeD3r8NF0gkkpOZyeZye1dLa
 P15twzFQOmMacdooELj5rQWnJmz653dFE+kW/NtKHPFYhB1faHYTDbJ924erf6v2
 tPb+YAaJ7OrYVtTO2BLGuYqm3ZXGy6ZaGU7oqXn12UDrEpxRNVoc6yz+GWswO2/T
 x30LOocdX1mijW80RhcyXZ9gbKDcq8bXuCEyF7fCv1vIJHetrLzZXX7mKIBdmHPZ
 hpZ1NIdU81U41auvyGt3yLTj/V+124xOwbWVOWsDB/bvkWMQDVtv6jT1U7diUKfU
 pEo5mN6xaAq4RYXwcUpDtiX0lmnr04KgNayi01Hxt23p6CmOOsyA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7mu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:17 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHn9sj038715
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:17 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2047.outbound.protection.outlook.com [104.47.70.47])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcann5w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bGIqcpuX095+4MlrDuCe3SkTPkEYm3CTW8JR47v8PET+rOwVg/UIuEzRA0UbgBkeUSeOGLNdVl9T5EYjcxmAKPBnwruDkOC5hJcId2+of+nfpNcMO61DJQgi9q2e7bVLFqL6RtkYitA9cVjKgkg6Crny9x0+IY0qTvKRDz5PRyxRDAysnlRjA1mZ+OvEyVOR22UXuKDnrNDFzMXO2dIaMrNeZoEj99ITy0UsIg6kkqS77XPQeB1lZbMVQ2iFsJOqoMMCVxj1TaI3jzlKUQslAjFzaC2bnysOOO0PdvrrOqnwQWC94CU2JFkPNp1msYvp4nDXDWX2RGkQZ1yhTHJYSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ui5li+DJf+2tkANuGJJ6GQMSltrZhafAWxleGXDn0rA=;
 b=guJIaVmTqnXDRd6zkDqESby3i3Gi3T/yfLeGAztI/LbUm+PSTbNY3Svq1PzyfOyIIEgc6To/pWDnPKr72VtHzJhnNezJDBfFCiLu2iQuw2ACEo5dL9yi7E82FF6MFzMkShSRqwB/xz9a3W1YjuW98CdEmxeLOVWmcKf9R2llOiOPkA5sxDk9hq5TRgOx650HDCCJ1cca1q6YcSQZp0YeOVVGUdk04eS2GBi2JxgGyvRMaaBCIuXNa08MvC3HcGjoJv1i+/mpNSrjl22aPVwvOLn137R8iInrj1MXnfZditUY+eRDwd/a2fWTpjkmw1FKL87cXnso59uFybHT30l+Jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ui5li+DJf+2tkANuGJJ6GQMSltrZhafAWxleGXDn0rA=;
 b=xe/l0pYHxgdtPs8jEnfGGCBUuJs89qn7l3O8vrhcg2G1jDMxy1aYIDjYK8gTsFUzTlf8142n1aspg4LpKiSL2grM2s/9n2NXjDD9vrVPJ7kPapRGplJPM3Tb47bRPHOFbyYkQwxgSTI2tTyLy546XwL7uyGWBL6tJA0oA4cZ2xw=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6094.namprd10.prod.outlook.com (2603:10b6:930:39::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.18; Tue, 18 Feb
 2025 18:05:12 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:05:12 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 70/73] kern/partition: Add sanity check after
 grub_strtoul() call
Date: Tue, 18 Feb 2025 19:01:16 +0100
Message-Id: <20250218180119.16617-70-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0002.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::22) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: 60b711cb-c70c-4e91-74b1-08dd5046ca26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?+9lH1nQNKYL1vcfS3BjqZW8ZOm97Wy7CjbkFZUZmJoWjTAj17xIT+ZbcawO7?=
 =?us-ascii?Q?KyZ/EKUxAVl8PeCXAMcJtxdwGIGUsz/wBaTMo8VAODJWcebR95sNGz4dNYiY?=
 =?us-ascii?Q?Zbv+y+o2oC+ER2KVE7GGj4KQcC1dVht3SpJ9l+AevpCS3GDFKue5VlDFhf6P?=
 =?us-ascii?Q?8RIRdu8tX/im0FhGmFnxf8TwLs9NxPA33XLZKslOCTgKHur+dGhiXigCtl+/?=
 =?us-ascii?Q?6Kciy/ESQhGy4Ahy4jtK20OSgF0EJ72mnFR3rWhPp3WZouOzDlwz0FGZHEKE?=
 =?us-ascii?Q?TyxW8uRUPn76P4Pl2W9rjQ7kZA6arSOl1/P8HndurfE8Nfva9joxhIhrrDwN?=
 =?us-ascii?Q?Zww+N06Cwi5QyjQ+uVYXEHUlxa9RSv1HB+UYqQMaLPy/ZRDQPScec/t6DwqX?=
 =?us-ascii?Q?S1D6FzFUuWMUsILu8ptOyvGcuZ251ZM9ay+KqD6yFwxnPEVMCwQQEiz1E314?=
 =?us-ascii?Q?EoVTpl5ui2ew+NZJ5Is1DczCi0cdZwn7/GD4ztV8n7kkM353GHjuvlcRMeuG?=
 =?us-ascii?Q?TXgb1FwKEXGj0wQz9SkBRf5A0uDBHQ36VmSYoUucB+OTBpF9s+lrPjZEdCfV?=
 =?us-ascii?Q?Lei7MnzGofUFLayPzPqTXm0YhGA4otxe5R9MUU1nXoRIFhFAej5W6Qwu1XAo?=
 =?us-ascii?Q?7kWag4bayY2Bc4GE5NH2+ozVAzQKHbAPv9u+sx3TdEFe8jssPurwg1zXM+0A?=
 =?us-ascii?Q?Kj2Oghoaz+aTmjZVPa3JXiTxbw6LIuAKxGAUVTw1ndDh5Q3M2ZN9ifHMxJ7R?=
 =?us-ascii?Q?BA7v/RqnEPA8JYtY1/MsTKxkgfW3uli+epOYnsGRsvUtJg0w22fwmseyBSZv?=
 =?us-ascii?Q?1UHbmmxrIeIkaHKGpFGTXA2JUaVXKupmxilyZbNapOjoy3uO97tkbUdgIqR5?=
 =?us-ascii?Q?kblZSW3VOzKtC7r9QYxEokDNJvfm0bTtyEX7tRsnL5gow1bDgcvKM7fXTa+2?=
 =?us-ascii?Q?Noj3ExU5cvhPJj7HHCJ0vbbbBShEq0SDzQpDLLaYRdjTIdkA/+BOm+OfPJfc?=
 =?us-ascii?Q?q1i7Yi6UdPjJuGZJ86GijQl/jFqIrAjB6apkCvCjk7Gb8G7PtBkoMUFsuG4W?=
 =?us-ascii?Q?wsGNN2AtahRxvjR61DuPCDeJZABsQY3awMPdaBV04ANmiZ8se8pSyo7+9fda?=
 =?us-ascii?Q?aNozeobF8Gv4N1NJPZRAnqIwU8Zde68jxjhWF4lcpdhBJE5mRWvIWETqI2Os?=
 =?us-ascii?Q?TJGFoGKqFeI/a7bBVOv5mmwLKUCfbsHxxrhysnSqh+4Mo6G+mkRTJVxQv6cm?=
 =?us-ascii?Q?/2klofn1QCkYTCZDQ80UiVJEuo+T8+ZZoxYfunU8dZ903EVocXeQjEWL5rmF?=
 =?us-ascii?Q?1fikLAoz1EFoOkw0mQT1etvr/ALw/VwX+hrXb3twg39g9gcUI4Wlr165N/By?=
 =?us-ascii?Q?ww7k5oDxFQ9r6KnB0AecplVbQBv/?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FCfOEn1Y6OFW5w738h+DziInPpBqbkBDykxsPyzUALNENuQwnbB7xAxQ/nqs?=
 =?us-ascii?Q?3NIBrTXKlPG+z6OtI4dsAB4KpJ5In+INeMeITOE5sC0JhguYjn3Ph2iwN7Z8?=
 =?us-ascii?Q?MX+GP8kG8TZnKQqVARgHUencTQHIrrjiScAixVm/M3Z7zAWuImv/IWxijfA7?=
 =?us-ascii?Q?JHpv9Ci6ajE17ygs1istZxWMA0Kqg34FLig2oOihJt/lNMBrtqBJt4DgzmwE?=
 =?us-ascii?Q?Ulnp0mgUsylR8ZcioQ2A6dtlXTKBD+OutfssBrwM1MyEaNto478c8x6PuZ3k?=
 =?us-ascii?Q?k4DJKgAC4mVubGis4K/wpXAaPytdMCFGqf20wQlFXIWuMIhbHBSlPTWkTVhR?=
 =?us-ascii?Q?FKvCxEmDs/HIX9APRd26eLpNjvQBo6a5bLLJS/XzK0IvqVzQqITQF5M41BuC?=
 =?us-ascii?Q?j8mI9nW3az3kcaEtw1G6C0aKasGNM1MRfUKZgrW6bMG+j4bNVsKtNOwQe2Iy?=
 =?us-ascii?Q?TBURR4SPCMxn4VKllRfP+8cIHVjc6k/pQhgDtqWFi+jqvtT+5s+T6OVT/21P?=
 =?us-ascii?Q?jDecMQyKvAE5drubwMkFFKQMpvKWGAlTtSWxuDBiJZnqNyosAVZGK3/JsvSu?=
 =?us-ascii?Q?n2o7eG9b0Wd/g7Y0q88smb2tiQX/OSuTedzTh4DRM1NBGwvxcveR6CzQEPz5?=
 =?us-ascii?Q?Op1/gdU8wya4fbwRpst3Mhw/BpU67I9UYRZ4/IpDX0MlTe0tfXmEYrcEtxIB?=
 =?us-ascii?Q?k3kLSwG25/Q1LdHXAbr5ld9Rn2zJja4PFSRyAq3j4BPqITzQu2kyIu3pS2b3?=
 =?us-ascii?Q?7DqmN+jXX36l20tHi6VdnUaLR+loXi/rmgenjrwWZ4Zyu1aYFvTUm4eYd0aQ?=
 =?us-ascii?Q?79IAzDBf8h3bpJ86iGrm0gd3uN1KtSKTi0RmQD2sEcrTug8U97rv6l+zDjzG?=
 =?us-ascii?Q?2Uos8eeZ7vJ17PKrieAAflRHSgPJO2edsX7tWi1Ijj692tSTdWIylaeRqfLq?=
 =?us-ascii?Q?l+MuJHlcne2VUAlJfKlYgYYtCITOJmkTVrnQ3q3aB1oymAFiS6LkagVQyJSc?=
 =?us-ascii?Q?2wRKXM8Q7UP1ZotwE56TX7Zv0efW55wPRKWKUASs3YW9C25g+VOxbYdecMCB?=
 =?us-ascii?Q?7yR2B4/WlcdpD8lfTPyo1RTOu/8Te9CAENosPcGl0BUHC0O84d1Ms4zkzFux?=
 =?us-ascii?Q?HsitfcUuoQuJkX7zSZzr+sfuAV0E39+G3ysc+gKhVKNJpy/1JNCIQwNe5gfu?=
 =?us-ascii?Q?KQEmt43GnzQcaxqpQuOmW2xKbjsQREce5CQC1uaOr8BvBazskGtrLtUAsBiV?=
 =?us-ascii?Q?k0eqTwoaLqLCBW7UPCvIb7w145L21guzTDLInP+On9Q/ZfXuCknVpxp02oiZ?=
 =?us-ascii?Q?yfk+x2G9rfaFXOBol1NK+Laoik9PrWW7tSxs+4asNTXh41F81upXWvw2Ni5J?=
 =?us-ascii?Q?HWBgpM9X249S+mDvCwPEVB4tUYmBt8mdqloudHOetMVUdU3gehLF9PBbZlGU?=
 =?us-ascii?Q?CqRU408ss7spWg3NzD5UxnWOvKDGna1KYo34ov2vzQ/twnqbJ/q01u0BIr7R?=
 =?us-ascii?Q?1WTgb5OhJ6B354HhbwFEPdDng0c1Sq7QHOponrhVolOk8XmdwBXqzwyawbNE?=
 =?us-ascii?Q?rgV8qQN+JQjXQqBaSSzQEc7qY3kOHFvjG5p+VXh5fg5MuSLg7sVwbddbtkC3?=
 =?us-ascii?Q?qA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: lukvYMPkQKJqqvBoK88njFxU+PefFvbNL+gS4IHyUatcD+aJn8irlmfTavf4EF+Ul24dWN3bSU1eA4IdShu11lV90Z5IMoWqZgYsEVlQUuhNcnMqUINK5pRgQbdFZtSsO7lxO+QGEU4g4O0K/3BTRixN3w68hmURro0Bpbh0t2HarDTse6C5mu1UoiBKAr3JnBUFJ+6MVYkwXylIt0FgRx9AdUW1pQXtmAfp0MZw/Bn2VKK3K6sPUFCqEZltekLhDtm5oxAUbh8nCzZ/POihua2TKfu+d2hnSzWu0biMMutlOZ6sWCd+zyWSQXucPEX/KmIqiHwrr8ybh4pXLvl3fdw3F9vemwiF8jpm6oBVb57Wm8XNa2ASyV4MvCKhU2YN5BYKLA8ZS4UZX4Jk/G6GQqH/8VBafZLOPah8GC/8gzm9IT/upe51Tr6OAfB+7S43IwkJaxRt9UWor9TqpdAvqb7bGGVzfo0uRrTqzGCc99YRMUUle2v12gmX5DE4uInpr0dFbFcU2bxpkL7PL9g1+VNz74859YSSvoJOINpzhzZnek4Li1NO8OPLmBgbAy/PZEGOgPfwjm7SeaiU7wnqAKoDCfj8dl2zCc98hZHt4C8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60b711cb-c70c-4e91-74b1-08dd5046ca26
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:05:12.6595 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hmw+mrFYNpvzdnrHUEO7BEhOehA2pEHt85qBdX8kxxkQRt6gwVn7k1dfl1MFibjwDmV6DkShjerYQuv9j6BN8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6094
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: t3WSlPyCJvwAPbqb76pZOiV_kNLUDJnN
X-Proofpoint-ORIG-GUID: t3WSlPyCJvwAPbqb76pZOiV_kNLUDJnN
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpUaGUgY3VycmVudCBj
b2RlIGluY29ycmVjdGx5IGFzc3VtZXMgdGhhdCBib3RoIHRoZSBpbnB1dCBhbmQgdGhlIHZhbHVl
cwpyZXR1cm5lZCBieSBncnViX3N0cnRvdWwoKSBhcmUgYWx3YXlzIHZhbGlkIHdoaWNoIGNhbiBs
ZWFkIHRvIHBvdGVudGlhbAplcnJvcnMuIFRoaXMgZml4IGVuc3VyZXMgcHJvcGVyIHZhbGlkYXRp
b24gdG8gcHJldmVudCBhbnkgdW5pbnRlbmRlZCBpc3N1ZXMuCgpGaXhlczogQ0lEIDQ3Mzg0MwoK
U2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+ClJldmll
d2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWIt
Y29yZS9rZXJuL3BhcnRpdGlvbi5jIHwgMTIgKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwg
MTAgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
a2Vybi9wYXJ0aXRpb24uYyBiL2dydWItY29yZS9rZXJuL3BhcnRpdGlvbi5jCmluZGV4IDcwNDUx
MmEyMC4uYzZhNTc4Y2Y0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9wYXJ0aXRpb24uYwor
KysgYi9ncnViLWNvcmUva2Vybi9wYXJ0aXRpb24uYwpAQCAtMTI1LDE0ICsxMjUsMjIgQEAgZ3J1
Yl9wYXJ0aXRpb25fcHJvYmUgKHN0cnVjdCBncnViX2Rpc2sgKmRpc2ssIGNvbnN0IGNoYXIgKnN0
cikKICAgZm9yIChwdHIgPSBzdHI7ICpwdHI7KQogICAgIHsKICAgICAgIGdydWJfcGFydGl0aW9u
X21hcF90IHBhcnRtYXA7Ci0gICAgICBpbnQgbnVtOworICAgICAgdW5zaWduZWQgbG9uZyBudW07
CiAgICAgICBjb25zdCBjaGFyICpwYXJ0bmFtZSwgKnBhcnRuYW1lX2VuZDsKIAogICAgICAgcGFy
dG5hbWUgPSBwdHI7CiAgICAgICB3aGlsZSAoKnB0ciAmJiBncnViX2lzYWxwaGEgKCpwdHIpKQog
CXB0cisrOwogICAgICAgcGFydG5hbWVfZW5kID0gcHRyOwotICAgICAgbnVtID0gZ3J1Yl9zdHJ0
b3VsIChwdHIsICZwdHIsIDApIC0gMTsKKworICAgICAgbnVtID0gZ3J1Yl9zdHJ0b3VsIChwdHIs
ICZwdHIsIDApOworICAgICAgaWYgKCpwdHIgIT0gJ1wwJyB8fCBudW0gPT0gMCB8fCBudW0gPiBH
UlVCX0lOVF9NQVgpCisJeworCSAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX05VTUJFUiwgTl8o
ImludmFsaWQgcGFydGl0aW9uIG51bWJlciIpKTsKKwkgIHJldHVybiAwOworCX0KKworICAgICAg
bnVtIC09IDE7CiAKICAgICAgIGN1cnBhcnQgPSAwOwogICAgICAgLyogVXNlIHRoZSBmaXJzdCBw
YXJ0aXRpb24gbWFwIHR5cGUgZm91bmQuICAqLwotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
