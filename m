Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F022CCD1BF
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 20:57:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCOr1-0005uc-Ma; Fri, 24 Oct 2025 16:57:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vCOqg-0005nW-Ok
 for grub-devel@gnu.org; Fri, 24 Oct 2025 16:57:25 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vCOqd-00057P-3V
 for grub-devel@gnu.org; Fri, 24 Oct 2025 16:57:21 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59OIO4Ye020172;
 Fri, 24 Oct 2025 20:57:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=LG2VlBdKNuTP843TIv
 dD9VlUrTCNhjYYywCFGN31aOE=; b=EZ65wUX1Hir7y2Ann97MO7w0bX6hpO1WH3
 1aRDxLzDSn9Etd+rGMjvxB4Pn95DSaPsaqY2r1cvjSZPPA02zrJ4gntKrujke+uE
 0vx4iG9h86t/WBn43V9Vw3MdaH/8ceEOz+KqtLiD6kGcVp/ccVENvxBLXfoZxTrA
 Saw63PqJ9Hg7UBbDiRxwm3V3/8/vCbbCx9Qj8yqu30js/CSN02BD2/W8Tk+FQsYu
 2P5aD57jCcRE6ULOUAFMxxyRM9sV88a0KKabDYgHGm3A09FMxT3JiAxQ0mTBAKIo
 kyETxawtKCCKyKUWhttEwiVntKYPe2YH521c43dJGjVD+PGglZCw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49xstynvf6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 20:57:16 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59OJoA21007583; Fri, 24 Oct 2025 20:57:15 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com
 (mail-eastusazon11011051.outbound.protection.outlook.com [52.101.52.51])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49v1bgn7a2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Oct 2025 20:57:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t/c3h0l3C3jpi8wW+vBatihj3gpRs/mL7z9xvX22DSTFVcYKo3d2GkjFPlFl7pOIjIv94ZK5Bru5726rUhaR38wnvK6CGgBdPaCS1DWrk6rXlnzsCkN87TfaOj1kA+EVGNGweIz8qQQ03ythFbc5F/ezuiBryspt6j0UBNMlGH2HxKh0rQ7eYTDQ1NFqOQLHRtSnCfw0l/+SlIkaoYHsO9jI3VZkCT1Y2+kvzfL8LmgxYcJa7G+xQE5M8v8LBKPXS6wghOJf7MgTBJUdEr7aQYIcN6W41UTtZcILuE001kiT6nmatK1mn0hEi7XdxziJmxnU8g6sPNk14oYcJLvExA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LG2VlBdKNuTP843TIvdD9VlUrTCNhjYYywCFGN31aOE=;
 b=BQDtyONxuu9E7mCDtWJuw/7dGjvrrh76yegm7BI9swaZ2soKDIIjli7HfmfPgQDuuUzRAkH2aWymJinRbSOlQNiU8hREHmhkEsC4jbYcSrzGpIwSi/Qdl7gBFgDxp6qC8HY+3RHZk2pLb8bEMqy2Hd80xJuchxhxJEElP3gsRJdrkUp4KYMtLsZ25e38uxSENtv0UN1dHP3x3eR6zexcXjxImVIlDAkCKJmHLD0jKJkQhoz4NSWYpOP1tQKYiG9vQtZ3lr+MZrMicAdGigejFm4aGvR2JPihHhxYAUJjYUM67TYdQK7VyZ2evH5Cyuq+IxeHMZz39FHej5x95EdEDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LG2VlBdKNuTP843TIvdD9VlUrTCNhjYYywCFGN31aOE=;
 b=CGWNtxZ81FV/XiOQhOlpjVY5ToPXLWcebofFKmW94yKXnq29wqmvsZKLWkK1cv/OQIx+4+uONHHYKIoxuqC3/q6SROSw1mByzSeDznf9nL6IZ/naynwVM5TuZC4xAVYjt7JArMYFJrALta0u9jmPfDFLRKprIjmcnLoYXX+/qSo=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CO6PR10MB5556.namprd10.prod.outlook.com (2603:10b6:303:143::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.13; Fri, 24 Oct
 2025 20:57:06 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9253.011; Fri, 24 Oct 2025
 20:57:06 +0000
To: grub-devel@gnu.org
Subject: [PATCH 2/3] lib/xzembed/xz_dec_stream: Replace grub_memcpy() call
 with memcpy()
Date: Fri, 24 Oct 2025 22:56:31 +0200
Message-Id: <20251024205632.15108-3-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20251024205632.15108-1-daniel.kiper@oracle.com>
References: <20251024205632.15108-1-daniel.kiper@oracle.com>
X-ClientProxiedBy: BE1P281CA0213.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:88::18) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CO6PR10MB5556:EE_
X-MS-Office365-Filtering-Correlation-Id: cd3cd7d9-1a81-4875-d713-08de133fe405
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?vQnca0tZSJeKwwl9BUwCMwGQE5BprkVtZoW5CMIX+PyrMySoLjuAkTO9qcIE?=
 =?us-ascii?Q?+V/wUzHIzFybM88hYpDlEgW0NDEUf2Scm8dMesyOQkzAILyigJOC3Dfr/TkD?=
 =?us-ascii?Q?n6P4iIbj9Mt7WlDsUNf9DJqZvPvvF936wqUfbI0d80zLVjNkh9zqRU1nnfoU?=
 =?us-ascii?Q?bbEilrvHfk0r1UwY6VUJnxRmJgKr20SjUhAsSIDEk2Hrcv7ebIu5Cj9+i1Iw?=
 =?us-ascii?Q?Dmr2KwTlZQYuMRMseuaKBW+HvgSwE1kpKVrmnCuVCUcideG5WNAJ3W9QNZBK?=
 =?us-ascii?Q?m4Kzelm9cTk5Qi7DPXZFnLB7OOwbyxzRA4kFHOLhlUxc9Ojh5ZO0bP8rw1Nl?=
 =?us-ascii?Q?74zb31ykg0zPVS0KCrLvs2J/GhrsShf0xl37vYhdYgOTGQXvw8Q1KdYwF79d?=
 =?us-ascii?Q?m4NbeSLwNc+fHb1ie5TjsdEqCq3obStQZ+bC533uAWLRlkFdj05EUEhI7Y2m?=
 =?us-ascii?Q?iKguM8oy42WRI5F7yGWvgZXjA+sCw5BrccxbW98yOEeJ9l77tjZXl0lCy5n4?=
 =?us-ascii?Q?Hab0wUSQHlW8s/sbNBZk0Kpp3AWzYQcfqCuA71JMDYvPAM5+eG1SbqC47CsM?=
 =?us-ascii?Q?fFfxUfJFCNUV4vKQAxp88cYpZ6n/arFtPCqEW9cR/nqHi7V1ZFW+VECd8afF?=
 =?us-ascii?Q?ts7KXmJLjSjrh/qVnieBgxQh02+aCJs0qpfv7tuOcBDfFqCkB5lTc+/QauIA?=
 =?us-ascii?Q?BO3ifHz+Mo7xH81K7zTf8E7MGmF9x5A8PfYmIdTUjHl/+d5pZFxSz9pO47ZB?=
 =?us-ascii?Q?pI71ZIcW2GXBDUBR4gq3F1/9HIO2e8WfsJFTrvEnR07CPO45arJVGylAoOtD?=
 =?us-ascii?Q?s4P9cbN2nvZOm55wPmo/waCsU3iChLJZPxX47sxeC3wVBBqqsSHQ6rB3+f9I?=
 =?us-ascii?Q?n0iF+gqpkN34g4fAwPzvaFQIqdFobEv8Px228g/U1Dwfxl3VHGgiejvGS3aJ?=
 =?us-ascii?Q?ftXM3qSKToaLR9MwEZz7/zNXjre44IK6gUmLLY7gk/z+5Hh9+YqGnHSs0Ujm?=
 =?us-ascii?Q?4f8OJKgsC1VefCrl97hiCCD8gEW+hYuoBbqs1PdzQvqj6hVgxN1UjNCLS1iH?=
 =?us-ascii?Q?ngHunLt8GQPmq1taSdCaQrkrc6TL8Kz268ZWYgvUuVStq9VIYrySFx12j+7/?=
 =?us-ascii?Q?XfcUu/j/jq1rXXaT85G+ikcvpMp8olTpsrZifKeriOOZxiGPWW79sHG8pvB+?=
 =?us-ascii?Q?VeIUzF0K62AxEIR5PW0rpfWOo+1Z3dDvw9yWDcRCPW0ap3Jd/sughl/hQAc/?=
 =?us-ascii?Q?c3cd813oKMV4shI6wk8PhZ+Va7ZY9sFDFFhiZMZyNH4fNlddwNFlFukCn/+8?=
 =?us-ascii?Q?pRnJw5x+lUqaj6/7UOMowQADilFNpNw/LNEgMX5ZZWuwUihNO9Tb+9ueCM1c?=
 =?us-ascii?Q?Iupdh/nDUJJ9/cAH8jddDcCXyc1QVmQA+pDR4rqOJAkYkhWlyhdauPQ5e9pW?=
 =?us-ascii?Q?q+LpAVa7zYJ0Pq+7ZyRNqU/wqq1jwULI?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WLQN1jQ7KN/rHnMEc8EakcG4KDPwZGqcV4P0FAsFUgHwVbCtJ3PtszQuzVa5?=
 =?us-ascii?Q?dKQak7UiIlCMvYj/XwBWlgxyXW5HCnqlFNCV2vI4wPk4qr9gxD0hnNr2dNr5?=
 =?us-ascii?Q?wiQKBHsjwMlpycYbhjyVccyYOiRSQ4r5kP3yJksrn9ES9Ul0innTJ8440qag?=
 =?us-ascii?Q?3wnkD/b4vYckPakKXzvLplTWXOuK9nKKF1hd+4EzV6GGYy1In2D+oa3Q+1TY?=
 =?us-ascii?Q?uOtwcG5P/nRvcayMFeaXaweA2HSBMK0eEqNHy0InNOdAXTfSZpqLiXZ21ktn?=
 =?us-ascii?Q?4OKCyxTdSw02JI2EhluJ4GftYx41XAnPoOiyCd+Ict1iq3JwR3Jf58Fozl/H?=
 =?us-ascii?Q?xx2yj2dJ3BcBJ7W+o92oWCardERpUD2NpnthrkSqQZ8C3lUWY4JFbtTYvkTx?=
 =?us-ascii?Q?O3EwZWNkgsu77UOd7mcDYbbKoQQw5KgBQoGoaETfiCyo+4vm8Mq8Aa43JbFc?=
 =?us-ascii?Q?r1jw1zYjeCwXBcca564ib2pVVne0J8YsxR2wUmuGKnettIkUAEdK8z3TF6GM?=
 =?us-ascii?Q?22w5NxcMCA2S9OGdjrhRHIFBBEc3qso9xjh8x5/zyeQUyHCeiZD0/OFdc4Hi?=
 =?us-ascii?Q?b3dVMDBKEQwe3TTQhyeYJZSL8cZu/xWDzg3c4DsxJcD9ntBzKXw20unheI8p?=
 =?us-ascii?Q?V9hLu7ZMHHQ7FkKVjG6yywzHTAM+WPkuJPx9ALKIY3gNeOUF2CgEWnNutKij?=
 =?us-ascii?Q?fU+9jRD0a71q7vfCnmMDO+AnYLEuApPWR9BZQrhlVNBLw84RwCuMRrB5enl3?=
 =?us-ascii?Q?mDc/qu1Y/3pbB/6wjEPzZ/TvPJ/3bNSkB8NgB0wSOp0eOhsJ2hIYbGkTDC/I?=
 =?us-ascii?Q?I4c3RrFst1n1v4KInobq+C5t2BGJhmxZFI6OHx+XKgbQ9ykYbfmuRUhjR1qS?=
 =?us-ascii?Q?I3F0o6RtiDwRDbUg9IzKLGcuaYlMD4KeJgovih4f26GFQ4xJvagyxLwDwq3o?=
 =?us-ascii?Q?aYUhR26JkegalkDVfuyNwXvRjxUDvE8mSUAehlJHPPLur54pBZaRmC0LfakV?=
 =?us-ascii?Q?hqt7my30WX7Olg5IdqVqKyZyshRRrShGsaPWQJP1J0Zqd+MyddOzIugDxlIj?=
 =?us-ascii?Q?lUaJdqEG/19zw0zGLQmi6FUqrP1HCRRNwmfLbCKJY8NW1jAkn4+Odc08R3Lb?=
 =?us-ascii?Q?osDwHdcQFKzyw1TmJKJCrgHuyvEe/FyeZ0HlDb4/SHIJ7P6LDL5ML9Et9Ujq?=
 =?us-ascii?Q?g5Q3FIdeC443EFkJreR89rQytN1qYCLwQgkPF2mA2kvW6w5RSx1eYSWvtJni?=
 =?us-ascii?Q?NcVuYqvEHI5wMnrCyNReSzcrB4UZu9FdJ74HjI+B26ySbeG2jaxeHss9VPhY?=
 =?us-ascii?Q?K6bpBI5J0m/iv7PC9HpdVBuEIt+ghRXlglWIebL2xk5L23fWm92DWA1PAvUg?=
 =?us-ascii?Q?I5uOsCriaNCsQAbC/eQ2BXz3UBzgZTGs/FMNAOuUTcjYbnvi5THoau60XqET?=
 =?us-ascii?Q?k+ToQAPNDYccZVo+qXC9xWbEYT1nbJWk1HN7L9PMETrv31NH3fy4MgnTyFpU?=
 =?us-ascii?Q?tXwoWzOgpvSphLHHLVXpRtiQb936T/I/L6Mx63IU8sWmybeBRYYtVr2UzeU/?=
 =?us-ascii?Q?0CESHtniRX3uSltw5Vfa23/0gM03AScnNUQbTwaK?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: PWQx6/Y1HvI/IRAPXvJgRVNhK+dZKmJ7XY49aYtHOc2a6pXdgtQ5guRq/L9WzNbaE4gfODzWe1jMeEB3CNvf2kQhoH/ErjK9w9KMKSz7fc1IBB5X92pIxJOC9lNg5cACc4a0+LURnJ7gTLK3urrgrTP0Lg1VLjwD3rnc9dfOxqFnG+U3dGTrLdQ7/rkbk851zfljuIR+lw2KhbYyi/vnHCuKdQx5QfmZlg6lE+bb5HQ4l06ymZJ9gEonJtBnFsnVu1DHHpJzDv+x7DmMRqE5qihr6GwifSiOvkoLcMZ7luKTQG3nsIvkC0wAejvdUd6wd9UbrW6Zdmo037x5F/y46QC6gfCWbzf+W/rnP3P2EZJq0t1MV72DU/w+XxJ5Focr2H8B/z7x24nusvOsXY4uAvkWGzS5xr/PxsEz6KIdzQMkJlYGIZQM9ZpOeydtUNBIwqQkM90pHfDZdPMZuQByUtEMY9jESL++m2bC0AjFykBfJyI9N2yjeH6A15HpbSkXrvzcbuMKxt9KJbgPP6J1ulR/KiSPt7HGmoJ+tdKf1bu4xrsA80XTb4X+IO+Mx3qmkw9ztzI7F0ssOthFolFO1U7aHehcrwpRC2Ltm9OHi7k=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd3cd7d9-1a81-4875-d713-08de133fe405
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Oct 2025 20:57:06.3797 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Oq4GpNhAfy0K12jipvRorpCHPh87UM3Faat1Et5hhZS+oYq0ixfafsfQaKwKPJBUe6ZTbJ3bvFVpvtD13WqADA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5556
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-24_04,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 suspectscore=0
 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510240189
