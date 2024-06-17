Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD391C27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 15:07:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJDwc-0001Lq-0h; Mon, 17 Jun 2024 11:06:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJDwa-0001Ke-3b
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:06:52 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJDwX-0003JE-JK
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:06:51 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45HEBQ8h016027;
 Mon, 17 Jun 2024 15:06:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=W31QJVCqOGsUytD
 PPJPt8iYt8obrQ4z4GQEZFIMjs4E=; b=AcqvZUzkKUu4U7ATxndWTFXcaYDdbSJ
 14YVP7aysd19kgiV18rVQrTD7qtMf5M66btWrBqynUE4Oln2C0HjCCOZyptREQfI
 eo6PjUAh1zHhXtDy5JSrdHwXZiFmO4ssDTDs4nDRdLQbQugAx7XZYH6XNVdiJVi3
 qmfUofl9XGgPkApjMZEROJavgNijHH5MXr+va0Y3CRYhGVI9Ndr6o/GuVRsjuk7I
 HIExT10siX+Nhg7fYL/lXjQhwvGwSEMmsV5Jg6rLK8ggrDNbwjPtOz/krP2Pb8lx
 Q3C8KWAuj9Xp2t5SkwE2sJQRFZ1uOMYMnS/8FXJYngTiVZmfhmT4kaQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ys3gsjugr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:06:45 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45HDunP9032824; Mon, 17 Jun 2024 15:06:44 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2169.outbound.protection.outlook.com [104.47.59.169])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3ys1d6k5yc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:06:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Nw5aYcR5MLqkTc4KbRCJ20xmjimiaz5JDr5mtbnf7SEC+QunFPWNVJl6GE9ezUMGjXzF17gMvzk0FN+cZymgbHl2opL8ZgROu0lSQAZQNPrRiPTIhvAkkBtSFi7FwPxBLQ2eODNTbpc9jChkeJ9uoXwktr1xqJnqWq5txKhJyNiZ83A0EkqoF04xgeLYzuXEl+jH5XI5SJitRepd2xY9wBSSnKUznvEELOJ246xv3iFWFsbXfFSB9npSjGRW4HmKc1KJXngi1Jo6qM+Gfse7FDlrbIQvpEsRfHiVN0ElyQibPhYVExqvw4cwUg1pptFxQCPngpGbvsDsn0NT0dvGmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W31QJVCqOGsUytDPPJPt8iYt8obrQ4z4GQEZFIMjs4E=;
 b=nZxpAOlGjxAT6cHZsv9pz+LSsTuCzuX0fzGOqbzHiiHMtfaIpNmgTrhCw2l5stgDJr5ukqMzvDWOTv7HPMJjgMSwaOBZ+qJeQP4VCIwslatW+U+EX3/io3Fcs/q2t09cjDdhdsjPBRFMrx1zQuCYp16iebmXj5MsBCg+Qtg+jV1mz1Yhu2MBp5FkK3dtvVQHEih0IH32YYAJonPKHIOhqKfcgRRkyP9lSXPb6hcsVWSmb10CagOzuLKLEFDdDClwkWLDypCn2MHWzS3dBVXHocQhQiWytaXTc15DZDiwJiDBro08LOkeelMRwMbobMFE3JqeRJMi7aDQ62fCmzlNag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W31QJVCqOGsUytDPPJPt8iYt8obrQ4z4GQEZFIMjs4E=;
 b=aNiXQSu5RTRtABDupOatVn1DqXPNkS1WcamyBUlTgIoscVq5RweS6JkNlqUpUpJGshoy/hMp7VuY40Cd/QOxeF76cdCnfbXS60F0hGIGQezzkeaAfwcK0o7Cn1WvOPwc5SPAQZBAIXt7mZhwGGcTtkWXx8gx6JpHX1swWu2ITwI=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by MN6PR10MB7468.namprd10.prod.outlook.com (2603:10b6:208:47b::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7677.30; Mon, 17 Jun
 2024 15:06:42 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Mon, 17 Jun 2024
 15:06:42 +0000
Date: Mon, 17 Jun 2024 17:06:35 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 03/20] libtasn1: disable code not needed in grub
Message-ID: <ZnBQ+6bHJdeu3Lg9@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-4-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240614064553.21614-4-glin@suse.com>
X-ClientProxiedBy: WA2P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::24) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|MN6PR10MB7468:EE_
X-MS-Office365-Filtering-Correlation-Id: 99b38585-dcb1-459a-760a-08dc8edf1895
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|376011|7416011|1800799021|366013;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?DgXDPLAKup+7Q/efI2zNA2+jhlk/uWIE3+UMfvXJpeKHHDvRmPx8OmN/WVE1?=
 =?us-ascii?Q?GCMesy7kJ+kMv02w6fSUhSMHRkM1WBXzPGZnlEggGp1C2vmfB6A8rAqQIXaR?=
 =?us-ascii?Q?u0uji5ic5vBWUmMvOTsZ4Au+d9kz3pNMH6plO65yDFlV3PmFBVR6LqvG/jj/?=
 =?us-ascii?Q?Jsupq7RsD29+SC+HFnX5di3KGTPTjiMGyu/5pE5SsdsugaZpK00vDV/2YaPH?=
 =?us-ascii?Q?STWsK9nfRhmFg1Ta37U1aL5SCwg2bgtsi899Rdg6PtkTldV7fZzwxQ34ibaU?=
 =?us-ascii?Q?DAUjoY9SOV9S3oZ9Avi+chBxDDIoCWb7B75N0MOXoe8w3F2AR2NpYblwzm5g?=
 =?us-ascii?Q?fEVTT1uRnZUFIm1kynbVCkKnvUJPGzDr0c/uBkU5WE0FcxVW14RyEueiYjGr?=
 =?us-ascii?Q?Q/bL8ujT2L3tK58z5hgRJkF6CwTF/jyUQymXRztdHY76Kij3YAew/d0uhpk3?=
 =?us-ascii?Q?oEGdWnZF0cNnInEi4nx57mXwcYrSlyrRZr2nmCWK6p2HakZtN/R5YtLx1cni?=
 =?us-ascii?Q?UAyDKg1MeimtIprZGRv2Q0O+geoqxvYZxFW3yN2/uelzpNFDA6vFdx89mm+N?=
 =?us-ascii?Q?jipgdayLxIkCgOjtQGm3dVDtrd6S1lvn5HqUk5HaP3OYX0MOX2ZBOpQuyeYv?=
 =?us-ascii?Q?whYBkgJwFrd0+IHnC8e93UitzBrEGe9DQDyPGBEpNPZ+L0C7Tq0GW0RrNAmi?=
 =?us-ascii?Q?EWXQ1bFmUyTwv1Xq/sHxdqH32/o5VliTr3gyWpSjINbAw+aSZqYvxWh75rqb?=
 =?us-ascii?Q?SioyD2ab0VFfmrKXvmFSACtsxsfoOGXHyS9N/FMpg77wQ74tRfQ1ybM8NY+s?=
 =?us-ascii?Q?qepMaSHtFceo8kHHK1TtuEHwjd+EVFvD5FzWzfAp0hzUcxVK4VlWRKYxdKIj?=
 =?us-ascii?Q?zlJAdo1sHDMsOYT7MYJfftoV/jvMHojqY5BFRyaeYC6yev+B5l9S5iGlJTgG?=
 =?us-ascii?Q?EvkpeazrMui0S3pOoOFV69cT9VnrGFP9CcdtWAGlcME1rn2QBJ2ExrkBrGib?=
 =?us-ascii?Q?PyD3mSfJh0DybBdMB5QMjcfK+pLGUJaxnfQJM58z+fmzl+iHzZWuVYVNclKd?=
 =?us-ascii?Q?HOjZ4lRBSo3Xa8LTt5p5ZKY+xn51M8sRulbrc8n6aMH6ZGsrK8Sd5oLWM0zk?=
 =?us-ascii?Q?1rKG3LtgMc1PErAAW3FJtknA3IIYzJBOInNj2Qls5+c1g7387Ffea0uASBlk?=
 =?us-ascii?Q?8jgu/sGfrv8EoVWyh/b4rhxK/sn6/bY6dKku07eEVArryBisA8BUabw3TchH?=
 =?us-ascii?Q?bRhzOXW44IgtZk/gTDCKpyi5LTA+EoIaLkUtVk855PPDbyFgkUJbS6WGzlYw?=
 =?us-ascii?Q?DsrH2LLScz55GxGJI40f7wmH?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(376011)(7416011)(1800799021)(366013); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tauNUdLplNPsUp9nenwtnm6WlHa7+UMiZgv4drhwnmAxL74ZJDwAzn4Ny9GC?=
 =?us-ascii?Q?mNkI7sftd+5JFu8FucUYaBENlWMPqaxYDKiUm8ki+BNq5Bz85NVf5LX3LLl2?=
 =?us-ascii?Q?61RAoWOufqMkxazwh2PCVNgHoGa9xjWn6aUYrgpa2awdbspPsMvtHNRzOTqC?=
 =?us-ascii?Q?DpyDHZwsV/J32B0Opx7924uFuSw7mxKv/2Nbymi0qMXHiTdwuJ6BlN4ekaw4?=
 =?us-ascii?Q?VyPBOE6HMOn4cfzU7L4euJV0nJRSBOqRKCUXdORYhzFKCNqchlYusXgxE+US?=
 =?us-ascii?Q?mNa9Fy2kiuCiJ1hRwCQwCPguGq2PgP3p4xIby/NNoaXzOlbhCakxbYuXNuPM?=
 =?us-ascii?Q?lNMhL8pq8CM8ui14BN/3d9pq3wl4eSKHMof1zsk/8ZDZASRuCFCo95uWuxi7?=
 =?us-ascii?Q?mwzkl4tQuCuT/UIYjx9oH+pLfHBUcISuFmdlPbIUe9F39UaIT/dZyl2JvN9f?=
 =?us-ascii?Q?xYy+C+ql7QPRpvmNErLf6K4/8lNseX2R5TsAML8eOpBcg9pjC+ODj1vChbHF?=
 =?us-ascii?Q?i+n6Vwd3QHqH3foLuFpaqk5xH7DxHpBXEqGVvkzln1yqZo+TnLf94aqd1b7v?=
 =?us-ascii?Q?eGKXH4AZUXdIPdXVWPvmpQYZVhe/pU+HJa7thhiEVHvttPp1/2P1gRErMJFj?=
 =?us-ascii?Q?CIQ3n5xk4FoVd0kCdetaMjCCMMZbsmnwvZIdtKzlH5SLVl4kXKV7GRLtALUs?=
 =?us-ascii?Q?PglkKwXX9nrdZWj1LLfuYVQ2b3D7eHg+X8uiR4frdKOAFtIfkq37bKU2eSXF?=
 =?us-ascii?Q?BpbVkelKwwruMj9btJX3rwlLgGq+eIFBCBkWYZveH+VGTOccMvvagbZ+dDtQ?=
 =?us-ascii?Q?pd0EhLk0dl3oIBN4NjEVtDFD80YYjymahTTvlZ+vc7d2p7+iPoqIUf5Eh05T?=
 =?us-ascii?Q?19bEoahdg3TLPANBL17BbCCAUk9f+uUcyQLcYTIMAGE9Abr71lTRcv10drTT?=
 =?us-ascii?Q?VNlVrOJlMcJWIMJqh1UXJexge+jpbDplKIUHDQpzPNjElvz1AUWg3oMyN5dT?=
 =?us-ascii?Q?cPc/XvmufB2nO5L0KZwnrXvmCf4Km/RVPhxahyyNk6PVxyq9cohGHIcKcCHY?=
 =?us-ascii?Q?dWoJNn8Rb/dj5qPD6JqvCew/6CHjqlVsQwdiHoZ4K981Ed8CLtXst5NDnDhP?=
 =?us-ascii?Q?rVyFU+0Cicz3xkJPQJKGPwZEhrhuleDnPEy1WK7RK565p0J1rvstR35gjsZS?=
 =?us-ascii?Q?iIIgKrkOMgBi/hhR8qjh2YuR3pAMtx6rn0s+A7k6c4N7jXJr3+3YzumIDnNv?=
 =?us-ascii?Q?V/8XPnOZPMvVXk6nh4B+xb7snFaTf98F5IPQpXX3rVNseoJ93vKRrrwLq9rr?=
 =?us-ascii?Q?1+nQMjO2U+OypFGwmr+mr5Z9oEIQjkIv1Z1Aai3pg9vGDG9X0tPR4ky1P5HF?=
 =?us-ascii?Q?eSchoxB2wK7Nrz6SP3qeZKjvx1LJmLrpvMomf6CANhlsUOB+DU5NrVg780GF?=
 =?us-ascii?Q?p8coroSmgX2RKygvGx5Dlbmk+cU91URYnBsjM4DD9ZjLunVc3aZjHj1/EGxW?=
 =?us-ascii?Q?nNGhACEpcljA7cs4Oh/cHR3Saqt/jQzdeG14JW827pGQqOx295UfPGvJELQv?=
 =?us-ascii?Q?rqiUEMjwCCOmBo+zz86yawQyS7i9IGBuTzZd0qPx?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: QYUwZHOAkgnvh9oSnbXBEhKr9t1+AQDf2bYG7Wzu9Aes24iucaoOMGH8kuOx5w0u7a5stdB9VP6t0KizB17nFreierMxTMhbIekkxxTwW+4gttehta3Sa0PVsbITeIiVTjBz6CdrvfDrLqAwPE7NgGigFM7vU9BvqryJZSSV3MmkH3sBnRDAg9luww361w8ZVDBQBMnTWuDxmPLdvBBt1cPu26ogMI6LnzCyf2sQjFXfO87FrEKri2YoPCcZC2kIwe6wD1W54EJYVlh5LTEzjw4LOW1ckM3jRK1s61TzFvxxR4/AqEPN6f5/IM1Yt26p/Kdaizb96hl81np8zkyTCOvvWxeeDcEgruDxg9GQxuHOaKWDqfscGhToE56MndZ65RdsZbWRyRmyuZlyrRXlV1bYQ17nOde7Kpr51J7ELtL3CVDaug2M1Vq2ItfKhOl9Rn9tprHNis6bAYI2XUej0i0ZWbZqO5xQxKSadJHPZ+hCB4AWgkuCvAwkNRqpv+hF9xtP043wZkgxYNzwhXHs5Sgxh9PqsYklGjygQhKAheUezd8lFL5Hb+orsqh1RJuOn1etkimq6e/79dU3xPGzuk5dOURd746x31mWqa1+HE4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99b38585-dcb1-459a-760a-08dc8edf1895
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Jun 2024 15:06:42.1914 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qjbuwmDaB5rOYB2GuleTXCIh1MazhpzTwgPzVpzNOsuMWSh9aHmgVJY1Z6LBSWfa6L918ly0/O4rO9s9+gb3ng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR10MB7468
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-17_13,2024-06-17_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 spamscore=0
 mlxlogscore=959 mlxscore=0 phishscore=0 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2406170116
