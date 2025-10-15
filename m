Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50F94CCD194
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 16:51:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v94iR-0002z9-Rz; Wed, 15 Oct 2025 12:51:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v94iP-0002yd-63
 for grub-devel@gnu.org; Wed, 15 Oct 2025 12:51:05 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1v94iF-0001of-79
 for grub-devel@gnu.org; Wed, 15 Oct 2025 12:51:02 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59FGCJ2U028743
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 16:50:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=2PX4p4vJWCqNKlCPkE
 OQlDTfCIPPoBgLYCCctQ55WXw=; b=CYNK/YxTTrOU0uoqkw1EP/GMcdtpnoVEFv
 aFGN02IlCpLJqvxcL00NgSOTD/UOBg7Jll9MJAvH4+ZZHga9XdOsg07zUgsVJNl1
 BYkMKdC/rApbbWt9KUZN4G7k6U0TITLaH5+lMih5DRC/HXP6auuO6oqtrXhlI2hV
 9D3I0RA4G1A9dj7zGJGcDJzcsWge8isBo+4n6/ncGoWOA42VUVk8XgdWBpx2qSVj
 MjTNtpfmepcrkCYQvUslOvk+ovSp/uNgG07FvHK1JZ9hCvhMfsk47Id2gm2ld4Jh
 wkpiXX7wM9/fh8n4J9biwhelgeyoneUd6djbvigMv8QHk5/gwMwA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49qdtyq3st-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 16:50:52 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59FGF5dr037964
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 16:50:51 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012054.outbound.protection.outlook.com
 [40.93.195.54])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 49qdpgm0kc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 16:50:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lrKEwn7E1juSIlt7nCjBeKyyU3zPAtna9RpFp3gCg7M3kp+jn1ZBcuqa8vWdNvd/7+wNQIFStfKS+N3pOZ1JfhveH8ZsnIWtFbxH5LknZA3j2WJ6QTgtYDnlH6eQEZaE73GU0oZ0hXDdGxzlFhIKgo6lOzyyg57se/D5tSOEWt3w2/WqQ3qecEg98SWjFGK0VLRawnNJiTx/pdPE0Bjc0sNGj7tRqdRUwIfXsJrOxd7zOeVB+capGxECCVDaDmENDEia/NAcrVqgppGYqu4d7MA345m9ZtXbjbCZQwbBdSaDPxvlXTzxHKCmj3R7zvlxSPMTXDbc2PHHQ70PtIiUoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2PX4p4vJWCqNKlCPkEOQlDTfCIPPoBgLYCCctQ55WXw=;
 b=a+aWwXlHEBW9siifhosLPm9rEZvWJ0fiT0bRZbUHJi2Xl9lWXSUfjF21sPry922WeYn7DTClujlhBcnWlc7oMcqilSvjmJ9436BqS/T+77/OxCNxNV8nHSLAT0Us3aBA5qVQJGaPcnVvSB/mCAykGU1CRCRNBKx4DCtEUSCEpkak3e634Y0fa29r+8browUa8KqbYTqDp7/UF1i58xIQJkqmQhI8iAS1gJmNP6+OGtS7+JxkCIAZ/kCpkSBfurLBJbhhQoFv6BBxxt452/+C1nTAvLPzMi/evU8oCyzLAGIUaxAiptUAZzXUaJGvESZXN19g8rjz9ssJpXxALLKb6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2PX4p4vJWCqNKlCPkEOQlDTfCIPPoBgLYCCctQ55WXw=;
 b=dKT5SSWIJ+O6rdDVOdNqv3T24heCcsIX1DO0Yp0WUUz5kEOD7DT/gxFNjrq9JaMVSQZmhAQVc0Yji9Zksc9+SPNd/HQDGQUsydkvt03OYbF0QukxcUnvXf9fqzVdfzCYFsYojhPJSTzwIIHdSqV9bsUner73T1a8TJ6xpodXHbM=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CH4PR10MB8075.namprd10.prod.outlook.com (2603:10b6:610:236::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9203.10; Wed, 15 Oct
 2025 16:50:48 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9228.012; Wed, 15 Oct 2025
 16:50:47 +0000
Date: Wed, 15 Oct 2025 18:50:43 +0200
To: grub-devel@gnu.org
Subject: Re: GRUB 2.14 release
Message-ID: <aO/Q499R6Ata5/j+@tomti.i.net-space.pl>
References: <aKh8nBqM6go+xNKo@tomti.i.net-space.pl>
 <aN6xVc+IKdPkUEPf@tomti.i.net-space.pl>
Content-Disposition: inline
In-Reply-To: <aN6xVc+IKdPkUEPf@tomti.i.net-space.pl>
X-ClientProxiedBy: BE0P281CA0002.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:a::12) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CH4PR10MB8075:EE_
X-MS-Office365-Filtering-Correlation-Id: 19bfcbfb-2a41-4576-8622-08de0c0afd8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?T4rAOWGmq4et5uSvsn8+mMAxQSaWvRU9jKPmM8OlLVY7WCLY/FzDwYc/uno6?=
 =?us-ascii?Q?JU6yiC9+HWkTsiiqBefRuYdeP75h1tDkFzIMhBhuyT+MS5y+vn/vREvRR/8i?=
 =?us-ascii?Q?6Asai30e0/G2opR11Te1icphE0SQAbzfN27h74zbuNn5A4x8tskSZyUSwZGJ?=
 =?us-ascii?Q?14DR0coxHUQH9uNijT6mXd3nayMuommfJeSUZ3Jp/dhmwYftNlabBxTqLhU4?=
 =?us-ascii?Q?QDqt4fO97C3xIwfkn6Pfkinjv3NSM2ybZ7Iic/vKg1FrjnIfsm+ytMfW7Wp4?=
 =?us-ascii?Q?Zq6yhfNLDbz4dIeXLOj5i7CojENym/tghJHkmHts+2jHUsmwpoioEXo7KRdz?=
 =?us-ascii?Q?GgQYHT+/CWsRM64O/BybSTUEKKaZDEV+9eapm+LvjVklz+4la6Zp51jfTIPV?=
 =?us-ascii?Q?3U0T50VlG5C2eNBLhqKPV4uXKjhGOAyPZbhKGCcKbM4cCxtloPT6SO9wWq3O?=
 =?us-ascii?Q?eg3Q2sFWwKIlTqYmSKHibHYydTV8D+QAjMyvw83l/5hXCW6ZDA5GYB4c/wBX?=
 =?us-ascii?Q?qWpggqHMBBXmx6flAGL6FwPSSFfJcZ8OoZXyIGnWT6rgoLjNt51iipC5paTf?=
 =?us-ascii?Q?Kxj9c5GksfsuzNv/tl7k/1uzfKJSmRt4Fk5DX+NV9B+SqTDjxfw3xUbJqnZX?=
 =?us-ascii?Q?f0Q60uUTvXv97Ptg3nm558Pl0/3COhTZbQpT6m2KcVvS1mMcJCq+JHFNYMrp?=
 =?us-ascii?Q?LdM/yinbw9D3TjHTxVn0xy9Q4OWW8DJ5whLK9m6nohHhC9CFF4W+oppBHE00?=
 =?us-ascii?Q?RnuCzT7NfpR1G53fcFGihB1g9eClm4YcQs2Oh2kALKN38sO2p6UAINEREOuj?=
 =?us-ascii?Q?4cWPOZIcIUiwANd3MFHiALqC0abFtjcCmGDpop6gGJ/+BQEFq/B6DeFRa3Ow?=
 =?us-ascii?Q?5NJxWJYowtDkaurxWdTne0AxTmyBKw1Jr8AeLP65qzPDrtvJAm3TAtuNEpbA?=
 =?us-ascii?Q?24atdDvlVdnx+NaFT7UinKdGE/XugH9IwHWi+kGQKuKEqg6NB/J+0QQLHdPS?=
 =?us-ascii?Q?ENo5jXzMkwXVNeXtBci/RZBDYJmTknH4QNk4bfEOrBl9H6gzirCluxMzq5Qe?=
 =?us-ascii?Q?Um5RyCs703P7KsPjFq7emhUbC+bign7bqHzDStMvlbBGD++j1ArK0ev827Cw?=
 =?us-ascii?Q?2kkaITtrNLj0jwhpX6Gma6WfRpeCkWhVERGLB24Em/lIPc7zhVG9qXDycRsp?=
 =?us-ascii?Q?ndBgxO2fhfZTGruWfJJFE2fPSNb44zBpjirCSj/9xW7CPa2c0hDsvIKpgRrw?=
 =?us-ascii?Q?y0/xFMx9am8o+5K9GP/XKNXxL4gazG4zD5/afxFWUhCVrB1W6jPvCN0SgArA?=
 =?us-ascii?Q?zd7qAS7rkb8J6mkSY2muoEYL70WhLY3+d/K73ozdnfbewMt41J4QclsWG94O?=
 =?us-ascii?Q?pm61VYhLyTsvMuSsfd2acNm3oIF9LBR3gv815wzO9EYiGufUSVSXKcOUohaD?=
 =?us-ascii?Q?fmtLx93gYOuyy/J+BMk+XhPlD4PkayOm?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?I1zaXo6K0y05p6opcIycedf91qOGTDY2skCncZvu/6liR6jxYRiQK9/eyrl0?=
 =?us-ascii?Q?w0HDL9bEumJCZSSx1LF0ZR+CVQbevtuVhPxUtjNX3OeaIWN9JaF+JhRXc5SZ?=
 =?us-ascii?Q?KLbm2iNhv1+G7LeNPgI9z+OU/otkPXPiuZFR15Miy+PJoPVUaNhvetHxV085?=
 =?us-ascii?Q?DybsRXUG0NxdboERgpel8Pij2GsaZor8l1Er13QQDUI86pKGKRr8tl4Yf8FG?=
 =?us-ascii?Q?FjOSW37CNWMCxy8DzdqJMWh0nAQe+es0z5XenSiW+wITHznki/2c0KvdxMl1?=
 =?us-ascii?Q?zjH3ZwrYPqXY9rS6BkUJ+0r2we3zmxvKHzVlc7tniAztjvGn8Yxi7tTfmq9U?=
 =?us-ascii?Q?uZmWgauCRLIhGNCAqANJ3ScIX+sh0LVw44GfPACux+Lfone0SAJ7Hq6AD90X?=
 =?us-ascii?Q?XeSRY70KHiNKOfz+ID+wqTm22G/inwQwH+ICpCWLxQpb+VAIX8PMLOhCcKz/?=
 =?us-ascii?Q?2E1HhmVaC18R08Bw9koxRZmW1YSPNnw6Hx+X/JGLIgtZcX7HyfRhLh8SmMx+?=
 =?us-ascii?Q?IWks9dFrYfUaARqADRwuoeOt8MXSM11qZCu9R59mjEHu6UKiwpFqT+KoU/ml?=
 =?us-ascii?Q?+dNMvW5FTIwEO3FVRaeg677iQxBskw4UAKALDcK6g0QSml//o+IvQzbhPp5V?=
 =?us-ascii?Q?fExlLlEvAktXIgTVu+eBV1L5ysmieEHfW8ncopKE10KrNqLa/RNxxn1p/eSv?=
 =?us-ascii?Q?p8PZug3/VsddYqG7/cnlBGof7gc/f8XalTXYO8iCoLNqAz9hD3bMrE31RycB?=
 =?us-ascii?Q?e1fgbRDxAWRRum1P/I9FoBAjb3qs7mPZIQ1kUs+Fbt/9XEcQ31cZr3sF+hW3?=
 =?us-ascii?Q?DdU/b0NRyzfUz4NJys70gUmonMlJLRskwUKEwgaf+dLsYQefeb+oj8cXFGP/?=
 =?us-ascii?Q?fr2aWD8jdlWKTtj8uEZ4hqC0aGGXYb/1lJlzc9MkCnAa3PFzTZR9klM2V4zN?=
 =?us-ascii?Q?8YF13UDNpWy8oDEF17hBckPS3yQXYOl0QaWlqrIUohooNSh4DAaFe71QE2cW?=
 =?us-ascii?Q?evfz4gLjbmDivmVPGkjX7lXHvBHV24ouJb93L7hX93e3jfubhe4iBua2aA/l?=
 =?us-ascii?Q?URUnfHN8Rv65VwuFcZTXC9deMPndmFT5JX06UKtaAioYzi/yV/ojYF+Xmi1d?=
 =?us-ascii?Q?u1MTLgDCf+cvQRPWYkACVXBpDG8CHVEJ2c399uTVo5LNgf2GtXd+qYXn5iL6?=
 =?us-ascii?Q?YqNUO9U2cXnu3nVVoHRvgwssVP2rrlu33Hv5598ZADy1VKFl8nLK1NIhDrIV?=
 =?us-ascii?Q?GNDWv+yp6jawJeSV2pE5glLzSmDHuz+gzrej0VHP9AISjvCtgHgNCSAKPI5/?=
 =?us-ascii?Q?upNBIpeZzhXdWHjqzrWwHJBpAb+s0hAJsjNpQUcxXHQ60iji+Dg0t5y38T4k?=
 =?us-ascii?Q?FEpbvpA+RM2MyudlKKKK8YlKsplxKljp/6KcmNiI3gsCP4GkjyYnc8aSr/aY?=
 =?us-ascii?Q?euBs4KQZwrZQZSNIzHjm0mttI4TngrrTozlITVtXg0PLyzyuGpVYRPBo+rgJ?=
 =?us-ascii?Q?LDNvdZqorfS/guMIK3gsNksv2LD2PdARxZZ0L42vabWgRNzMKANbSMoIKbdB?=
 =?us-ascii?Q?YDPgi8/ERKLaMnsbnu9NhFpW3S7nGuf8hu00u578?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: DesGB7MJDCjjKlgudxWW/48KtRX/mieQVNFn8x13GOBC4R3qUnGo+v4sLw+zvGSSJsDhc18y1iXRmq1Zs7g3J00+6sB9oIuZPRq81w0i/ihzSqDGeTXqvBXdLGSEPD98v8tNz4qkdeXv8xh3eeMUxvTdlARQU89ojBuzdYL7bCKG0KwDAgJyozXRp1PebL3W/l0o091QLk5VpfWw61+5S7zmot0AmD7sTktM5FYSVHaskFNcALnMUgR+7JOKjaZNipqzoW1goMFI0LGszBQ9Jn5stqe378Q5Ye9IguzXPwOKQCwQ46XG+3n8jDIuErctS18jfURGRSlLJ9fyVtV5P08EcmnJsERykXeUqthE+sF9cGc8uNOswN99jMIrdD4V/nWfIIfoTfVD+d/9f9c0BbxsxkutsDsAEEc30V87TOeztRzwfUG0/XtKatBtTSqaUzD1YpMIx2QkpMAu2ZmDV49oO/gu0ApcRCUVsXmmDyP8E/wgF6y9s5ojAYqBeTRkFiT+Lo0yR5ikzN1UmpPXQ0MyUyWwaPE4u+FwzXDYeMIqqne4PRCGBXvyCl0fVjiGvQdWnJZXW8Tl3k2fW/Cd2S6CvskmhkT8kpT+OLCBVkM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19bfcbfb-2a41-4576-8622-08de0c0afd8b
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Oct 2025 16:50:47.8831 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QBu8rEvqSJJ/MxqjiPT+XXywdDFNY2AcwjY0DkSWWgz9P86tik29+eQ7Y1YmbUqwx9xQWBd15RiOpCIcE7LVdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR10MB8075
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-15_06,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=868
 malwarescore=0 mlxscore=0 spamscore=0 suspectscore=0 phishscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510150121
