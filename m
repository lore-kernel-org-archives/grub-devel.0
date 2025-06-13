Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41734C71136
	for <grub-devel@archiver.kernel.org>; Fri, 13 Jun 2025 14:38:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uQ5Xm-0004Qp-7u; Fri, 13 Jun 2025 10:38:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uQ5Xk-0004Qg-Bw
 for grub-devel@gnu.org; Fri, 13 Jun 2025 10:38:08 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uQ5Xi-0005gw-6R
 for grub-devel@gnu.org; Fri, 13 Jun 2025 10:38:07 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55DCtebZ023736
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 14:38:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=j+byJfrwi8nfERb7nm
 O0+K7kcAvmuRqyv2cbA6vPtnA=; b=p/vJYowNRTujEo6t/HwO1Qvz6Lo/8kw2q/
 /vq8H+el7i/RANh0QV1rajSv/8GJWGktP7uDT1DBs/zB9VjUgJuzouhtA52yTOfy
 4aZQ29pRgX7aWtog9ZdOvbagOI3ySnR/MUmVousTB7byB7zMKHAG3lpF7Oh18qZj
 9IpKjEbQY0Yzv2dyzjmB5vDssUto67HmYvIkfLUmJW6exg8SjG6FpV5SbqSwLca5
 qIPN33GVGTUG6Dqht64YCkXwjFbiab3R86TbBO+aav/zxDfcSO3zz+VH2Y4KKOMb
 8dhnGbI7+pfpNaoe3IubQGycuzeVJTptzNijKbBVqPQ/maAds/BA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 474dadbjmv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 14:38:01 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55DE8tkk031827
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 14:38:01 GMT
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013041.outbound.protection.outlook.com
 [40.107.201.41])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 474bvcyyep-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 14:38:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=El/4az8h3kmNBfyZVOvSsEcnQeLjorH2yzk73LUwt0tF+sRnucB3epcN+yclGfIdcRYvwIqA3AJCMigVPYHhdjH4MZ/lFs4a+k9g+3mwss3uxpchmayLsim+dxhbQVP11wK2/nhAarT1IebLs4aRq1BPIK8nWYk9wsznE8m4HJWshMnq7ixqjpqH3xpWqmXGAAhNCAC5d4XmzfNReMyFTV9IF421zEd2bsS47v108FBTLXHPLviYzpwdt4W3CXH4Dy9PpC1XPYQKBtBI3mwpbv7kePJmHN1JoXZEUOX/hvfq2rbNfCjFbksGdUveQevwVpFF8WzUtJudTwlqU+q9GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j+byJfrwi8nfERb7nmO0+K7kcAvmuRqyv2cbA6vPtnA=;
 b=LvlxeLG8/kqi9ckLh8P21rz2IGqM9+bqLA1J9myNf+xD1+VdxL8e89D8NfcChz3bIONz3SKfz5zfgG5V643KBUt0Ydhlz5vaxQQM6QtaNotzaeNyDyruMLnnA9IqRag693RYb3AMJ43R/HF/uyzGgXyzZHNxHWDBixzE2MC2KHCDewQedSk/3El4qX+MBl1zUv3/uVX7SEbOhOI6HR9iW2CBUwS3HNGdOr4PGR1FW2UjTh/Joc4GgiiXN00TPYZBduDWVeX/hqQfgP04uvmt/uKmynWluAeV5Eeqig14MZ3OnSBXC6ff43W4vR3grJM34CncUrvzZWNApQGeSQ5KPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j+byJfrwi8nfERb7nmO0+K7kcAvmuRqyv2cbA6vPtnA=;
 b=afRT0XHQPdOg2XA4U2tIDse+Xb5GpE/phjLRlp5Oqhiqs/ZbfQ8tQ2KgdYvIAkxER2yfS1EMq+1sQ9aJ1mmBEaQNOPGKQbFo8jFJNZoBuPxfooE3r68uLLY775v1Mc6cBdCcsfTNuA3sNBNs0mriA3LmfkuKkwQ0iaFjveRt5fQ=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CY8PR10MB6753.namprd10.prod.outlook.com (2603:10b6:930:94::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8835.25; Fri, 13 Jun
 2025 14:37:58 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.8835.018; Fri, 13 Jun 2025
 14:37:58 +0000
Date: Fri, 13 Jun 2025 16:37:52 +0200
To: Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH v2] lib/LzmaEnc: Validate 'len' before subtracting
Message-ID: <aEw3wGdHRfPHViQK@tomti.i.net-space.pl>
References: <20250612000358.3720029-1-lidong.chen@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250612000358.3720029-1-lidong.chen@oracle.com>
X-ClientProxiedBy: WA2P291CA0004.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::8) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CY8PR10MB6753:EE_
X-MS-Office365-Filtering-Correlation-Id: b1f8b172-0c21-4671-cb37-08ddaa87e44f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?hvVTCI3XL3H2CvQwICbdgKj853PQmx+5fBn/lMckl09WbvLLhPHvOMKwZdKr?=
 =?us-ascii?Q?b77Og4wTbuzt6REnxXNcEnF7A4vubN4I4OLVWMaP+VvMKZh+Cw3SiXEfm2LY?=
 =?us-ascii?Q?CRa+uxm1Bp7LLyMJJCqJXYVLw9mZXBqxGoe9OfaoZRjhscU1Y9lX6k+vtTXl?=
 =?us-ascii?Q?wagmKZUYCZkE5AwWkmk1VLvA/jJjoeGRWF5wMK6zzBRiKRm/vXV2SQooKn1M?=
 =?us-ascii?Q?ObDBcIzq684WSYrS22VpoTZYfhrKMUZv2PhvTaTcFDM/fSiDzbeyUayYp6yC?=
 =?us-ascii?Q?3whWHkDtsUtnlVhYP98xrya5ti/F99kpyXwdf+DLaIRG2RT3kw1QvvfY8nrR?=
 =?us-ascii?Q?wzsYNHzhtLOp3p3GdZ7d7Vhl90x9N/JjLKV27F6VmEkiRzNr2kUtjXZMaD31?=
 =?us-ascii?Q?x3LHOW1ILZnU4FW9Y4DHnb2Kd2YDHwMqx7WLdFcUmXBI6kWapiVZZVcKSkKs?=
 =?us-ascii?Q?Egwt3up/lV3VZK07rdVF21XwJk0V7A+og40HL/5hbokegZULvsV3WO2zb4Zu?=
 =?us-ascii?Q?I0WyHok5JocqIMwa4pdADgMaljlDPUAP7H2OQ0u/88cD6FKaHpiaWdpd7Lsg?=
 =?us-ascii?Q?HKAKYtv8LcXo8GduZ2csl201Y5Qjcs2L5ay8p/Nc5/gh+qQcDTGso8PLhp8P?=
 =?us-ascii?Q?anITR5VqYgSCLNj+uhdLQkZppjqdQezDHHNTtuiwHpvnk3nlbxzkCN0cnerx?=
 =?us-ascii?Q?Owwbo/H/2TIm7MAXEL98f9B8MWTZCNpPSuhsJ0KmDWQdrl9WBqrXYtaafb1H?=
 =?us-ascii?Q?VdpU4b++2Qp07qzL7mEsztEx49TGlRCVSb15+OaB79N62TaM4xoYuH6zgcRg?=
 =?us-ascii?Q?50uWVxY4nU4NZ/i3W7YqWz7SATLQjrzNUdv7JmwN7qwLonW4enKUuV8gv2dj?=
 =?us-ascii?Q?5n7/lZfnPAniSsqqUIPT8LO43f6oGAlQC3yaJry9nA+0hHGfpQMYNgJXtgd3?=
 =?us-ascii?Q?mNsPEPbLMqncRHFb5yW6wFUpc65nZYZpRMHimSjD067m6uJXAzmvjfvWOVd0?=
 =?us-ascii?Q?7JNafpI3H4xLlmSGXt+ACB07AKJDE5H1p7sHF6SIRoWs7LFIw4xFkQsC9xpI?=
 =?us-ascii?Q?ksyQp15gDqmjjuW22kgyAkicXqeU6QW05TNHscweCvfOnJoaeKpz/JOkC8fu?=
 =?us-ascii?Q?AF5XR9YfeqM1SakIp3aJOfIaD2qsbZW4E8SpLVc3hIzrGP36GSlV8gJBRISY?=
 =?us-ascii?Q?v6RHbqgUiUq6eq31y81/WNP5qvUze2hxmILdoSDMxyqiclMAImKoVbj+2Cbs?=
 =?us-ascii?Q?hwwgi1UQSCfY2xQPkfjPgqFHwpp54n/ddLuxDDyxx2Ijp7QznPTjVXTuMIUZ?=
 =?us-ascii?Q?zMNX7/4obbxWZfF9L0Zd/wOXRf2eHXwt7Sx4R6XBFkUIH/maoKGt3kBMOqMk?=
 =?us-ascii?Q?5YHd/nDMv25wfYg0WmIMWP4rGzCR7PqDquWX2Py1kZ8CvN6vnQtR9+Swp9cY?=
 =?us-ascii?Q?hBZgNeqUDG4=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hlK/rqERSdpuXWZsvwcbWAEZmoXpCZLVoTgHHxqd1VbFaiFGKPbLKWSGqcEb?=
 =?us-ascii?Q?gvvV8+uz3Gp8NX9xhKIOjliS8qVFMcQsvp6fisM8RbU6NERF7grJ/dmHG+ao?=
 =?us-ascii?Q?Ta1umRHg11bFgIAIv9Wevb0SiZpnul430El8eDljXd4V3yfEyuvvSpHF5IBi?=
 =?us-ascii?Q?EAzdI4VIrAgaeuigvBhGb0xa26YtvpZBZdMtnx6n+N1a4qNX0WW9s/eY3wb1?=
 =?us-ascii?Q?49Z4MnISGzRusjJI7bacjO5bBUkIjEkJJEXo0h2R/Ox42nlsOCis2MkPYlO7?=
 =?us-ascii?Q?4/COMgx9h2PZp0VtXtbyrsUYKjt7VQQshRerlhP3YYvkpuXThPqIq3u/2Kx4?=
 =?us-ascii?Q?Ule7I2csNxBalyWYyyyCrgdTzYuc8p86NKEd4rGJfuOZeKGD0Z11twk9rgnU?=
 =?us-ascii?Q?bzceCOjHs4KoVx2H/nuWWQygyP+Fomt8IJYdapvJOlCfkde4W9kK7mimzy5P?=
 =?us-ascii?Q?rpxxohIHZKoSy3qb8oVjFSJydGyFiJtOphFI2rV4a67a+cGMhRgNuljUjMyX?=
 =?us-ascii?Q?+ZK7f2PmNyC2IlTbtwQzyaRalBT8+Rz+wAC0kaQeM1Gve3KgCUtYtcjGy5CZ?=
 =?us-ascii?Q?/jPDK+ZmDyeAj9BdMdBUWMS/1zgz4MiGgqxhUPJ4tKV4F5U3sBjoV/87Ez/Y?=
 =?us-ascii?Q?ZWiM7BpseLZhMRX2lx06tUri8ryzaa1VeIa7/1mjsniVlXZ+812Ex/hkjlXl?=
 =?us-ascii?Q?xHz9ucIPB3uaTgDPrhamzOi+ZeB9JzJ836TpLlOwsGkmU9mQzOu4APsma+hH?=
 =?us-ascii?Q?F3XlpUO9fVG5YuGLP0qneKtobuai6LtzIRZzUub7FeUgquC91q4DHADdyTNK?=
 =?us-ascii?Q?ax5VhWFiIzjgNhxjl1Pxrg+liJx9ueH8HO3msM7a6dfb55GXhFVbh6a7nzrd?=
 =?us-ascii?Q?aABUpotPYcwG3aIYv4PjXSMwlzeCrJy6YplbCHwfqiAE3KdrEI7Tr6oPWjNN?=
 =?us-ascii?Q?Bs3Z7pVDgLoOekXUvBuwP8ZG4soTHCEtc6reGeSIXfBbXK+R1hDMLYgtUFhd?=
 =?us-ascii?Q?k2Vl4By3N1tJcJlsZqDsUZo8uHScrwhENCI7M3hN1159viH5fDAhe5KqyV73?=
 =?us-ascii?Q?5onqu0qPTvM644bUvG+koj5lWIdZbs6kuuAcK6Jy+g6uzzBDRJvBnVc4/huY?=
 =?us-ascii?Q?zL805D0i/nmiPTKE+Utq3en1VSOTazZUE415TgWs52UyUybE13aUfPz5O0D3?=
 =?us-ascii?Q?nvnQbxU9PR+W/GzziicvNpKlmXwJEgZcY1hN5l7Wy+IgEoEQSgqy7d0w/ZUF?=
 =?us-ascii?Q?UQDwUWuPEIH/5e6Tdfubydt+1Vv0wjRRZtHCNaUK2XGfmK7x44C0bQhRA50k?=
 =?us-ascii?Q?kdrvyrlHRGrW/Fw0j3PyOYGlnzT6HQI3vNoQUI1psKf1JYXjH6F4GKeWEZAw?=
 =?us-ascii?Q?ruL/mSv1j6/qyUl4f7QOk2FzCnjY5/VTVFI6kOQSAw6nsm2QiKp5wrBGkK+V?=
 =?us-ascii?Q?N7ra+Y62zqJ1GJ6QlzeheRKteBJMz0BRr/1REof51MYhtLhf3yb2fs5TpnfT?=
 =?us-ascii?Q?BdcPnEfNrPa2eT8i1St718ngBiodN1eiRz+0rq8ysFZfEbo72ktWGOn0gz/U?=
 =?us-ascii?Q?6CJF9e5CDAkPZ8Rz5EhDTKEJTdMgxibIjk46FA+s?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Bl1gu0fH5aK0kvF1BujU9yuhggSFT6lZHiN48rcZzrjWUJiuQCPAKCVX7DH+87gkR90VkjY5/5vZTmv0XCUHTmt37edbkskhzREGxwkd5rP2c9aFLxDv2CkFd2vudxADmQxtRemZluMEJ5HuIxcXw0YS5tohtfv3FPrDowppJKhdItXkEjrvNcamY8jtYy3MU7xcIxijmX8pO6kZcJ6q26B+/EvG7Dw2p8a87M0h0ytx0L5KXcXKoJPtzla3rGA7MM4TOg2CQTvIsJ7zunoLTJws84kw13CFH1P5+ZtJzdZl3sPq1JnYrPIzSDye2cW1ByiwRTb3ot/xYPUp2OnUJEL1rRzabZOpU7iMa+Jk2vZapbxMg2qd2CB3JmcrNSHiBeuXgIk3s6BDwYAs9SbllXB2qE40SqoD3XX08/9QaTXiV7dIzZKmgt33yoNF66AoBFXQVLRZYgUERTJNyE2wQjRNWXQen10m3mpoO+KvcsveBWCEaNAbgUhB2+XfD3iLS1F6sHbeR6Y/ILLQJBi+Uxk1K9FF1D+oXzS9ial3mCZWUcGE+5cfvmCX5xDjYnaqDi8qtW4pejRvwg8HfZ/ibJla8pEKGntpCNgac5i3rT0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b1f8b172-0c21-4671-cb37-08ddaa87e44f
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Jun 2025 14:37:58.6315 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OTo3/9DYn7kDj8PaOf8im7ttOIxKMU1Bgvk6h3X/7h16p449iJ8u4zZGL1FOl8tzJ+fwrfD6OBpsrMNCtltP4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6753
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-13_01,2025-06-12_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 suspectscore=0
 phishscore=0 malwarescore=0 mlxlogscore=999 spamscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506130106
