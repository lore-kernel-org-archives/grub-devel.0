Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC185C47258
	for <grub-devel@archiver.kernel.org>; Tue, 23 Jan 2024 14:11:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSHUg-0006EZ-8y; Tue, 23 Jan 2024 09:11:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rSHUd-0006EO-Jr
 for grub-devel@gnu.org; Tue, 23 Jan 2024 09:11:11 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1rSHUb-0006RC-3W
 for grub-devel@gnu.org; Tue, 23 Jan 2024 09:11:11 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40NE4orX026481; Tue, 23 Jan 2024 14:11:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=3PbweQRIhHKCoicvHJfEbcBosmKWZiNGkSxSoVf1rHw=;
 b=hTEgF6ci1haZgnXRR/xFp3WsJruItY4E8OQgN5TA23d9A7x2ZPBxtgPeIGUX/D3ZIRYZ
 cwl7DuA2MO5GE47++UsK4/Q0KO1guQFHW4sBjTSM+8jPmT2C/17BZxHjIqSIVNC78m98
 kkjPet1n+yG49H7zV+bab8nlFU+B83PgitH231Ab+n0eOSBxDAFrEdA2taRCM1hZaY24
 AG5eH+2nUwbZGSCYdgnUL/BjZWR4AbPx9nyR51sfejI+hCdcRl3AQ2Dz28hupyRF/sm9
 iGQINxwqMzmEjEah/JpnyzNDuB6wbziWDAwPeFPe0k4cUnpzHgQ9Dya2KteSBagSe/6a 5w== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3vr7cupcby-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 23 Jan 2024 14:11:06 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 40NE0wnQ013120; Tue, 23 Jan 2024 14:11:04 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2169.outbound.protection.outlook.com [104.47.59.169])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3vs370ufyj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 23 Jan 2024 14:11:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KCFnk4gtd9LmI3+8jDVMVIuz8qz4kCn2Fis5mT8lSxI907kIoEXPWtC0UqtG0ktyW7Wx2gTp08gcKcWpdlwctel4rSZP7b2pQiA7MZ2ETgL7iqSdIM7Ve14NE3IZib7mkJ6Gn5dwPodwGQLDKd/VNbA/yELoEqO4xeWckGINsWo2l6XA8+lyVL5dDF59G/MmGmXVNTqn0FvROjpUn2bNbicfx3tiw/k63JmKl782fqm8GlIb0MfZPzrhX20nirPgD0kp+moUOuDe3NoUkuqLSBhVTG9aPrtpUEp1dYxjiPasEX7poA3kO2jfnsXtL39G3WbzIAVoKKR1pMNb5Njqxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3PbweQRIhHKCoicvHJfEbcBosmKWZiNGkSxSoVf1rHw=;
 b=nL5BQmTUnZTFL0ZZ2AoXA9tMeuqcKOVHqBnzjP/oROMb1dBEAeLrIqeK3ap7eFXdXw5xejOJopA8Zbi2rYEm4s/fVtGlBXk7UrtGeYsl9Zp1fLG9IAgCFlzCbYd9rkzygQn7GSF5Qfrn4Gu4MK4xOWeraUoKduz+lK4defQ61XDLuB1mOLJSRPZSK8RaxdGSMK2uHa2xXYKSyh7O7V8/b6nxDahzT+LIC8gkJA8y7w55jtyPEe7u/gMza7fciK7K4m0OU8bnMzawznS2CwNLZ7rNVYOxahnp+qWZ2bjaHBU9HTRua5QwSZKCCb5tnhYz7Mnygv4fLIr//R3q+2PZ0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3PbweQRIhHKCoicvHJfEbcBosmKWZiNGkSxSoVf1rHw=;
 b=xC6f3MwDk5Jfso6Ol3yscxxHVMIXuKCLsI3rTOHtnQB1k5ySEspd/PHNQ9tsMGwGrQthW0K/sCBPRit/QdapXrxwpmh3sByCBOqTxg1yPYTyYB3ANTwYsYXEhhUDaOEW/JrgTZ8AXbqudKUSkoIjPcwveUVTUe2c3fGXZ0yTzg8=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SJ0PR10MB5406.namprd10.prod.outlook.com (2603:10b6:a03:305::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7202.34; Tue, 23 Jan
 2024 14:11:01 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f%5]) with mapi id 15.20.7202.035; Tue, 23 Jan 2024
 14:11:01 +0000
Date: Tue, 23 Jan 2024 15:10:56 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] tests: switch password quality check off for luks2 test
Message-ID: <Za/I8HT9lpH5MPQ2@tomti.i.net-space.pl>
References: <20231229090820.31981-1-glin@suse.com>
 <20231231212104.38278605@crass-HP-ZBook-15-G2>