X-Proofpoint-ORIG-GUID: _Xl6WWIm7YUYzSeVsqG7rO-8VMXq5thZ
X-Proofpoint-GUID: _Xl6WWIm7YUYzSeVsqG7rO-8VMXq5thZ
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6MzZQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gQmFzZWQgb24gdGhlIHBhdGNoIGZyb20gIkRhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0
PiIKPgo+IFdlIGRvbid0IGV4cGVjdCB0byBiZSBhYmxlIHRvIHdyaXRlIEFTTi4xLCBvbmx5IHJl
YWQgaXQsCj4gc28gd2UgY2FuIGRpc2FibGUgc29tZSBjb2RlLgo+Cj4gRG8gdGhhdCB3aXRoICNp
ZiAwLyNlbmRpZiwgcmF0aGVyIHRoYW4gZGVsZXRpb24uIFRoaXMgbWVhbnMKPiB0aGF0IHRoZSBk
aWZmZXJlbmNlIGJldHdlZW4gdXBzdHJlYW0gYW5kIGdydWIgaXMgc21hbGxlciwKPiB3aGljaCBz
aG91bGQgbWFrZSB1cGRhdGluZyBsaWJ0YXNuMSBlYXNpZXIgaW4gdGhlIGZ1dHVyZS4KPgo+IFdp
dGggdGhlc2UgZXhjbHVzaW9ucyB3ZSBhbHNvIGF2b2lkIHRoZSBuZWVkIGZvciBtaW5tYXguaCwK
PiB3aGljaCBpcyBjb252ZW5pZW50IGJlY2F1c2UgaXQgbWVhbnMgd2UgZG9uJ3QgaGF2ZSB0bwo+
IGltcG9ydCBpdCBmcm9tIGdudWxpYi4KPgo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGlu
QHN1c2UuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