X-Proofpoint-GUID: DA9V5oqTvZjlE4LsuZcnmMWNQ4P5FwdH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDExMDAwNyBTYWx0ZWRfX72s1QLEhtDaA
 wgViizH+YBAe+ELcavNwNUodY/fRVa64QyrORgHsEQaCxqdQwmtl3hAazny71L9WZoceG6JPLJA
 e7spNb5B1YFCqBk+tPS/THVMoC3U1fayuWeYkTaLO9iN4B8ghhM5AahK6SDpp0eQemBhZlvvcLt
 oJ87FRv2lEznSldlbKE0pGemmlmZ4y+jHsDfdqrb8ksT3I2Ka1ntI4MDjaHIDlozhyhNb1jB2qS
 IAY+jB8K9d/QXnWY9VHIuhUMLq+Ojr6ZbyM4xqPA9vscyOSrbfDKoqkr2kNv28MaiMOfyKvht2M
 7jdAkzx1cuGvavnh4afOKijRFpiHO+jYWBtzO+jv+sbjelzqIAktUKcPVC2135bBtZKC/M2UnE7
 NMrv9RsMdm+E1lxU0KRQUNKrAJ6n6Rm/OPvuIB/lrs4L2U9Ntmo=
X-Authority-Analysis: v=2.4 cv=OolCCi/t c=1 sm=1 tr=0 ts=68efd0ec b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=AOvVQXTTxsnc3lBElDUA:9 a=CjuIK1q_8ugA:10 cc=ntf awl=host:12091
X-Proofpoint-ORIG-GUID: DA9V5oqTvZjlE4LsuZcnmMWNQ4P5FwdH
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDc6MDc6MzNQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgQXVnIDIyLCAyMDI1IGF0IDA0OjIwOjEyUE0gKzAyMDAsIERhbmllbCBL
aXBlciB3cm90ZToKPiA+IEhpLAo+ID4KPiA+IEl0IGlzIHRpbWUgdG8gc3RhcnQgcGxhbm5pbmcg
Mi4xNCByZWxlYXNlLiBTYWRseSBvbmNlIGFnYWluIHdlIGFyZSBiZWhpbmQgdGhlCj4gPiBzY2hl
ZHVsZSBtb3N0bHkgZHVlIHRvIGxhY2sgb2YgcmVzb3VyY2VzLiBJIGRvIG5vdCBsaWtlIGl0IGJ1
dCBpdCBpcyB3aGF0IGl0Cj4gPiBpcy4gSSBhbSB3b3JraW5nIG9uIGltcHJvdmluZyBzaXR1YXRp
b24gYnV0IGl0IGdvZXMgc2xvdy4gVGhvdWdoIHRoZXJlIGlzCj4gPiBhIGNoYW5jZSBmb3Igc29t
ZSBpbXByb3ZlbWVudHMgYWZ0ZXIgMi4xNCByZWxlYXNlLi4uCj4gPgo+ID4gQW55d2F5LCBhdCB0
aGlzIHBvaW50IEkgd2FudCB0byBzdG9wIGdldHRpbmcgbWFqb3IgZmVhdHVyZXMgZXhjZXB0IG9u
ZXMgd2hpY2gKPiA+IGFyZSBjdXJyZW50bHkgdW5kZXIgcmV2aWV3LCBlLmcuIEFwcGVuZGVkIFNp
Z25hdHVyZSBTZWN1cmUgQm9vdCBTdXBwb3J0IGZvcgo+ID4gUG93ZXJQQy4gVGhvdWdoIEkgYW0g
c3RpbGwgaGFwcHkgdG8gZ2V0IG1pbm9yIGZpeGVzIGFuZCBjbGVhbnVwcy4KPiA+Cj4gPiBBdCB0
aGlzIHBvaW50IEkgYW0gYWltaW5nIGF0IGZvbGxvd2luZyBkYXRlczoKPiA+ICAgLSBjb2RlIGZy
ZWV6ZSBhbmQgcmMxIGN1dDogM3JkIG9mIE9jdG9iZXIgMjAyNSwKPiA+ICAgLSBHUlVCIDIuMTQg
cmVsZWFzZTogN3RoIG9mIE5vdmVtYmVyIDIwMjUuCj4KPiBEdWUgdG8gbWlzc2luZyBzb21lIGlt
cG9ydGFudCBwYXRjaGVzIGRlbGF5aW5nIGFsbCB0aGluZ3MgYXQgbGVhc3QgYSB3ZWVrLi4uCgpZ
b3UgY2FuIGV4cGVjdCByYzEgY3V0IG5leHQgd2Vlay4uLgoKRGFuaWVsCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
