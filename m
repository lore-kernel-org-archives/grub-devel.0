Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46A3CCCF9E0
	for <grub-devel@archiver.kernel.org>; Tue, 28 Oct 2025 16:54:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDmxJ-00066E-Df; Tue, 28 Oct 2025 12:53:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDmxF-000625-3D
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:53:54 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDmx8-0006mA-SF
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:53:52 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59SBDdro015530;
 Tue, 28 Oct 2025 16:53:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2025-04-25; bh=mmt7M9iubN9DwZ6rGoEIGo8Y/AB/MH0ZgMwnMIJl8E8=; b=
 NvI8Y3LNevopkuknJ4uctjsMAwn0p5tVJC90b67lUrEuhaYh5XYxR1P326lqhw8C
 HQr59PVyKLaS0Civz9h5FBfDU6alyBxCNMc10O1ad+k+vEq/vgqA/r8FGtrzNwyE
 8AGItf/fKKh2MVF17ulpkxzhWdWjzYzODr9tcOJoTaVbpHhR55/dU4qQwqdwvMBj
 Joo34SRMrBDWwvS+Kw3r1QewlGkwKspz200nluBnkbPJAi6BMy2AmoAUvakHmPFR
 CDTly7MeSwViK6JEiz9/SkQCshcnSs33kewPF5ieVCJFa3F6oJZZaqUKQ8vlh5HB
 yqQxpwi9mzuslYN4R6rfJg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4a0n4yps8t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 28 Oct 2025 16:53:40 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59SGHouU016883; Tue, 28 Oct 2025 16:53:39 GMT
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11010056.outbound.protection.outlook.com [52.101.56.56])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4a0n08eykm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 28 Oct 2025 16:53:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CwEbFF1lg0HA3olyTWl4jtPWMFq28Qy7E/cEfZ8S7AT+KajDHRBzb3beB0cTHpMckVyaYHawKlIcGNtW5mkc/BEsApLjHWrBVEPz6SK4BXFJMwdoyoXTZ7wISnaihb3cCrP26uNr1D2HPOruB7iI0P+5OKgj1CBWBVZ6hyQuZzHBWl38BLowPXnQHrpfLy+Szwp9BJbSGks4AOprgk7Lb4EKRGD2JzMNsUrsxxereYzxmJonsdS0HLhUDS97zoIqpCFP/cOx7LBlMHoKgrnaWtb8KWZpnMsbF+3YcW6GRJsnrTCyiNERuMm8Kg/zIQr++lHgQ6BMSA7idzasbMO7/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mmt7M9iubN9DwZ6rGoEIGo8Y/AB/MH0ZgMwnMIJl8E8=;
 b=XXQnMSusoeZLf9AFfInhat69JKHlezQFhH9U7eObB7gVOM4vqAeTW7dZocSJZYjFnovxJDKScBMw35vB/d7J1mUQ5WcK04joZc5INHn57wUHN41JzSx758ZGna5UOQ+sEWSh0RdodlA1K0N0P5P4ajf2SU2voMhUpRDvmi32SWzeTrC2pEHWSQC0dne7KgdrSJg4YyuUnhUU7UqEFqjo7FzsVIAIkNzG3PlCDdcUbe9yS42XLGaByAVlHpNlxW9WI+HUiUxd1jDOw/BeyxUXD7P7yoXKbP/l0idy6h/gXksVgbPWdIN/Vrj4p1xH8wYrmYRx7wtDvmM2XXG4padOGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mmt7M9iubN9DwZ6rGoEIGo8Y/AB/MH0ZgMwnMIJl8E8=;
 b=GvCFMGdnDKP3tDZd82+vZpWLl0KvFt1s+fwahGTcLhalyA9GTvOPuIwDrZG5y4IpHDWgwv80rcIVuBwpNJ0ZGa/5VjOVjN9AagpE0+iJyby7ooBPXSdIUhNg28dr6jko2v8CO/xhtTkYzo7Un1rRsdNjieRu9pFCLvbX8YH8noA=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by BY5PR10MB4339.namprd10.prod.outlook.com (2603:10b6:a03:20a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9275.12; Tue, 28 Oct
 2025 16:53:35 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9253.018; Tue, 28 Oct 2025
 16:53:35 +0000
Date: Tue, 28 Oct 2025 17:53:31 +0100
To: grub-devel@gnu.org, coordinator@translationproject.org
Subject: GRUB 2.14~rc1 released
Message-ID: <aQD1C+8SxgZyVqHF@tomti.i.net-space.pl>
Content-Disposition: inline
X-ClientProxiedBy: BE1P281CA0452.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7f::8) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|BY5PR10MB4339:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e4c1a1c-4cc2-4fc0-069f-08de16428902
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?G8jHRwwnFVhE3ZYgc5cDYwDYbV89DRTTrjOdWe0Us1+sQEXYHTCGQOhmICOx?=
 =?us-ascii?Q?MnE5hHvK9thoxD5SK4zqkHPX5cFI5CNYf9Pwhs1FEXfPQrzunTieNZzh4lPD?=
 =?us-ascii?Q?WKNeinEJW498QA3cSsxyd6Rw1h1qopcMoiSAsGUTF4R7p7IGKhebdwl9GjnJ?=
 =?us-ascii?Q?HWRu/aGy85S1q96sUv2j41Xb3Z2ZKqW+5WMr7L92HC4JczSdaP8iFIxCZb7m?=
 =?us-ascii?Q?GR1QEhhrvjqFYUQv8KdfuKxpIWkin04dl03hg0J0v34ogpMb1fI6lsrsxIfr?=
 =?us-ascii?Q?s8JquUV5Ugq0MD8sTWOxAXK1ksKOmdzSe9aKD1ho1jZISVAPoCHntGm5Uugd?=
 =?us-ascii?Q?pamCTK9GX8OQmdSAr2Pz91lL5mt+/PRbcQDq6nk0rN5g6rfZFtJwDzcQ9JLz?=
 =?us-ascii?Q?wCVjLu9VFaBY3xcQXKycoCDQ9XoH6lmnrZCWHBPxZOZKSGydjegGvpeV1lYB?=
 =?us-ascii?Q?RIeZw2Sa2FqFkGudnZn2jDcDX8OgdBpWEmgiIVm+NDVb/ANnMb1WKhFOhZ3J?=
 =?us-ascii?Q?jVK7sjdP3bAa5jBNrK+CtxTriwTUAMXZzrtlVKFZQ7oz3EhBRGQlM/VBsOU4?=
 =?us-ascii?Q?d7ZKvZB+JvIsi33A1tbV30lVFsHSUF7//dtsOWkwtwMC92QcjGA7Mp0SrNle?=
 =?us-ascii?Q?mZqz57whbZ4akHA2r6CgHmZL07/f3Rrwr3bRaFY4gbfuqxS+4YCIoUJd+DqD?=
 =?us-ascii?Q?ep+MG7bsihQVBtPaKWwN+t7z7FKGI2YXnuJt1zoJ7vaRdlDoBJD4ZCXxC3Pd?=
 =?us-ascii?Q?T4dZBxAvuyHHV7RshUy2eFeEqiBSV9A6T2KKzON2I+JC0HMjCHX0fSj5osRb?=
 =?us-ascii?Q?TTNGPoQlBtBFUABAcHdy8YfhmaxvF8aPtw55KLiN99tuz0MjD7d8xPEo/uMm?=
 =?us-ascii?Q?As4d6CqVRPAlC8eM9yybNuchZiJ2UrTiyPWXUDJDmz9z3hHHK4EUBLPJe+7n?=
 =?us-ascii?Q?qLnrYdjoGIpTl6ACJa/Y0CYwoBnyH06rqvp2YLypzjrb8Ujav0E4dKqnTxmO?=
 =?us-ascii?Q?Fmm7vnnL2k2RUJuQpx+XVBms90Hfli9ao0wWT8bUjgIEcgOAy+95OGTEw/UF?=
 =?us-ascii?Q?W7hVVS94L3nDWMHZFEdWQPFPUVlE8dO84De4OfMYpUKTNAEXgle3C3qoKgXt?=
 =?us-ascii?Q?gi25onjzYP5nNox4cxjNSOcffuT4GnFuI/XXDJX7Awn/FeKhm1BcBiega5ex?=
 =?us-ascii?Q?DisMPuu/bUBETGYD22auVmS8L4/WhSJRbNxlR9/gT1ZhyCGryX7XyzKD3YkQ?=
 =?us-ascii?Q?1hQSSIDc4UWAYOoIsI+RxRo2uzI/N3RR1wZXYYvSX5QMj4h0mXEccRb5Q5UA?=
 =?us-ascii?Q?40FK6cLNTxMj8GsOlg+HJ/1ddfeEtkAokbUfUMfavWF574SM/a/5gRqUmpPN?=
 =?us-ascii?Q?P6BwCyYvehwx4fB8TY2QjZY8otQCwOIE1SWkGHqdisGYjKBPfg=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?APjn/BNQ4syJ1h5ankvcnbrryGXxNkoa1QCbBMjIjpHkE/1hVm9CZ8ThsNV8?=
 =?us-ascii?Q?OwzZgmdXcUPOjSiyJ9me7XdY6xxht1IZFaYUUUI8bRlrDpENtO4cIHSLXUOj?=
 =?us-ascii?Q?sG6Dy2XqTQ+1Gfn2rOQL0l4lIC3T9PxsJ+O/TnGLtz9pKOIq1f3MIA8B2lah?=
 =?us-ascii?Q?Ug4TkF7H6Hbte5nr7m5dR+yGYwXUBFcrnrbc8C0UYhxsX6xdqA40bGfcO9mE?=
 =?us-ascii?Q?on9AT/MvtgiLOCqrZd1P9rnUzFnr0dOLizyIguRTeJaFGLF4Tuq9sj7KGhhm?=
 =?us-ascii?Q?KVR3E8bEUXJS040OtXXoBv8p3XUYQaeRz3cYW9qzfgYvLgbPSLmtCFg7/jJG?=
 =?us-ascii?Q?FJM7MclrjTAJPf7tB1hWBJlv7cpEtudscblkZCAYYmfxxkt4Rm+hzHUvm5yJ?=
 =?us-ascii?Q?UAOYXgtzfGEGGGZSlwy9tV8qeRrngHrF5qUKY9Av/ielImRUrbqS1LemsGya?=
 =?us-ascii?Q?992bdIfSe6dK0yJNtaBJyh2QGm2zk3GsyurLV5lxCCqPl0ack08JwdTNIrSu?=
 =?us-ascii?Q?TE5rvTUTnRUZFCePFDZ0OLNuVVvHL3Si4tnyLzpRtz2Mn/sNPPmTv34S+2Tu?=
 =?us-ascii?Q?qsvxJ9ajQM5YkDbuXPYH+1hVGjlcbhnygpV8uvbkiktwW+ZL8NS7yKFCbqwK?=
 =?us-ascii?Q?BCxfo5K5UIen+uu8hj8PlBr+iv8lO3Wa+bdoWMuVCIk+5joIlpzS92/BtrOm?=
 =?us-ascii?Q?TduyLUPKoqqrmZmTJZkMICF/knZbgyMxBQccDYvLFhcZmnXM62iRtPI5Wy85?=
 =?us-ascii?Q?Q/6MSpB3GEfZd4jk8YqSoLm5AYbHCMv4IemigM81xHnNjplaztPQDIsqksvh?=
 =?us-ascii?Q?+DmtKXUrI8KhCbHe+9Lwe14+RLE81Km+JD/T2nB3V55xAxC/qp5UYuimIYsL?=
 =?us-ascii?Q?hQl/NYcSJIJhF2hoVfeLakhO+ShpqqOvDcrzjQsIb9fhJsi4XzjIaZO5kckH?=
 =?us-ascii?Q?p7unA4uB0lczDH9YspxIzMfvcfw80xvCx13vPLcfvMNsVPkuhvT7RWXYqnfC?=
 =?us-ascii?Q?4Fx+1GbP+cpIot45ka/Oq7mmKwH3hAdJGovyoHf5neUW+Ee187JYj6wapN5e?=
 =?us-ascii?Q?vuD9guazDotKmF/1+couipxdiBi24OH1ATXuSa6XQb1gK+N10DT6Muk7+RW/?=
 =?us-ascii?Q?5zSw6LqMIx4Uc8kWTX7d76GvBsjnfE2lgy6J7JE8lkW5DJEdaVeNWIo1Ik0r?=
 =?us-ascii?Q?L410cL+5Bqu60Xc2WIIU3EF4njjnnkNjvRwf5BnOv+KBIfDxQQIXX1p7eeLj?=
 =?us-ascii?Q?0bqqt4Volnd/R+JvF5C70Wt3RxG3gaUgo+/mivx3QWmqB/Xq/wNTWEGUbuBV?=
 =?us-ascii?Q?Ur99zyIh2AwO1gT22F17A9hbvQ3rzHNdgpikWAqlwFmEegnEIzQTN0FWpzBV?=
 =?us-ascii?Q?JLQ/uLqzydQS3gJzA7T686bdVT42+ajieWXjPIA39Hfuvb3dGTCGeV35bbEs?=
 =?us-ascii?Q?Ey1+rpWwpIanK6Qknflsh4AkDNsaqPV0p4TQtFQ3O1BSiXwBSIg+QlftQmUv?=
 =?us-ascii?Q?TFinYmj3oBWPtnaw/9TQs47Tl+5EMH4NU6UOFw6ludmtv2iCnTl3hpRZdFzp?=
 =?us-ascii?Q?6+5Ozvop7k1+BeK1QMRIVm6fY94vh7o1OrBnWtKs?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0BEgL8lWsWwLJfDrlJEMVpTOisi4afrURUwmiVMevnORCWF+b7CZu7EIiCkiBdPt7q0iRgm8m/LhCdMHvwO0XNnaIm1XyCRTWAu5mu+BVgrIzdEONg8aoTTOuRm0A1kkm8S3nW6r7QH7BPAfLO2kYO+Twi6jd2xleOyI04dcgiQkMU2h41gZ8k1hrtN+PFVk6G/dwOzrBGfTAuOP49/9u8xYYLQEcprNYVc+/+yxpC0oyJzZU0NTtBSRc6sYjRzZOvYchvHcb/HsJnPf5z4juS30yp56iIiGNpPZ6gC1+xmZA3QLqBTVDW79/n6LiGvF6Z8HmAtqpqKtq3//U+VndG/9ylIC3qNfUxYAWQvvmcYzGp+geyOxrVBKi63A/LzkV75nP88O+zvCCJcpl1LjkM/OKfqghEJCzwP+na51cZjGPc8NMYlL0g3dsJ4LLzfHYYyS3sho28zAGT5dRYMrE1rpHwM+FHxTRfKPvJ9TpancnCLi0MEBQRf74trxYmUCr0rNDJj50w2sXvXRjc+lBMgKion3dhuo+IFhp5aHjHe6lcywfILHoFKUWf8ydOm0OCaq2KF91n5PhmxV7fNyR0YC17KVO5gHNNdmyfLoDVw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e4c1a1c-4cc2-4fc0-069f-08de16428902
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Oct 2025 16:53:35.7629 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0NmdRYxF1AIKJuPr+kUpbFxEnNyswNLbunIuOGuI9rcTUTYBBmga84pnniwIbgalIO+BdTDAZorFxGVd59BhgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4339
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-28_06,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510280143
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI1MDAxMyBTYWx0ZWRfX1gOQDHWwijtW
 ANdOX9mQoAePnWWL5BkHVGDEkDZqrsLunJxThuhbXQ+ykvrrpDWNR/m1nF0uSxK8D/Wbd3cREPr
 AOO87+oWCqBF9+2WYXRA0lKcdfmpjYKyvN2RxVPYxEfH70+xhI9e4PV3E7vUHPxiqXN4oFu9Rnr
 1tTn8EqXV+eF0DkiiDAdNGLcUFUDzRbGwECGVr2PuiHk1O9uerACD1uwFNVOWUu5gXPkfxFMMGW
 SgaeOLicTl1Nyq647Q8jsAe5uTVIf8dKXx6GWBnq5JkDRsEH6VJ0JMGGFOmRlZvv95QWGP4xRdn
 7PY6w2zD/bLIpSNSGeAxShqpgVwlwi9wCrFnP4IqRfP9nhKfudHam9oSgGYI2VfT+6iS2ecnMOW
 WvKWDpikZFEvmmhXoz769tj53rC5zQ==
