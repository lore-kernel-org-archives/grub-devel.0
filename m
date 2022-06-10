Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nziJv-0002h2-67
	for mharc-grub-devel@gnu.org; Fri, 10 Jun 2022 13:21:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50440)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nziJt-0002gu-Tc
 for grub-devel@gnu.org; Fri, 10 Jun 2022 13:21:13 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:17306)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nziJq-0001WK-Nt
 for grub-devel@gnu.org; Fri, 10 Jun 2022 13:21:13 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 25AEOJ53028051
 for <grub-devel@gnu.org>; Fri, 10 Jun 2022 17:21:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to :
 subject : message-id : content-type : mime-version; s=corp-2021-07-09;
 bh=bd+CvE0jS/+7a/qlmVvz6zfhzF51fRomMVD7pQeekRE=;
 b=URpTFVN3E9gd38wnP4jL651bBL2KUTZTRZ8RvhrD7yh9BbP0/IlWO2cSqU+C6JXUoh4V
 PRcdmjldJ8FtOV714zkwkVXK/1lfd3B4Jxw9A+7Dzin4HLg/u4AkiQ+5JbztL27pWwyx
 BhsfBKgEDKbK9/w0WQi8nx63VlkBLEzgNRnN04Iwo0Il405P+OLIeHqVNEXcLrSfzmiy
 U/9fgg7WbHHr0Pc6dvsc7XrfvowMZVz+t3e/4eAO2a8gjIbOoxi77SfcmsofVRs/xaIL
 wRcD3WWCWglSF/WE+pYXcEJhDnE+mSE0UoO5jdT5PZhVpoNWdIDbuJW3v7NmwveC4+Mf 4g== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ggvxn47f4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 10 Jun 2022 17:21:07 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 25AHG77m029973
 for <grub-devel@gnu.org>; Fri, 10 Jun 2022 17:21:06 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02lp2048.outbound.protection.outlook.com [104.47.56.48])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gfwu67sp2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 10 Jun 2022 17:21:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QKcZo7f5wRitDyyJO8tSGTj6ubszc5sBX0Vd/XrFmMRVTkzqGRkt83XTdwRVmCkLsdZJQoTEQOKXcvuwXzk45mlclxyauC+iW+gUdKyz6Qf0/lFUZC7wo144hju0CraLGkt+WjgLPibSE+tfGikfRkVeoIOl6LebDwXSfPDsmLF28seFKQl+44WvSPrSMk0tEFha0lV4WdwsFOPLVJHoujFxj/zriTUEytG9k+NiPPq/+MNTMP34oyNDntuQCgTvHPe+5wOqYyAl0BrZggELIMDasjFaE47aADCqCR1KQQogrS4lcKe7GXRpfzE9Gk5s3/NU8Y5L9xZklkh0L5iz2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bd+CvE0jS/+7a/qlmVvz6zfhzF51fRomMVD7pQeekRE=;
 b=KSMBWT+CT/oBfvUQ+ro7XNVcmSVWNE/l27JfQijMfPE0o7X4KMO0o89Z21GoyoPlYAyj3gGK7SOWh4JTW8RXpYfJe1iMmhDs/LjYKV19UB7wBi14ZBndhsAOZJ/i/cUqMIQXrFwl8VlonkAi6xsrtgfl4FwOIRScmaWyeF1smSR268zVLHiFMTuLRsO++hAjHbYwKeRFIkMWkF0f9qcSQz/7/SuUzt/70UFkC0DeUzkO6DaMBjITsMWksHDXfWjWyvUGXMogTc6YLdmFYt/Ltl5/wz2kmEZu18hq286TVfgIdr0TvkTgVGZqRLGK1fX2pEjQaeEP1/WzV9sztXBIMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bd+CvE0jS/+7a/qlmVvz6zfhzF51fRomMVD7pQeekRE=;
 b=RZ5VF8lr6IdE7EyglRSmaCvXK74Gz4BojG+Ecl2T3RLuVX3y7MifpPy3P5EwuLEesOfEek0x8JPosCHN2+ItAQcvH/auRmc8jxS0rD3qi88riRAdeU+n32CodxWixkCLolbXzfMdlG2sGRK8JX49dJ0pOYZQ1Lnpw5PUi5xsYuM=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR10MB1682.namprd10.prod.outlook.com (2603:10b6:405:9::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Fri, 10 Jun
 2022 17:21:04 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%9]) with mapi id 15.20.5332.014; Fri, 10 Jun 2022
 17:21:04 +0000
