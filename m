Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nyHgh-0001Jg-RN
	for mharc-grub-devel@gnu.org; Mon, 06 Jun 2022 14:42:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48714)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nyHga-0001IK-Ga
 for grub-devel@gnu.org; Mon, 06 Jun 2022 14:42:46 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:3918)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nyHgW-0006fT-J5
 for grub-devel@gnu.org; Mon, 06 Jun 2022 14:42:44 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 256HJ0M6019941
 for <grub-devel@gnu.org>; Mon, 6 Jun 2022 18:42:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=Q3wI4oetDl3mtILlRPCplzUI2Q5yGCGvfFWKIEob/R4=;
 b=vZjOe02thRjIcU+p3Y8bigSxEfIfbXqN7Z/5bX1Gbb28LR+BZlPQO40/LAb4Mw0LUwCW
 rlNszl4K3wEg7LDj6fiIlL+Q7kJskmCXNk/LgLE6Ru2GPFyxhlDBg/yO34UZ5LXtORiR
 ytZeQmvr5cTGuVL+vdTK8i0q3gxrrwK4TSTHlZDu8pp4l3SZ0kuKzCyWl/85RfjSE1Q3
 V2HIPRQFEdRD4IlquqSF/+ceRq9lgkvmsgUNPr7uREB8yUS65wgczUjZo96P1FbQhwbw
 mlo+QV8u8BKPzuQEuyDyN4ZT0NU43j19Q1v5/iTxjgWZcW5gJBsruU1T6f0djL6hKJoo AA== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ggvxmt8ws-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 06 Jun 2022 18:42:32 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 256IeDCT034281
 for <grub-devel@gnu.org>; Mon, 6 Jun 2022 18:42:31 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2169.outbound.protection.outlook.com [104.47.57.169])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu29mny-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 06 Jun 2022 18:42:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hNyo8TKJbC2S9JgN0SH7itiil6l7h9T1McD9TxEJ/68Oo7fl38GX079RiqWMooDBR1wXfajsPVwKTvRlyW6umYrDoA5l3YSNARHe4knq6+Wa7lQm2uIFYlLbH5Flyhe6Y7FSnRHzj7qwzTk3ggBzJb+eFUimzV/TvYEV6gFHotviJ/6mrVnc7Ji45bkrpvOiHBtUL1ZSC5Ze9t/Ixal/3onQ9IRgQPw6wuR4skGblGq46dtoaj+UMmKGsujNXruxVD9XbxSwP/5r07xXBiHX2oGSyOZUqngwj72qhaJonxEiTFQPaUDZflatOqIg+9La8UaNvQCux08STycjaiInTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q3wI4oetDl3mtILlRPCplzUI2Q5yGCGvfFWKIEob/R4=;
 b=VlK8jwvN1MHtMEh2r6pU7mRpWGIGC0JhAlngGEwiJEuzuIUTWf4/KrrZKPJ0i4VRvTcDs1qIBRKn0I5z43v7CEQ2salrBIFyQNFpQoNlimROP7d2clv58DJ1oLNfsDDgIxMsXw2hsya+O1fSTU2RTadnGn6JPCXeWaCUAugcBMUUhw+WUpLDwhMs76sf8m4hGGrpkdMQgkcg/OfaeedxMPga3sRX/fannuxWk/aleQrglVWE0LxE6SuuCO5weGRx0Vde4CAhvXkif1YKsGOiijewXDN8KQeLEygr1miyoqDSiGdLFNJlVW06HWlnujK2SOb2m3D7fdo8hcLIywP1Qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q3wI4oetDl3mtILlRPCplzUI2Q5yGCGvfFWKIEob/R4=;
 b=IHuoNj5TH2d70q3I3qZi1uGW1gcJ09pAEZrNXWbyRnjsNnKuyGrF5xrNVQd//Oiqju2uYlp9bvM9KMP3yeYeBVcw6g/2XhjvQAOk4QikD7FOpFxHWQ9Sx0zpVM68u22sg7ksLjHBIVMk34II6mdKCxnzeHQnAVtgy2df2ckskAs=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN8PR10MB3297.namprd10.prod.outlook.com (2603:10b6:408:ce::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.12; Mon, 6 Jun
 2022 18:42:29 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Mon, 6 Jun 2022
 18:42:29 +0000
Date: Mon, 6 Jun 2022 20:42:24 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: Jagannathan Raman <jag.raman@oracle.com>, grub-devel@gnu.org,
 alec.r.brown@oracle.com