Content-Disposition: inline
In-Reply-To: <20231231212104.38278605@crass-HP-ZBook-15-G2>
X-ClientProxiedBy: WA2P291CA0046.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::15) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SJ0PR10MB5406:EE_
X-MS-Office365-Filtering-Correlation-Id: d2f60f47-c31d-44dc-0be5-08dc1c1d211f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: DL92WWN+JT5g+RaE8ixKEA6XJday1jvYy01SxeyGmDEhqVkEgj4NAPZ7kxhVzvouFwyP8LxV08A4sltQ3i83se3zElmhMx+TZPt3pJ1seuPf4JXD4UgmUHgPLKLKCCqa7PfTRliAQtWnoSWPB/vjReNVtDOrNORmufZzPHfF1TkisJdaNB/q7NON2cJ83qMsRdjHEo95ld66Jle5UHBOWGzSunFiBwjDLbs3NpsEOd4B9jtQSBpi0/hKnSmcBLHJuTsfAfou9dLeVans1rmV9L7qHAFAVx1VfG+2NPs+GsiW8+5R9JVTA6jiRHNpSpfGToNpm8KdIiK61zCKkmC72punNfAO7CABrn/2h4gFJbj0OzlMOn2YzHH0e+2lAFVWJ5skQHb5kMzA5FnSR0Q2/HJ60vkYaJmzYGUAkQYkGecf9LwsjbbA9a1++TBJq5i0WE8N/H8+PjY6XA4OZb7ukkhQLw3NVrLOk4aK+rMN5CySz2kZ0/Epo8MxUurNFKmz8p/LY1MfbnqUzmc7g5kH93+Nexs72PabMsiJMOCdl0TitcMjnHmYk4r/Uv2ZwY6E
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(396003)(346002)(376002)(39860400002)(366004)(136003)(230922051799003)(64100799003)(186009)(451199024)(1800799012)(6506007)(9686003)(6512007)(26005)(6666004)(38100700002)(86362001)(41300700001)(44832011)(83380400001)(8936002)(5660300002)(478600001)(4744005)(2906002)(4326008)(8676002)(54906003)(66556008)(66946007)(6486002)(316002)(66476007)(6916009);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Xe084yCUss+IJo0itaP3WL6rVpHAgkKh1U6DBSF7tVO96LZ/8AWeAUiWDlbJ?=
 =?us-ascii?Q?RkvsuAy4ly6nPTz49TM1MfriKxPANAOhTo4tocnxNl9mmsqFsqLYcucdMZEC?=
 =?us-ascii?Q?b8OV4GCM6jIMZFbIdb/OAoDtG/f0/F+ywPPVDYZB0xli6jKs/6p4NPPFosg8?=
 =?us-ascii?Q?dnaw7ATnc23MTEHPSpQqLWfMSWcUpwnotzNSKhEkhIr/oHWCxhCkRH7ipaRW?=
 =?us-ascii?Q?uGG2cBPG9//s0oALvYgAeySPZCF8taQdt2w6LdY6QCMkOhxKVPyuuvMILK6/?=
 =?us-ascii?Q?mcqeuhDXc4cHDEmjdXk1gnlz59Vz7XdSdXqTFEzAO4D/00Jn6Sr/MCBH8nkb?=
 =?us-ascii?Q?HqbUZNdmFnp2lRaDydyzORd7mZmH43SXMRqWhvmPVWkAEy3zF54nEW7hIqEk?=
 =?us-ascii?Q?CHEljGVnmGsv37IR8ne1Kq6h51KVSMN2tlPecDShr7PNE4Yn3wkTyJ4kIH4x?=
 =?us-ascii?Q?AYrO8HLmKCrnluQEzQtfZYODjyAdbQxhF6fQdD39DshjnU4FewZMMXhjeeRl?=
 =?us-ascii?Q?xYZtkfu9Y48Pe9YigTLiYc/r0ALS5/ZkxUoCB6mK6mrsHAm9oL87ekEi/iaF?=
 =?us-ascii?Q?lmGa6iURn+V3Y1EWhmypo8n8SLQW2TxFmN5QYBNcqrAlqStLuYZRIG91En8H?=
 =?us-ascii?Q?Glafj+I76k22BXKvdUP3MYqsbMttQTIDxOiLKerZerq2yXm7Tvr/3pH7A32p?=
 =?us-ascii?Q?xCZP6Jiqq3KM2Z435tNjbo1RvMwUDIsZcY5/cjUYgL9MTdRo8XmMgBFYIZIZ?=
 =?us-ascii?Q?5RZVUJBM42AxRULJLGUZnxVJyWVJe3Z2bLy3/JC1PKLXYaS8Jx4dzfiBaA/n?=
 =?us-ascii?Q?jVPCBJnbsb+I9BqZ8EgB4kYcpv111csT7oE49mj67Zbwin3Ad8xnt6S9shSi?=
 =?us-ascii?Q?mCJ/s/IQLyizqcGDbVvTWSmFxhHK49UlQHpWqddz3ZiwWRFLLeBh3F9xVbRR?=
 =?us-ascii?Q?wrZmxhTWQx7IrcD6RFCMnwG3OAiA5KogeX+gCNflXVKfLEB2Sg8jy7bEnGU2?=
 =?us-ascii?Q?PDu0aoKWf7Wopi8ZwKkv0eQfEFoXqvkVRNcI74AeYSgojZ4E9uzMsHZG+Bte?=
 =?us-ascii?Q?03A6wKlNOj/FcCsGU5fUw/ub6qGVHX8Es+fNpdxR0eV/7ic+hoTkEz9Fsp0C?=
 =?us-ascii?Q?h61h907pZrDw3v7tbJ6oiEYvIxNrFQTwHVhyd8FL02Ke8vP9RI5KgWSyMjry?=
 =?us-ascii?Q?J2ykJmxxLMWy7jdX57wugEVv7ZSZ4jfiP6y2BDGJCS8CV+Ws4VMvYLO+Yafd?=
 =?us-ascii?Q?gfWt2mGzWsryBW6D29jNdovs06OEfZcYVSVDx5pFlNQIAgN1jsiNq8mJa9kf?=
 =?us-ascii?Q?gqLpLPmmdji3PGNmQajMt39IrHqHNNqfAtyDmE+imrr0mEf2nrYaKEQvI2ct?=
 =?us-ascii?Q?QN5j4lmbWSa33jqox+69ywKagiqIKBtv8WHnKFQk9/1MdOflc3VnjgMql0rm?=
 =?us-ascii?Q?AsTNhU9EEmnVk2OsmFnwSK8l1Yiwzw7Ei3RwSF2/9S3skv4kKip+FgeI/dJX?=
 =?us-ascii?Q?T2AqBGteJYsdbl0Th0PJEnpZ/+ieRmM5bZRhMgEPdIR6stPztWrt2Z/Ns/7q?=
 =?us-ascii?Q?GyK7EE+jvg8to2YF5q2ZBnpR9I7ZVkb5zwm6dIuq?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Verwbx0+Ud9khDYeMbg1RCZaiXW6YzFdZOuPoqdnGCbD6gHaulafIVENjVBgODLb9KLI8bI88DiwNcITCwkdiJdBSDeGmfBQRLt68HhTQZ8ZLg2VBJ39hX29QVRyxO0qIvJzGMLIHuomRN/MD2XuyZdaIwXfNBUB0r77wcaMIfOckmxAbpa0QEGQsqterIlF0g10BwDQ9XGG56Gfs7Mf0+U4LjBO5S8GMzywjGPxi0nuAgrw39/CK5fNFxcPesFVCUwvrTOAaxNQYqUGs0aOPVAqnSm7MlQpX4XRQrlmqmTgoZXaY+WypkyYiVEUWzCA51GdTKRvYbiSPAPubtgxcS6Mb282ywH5LsNOJPnWBksO7MeKaNi2YVn/TceYGvQr1sbWCVoU+SYnfGGty89cK9BulqKiSW9TuSYOy+YEFM9MNVckiD3foHjftGpIedJFQUdUTkocGn4GBSp4eIEYFx1bZ8ad9fFvnlYMWTwubg2byYtiommllUC6PRLKakMQI3bfkpvlcOq2J+bziuKY9f7bUCAXwR5XsEjRDmgmL5i1jNAA0T+tDadJnfzMRpSlCYdiDPyPbKSZt2Sx7L+ielNru45iqyCDiO0srSlT2HY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2f60f47-c31d-44dc-0be5-08dc1c1d211f
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Jan 2024 14:11:01.6700 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e0mx07GK84EP2DNYSKqIR2AMSoExvW5HGkiY0uw0Vb6r3cRp7SpiPd7YB0hRa4udmoelPsWikUsbyzFvkzrmLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5406
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-23_06,2024-01-23_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0
 mlxlogscore=999 mlxscore=0 phishscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2401230103