Date: Fri, 10 Jun 2022 19:20:58 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: GRUB 2.12 release, etc.
Message-ID: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6P191CA0025.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:8b::38) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 646ceea5-7228-4645-a7df-08da4b059925
X-MS-TrafficTypeDiagnostic: BN6PR10MB1682:EE_
X-Microsoft-Antispam-PRVS: <BN6PR10MB168229A775FD6D28FA9916A0E3A69@BN6PR10MB1682.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: iRl6hS8YasBKIJdicL9ePiSrZq/t7ILv3kHYr4s5dcm7rZfwY6/yhHQoVqxnPCjl4ZFZA3OGXpUmDFMJTNQS5Lk0wrL02SnPpQFDu0FGF6W5d8jmP9DDG2FouO2c2OXPYzHCoSO257d1+663WcCYpWLWXUrud0oh/nWATPojus/E0YL8+5rQ3Gp6Ey1NJR8WPWoh0f+V5VnhlgX0eV+Qv9bij5F7BY3xMCIukpgPXVo+bMcsAa/s4+61a9dJskHcXfafbvq/MxHDoJUySPe9SpVhsD7ylSqpSz9I++PlKFTded79m+VAiQU7sdLOUVngciDaYAmYZej/71oK3sLGkUpcfWKJW7nCcDJvKRkV6a4nbU3Qus+qLX8FKthfzzCpbPki3xDGyynmFks7x/AW472Qz+5DxC3PtZygPB1HrHsZ+1b5ngVLjwqqysOW0EqBIGRQePM76n7+lVOkSEfBHxh2CR5TsTGyCbJVBC9N4oMs4NHRPKmUMKqGWXd2csmZwrlI0zP8kL1ItF5OOQtfNAVeAmHEk8WumNKJV3sbuohh8t3sNbbgOLE3yP7gLujbdWU+EdXG4mD7Px3YrmFp4nbFaqRwqOR/QtrS7/BQv23ZeVYcR9upHbIEWkNYr0fMOO1zu4ksq64IXmOnoLBoS9H0/dP0QLkRw2xsO5WQkK8AMjB/X/q9Mgf47leaIuEzzbXBroX5IN6kZsjbjxXr2A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(66946007)(86362001)(1076003)(8936002)(6916009)(66476007)(66556008)(26005)(8676002)(316002)(6666004)(38100700002)(38350700002)(52116002)(9686003)(6512007)(6506007)(4744005)(186003)(2906002)(6486002)(508600001)(83380400001)(44832011)(5660300002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yFJYt/KAjyIXn3f3vTBv+AFa8uvo0+VDTRlmDLG5gSxP5ZqJSCS1CQCtwayy?=
 =?us-ascii?Q?Hjy6etAtdpUufQ+T8+eT6aOY5f69r/DvWsEsyIxIau6N3iEZ1yaXOXFZtj2L?=
 =?us-ascii?Q?gorezwinchxTY8iIjpfAp1F7BPFtiIvuIVY8bDd+z+cvaGY55A2p39QrHXSp?=
 =?us-ascii?Q?xsh9r2QnvZ6TiCTu2cv26t7jxim+lmf0pKlOKpzuMno+SWaHZuGiCpJcJxWy?=
 =?us-ascii?Q?Z9Iz/yjWgQW0aTpxeSwed1I2I+lFSWk3vnVGJi2sWqjT7eVGxRCNaMTuYvKS?=
 =?us-ascii?Q?JX+WxeLkZbvDA/85CdP1FCsxfKBkzuP7scq3cROEramVQIA9XDqJ4YIXywGl?=
 =?us-ascii?Q?AvliA77mq0pxz1t2oi0/NWvOuQNdpeGucEiPAOCVYCo4a0Pft0qfbAN2q+Rv?=
 =?us-ascii?Q?kd9oKRQC3wDDZvhiz8H2m/iZDWJDHMhcCmi4q0L707oIBp3ew5dJ9jyaRQrt?=
 =?us-ascii?Q?4gCUxBMHMlUXvmx427nnKtc5AYnoQOw/3EbSagx/FIHS+bTcY5eeX3jse6pO?=
 =?us-ascii?Q?+CryDq5vNtPUtYfso7NG+gQYbGv+x5UiD1LbOZ7mJWZmYwxgs2FHC12+Wwfa?=
 =?us-ascii?Q?YcijoOPXmfNfApMgTd/jIvfNvuVrf38OtJn05zFR7vzHwy05qTbdHgzjUTD1?=
 =?us-ascii?Q?gmUj6AqNcmbWrcJL4nPQW+1RWgI9u6Cb9WJDL+5Sw2F5xBJmeCnQLzdU4uGu?=
 =?us-ascii?Q?3a+TDxgIjxygWIP7wzPkvIzM3P2rd7L3ao1M3W2cmLZ3vYqf5VEiDCh18ysW?=
 =?us-ascii?Q?4bRAmflida7+QFIxXAlGfVWJuawS5KkhmEaZ6AyGrkFlQXMdcfnyYMtFlqc/?=
 =?us-ascii?Q?/hR7TnJwhnD7Rgn3hJ/6HcXhGAXMnY7pllw5cVXuaf06aalA0H89Qmg/yjpu?=
 =?us-ascii?Q?JFYNvOXburNCENUtYlhiB1yQfWTqkVxxZ+5qQjVwlae+3HqT4xZZD64LJ83U?=
 =?us-ascii?Q?DrncnRo7xdAl0eHSSxhQpSbb9tl1eECFOmD80MMraZ0s6dw50aw6YE0ZMwYW?=
 =?us-ascii?Q?FVzw7gi5kD0Ylb4Hg4s1pN3BOctqf9DZInKx9DfBAxiN9UOJS9irjyjVsZu0?=
 =?us-ascii?Q?aRMfFJAuoQ52gaACnEELWvwZaiPzGl/l4A81Ny/zOe7XXJpKdTi7+QzL0/LD?=
 =?us-ascii?Q?uX7Og+kcYJfO3OcPXeoFyb4ZJFR1K5hbp6+JrpLAymncVdUdqqveUayadc26?=
 =?us-ascii?Q?suU1JnGc4vuSzMu/VYsRK08TGRx8OXRK4Xgk/c/dn2+WeUwZxtdNZ/BItMy5?=
 =?us-ascii?Q?lG3tWGqRsUCJPtLcJZa0ns9z6kMTISjZD2xMSqyVgf+00LrRv5k0qfPHqqCL?=
 =?us-ascii?Q?MntnJ65AOwjWMBks/n3cyr4gG7ghHKFXoSneuaD734ZrkgO4PopgrzYHByfE?=
 =?us-ascii?Q?LnCKqj8TGMUomsrpIxkiJGnyAZxt1uUizfv4po44jP1WVKTT3CpJs7Dzyn3X?=
 =?us-ascii?Q?napajXH6nDghyflYoh/QJxqSRpL9gtBzB/5P4cud/+jvXY/QKOPuesNBdstg?=
 =?us-ascii?Q?4bUzxsQVn/teq++7C1nRydlw5vCPrMYyAiTxAObLTeTd//EVAgOqKzSoMgL0?=
 =?us-ascii?Q?nUbBVgcUaoE71AprEBRO7bGl4saGHQ4ySdCyRkBSy5kefKl2MbPKhikIpY0o?=
 =?us-ascii?Q?At6aaqadFALRrVSzqRegotY0hiGDFJMdne8uL0iXqmN/JNmIMQt76VJWbbP4?=
 =?us-ascii?Q?pL93NzV9yv6Dt56wOMZqoiMbQeBOSCEQ9u9LGuOSu9CuWCmbOSVSa95RP9Oy?=
 =?us-ascii?Q?DRPxIiH5uUjAUj6C8A6HH8YZ9eluzYc=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 646ceea5-7228-4645-a7df-08da4b059925
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Jun 2022 17:21:04.3585 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CxTAHDPzi3RWpXb5Yul3KyThwZHuQmANvTFTI8xLN0gULDcYrrgg///63XT+exDtkNPYXxyw6+zITD4jO52oYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1682
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-10_06:2022-06-09,
 2022-06-10 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxscore=0 adultscore=0
 spamscore=0 suspectscore=0 bulkscore=0 malwarescore=0 mlxlogscore=593
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206100068
X-Proofpoint-GUID: Lb7A47S01jT9CIEwRvhC8xMKrtFyvMo4
X-Proofpoint-ORIG-GUID: Lb7A47S01jT9CIEwRvhC8xMKrtFyvMo4
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 10 Jun 2022 17:21:14 -0000

Hi,

I am going to release GRUB 2.12 around October 2022. I will publish
exact dates closer to the release and at least month before freeze date.
If you think some features and fixes should land in the GRUB 2.12 please
replay to this email.

I am not going to release any of earlier released versions with recent
security fixes on top of them. Though if somebody wants to step up and
prepare them I am happy to create relevant branch in the GRUB git repository.

Daniel