Subject: Re: GRUB coverity fixes for CIDs 314020 and 314023
Message-ID: <20220606184224.ul3emeqldodu74kp@tomti.i.net-space.pl>
References: <cover.1654182611.git.jag.raman@oracle.com>
 <m2czfp99i7.fsf@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <m2czfp99i7.fsf@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS9PR06CA0196.eurprd06.prod.outlook.com
 (2603:10a6:20b:45d::22) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 26761816-e311-43a9-1dce-08da47ec4f06
X-MS-TrafficTypeDiagnostic: BN8PR10MB3297:EE_
X-Microsoft-Antispam-PRVS: <BN8PR10MB32976AD710393F50CFA9A0BEE3A29@BN8PR10MB3297.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: /hw1mHRGjVaOSbiTIRa216JDpSgaCAldXKxFdMmIEIXxlmdWf//W8DtBkmr4jkOm8S29tw/Jt3U/7hfW2nkFEhujh+TfKElkJcGbuCR+HjWeIxLffRiUSRipdxYa1vXhxJRNUTIbdqXnqmrqyii7dPHHOQva2IeUV+Ji7YF40TwJ8Ibc3sfh2Iy+NHrEtcxRAeMdUIDVUyA6stmgrpP84gYAWgFVJzpgSbc8XECrGiv7bN4fmaCMcxUsq2B3Rnrt6IwobCY0WcYR+qNG6GUa0AL+RlskfQaGADYaBRBK9cBMXuI7oN5bV60hZfrcnPYYlH+ODAXme0F58LPJwvi8Tp2z2/mI9ameJyNZa6KI+LseV407jb4O4oplssYVYYWn1Q6iKqV3QXiNjIoSDO9U4In47QTDyL+2gMXJxTsd8Vwu5/gl3+z7yNt4MPsKtTOk64vWuK2k7MfLTP5+3VPbvXS/pJRVrBczbbu1bsBHOOSBmXrSvEzCkTDobkN5PFgkcVAqHDFHWW8+xzJOz3z/h/3tVRc3fa39+2RhuCuvaEeUpf6npaNoFZRrhg3QgTBcKOiOsrGftkmR7wLEZlL5jKFQlunfZGsELeIHNThca11zwbxrDL1r236+Af4ofn6Byy7jCFPcGiGO25V7mw92Zoxjbqnu14bi+UwGOfhXiuUA1l5UYjGmvPq2dh2gAY3ZzwqVVre6d/+WJkuMSAZr9w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(44832011)(6512007)(9686003)(6636002)(26005)(86362001)(6666004)(8936002)(4744005)(52116002)(6506007)(38100700002)(316002)(5660300002)(186003)(6486002)(508600001)(1076003)(107886003)(4326008)(6862004)(66946007)(8676002)(2906002)(66476007)(38350700002)(66556008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yunKekXGJIzgLjmGQsaPbqUVb6oY7YY4lGukYYE6DEOxrJ2qafzYGqogVLtX?=
 =?us-ascii?Q?cfWhOuA+lZ5Hip7OqWNxWUPkn0BNJfeVbnyh91BxV6a+jgHvHRoxGI23kJkV?=
 =?us-ascii?Q?ODy1/cRu5ZpGMImdUhYJzJ+e49u/I+O13vRYuioi9zmSBV1GzSaBmeaWqIdJ?=
 =?us-ascii?Q?mgHM18pmtmPuKuiuIDLpxiqzrrzfQfjdY2bjxzmnryJqwsyr7Sq4h4efm5+q?=
 =?us-ascii?Q?U3sgo4OsNXYehh910rLsC4OYOju8Y2pCounPn7QCo7rzbuCInkdL9tKgTu3V?=
 =?us-ascii?Q?Z0LCPz2jDSmdEvPLKWgZYQs9eXyGtl5+spcOhWQEl2D0d4HFu3HXWzl1aGZp?=
 =?us-ascii?Q?2vnt7CYDMN32RpEkuPpyyEucMP9JVmRz6Y25wcZonuLRuxaZKX8ItNTi1TUu?=
 =?us-ascii?Q?bfla1jfXtnF6cmIoVXnZZB1Px8I2GWSlanjKLi5xMnWxio7M3gCOlmj3BOch?=
 =?us-ascii?Q?NEAckdb1Uo/+qdOAO9vSBLMwdt4VhhmWw3aIhVba9xtdlQqCevaiKFirzOBf?=
 =?us-ascii?Q?hXFzJWivUUc0LREPlhtEFak6tEtwIpVbEsRMpiWLqjNLi8dUgq4pI4aKdAm5?=
 =?us-ascii?Q?MdG2QSxIEB/UHK8uUUcur+yo2KbEssmZggLsECiV0ZpGlRyJ13F7vYr3HNv3?=
 =?us-ascii?Q?I308b/ThyL0UyfZSYCb6hHX36kyfrvK/PXyJZ9xZKTojJkohYUFXW3/nckYw?=
 =?us-ascii?Q?ZoxFAd4AHtC+a1aH8UhLehlSSVc68e+fRzi5ZJUTTtm9B7cSRxv5L5dZrQHr?=
 =?us-ascii?Q?FRCvwrrgHaAObmVH6dvJddNLExufVcj8rExwaERQbt9RnnvuLOKGcAcOGFW2?=
 =?us-ascii?Q?LP6/5ZJAGfGAmYgwMV5LZUI93QC9OfbySU4pdrMgTjOQPT+gMcuJW5cfic4e?=
 =?us-ascii?Q?nH0bxEY3sbz9fp1XOj5lMClnCvUJeRJewFsLrloHeOIYISozLWRP6feUllk+?=
 =?us-ascii?Q?mntaCGB41WoZenbE43b7UOb65T32fjeSeKpUPvlpMR0kHDAP/rHqMAlP6O6h?=
 =?us-ascii?Q?VyeiQCGZeSj3OC4JkHbbbcw3v23nwlKhXo8iLeImtDWZAPSsE/L2MLZmb0UA?=
 =?us-ascii?Q?0ytYJB4MhlHdUpiUjNPHdGfTJHreaqEQr0rZpXs9neIlx5A/HiJgUqpruBiY?=
 =?us-ascii?Q?jtn7g3wQSaJnb0B4mZ2xroJ61X67+fX4O/Oq5L0od8Xdojv2TuiyU0+YLyoW?=
 =?us-ascii?Q?CZuXSU7Xu0nJWElVh1+j+bSMscc4XusSGcsrfW1HU4j1RMIlGY17xIRqVuAr?=
 =?us-ascii?Q?jjtphul+ykA3D+r0LShPoXRCA+KClHzWo+Gh2cRDR3fJ7CSZDrUyq0MfnO0S?=
 =?us-ascii?Q?uvsF188rwX39BWF+pPZk7vaajG1HNnle9KTjcmZRS36Ta/NI+44PvCkgSdkV?=
 =?us-ascii?Q?lDb+BAfbzMm3i8Ox9PLnn9cDaM/fqdnJasFa3U+R48ZAPq/HE44vJAs6x8jc?=
 =?us-ascii?Q?k9bzKxhKCaPZvcX7gtIaa3NGg0WP++4LRQlZ2+bF4pJ4aoeC1XuzpLAQHcG9?=
 =?us-ascii?Q?0Qu9F3wOsJViOJFE9RTIRKleU94G1ZvEnGV1KPSO6bvQAy5hsTwOUT9vYCXs?=
 =?us-ascii?Q?zfyjhoHm42zPfxIwQ/fhv+9siSbBfWIYXfGQUObt/vpGI5AyuACr5c0iHGpP?=
 =?us-ascii?Q?1LUq/NFGOBtCXLXz+HS1hgPN5Gxx6E3pHr3AWEncwAQ1GYlJrEbJJDy9KUMz?=
 =?us-ascii?Q?ucWnXkOR3ZTVew2a9Pumaz1fIJAZJvUbloV9USYaLGOtMCwLMOla3vanwu9R?=
 =?us-ascii?Q?Ap+Wj1nCsQ=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26761816-e311-43a9-1dce-08da47ec4f06
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Jun 2022 18:42:29.1563 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7tNSSQ6b4d9aMTiyXZtgJ7pkAxpQc+663Y9g8+o/4gQYkBQyzJULPqBnTMnnloxxUCyxSpjt7b7AfsqUphleUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3297
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-06_05:2022-06-02,
 2022-06-06 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 bulkscore=0
 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0 mlxlogscore=978
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206060077
X-Proofpoint-GUID: Rv4FXQPNeqKqSZW7QRvtHbKo_NKbLmge
X-Proofpoint-ORIG-GUID: Rv4FXQPNeqKqSZW7QRvtHbKo_NKbLmge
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
X-List-Received-Date: Mon, 06 Jun 2022 18:42:48 -0000

On Fri, Jun 03, 2022 at 02:12:00PM +0100, Darren Kenny wrote:
> On Thursday, 2022-06-02 at 15:18:25 UTC, Jagannathan Raman wrote:
> > Hi,
> >
> > This series addresses a couple of untrusted loop bounds flagged by
> > Coverity in "grub-core/fs/zfs". Both the bugs addressed in this series
> > are of the same type - caused by downcast of pointer from a strict type
> > to a less strict type.
> >
> > Please share your thoughts on this.
> >
>
> These changes look good to me, thanks for looking at them Jag.
>
> Reviewed-by: Darren Kenny <darren.kenny@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