X-Authority-Analysis: v=2.4 cv=Z9vh3XRA c=1 sm=1 tr=0 ts=6900f514 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=drudSflblIwB29gc-GUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: 19n9x-Y5mm0NxX4O-ydgvPvrNzoTukMy
X-Proofpoint-GUID: 19n9x-Y5mm0NxX4O-ydgvPvrNzoTukMy
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alexander.burmashev@oracle.com,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgYWxsLAoKVGhlIEdSVUIgbWFpbnRhaW5lcnMgYXJlIHByb3VkIHRvIGFubm91bmNlIHRoZSBH
UlVCIDIuMTR+cmMxIHRoYXQgaGFzIGJlZW4ganVzdCByZWxlYXNlZC4KCldlIHdvdWxkIGxpa2Ug
dG8gdGhhbmsgYWxsIHRoZSBwZW9wbGUgd2hvIGhhdmUgY29udHJpYnV0ZWQgdG8gdGhlIHByb2pl
Y3QuCgpUaGUgdGFyYmFsbCBpcyBhdmFpbGFibGUgYXQgaHR0cHM6Ly9hbHBoYS5nbnUub3JnL2du
dS9ncnViL2dydWItMi4xNH5yYzEudGFyLnh6CmFuZCBpdHMgc2lnbmF0dXJlIGF0IGh0dHBzOi8v
YWxwaGEuZ251Lm9yZy9nbnUvZ3J1Yi9ncnViLTIuMTR+cmMxLnRhci54ei5zaWcKClJlbGVhc2Ug
aXMgc2lnbmVkIHdpdGggdGhlIGZvbGxvd2luZyBmaW5nZXJwcmludDoKICBCRTVDIDIzMjAgOUFD
RCBEQUNFIEIyMEQgIEIwQTIgOEM4MSA4OUYxIDk4OEMgMjE2NgoKSXQncyBhbHNvIGF2YWlsYWJs
ZSBhcyBhIHNpZ25lZCBncnViLTIuMTQtcmMxIHRhZyBpbiBvZmZpY2lhbCBnaXQgcmVwb3NpdG9y
eS4KCklmIHlvdSBkbyBub3QgaGF2ZSB4eiBzdXBwb3J0IGFsdGVybmF0aXZlbHkgeW91IG1heSBj
b25zaWRlciBmaWxlCmh0dHBzOi8vYWxwaGEuZ251Lm9yZy9nbnUvZ3J1Yi9ncnViLTIuMTR+cmMx
LnRhci5neiBhbmQgaXRzIHNpZ25hdHVyZSBhdApodHRwczovL2FscGhhLmdudS5vcmcvZ251L2dy
dWIvZ3J1Yi0yLjE0fnJjMS50YXIuZ3ouc2lnCgpJZiB5b3Ugd2FudCBhIGJpbmFyeSB2ZXJzaW9u
IGZvciBXaW5kb3dzIChpMzg2LXBjLCBpMzg2LWVmaSBhbmQgeDg2XzY0LWVmaQpmbGF2b3JzKSBp
dCBpcyBhdmFpbGFibGUgdW5kZXIgaHR0cHM6Ly9hbHBoYS5nbnUub3JnL2dudS9ncnViL2dydWIt
Mi4xNH5yYzEtZm9yLXdpbmRvd3MuemlwCmFuZCBpdHMgc2lnbmF0dXJlIGF0IGh0dHBzOi8vYWxw
aGEuZ251Lm9yZy9nbnUvZ3J1Yi9ncnViLTIuMTR+cmMxLWZvci13aW5kb3dzLnppcC5zaWcKClBs
ZWFzZSB0ZXN0IHRoaXMgcmVsZWFzZSBjYW5kaWRhdGUuIElmIHdlIGRvIG5vdCBzcG90IG1ham9y
IGlzc3VlcyB3ZSBhcmUgZ29pbmcKdG8gcmVsZWFzZSAyLjE0IGluIGEgbW9udGggb3Igc28uCgpJ
biB0aGUgbWVhbnRpbWUgd2Ugd2lsbCBiZSBsb29raW5nIG1vc3RseSBhdCB0aGUgcGF0Y2hlcyBm
aXhpbmcgdGVzdHMgYW5kCmRvY3VtZW50YXRpb24gcG9zdGVkIG9uIGdydWItZGV2ZWwgdXAgdW50
aWwgbm93LiBJZiB0aW1lIGFsbG93cyB3ZSB3aWxsIGFsc28gYmUKbG9va2luZyBhdCB0aGUgcGF0
Y2hlcyB3aGljaCBpbnRyb2R1Y2VzIG5ldyBpbnRlcmVzdGluZyBmZWF0dXJlcyB3aGljaCBzaG91
bGQgYmUKbWVyZ2VkIGFmdGVyIDIuMTQgb2ZmaWNpYWwgcmVsZWFzZS4KCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