X-Proofpoint-ORIG-GUID: R8RCxjJXwCmdxb8ZqU1HNvpWoHf6XPMo
X-Proofpoint-GUID: R8RCxjJXwCmdxb8ZqU1HNvpWoHf6XPMo
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBEZWMgMzEsIDIwMjMgYXQgMDk6MjE6MDRQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gRnJpLCAyOSBEZWMgMjAyMyAxNzowODoyMCArMDgwMAo+IEdhcnkgTGluIDxn
bGluQHN1c2UuY29tPiB3cm90ZToKPgo+ID4gV2hlbiBhZGRpbmcvY2hhbmdpbmcgdGhlIHBhc3N3
b3JkIGZvciB0aGUgbHVrczIgcGFydGl0aW9uLCBjcnlwdHNldHVwCj4gPiBtYXkgcmVqZWN0IHRo
ZSBjb21tYW5kIGR1ZSB0byB0aGUgd2VhayBwYXNzd29yZC4gU2luY2UgdGhpcyBpcyBvbmx5IGZv
cgo+ID4gdGVzdGluZywgYWRkICctLWZvcmNlLXBhc3N3b3JkJyB0byBzd2l0Y2ggcGFzc3dvcmQg
cXVhbGl0eSBjaGVjayBvZmYgdG8KPiA+IGF2b2lkIHRoZSB1bmV4cGVjdGVkIGZhaWx1cmUuCj4K
PiBUaGlzIHdhcyBjYXVnaHQgaW4gdGhlIGZzIHRlc3RzIGJ1dCBub3QgYWRkZWQgaGVyZS4gVGhh
bmtzLgo+Cj4gUmV2aWV3ZWQtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2ll
bnRlay5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