X-Proofpoint-ORIG-GUID: uoOKd7LEVsWzFrKkl7EiVZHQ4Uz0jL7i
X-Authority-Analysis: v=2.4 cv=EJwG00ZC c=1 sm=1 tr=0 ts=684c37c9 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=NUYze5ainLXLnvJ75V4A:9
 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEzMDEwNiBTYWx0ZWRfX99TnY9qyK9uZ
 La7TmJ43F3J3QAD/5UYW9XzboiUM+JJcanSDob+7RKQfxbunoODOWtD5V3s3eZnx+2PHud0nlcJ
 Is9Lp2WsEN0fhqzY81sw5kpuXtREHbtjdM2ZPXoWsezHmMGNhacfIehXclzntv0OiTwv4TP4w4E
 Tn9+yJgTDgIrXS8LACiT4rKoiiVEd6IHKSU5O4MnBLfw1tiR/zrwzkABUTa4hDZchz248oZ6RM5
 NzjihLuc+dcniHpRh5Cnoh9GmnIg9xlBMzkRDtmLI2gMRtqfBZQHMk32TJx0CmVpY1A8qSpoU75
 3TOaeQzCp6SA5YfipBCMxkTWpp07accmEbiBiXL/rsBmXPwVSaNlj0r0S40CPBhsdb4K0YPtT6L
 D9GMXDQYhKdeSjw1rVWxldYQx/gyumQgcHp9tjmwp9cxfXddaBHEZV/oCBV5qeDB0o/McU31
