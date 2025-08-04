Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD55BC87FCF
	for <grub-devel@archiver.kernel.org>; Mon,  4 Aug 2025 19:31:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uj0tt-0001Do-TF; Mon, 04 Aug 2025 15:31:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uizyo-0004OB-5s
 for grub-devel@gnu.org; Mon, 04 Aug 2025 14:32:14 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uizyl-0007if-3c
 for grub-devel@gnu.org; Mon, 04 Aug 2025 14:32:13 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 574D6WoG026241;
 Mon, 4 Aug 2025 18:32:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=nSZneUC2K6i4bRaoVY
 xUre7I+k6PuWCNZd2Ku3MWB4c=; b=Sj97FeSSfiJHfDs/ohQWWgpVHNdKE/h8s3
 JVZHIfH5207IUCfs7iyTFwbluFDvbfS5ikzscAE+gVlsalXpaA8yXZWqLfSt+q19
 Gjvz7koYOx/kvBUc7ZEUNjK8PL97qImmEazHuuW+1f8fbqLRcqYi3RlUfLi07fhu
 WjFSptP8sviBr8oAgbRB4ZD3yYRSAosGHb8mhKcBtUGVc7DBwVPav9MflsMvutz2
 88mluZcfyt8fWwTBSEiQP+TpSKJFooxQhG48w8FbYG0qFEOZ3WnJXG5w3iGcExGe
 UYL7MF93uHEvS/q0YnUKztS1v7bZ6F+XlJL5Pky48fA+eNx/3HyA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 489a9vu6e0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 04 Aug 2025 18:32:04 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 574HsH5E014979; Mon, 4 Aug 2025 18:32:03 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10on2062.outbound.protection.outlook.com [40.107.93.62])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48a7q11bcq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 04 Aug 2025 18:32:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rg0KxO+3mmlAOosZPCSRzcm9A9uQuuXX3rSanM+KE1zwNHbQrzk3DRViuYyQgdnKVBEomJ+q11FF+z9qY7bOzoymA5qy6x5ZbFbVBuXBD+soR2Zx/8BbNTXH1d++FNXNrJgMu9OUNQRMq5GPH+Oul6D07E4w/0gjh195h6wYUPkgokMa+BwHmZYUszS3XRvH5u4epICsZILiStUpkJfxE5yiXw3DXQ0JnX4a24+opDw40m830yMh6y3nqpPLFTtxWaawiAk0tLYf2Vg+oQ8S7z+0Aql2n8TgzookU6sQOJc2oWXSXYRgE5eHaRXkkGKb7Hy4PXOOjcFejwwYpCuJNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nSZneUC2K6i4bRaoVYxUre7I+k6PuWCNZd2Ku3MWB4c=;
 b=tohMtQ1LU/K71uunLKBs2Bu7oBBgOHP8sY4T9aDZKRvsqEvVqa2izkdGCqO3dUuLp3VQzXu7zEKAlH5hVtWP8KOdHIvVGfNPrrphKRZj9b12LdU/eqPueGIiD9kp7SJhgj9EfNrxPzZ/K3PdZCtU3c6yawkzJ/N6YwiW8jnJAasbYf3juSysfQ/2ikiQqAlSt5eHDjt4Z/o14Qy/chcJPtjmrCGXqgHSNcnUV614JYhDmSInHyZXQvb6HtN5joJQNU6KGnQDKpRKdYEGOsmkRvTkuESK+7lOIUZCQb0WAQQDfkHgIjytUB8zw6LGLmz1uO4M7HsCVuMnKNiFWKzbAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nSZneUC2K6i4bRaoVYxUre7I+k6PuWCNZd2Ku3MWB4c=;
 b=ky+IaIip8zel6UeEzptoRDNtmvCe/h6ntN/089FdGeFh6vqktwB37N/tXV7f5UeTupzOB9JyaV4vvnSVsnB4M638wHHTPXzAddwPsBVydaMuHMnX32WKYbXUBGk8oZgsC4othUi/hNgpHQiht5lrp5gDCFQU9dh4JD+SnRbYpVg=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH0PR10MB4565.namprd10.prod.outlook.com (2603:10b6:510:31::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8989.21; Mon, 4 Aug
 2025 18:32:01 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8989.018; Mon, 4 Aug 2025
 18:32:01 +0000
Date: Mon, 4 Aug 2025 20:31:55 +0200
To: Alec Brown <alec.r.brown@oracle.com>
Subject: Re: [PATCH v5 4/5] blsuki: Check for mounted /boot in emu
Message-ID: <aJD8m5jCyVZDV/nF@tomti.i.net-space.pl>
References: <20250727015436.250101-1-alec.r.brown@oracle.com>
 <20250727015436.250101-5-alec.r.brown@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250727015436.250101-5-alec.r.brown@oracle.com>
X-ClientProxiedBy: WA1P291CA0023.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::7) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH0PR10MB4565:EE_
X-MS-Office365-Filtering-Correlation-Id: 2de5abe0-4c2a-4734-5102-08ddd38533d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?2Y1zNLkBjkqI8SbdFf1vjvV6vydNW+5mTSsLSwYBPyjthWvfZP/cjwujAV7r?=
 =?us-ascii?Q?9HCd9oEP811TFAAOR0431vkisInFTV3EmdQoccBeLj8KlQX34Vow6MEN+iiS?=
 =?us-ascii?Q?PKrEXkUCf7hkR/CW9Q7RakZ1hdx6d5+JgqycPTV5eVcSpYhWzsmM3YvkC6Ce?=
 =?us-ascii?Q?3hcNBwRi3KybTbmAMaGambeWbu2O/s0u+cGv53g16tYavp3F5wvR+lDo4Zlj?=
 =?us-ascii?Q?2btVXgAIb0k5QPcSxRQ+3qh81TlJddohNAYqzp1e+VBXDmscfHsmk4jODCKc?=
 =?us-ascii?Q?5veO9e3a+BoO+5S91cZAH5wHiKJ9J/OkhPjZ6z9OJOevKAhSUoRTBX2bhdjc?=
 =?us-ascii?Q?rUYP+Kz6IMkgFYtAm607k9CzpJTiK9tX+HPOLUifNyKyqjY5FKVBaJm8SEka?=
 =?us-ascii?Q?jB/HIy2+3gqKBLmp1rs+d/aIrZfGqYj3JVEZL6GBdfdDUTjeCtWJ8TTJAvwS?=
 =?us-ascii?Q?Lio2vYfwznNiHG+2Bd+xpiUr59H4LL319P7IsEJdQQG6ZlK1E1KJCbERz2No?=
 =?us-ascii?Q?KTO7siFKnKGR7FRC7nEznPGTBCFfHLMqX0+8f5+LqKkqj2DiSBr2A0MEpkxu?=
 =?us-ascii?Q?C9qKlPnTIFiics3KRT+U5J2x5gTw1cey8741/zXxjD+VMG0M01nicdS3RP1n?=
 =?us-ascii?Q?qlAnaaIhhNmg+QsCzKNIC0c26rdjKaTQzUuF3bwLGgQ9aV/hluOo8sstqMG+?=
 =?us-ascii?Q?g+mlDTGTLXAaLjpjDlhb8GbLDoNQ7dYmu4lHV02+qpV8eJA7Y5lXxjyyCzeQ?=
 =?us-ascii?Q?h5ypGhapJyp05x1hIsntu5qrfzRsZVFSIWT4gzJjUVhRTQuuWRDKwTuuqYy5?=
 =?us-ascii?Q?Vqf5qTItX16hT1L1RK445Ng9UA1atIJgHAeBPMC8ptX3yNyxyB5ZZ3TRSdkI?=
 =?us-ascii?Q?WqbtfWSHx0T6L8C8V7t1P3+95w5b9zGup3Bnynec7cf+UqiaYPNrlEtOZ4zJ?=
 =?us-ascii?Q?obuiJWlVUiMc9upZw632bmD1AxQzfXW4WHyhGD2Fcc4lMUuAoOTdPL87HBbJ?=
 =?us-ascii?Q?WdLagQZHdqmPQnHMlMqPPujSXbu6cDBwyDzP6qhmuAHS0XfH1D1SxT6WJ6eK?=
 =?us-ascii?Q?o1UWTk6XLmkCI+XzpX+PMecl4dRGuPdQQX+DAtV0oFtG+Scx6pmQpJcXOPla?=
 =?us-ascii?Q?FDF6mIrIZJL2ZIV0KtqogxV6zNRThTNPKV9z2sUzXphpNG5V3OXsDUZm6MJJ?=
 =?us-ascii?Q?muQCPdfNCCr/Dqr1s49y/rL1Ic3Y8u891bsWvoEaEkmO+ha9U1c8GkNwLgPp?=
 =?us-ascii?Q?LpxkCrcF0EVupS/heU1KP922gOgOn97hfpoRG5/cg4arUAFjiU4eMtZbtJAY?=
 =?us-ascii?Q?Benac0QGEekf++cZZ54LrOMlUQZxnP98JGaelLhP5R5Wh2ituxKmnKPlljTI?=
 =?us-ascii?Q?fDjy+F3ASNmrAtPINPOmKN+NilxvqjmGXQb9zCdApL03w3cDKA=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?e/3bedWKQ7tnPk5KVF49simzR4ZFDidEqptl/OoKL36/ndPZR2+eao0gDfrA?=
 =?us-ascii?Q?NBve346ZhTDDusv7xF9V4KCtoYp7d5dqRpXPfLzsYctLn8wjS43Fh9yPSwpA?=
 =?us-ascii?Q?oNkmTY3nzzuh16qzukphZeCM0/g/7V1iGgyV3+QzWcc2HlOtsN604uHJMGv+?=
 =?us-ascii?Q?PxRQ1AL5wXymBlqNHW6lb5Y1Q0oDyjSQ+Kx0hWYOFcWuXK3NKWRUg5T6uKc4?=
 =?us-ascii?Q?LqoFVAYYMjImFu8UCO3++zHcR+DFL4PkVgyB2qQwSWm7NUmjCcKkRdf0wufh?=
 =?us-ascii?Q?JYJPMixv8IybDhx1+XRF1IKt/1uV6Iykpt/jSrXGIeWXYv3vareR0wsD6tEU?=
 =?us-ascii?Q?V+HqcFUUVVn0lmE5C9Ijz4qJsxalIjaZ6S9VqV/KWgjTpFNY1rEaWXpX8eHt?=
 =?us-ascii?Q?XV8VI4zDTdZzFdAQ5E76uV07h28sNNkrT7AZ2U7LTCnE9yq1iba7w0rZyjJr?=
 =?us-ascii?Q?cRbSD7m7uMRzXxV/PQggJp14GNbz8X9i/6uM4A1p1UH0xw+aC0cBJwKxYFwX?=
 =?us-ascii?Q?46pwKcH0qJRfrGZqZZCTNQg4iu/SLKk5WsW2/omNGBSpwcixauCJk5Kvm/gL?=
 =?us-ascii?Q?LNzxOORkpF5uNcN4hkFrq6poSkmmOrAcxkEya8cGy+Pm+ZnKu6lEDuXWEdHS?=
 =?us-ascii?Q?SzADpWO4zdyn0bc2EXiZMe/Py3St+cwSSd20MvJN3PBjDQBz8rRVhj+CgN67?=
 =?us-ascii?Q?/tm9ybTojJHhPyp1K9zpKuB1VCYdOrvYtazqFhnldFndTHGdT43/PbZHZHdI?=
 =?us-ascii?Q?bIpIKzjtmmCKuNhCtEHcI9oCB/u/udrggWvbpalA3X7n3AtD5SQpS78Pf437?=
 =?us-ascii?Q?DbeRwimuSJJdEBulvADj5XO/nkiIWK8fJJV+GvT3/cmkdFtYWIw15mB5akZs?=
 =?us-ascii?Q?HpYkra6KDWRmgWClb1LcXAY4MHzybIgZCfiG3tRg8cGIj+BLU4ie7tFb7op9?=
 =?us-ascii?Q?1kW4Qa3D0geXyCAyeL68bUR3nUdWsWggYrPveoj1u513n3AdXryNRxFAS2zs?=
 =?us-ascii?Q?O7u0HHcpYfg3rWd94NfZS9loF5Fb1FPFCVwJhAHTnX82ogGDhYodnruAtee4?=
 =?us-ascii?Q?b9L/rBQUc7T0/IHWPTLGcScKI+KVvBMRK32LADUjnjQpQ9dqqoGkAEWagMsT?=
 =?us-ascii?Q?gAX7o4mGvIcURqRdp/gHtE0QMMGsWs3HmMm9yyUnHkYo3Q/KRV4AS4yDGz/F?=
 =?us-ascii?Q?WSpN+dD7w0m2/Q8i4dIsYJB5KzAGq0prJ7LdE7MtNNtACCW7hnIm+YTAJls2?=
 =?us-ascii?Q?USPsl7wI87m3njSIg20DHHlklgzDRK2YLc9LRusASauC1jRv5IeaSkhv5DJg?=
 =?us-ascii?Q?vBGht2jMCznHXU+zz414gS3yh5vrFpslfaSf4nC5+n5PY3hWtBdXJgblLSJv?=
 =?us-ascii?Q?u9awOV5pONPUf2pIvnk7q+gVJdFk4jloBa2h7D8WurxXiXPe2U+9iUrFjh9F?=
 =?us-ascii?Q?udPvUOyFU6OY2+USlspSzQxZ49+5jGexSeia6okFqlccBvq9pwnFIkT6uDMA?=
 =?us-ascii?Q?zZ14Mh68VrhXQr32OMsfTXpKmV45D+0BW/NKqkbeQ2LpSc2SCItEOxVUOpzk?=
 =?us-ascii?Q?Y5F7PpHSsWrBytLSczIks2k2eiSz4bblUu2m0tEg?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: QDgO0oUKKqSBKmHA9oVJds/qNFSK0rHWlpGugLUJg+7YhoQ9cxToTi9eqiw/QkKQK37ywC+x9PiSPTg27yyrwh/81hWDfalxQibTtse1nLNUzSXHVz9lWwrI9YudFhay837x6HuaKeP//mpQVDYeJT9pFrnw6KkRD3OLQ8fl224W0tyWBLdIpH+Qz6+bkVvX/ocQnd6L5Hl1NNLh8V84tIBxG+SjpUCtR9Lyj/yHLUvA+3ndP4hEuhuuSk5G40DmW+K+ViOBhKYRKSvye2kzOXpyw/LLFU4SDrxzJ/rLktBPcfEbBSjswp2E84FRRwMm92KCsRfOc+rstu4R+57T/UhSqDIc4wBwldQhfHtNYDeGDX7FVl5QSHFMKhA29eGMg9Iy6wsV27r1RforjI+BOR5EQMu34IzJl+C3NV6eFNJnWK7xQvmCmcewrJBWrznoM7cojimiGwkSzrNj6feKU1o3oV1fhXEq+37MqV9rqfF9oc/1dpt/425tfkIWEzXo5JDN614BwngZ760MNYtOfQYDxtVxJ6y4qMvyf2uKy1mwlH8Jdhfm/KNXvV2jMUEFhP/Xz3lKI+/cHCOauaKvRA75B0I2NkZJms8GbOJ8WaA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2de5abe0-4c2a-4734-5102-08ddd38533d3
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Aug 2025 18:32:01.1673 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x/DOxrMfE7v+iely3vtisrfXdbeJpVXYkwBbC+32nLoC5m8rCIj6C94CFDbwAl0jfugw6KnIZlZR94nqSKZD9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4565
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-04_08,2025-08-04_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 suspectscore=0
 spamscore=0 phishscore=0 mlxlogscore=999 mlxscore=0 bulkscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2508040106
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODA0MDEwNyBTYWx0ZWRfX5D5IKBAB3lqh
 KjXB5sPfV1/780ELILPj3YBpIOiCvVAUKgalUqqKUa7EosIZZxc+TznyYMJqYsNRIQLEaCkZiBJ
 2tiQSmKljYqOySOFhlIsVBrz4x8PIbG6xXZRy31ru2rifim4Dm7AB4MgkihyzJfNSHlNg3E9Tm/
 tRhwuwEcJ4JJAIUJT6/DNHJ4HWA1PwiXPwQT3NMpk6Upx2tBCvphBUIRpgUFyZyzwNpWPnZ1Ea8
 YtQ5H0Sl7RPB8HDseXspJrFqetcm9N8DtWhpBIwJmRI8XjJznA3c7eRPEBuRo0455/Clv4PeQcq
 j9nrsXfgsCTIm7oqbUD8+Ykg+8BmzGeEF6ckbmnlBlMt6WOgSJkfEwtCkeZI1F7DxcoqG5OGmev
 wQssh4A4I2EME2r09HB7LS6qyrQn2UqqxhSIDsU0CV7R84pDwuz/FvwrjIwpCGQfOiU/PX1M