X-Proofpoint-GUID: lviDmJj-sSBXBJturoC74w-l6DctiLmn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDIyMDA1MCBTYWx0ZWRfXyZNGDY5cuPat
 bafGPNPIaBKutSAVi+m6vA8rm653Z4KpcNyO4swQ6UhVC6lmdHAedxkSAgpZ9DzngPs8h+Unkpy
 yVd23ahDM7jHTHHOxfvlF+vuf8vHwv+9tbTqI6fJKCP9Ef0Tb5b4aDjcaIEC6Ecdd0PY6PR9Cw8
 16RaKsBNkC5kJshEtd5jibkUC6Hjn8WUERmOb0fPL8ViWru+XqkZAJuRD7llJ9jHXNB2VSBEYIB
 OJKGIlC1npFXWf14dN+Q6qaE4of6rQPt3BhkVMndDIVOZjfPbTDwtSPU36/6agOOGxP/t18rFCy
 /XhdqogBjD6Q7wIGpy7U0iyGBJxfYvv1Z5koAczb8+P+DV9wIGGJqNeOo/P9wNsrKawvcNr7o8R
 q2olSDPoXx4c1zenROZfPzMr3ExbHw==
X-Authority-Analysis: v=2.4 cv=OdeVzxTY c=1 sm=1 tr=0 ts=68fbe82c cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=x6icFKpwvdMA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=xETN8dGT-G8X1oYV7nMA:9
X-Proofpoint-ORIG-GUID: lviDmJj-sSBXBJturoC74w-l6DctiLmn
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