X-Proofpoint-GUID: uoOKd7LEVsWzFrKkl7EiVZHQ4Uz0jL7i
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBKdW4gMTIsIDIwMjUgYXQgMTI6MDM6NThBTSArMDAwMCwgTGlkb25nIENoZW4gd3Jv
dGU6Cj4gSW4gTHptYUVuY19Db2RlT25lQmxvY2soKSwgYm90aCBHZXRPcHRpbXVtRmFzdCgpIGFu
ZCBHZXRPcHRpbXVtKCkKPiByZXR1cm5zIGEgdmFsdWUgb2YgZ3JlYXRlciBvciBlcXVhbCB0byAx
LCB3aGljaCBpcyBhc3NpZ25lZCB0bwo+ICdsZW4nLiBCdXQgc2luY2UgTFpNQV9NQVRDSF9MRU5f
TUlOID09IDIsICdsZW4nIHNob3VsZCBiZSB2YWxpZGF0ZWQKPiBiZWZvcmUgcGVyZm9ybWluZyAi
bGVuIC0gTFpNQV9NQVRDSF9MRU5fTUlOIiB0byBhdm9pZCB1bmRlcmZsb3cKPiB3aGVuICdsZW4n
IGVxdWFscyB0byAxLgo+Cj4gRml4ZWQ6IENJRCA1MTUwOAo+Cj4gU2lnbmVkLW9mZi1ieTogTGlk
b25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