X-Authority-Analysis: v=2.4 cv=SIhCVPvH c=1 sm=1 tr=0 ts=6890fca4 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=20KFwNOVAAAA:8 a=yPCof4ZbAAAA:8
 a=2zhUlIwC6tO9v9F0ynMA:9 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12066
X-Proofpoint-GUID: TisTOK_SMXZCpKOzFbO8K8OYmHttmfnS
X-Proofpoint-ORIG-GUID: TisTOK_SMXZCpKOzFbO8K8OYmHttmfnS
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 christopher.obbard@linaro.org, jan.setjeeilers@oracle.com,
 mate.kukri@canonical.com, pjones@redhat.com, lsandova@redhat.com,
 mlewando@redhat.com, ross.philipson@oracle.com, 93sam@debian.org,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBKdWwgMjcsIDIwMjUgYXQgMDE6NTQ6MzVBTSArMDAwMCwgQWxlYyBCcm93biB3cm90
ZToKPiBGcm9tOiBSb2JiaWUgSGFyd29vZCA8cmhhcndvb2RAcmVkaGF0LmNvbT4KPgo+IElycml0
YXRpbmdseSwgQkxTIGRlZmluZXMgcGF0aHMgcmVsYXRpdmUgdG8gdGhlIG1vdW50cG9pbnQgb2Yg
dGhlCj4gZmlsZXN5c3RlbSB3aGljaCBjb250YWlucyBpdHMgc25pcHBldHMsIG5vdCAvIG9yIGFu
eSBvdGhlciBmaXhlZAo+IGxvY2F0aW9uLiBTbyBncnViMi1lbXUgbmVlZHMgdG8ga25vdyB3aGV0
aGVyIC9ib290IGlzIGEgc2VwYXJhdGUKPiBmaWxlc3lzdGVtIGZyb20gLyBhbmQgY29uZGl0aW9u
YWxseSBwcmVwZW5kIGEgcGF0aC4KPgo+IFNpZ25lZC1vZmYtYnk6IFJvYmJpZSBIYXJ3b29kIDxy
aGFyd29vZEByZWRoYXQuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5i
cm93bkBvcmFjbGUuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAg
IHwgIDMgKysKPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jICAgICB8IDg5ICsrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKy0tLQo+ICBncnViLWNvcmUvb3NkZXAvbGludXgvZ2V0cm9v
dC5jIHwgIDggKysrCj4gIGdydWItY29yZS9vc2RlcC91bml4L2dldHJvb3QuYyAgfCAgNCArLQo+
ICBpbmNsdWRlL2dydWIvZW11L21pc2MuaCAgICAgICAgIHwgIDIgKy0KPiAgNSBmaWxlcyBjaGFu
Z2VkLCA5NyBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+
IGluZGV4IDk5NmExYzJhZS4uOTQ4ODY1NGZiIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZgo+ICsrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+IEBAIC0z
NjcsNiArMzY3LDkgQEAga2VybmVsID0gewo+ICAgIGVtdSA9IGtlcm4vZW11L2NhY2hlX3MuUzsK
PiAgICBlbXUgPSBrZXJuL2VtdS9ob3N0ZGlzay5jOwo+ICAgIGVtdSA9IG9zZGVwL3VuaXgvaG9z
dGRpc2suYzsKPiArICBlbXUgPSBvc2RlcC9yZWxwYXRoLmM7Cj4gKyAgZW11ID0gb3NkZXAvZ2V0
cm9vdC5jOwo+ICsgIGVtdSA9IG9zZGVwL3VuaXgvZ2V0cm9vdC5jOwo+ICAgIGVtdSA9IG9zZGVw
L2V4ZWMuYzsKPiAgICBleHRyYV9kaXN0ID0gb3NkZXAvdW5peC9leGVjLmM7Cj4gICAgZW11ID0g
b3NkZXAvZGV2bWFwcGVyL2hvc3RkaXNrLmM7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+IGluZGV4IGMyNzVk
YmI5Mi4uNzY2MTVlOWJjIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2ku
Ywo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+IEBAIC0zMiw2ICszMiwxMyBA
QAo+ICAjaW5jbHVkZSA8Z3J1Yi9saWIvZW52YmxrLmg+Cj4gICNpbmNsdWRlIDxmaWxldmVyY21w
Lmg+Cj4KPiArI2lmZGVmIEdSVUJfTUFDSElORV9FTVUKPiArI2luY2x1ZGUgPGdydWIvZW11L21p
c2MuaD4KPiArI2RlZmluZSBHUlVCX0JPT1RfREVWSUNFICIvYm9vdCIKPiArI2Vsc2UKPiArI2Rl
ZmluZSBHUlVCX0JPT1RfREVWSUNFICIiCj4gKyNlbmRpZgo+ICsKPiAgR1JVQl9NT0RfTElDRU5T
RSAoIkdQTHYzKyIpOwo+Cj4gICNkZWZpbmUgR1JVQl9CTFNfQ09ORklHX1BBVEggIi9sb2FkZXIv
ZW50cmllcy8iCj4gQEAgLTc1LDYgKzgyLDQwIEBAIHN0YXRpYyBncnViX2Jsc3VraV9lbnRyeV90
ICplbnRyaWVzOwo+Cj4gICNkZWZpbmUgRk9SX0JMU1VLSV9FTlRSSUVTKHZhcikgRk9SX0xJU1Rf
RUxFTUVOVFMgKHZhciwgZW50cmllcykKPgo+ICsjaWZkZWYgR1JVQl9NQUNISU5FX0VNVQo+ICsv
Kgo+ICsgKiBDYWNoZSBwcm9iaW5nIGluIGJsc3VraV91cGRhdGVfYm9vdF9kZXZpY2UoKS4KPiAr
ICovCj4gK3N0YXRpYyBpbnQgc2VwYXJhdGVfYm9vdCA9IC0xOwoKWW91IGNhbiBtYWtlIGl0IGEg
c3RhdGljIGluIHRoZSBmdW5jdGlvbi4uLgoKPiArI2VuZGlmCj4gKwo+ICsvKgo+ICsgKiBCTFMg
YXBwZWFycyB0byBtYWtlIHBhdGhzIHJlbGF0aXZlIHRvIHRoZSBmaWxlc3lzdGVtIHRoYXQgc25p
cHBldHMgYXJlCj4gKyAqIG9uLCBub3QgLy4gQXR0ZW1wdCB0byBjb3BlLgo+ICsgKi8KPiArc3Rh
dGljIGNoYXIgKmJsc3VraV91cGRhdGVfYm9vdF9kZXZpY2UgKGNoYXIgKnRtcCkKPiArewo+ICsj
aWZkZWYgR1JVQl9NQUNISU5FX0VNVQo+ICsgIGNoYXIgKnJldDsKPiArCj4gKyAgaWYgKHNlcGFy
YXRlX2Jvb3QgIT0gLTEpCj4gKyAgICBnb3RvIHByb2JlZDsKPiArCj4gKyAgc2VwYXJhdGVfYm9v
dCA9IDA7Cj4gKwo+ICsgIHJldCA9IGdydWJfbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2ZV90b19p
dHNfcm9vdCAoR1JVQl9CT09UX0RFVklDRSk7Cj4gKwo+ICsgIGlmIChyZXQgIT0gTlVMTCAmJiBy
ZXRbMF0gPT0gJ1wwJykKPiArICAgIHNlcGFyYXRlX2Jvb3QgPSAxOwo+ICsKPiArIHByb2JlZDoK
PiArICBpZiAoIXNlcGFyYXRlX2Jvb3QpCj4gKyAgICByZXR1cm4gdG1wOwo+ICsjZW5kaWYKPiAr
Cj4gKyAgcmV0dXJuIGdydWJfc3RwY3B5ICh0bXAsIEdSVUJfQk9PVF9ERVZJQ0UpOwo+ICt9Cgpb
Li4uXQoKPiAtc3RhdGljIHZvaWQKPiArc3RhdGljIGdydWJfZXJyX3QKPiAgYmxzdWtpX2ZpbmRf
ZW50cnkgKHN0cnVjdCBmaW5kX2VudHJ5X2luZm8gKmluZm8sIGJvb2wgZW5hYmxlX2ZhbGxiYWNr
KQo+ICB7Cj4gICAgc3RydWN0IHJlYWRfZW50cnlfaW5mbyByZWFkX2VudHJ5X2luZm87Cj4gKyAg
Y2hhciAqZGVmYXVsdF9kaXIgPSBOVUxMOwo+ICsgIGNoYXIgKnRtcDsKPiArICBncnViX3NpemVf
dCBkZWZhdWx0X3NpemU7Cj4gICAgZ3J1Yl9mc190IGRpcl9mcyA9IE5VTEw7Cj4gICAgZ3J1Yl9k
ZXZpY2VfdCBkaXJfZGV2ID0gTlVMTDsKPiAgICBib29sIGZhbGxiYWNrID0gZmFsc2U7Cj4gQEAg
LTgzNyw3ICs4ODgsMTUgQEAgYmxzdWtpX2ZpbmRfZW50cnkgKHN0cnVjdCBmaW5kX2VudHJ5X2lu
Zm8gKmluZm8sIGJvb2wgZW5hYmxlX2ZhbGxiYWNrKQo+ICAgICAgICAgKi8KPiAgICAgICAgaWYg
KGVudHJpZXMgPT0gTlVMTCAmJiBmYWxsYmFjayA9PSBmYWxzZSAmJiBlbmFibGVfZmFsbGJhY2sg
PT0gdHJ1ZSkKPiAgCXsKPiAtCSAgYmxzdWtpX3NldF9maW5kX2VudHJ5X2luZm8gKGluZm8sIEdS
VUJfQkxTX0NPTkZJR19QQVRILCBOVUxMKTsKPiArCSAgZGVmYXVsdF9zaXplID0gc2l6ZW9mIChH
UlVCX0JPT1RfREVWSUNFKSArIHNpemVvZiAoR1JVQl9CTFNfQ09ORklHX1BBVEgpIC0gMjsKCnMv
Mi8xLz8KCj4gKwkgIGRlZmF1bHRfZGlyID0gZ3J1Yl9tYWxsb2MgKGRlZmF1bHRfc2l6ZSk7Cj4g
KwkgIGlmIChkZWZhdWx0X2RpciA9PSBOVUxMKQo+ICsJICAgIHJldHVybiBncnViX2Vycm5vOwo+
ICsKPiArCSAgdG1wID0gYmxzdWtpX3VwZGF0ZV9ib290X2RldmljZSAoZGVmYXVsdF9kaXIpOwo+
ICsJICB0bXAgPSBncnViX3N0cGNweSAodG1wLCBHUlVCX0JMU19DT05GSUdfUEFUSCk7Cj4gKwo+
ICsJICBibHN1a2lfc2V0X2ZpbmRfZW50cnlfaW5mbyAoaW5mbywgZGVmYXVsdF9kaXIsIE5VTEwp
Owo+ICAJICBncnViX2RwcmludGYgKCJibHN1a2kiLCAiRW50cmllcyB3ZXJlbid0IGZvdW5kIGlu
ICVzLCBmYWxsYmFjayB0byAlc1xuIiwKPiAgCQkJcmVhZF9lbnRyeV9pbmZvLmRpcm5hbWUsIGlu
Zm8tPmRpcm5hbWUpOwo+ICAJICBmYWxsYmFjayA9IHRydWU7Cj4gQEAgLTg0Niw2ICs5MDUsOSBA
QCBibHN1a2lfZmluZF9lbnRyeSAoc3RydWN0IGZpbmRfZW50cnlfaW5mbyAqaW5mbywgYm9vbCBl
bmFibGVfZmFsbGJhY2spCj4gIAlmYWxsYmFjayA9IGZhbHNlOwo+ICAgICAgfQo+ICAgIHdoaWxl
IChmYWxsYmFjayA9PSB0cnVlKTsKPiArCj4gKyAgZ3J1Yl9mcmVlIChkZWZhdWx0X2Rpcik7Cj4g
KyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gIH0KPgo+ICBzdGF0aWMgZ3J1Yl9lcnJfdAo+IEBA
IC04NTUsNiArOTE3LDkgQEAgYmxzdWtpX2xvYWRfZW50cmllcyAoY2hhciAqcGF0aCwgYm9vbCBl
bmFibGVfZmFsbGJhY2spCj4gICAgc3RhdGljIGdydWJfZXJyX3QgcjsKPiAgICBjb25zdCBjaGFy
ICpkZXZpZCA9IE5VTEw7Cj4gICAgY2hhciAqZGlyID0gTlVMTDsKPiArICBjaGFyICpkZWZhdWx0
X2RpciA9IE5VTEw7Cj4gKyAgY2hhciAqdG1wOwo+ICsgIGdydWJfc2l6ZV90IGRpcl9zaXplOwo+
ICAgIHN0cnVjdCBmaW5kX2VudHJ5X2luZm8gaW5mbyA9IHsKPiAgICAgICAgLmRldiA9IE5VTEws
Cj4gICAgICAgIC5mcyA9IE5VTEwsCj4gQEAgLTg5NiwxNSArOTYxLDI1IEBAIGJsc3VraV9sb2Fk
X2VudHJpZXMgKGNoYXIgKnBhdGgsIGJvb2wgZW5hYmxlX2ZhbGxiYWNrKQo+ICAgICAgfQo+Cj4g
ICAgaWYgKGRpciA9PSBOVUxMKQo+IC0gICAgZGlyID0gKGNoYXIgKikgR1JVQl9CTFNfQ09ORklH
X1BBVEg7Cj4gKyAgICB7Cj4gKyAgICAgIGRpcl9zaXplID0gc2l6ZW9mIChHUlVCX0JPT1RfREVW
SUNFKSArIHNpemVvZiAoR1JVQl9CTFNfQ09ORklHX1BBVEgpIC0gMjsKPiArICAgICAgZGVmYXVs
dF9kaXIgPSBncnViX21hbGxvYyAoZGlyX3NpemUpOwo+ICsgICAgICBpZiAoZGVmYXVsdF9kaXIg
PT0gTlVMTCkKPiArCXJldHVybiBncnViX2Vycm5vOwo+ICsKPiArICAgICAgdG1wID0gYmxzdWtp
X3VwZGF0ZV9ib290X2RldmljZSAoZGVmYXVsdF9kaXIpOwo+ICsgICAgICB0bXAgPSBncnViX3N0
cGNweSAodG1wLCBHUlVCX0JMU19DT05GSUdfUEFUSCk7Cj4gKyAgICAgIGRpciA9IGRlZmF1bHRf
ZGlyOwo+ICsgICAgfQo+Cj4gICAgciA9IGJsc3VraV9zZXRfZmluZF9lbnRyeV9pbmZvICgmaW5m
bywgZGlyLCBkZXZpZCk7Cj4gICAgaWYgKHIgPT0gR1JVQl9FUlJfTk9ORSkKPiAtICAgIGJsc3Vr
aV9maW5kX2VudHJ5ICgmaW5mbywgZW5hYmxlX2ZhbGxiYWNrKTsKPiArICAgIHIgPSBibHN1a2lf
ZmluZF9lbnRyeSAoJmluZm8sIGVuYWJsZV9mYWxsYmFjayk7Cj4KPiAgICBpZiAoaW5mby5kZXYg
IT0gTlVMTCkKPiAgICAgIGdydWJfZGV2aWNlX2Nsb3NlIChpbmZvLmRldik7Cj4KPiArICBncnVi
X2ZyZWUgKGRlZmF1bHRfZGlyKTsKPiAgICByZXR1cm4gcjsKPiAgfQoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