TWFrZSB0aGUgY29kZSBjb25zaXN0ZW50LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL3h6ZW1iZWQveHpfZGVj
X3N0cmVhbS5jIHwgMyArLS0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMiBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL3h6ZW1iZWQveHpfZGVjX3N0cmVh
bS5jIGIvZ3J1Yi1jb3JlL2xpYi94emVtYmVkL3h6X2RlY19zdHJlYW0uYwppbmRleCBmMmRkNDJk
YzIuLjEzNjU4ZDQ0OCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi94emVtYmVkL3h6X2RlY19z
dHJlYW0uYworKysgYi9ncnViLWNvcmUvbGliL3h6ZW1iZWQveHpfZGVjX3N0cmVhbS5jCkBAIC0z
ODcsOCArMzg3LDcgQEAgc3RhdGljIGVudW0geHpfcmV0IGhhc2hfdmFsaWRhdGUoc3RydWN0IHh6
X2RlYyAqcywgc3RydWN0IHh6X2J1ZiAqYiwKIAkJJiYgc2l6ZW9mIChzLT5oYXNoX3ZhbHVlKSA+
PSBoYXNoLT5tZGxlbikKIAl7CiAJCWhhc2gtPmZpbmFsKGhhc2hfY29udGV4dCk7Ci0JCWdydWJf
bWVtY3B5IChzLT5oYXNoX3ZhbHVlLCBoYXNoLT5yZWFkKGhhc2hfY29udGV4dCksCi0JCQkgICAg
IGhhc2gtPm1kbGVuKTsKKwkJbWVtY3B5IChzLT5oYXNoX3ZhbHVlLCBoYXNoLT5yZWFkIChoYXNo
X2NvbnRleHQpLCBoYXNoLT5tZGxlbik7CiAJCXMtPmhhdmVfaGFzaF92YWx1ZSA9IDE7CiAJCWlm
IChzLT5oYXNoX2lkID09IDEgfHwgY3JjMzIpCiAJCXsKLS0gCjIuMTEuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
