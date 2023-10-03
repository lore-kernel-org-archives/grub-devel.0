Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC060E7AD77
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 17:13:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qniwu-0000Zh-51; Tue, 03 Oct 2023 13:12:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qniwr-0000Z6-PH
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:12:42 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qniwp-0003Iv-9G
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:12:41 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 393DwqSc015985; Tue, 3 Oct 2023 17:12:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2023-03-30;
 bh=LxqdwcYsLikMYYi/hiF1409hJsc0TKAw7dy/DUAjQZE=;
 b=IOhulii7LGER/s83gMqX53+UgZU96k6b10drWDgdvOSNs9anhLbUdDWqYZ0rSDgspoSd
 mb5WX6C62TFgFXWtfYkRBAd1VYu1AnLhZgD/rEaWo1NlndljT+MVkfglaRikEdP32x9Z
 dY/oyxl6IdpIBE/pf5FCFm3abt3Gk44N71i6E9iYxcBi0UneueC/sL8xEar8CYTPJ1FU
 wag+ITPrLjwg4UOylH0GgFboKgtvFFNr9T+2lchpT0uijNM6G7rfFf13SBnNogscIw98
 YwOOcEY0rQVez9XvMzVlGIhkNQqChdzR22xL9Q+hube5nKswcmqUX5dXyHeuvVdtJgkG cQ== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3tebqdw9b1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:12:37 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 393GNoio005811; Tue, 3 Oct 2023 17:12:36 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2174.outbound.protection.outlook.com [104.47.56.174])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3tea46c0vd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:12:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=G20dGQE6YXZmJq4XGded157X8YvvxxNTuVR/1dvwICAMChSE3rJNO7ZCnZkFVenmI+AeQE+HlRZ3j2XlQa0GCO91j/EUOJ/FTJ+5QC6hU5JsMSghj+Y+C5uZ1xayqrQsgkWRiij4aMLf4UMVN0arWEG2GKh4qsI5Ge398uSfSDhCqO53BVqwzTe8A5I52KhfM8Y/baw+xroT7V1ynhlwLIXMG8am52tizU33Cx9A7rpHJar+LKdWnjjXS8qA7l1LRplKEmkeBRSbqGzBDNrrLW6Uolrz7+accagbocbmbQGfz5Dmd/RPF0iFN2PnCySxQTU14Ji6poBSoJU1Xma07g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LxqdwcYsLikMYYi/hiF1409hJsc0TKAw7dy/DUAjQZE=;
 b=m0isbeVYAGJQiEi+vlOAbj0frxF7/sQvWUXENIj5U2W0kce77+DqPrvNSL7GVEhhwuFKarerOf+1haU3W/TMeXhGQ1gL6IcL0BtPYu0gz2uUF6jQWlAHDmk6TYJB8uoTRRJY2TTFMzqejgTmglclu0aZ2O4ntqOqCnK2MIPCfzXMNRB1eEuuaYvj5JU5Mw2ETlGV+EilB9hkyv33f2DZ2p2tj33C9X653NcNa+SwkOy/3My2qxfo4x0lprsv6YnbTZqHOtjXVuXSMldCVVPe6n1qzwEWKzEM6JUv79AxgLRmJPwT1HU6aNAkOixsIJnLfkANBnP7oHgbOQZqifng7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LxqdwcYsLikMYYi/hiF1409hJsc0TKAw7dy/DUAjQZE=;
 b=EpPBrW4qxSmWH5ChkX4hxxcFsAW9S8rahPIe6F4/gWYpgwkv6FnSO9BYhYroUubOEXK7kchobLVVAZzSoiH/TCrtfF5eeFbvq4frQ0Jkhro9YRufU0lvOIBDiom34eZ/z3xqJRWyI2+M1LVnYIIIY+k6eHXv3fWr5B7oafmBWTk=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by LV8PR10MB7968.namprd10.prod.outlook.com (2603:10b6:408:200::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.33; Tue, 3 Oct
 2023 17:12:34 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9%4]) with mapi id 15.20.6838.024; Tue, 3 Oct 2023
 17:12:34 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: dfirblog@gmail.com
Subject: [SECURITY PATCH 1/6] fs/ntfs: Fix an OOB write when parsing the
 $ATTRIBUTE_LIST attribute for the $MFT file
Date: Tue,  3 Oct 2023 19:12:23 +0200
Message-Id: <20231003171228.17251-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
References: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0019.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::23) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|LV8PR10MB7968:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a7267f1-34e0-4d72-416b-08dbc433ef77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: c0leSJou5oui4IK2rZZyVkWcSLtIzUWeMDkoYpa+Z5wmo//dlHH8eTLoXiIOKX5HgWue1D96UJTj97NsG1SfE1aG0gORyJfy1e6QXjWpbLS5BdTDefTs/9OrrCwFbJ7TvC6493+aIesjUOTdVc5vSNnFqtjr38P1R/fKgBtPh+7kBYPBjMDxp5heFXp8WuitwO1hg9HePK5Fgt9JcMeYXrcxrMVFm5DT0PM02XxYaQpDuI0zH/aPLs0N6MZc6w/ikCIDVVlHYGbqh1rmtm+VsWOzEB4gCwNobRlOUVZFPCmbwV5vs87EIDMZhhtA1dhku4eRn08F60iaYzNX/lUJwZQRyTlDgMhX+iUBOl9yq4kRB+MTA22jSKF57m3pysWAb7PbYwq8QIf7EZBgA+SYfqRbjqmDk1Hrx5YoXf7tmmdvV2gg6mwnwNkLBtrUyxEWi6N+zkMaFo8BmMPAE2Xf2k+P84IGA9/zLdqTDiPVnUa5LbyaIkgW3ilx8AMIF4UKjza12GQERHB8fqGngZ8m0KaLBsuv1YeFbzgFXjDJoGg/lrFHuBmnZpGFGOFKBkub
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(136003)(346002)(396003)(376002)(39860400002)(230922051799003)(1800799009)(64100799003)(186009)(451199024)(6506007)(6666004)(478600001)(6486002)(2616005)(6512007)(26005)(1076003)(83380400001)(2906002)(6916009)(41300700001)(66556008)(44832011)(66946007)(5660300002)(8676002)(8936002)(66476007)(4326008)(36756003)(316002)(38100700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LFiaz3uLZ95mDipPrjs4V1EfbW6j/ZMw62Fb84sb1tvY3fEdOe+COkszEY/z?=
 =?us-ascii?Q?cIz4N4hyswiBsjcict0NK8T1MwQOIY8qxh8VdYgvDkLO9qIp/U/OzCnGE0sq?=
 =?us-ascii?Q?5q4uTGbMDaAx96JoJN13kjtoblg3hjd9gzBGBpMv+IVruDn/RY+W3abB/pYF?=
 =?us-ascii?Q?WBGjeR5Pw7kQrp5OZ8iO0SubbXMLgPPjBiY0sBBW7UuW+tps/fnSR/OoEc2L?=
 =?us-ascii?Q?nfEjrBIqwkox+XCOx5q1avqxDpztkf2RZqkBHZfmVd5vROXpEwjSG/d5A3fc?=
 =?us-ascii?Q?te5KuR3RpCCZs0QBVO4ALiVllQiS5crRqK+zw+eJA34v1BfeQARqmz1KnYqt?=
 =?us-ascii?Q?+HotPTApEWf2gdQipiD5v9GADdj0DRmhcSbI4xnIVYNQcOCyal4BmuXIbTRv?=
 =?us-ascii?Q?lzBFxvxafLOe8qlXSwuf85byxr0GsbettNk3s3QpdEyoXDy8LGnwZ4k48TUE?=
 =?us-ascii?Q?U1amGdqVAnkHCcRcAkiOW6wlS5Znt3QfbkXlwKeZ3mRYPPcmvZNdlB0oOACN?=
 =?us-ascii?Q?9cvFVT7CjsVTOfYwpfwRpywKVPQ2nwoqlaacA6wIWDd/4pk9Ogx0WT3OCse9?=
 =?us-ascii?Q?NJT9KzBOSQapcAAzIwTnjG1SfnuzHh1ixNbP0LhFckE7InMv/7WB2769CWMu?=
 =?us-ascii?Q?Q/WKuMlCpVn9BfDd5lCnKVYefBgAqgb4n+nOAWYerrTr4+Kj6t9R2gCQBvh2?=
 =?us-ascii?Q?dLha2c01vVPZX330b9Z79c/gDqt71Nn1gfaSp8jkXfd9rVopho8mb8ZPJ02J?=
 =?us-ascii?Q?0iZtY0WiOzamDgzbubwVtj87o8SD2v/cEvaXOamA4MBCQUaEdlyCPFUdTCPD?=
 =?us-ascii?Q?PP3R0D/9uv6bUHX6T7fPlUnyE63n0war6QWqmKS16Wpwrhxoc2OW9g8s3vOf?=
 =?us-ascii?Q?l8ro3jpMQ1mJL9xuIx5gCSRDaqtPJs4b0k+BE0IFYNYG28sgE3loZphocXjS?=
 =?us-ascii?Q?bgBj1+71szLjI3EGQZwtBg+JGcQG2uL9Ak0EndiXe+d0yS7EwpTm+EtbnZ2W?=
 =?us-ascii?Q?V1S6DAHQj+Cyfxte3f8kYM3PuYodqcSX/LNb/edr79uHf6gUhM/QntPdpMfc?=
 =?us-ascii?Q?EuhzPSuQhuIemFeMTrVv4z5z6GMTylncjMdswhVFtmX+THgytUtuzvbmAm3F?=
 =?us-ascii?Q?g1mzmNZWG3dZlC/9Tqz5ZE4dlryWr43vZFmL/mSGFo53G3ztu6FvuZpCbFRO?=
 =?us-ascii?Q?USksRbKU7psf/CvMb627oPD8fWvclJcPXkji9dLgnqg23z6NTM9IuW7v/Mdm?=
 =?us-ascii?Q?at+nKhSClW0Z69/4JxbTSsE0J4pItiNNWROY6suH6BOx0jGvyL8yv59R2Fge?=
 =?us-ascii?Q?r/SdORb31LiGumiwTQKDdjtpaScfOVECoEdiJ/NfmdlRLFLWtMNtsxMpy8/X?=
 =?us-ascii?Q?vYCBrpjV/+60cJ0iwdqNpSMxPvQ/IJ+ssjqgeoHb1X/yTIAAqlMlJmbGmNbl?=
 =?us-ascii?Q?6/vbZZwzwWAJq4D13P+3lqw6RJoAdx8PBiTKs6B2MgubcYvFsDAtz9tdqhM0?=
 =?us-ascii?Q?T6yeseo7aK/XSL+pUFG3+ZY1x8rPreFnlrRqxQ+bXhQKKNzZw/pHCZxbeJV4?=
 =?us-ascii?Q?AeFF3CoSAGKJeK4qg+EalJWSVgSrJaSdMQTw7NXa?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: lE13FhXz9ZPENvM22vwdDX2fkwuaj99CvRbZ+TJqi8O2BiFAomXOLOGCqMEbg5bqhrGJFext5u6+RxENyht/KIrLu+KGwTzmamxMwElJlaId4/cCTVVQB3SB1oNNhOCHz2oTTdqabK7NQUQbIn9HfnUohOThviyq57WMnY2xknWXsL2ChPDebw9zf4dyTDk2DWoccxLUA1usQZLl3/KDjzlWLmQMOG+6C5733QyZyI8s7yyI3ALCzTD8f8LRmy41voi/D9fnCPXXieslLwPj1m83ybHNmOsKVS/bOhrVBwa3EDO9LQlxDz7niFyCZOo5h0QMZgr3V4tssEt6bZ2GpxdSWDcOs7r53hCl0ITHuaGG4mgy/toqss/jELkEPw8+OrxLrCTCWNFrNUewZ0MtHNZjQObfrvATrPd9csppzjBfnOgOATxUzC8SKEYpDAdT2cBdc1WFQ96dadFAvngseqjRsc5GaPYG9aBxSSsHC3mp7ZjfksrLE8V/f3jebaVPmdbBodfhSnbA4QWw2cxyLb660u6MR0uDCWkynejNS7ZFo5orQxHz/dX9tCue6zMgp7cpSz8FaeiwdpPMnPt1HTmTDUV85pFEXU34/sCFXaYRa9fxg31PBSIlxOEMHXr1PN694cEHJA1nRTb1uPc+AYTwlNM+7HkNQ7pHMJDhKHmgFtmZ3eHoOkpUoaTsMlJpRdCjYLj8N0xScFLXbFb9BNePrsOyhyHW2BHOHS/wWIRUjPa6f3kPOqLohlWmmmjcc5IHFy4h0jGrIbY5l2hccw==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a7267f1-34e0-4d72-416b-08dbc433ef77
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 17:12:34.3762 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2iBEm8qV8iTaxbHOFshpv93DrRJTOi2q6xOnaOwa6s+oVU3V5X4qMsmGHoX6e4P/YY53BDsjpQaIJOCOWcNOXw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7968
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.980,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-03_14,2023-10-02_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0 bulkscore=0
 adultscore=0 mlxlogscore=999 phishscore=0 spamscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2309180000
 definitions=main-2310030130
X-Proofpoint-GUID: 9ym_7kdOI8WzQXbRtjkesWMIhjbMAn5c
X-Proofpoint-ORIG-GUID: 9ym_7kdOI8WzQXbRtjkesWMIhjbMAn5c
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgoKV2hlbiBwYXJzaW5nIGFu
IGV4dHJlbWVseSBmcmFnbWVudGVkICRNRlQgZmlsZSwgaS5lLiwgdGhlIGZpbGUgZGVzY3JpYmVk
CnVzaW5nIHRoZSAkQVRUUklCVVRFX0xJU1QgYXR0cmlidXRlLCBjdXJyZW50IE5URlMgY29kZSB3
aWxsIHJldXNlIGEgYnVmZmVyCmNvbnRhaW5pbmcgYnl0ZXMgcmVhZCBmcm9tIHRoZSB1bmRlcmx5
aW5nIGRyaXZlIHRvIHN0b3JlIHNlY3RvciBudW1iZXJzLAp3aGljaCBhcmUgY29uc3VtZWQgbGF0
ZXIgdG8gcmVhZCBkYXRhIGZyb20gdGhlc2Ugc2VjdG9ycyBpbnRvIGFub3RoZXIgYnVmZmVyLgoK
VGhlc2Ugc2VjdG9ycyBudW1iZXJzLCB0d28gMzItYml0IGludGVnZXJzLCBhcmUgYWx3YXlzIHN0
b3JlZCBhdCBwcmVkZWZpbmVkCm9mZnNldHMsIDB4MTAgYW5kIDB4MTQsIHJlbGF0aXZlIHRvIGZp
cnN0IGJ5dGUgb2YgdGhlIHNlbGVjdGVkIGVudHJ5IHdpdGhpbgp0aGUgJEFUVFJJQlVURV9MSVNU
IGF0dHJpYnV0ZS4gVXN1YWxseSwgdGhpcyB3b24ndCBjYXVzZSBhbnkgcHJvYmxlbS4KCkhvd2V2
ZXIsIHdoZW4gcGFyc2luZyBhIHNwZWNpYWxseS1jcmFmdGVkIGZpbGUgc3lzdGVtIGltYWdlLCB0
aGlzIG1heSBjYXVzZQp0aGUgTlRGUyBjb2RlIHRvIHdyaXRlIHRoZXNlIGludGVnZXJzIGJleW9u
ZCB0aGUgYnVmZmVyIGJvdW5kYXJ5LCBsaWtlbHkKY2F1c2luZyB0aGUgR1JVQiBtZW1vcnkgYWxs
b2NhdG9yIHRvIG1pc2JlaGF2ZSBvciBmYWlsLiBUaGVzZSBpbnRlZ2VycyBjb250YWluCnZhbHVl
cyB3aGljaCBhcmUgY29udHJvbGxlZCBieSBvbi1kaXNrIHN0cnVjdHVyZXMgb2YgdGhlIE5URlMg
ZmlsZSBzeXN0ZW0uCgpTdWNoIG1vZGlmaWNhdGlvbiBhbmQgcmVzdWx0aW5nIG1pc2JlaGF2aW9y
IG1heSB0b3VjaCBhIG1lbW9yeSByYW5nZSBub3QKYXNzaWduZWQgdG8gdGhlIEdSVUIgYW5kIG93
bmVkIGJ5IGZpcm13YXJlIG9yIGFub3RoZXIgRUZJIGFwcGxpY2F0aW9uL2RyaXZlci4KClRoaXMg
Zml4IGludHJvZHVjZXMgY2hlY2tzIHRvIGVuc3VyZSB0aGF0IHRoZXNlIHNlY3RvciBudW1iZXJz
IGFyZSBuZXZlcgp3cml0dGVuIGJleW9uZCB0aGUgYm91bmRhcnkuCgpGaXhlczogQ1ZFLTIwMjMt
NDY5MgoKUmVwb3J0ZWQtYnk6IE1heGltIFN1aGFub3YgPGRmaXJibG9nQGdtYWlsLmNvbT4KU2ln
bmVkLW9mZi1ieTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgpSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUv
ZnMvbnRmcy5jIHwgMTggKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMTcgaW5z
ZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9udGZz
LmMgYi9ncnViLWNvcmUvZnMvbnRmcy5jCmluZGV4IGJiZGJlMjRhZC4uYzNjNGRiMTE3IDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvZnMvbnRmcy5jCisrKyBiL2dydWItY29yZS9mcy9udGZzLmMKQEAg
LTE4NCw3ICsxODQsNyBAQCBmaW5kX2F0dHIgKHN0cnVjdCBncnViX250ZnNfYXR0ciAqYXQsIGdy
dWJfdWludDhfdCBhdHRyKQogICAgIH0KICAgaWYgKGF0LT5hdHRyX2VuZCkKICAgICB7Ci0gICAg
ICBncnViX3VpbnQ4X3QgKnBhOworICAgICAgZ3J1Yl91aW50OF90ICpwYSwgKnBhX2VuZDsKIAog
ICAgICAgYXQtPmVtZnRfYnVmID0gZ3J1Yl9tYWxsb2MgKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXpl
IDw8IEdSVUJfTlRGU19CTEtfU0hSKTsKICAgICAgIGlmIChhdC0+ZW1mdF9idWYgPT0gTlVMTCkK
QEAgLTIwOSwxMSArMjA5LDEzIEBAIGZpbmRfYXR0ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICph
dCwgZ3J1Yl91aW50OF90IGF0dHIpCiAJICAgIH0KIAkgIGF0LT5hdHRyX254dCA9IGF0LT5lZGF0
X2J1ZjsKIAkgIGF0LT5hdHRyX2VuZCA9IGF0LT5lZGF0X2J1ZiArIHUzMmF0IChwYSwgMHgzMCk7
CisJICBwYV9lbmQgPSBhdC0+ZWRhdF9idWYgKyBuOwogCX0KICAgICAgIGVsc2UKIAl7CiAJICBh
dC0+YXR0cl9ueHQgPSBhdC0+YXR0cl9lbmQgKyB1MTZhdCAocGEsIDB4MTQpOwogCSAgYXQtPmF0
dHJfZW5kID0gYXQtPmF0dHJfZW5kICsgdTMyYXQgKHBhLCA0KTsKKwkgIHBhX2VuZCA9IGF0LT5t
ZnQtPmJ1ZiArIChhdC0+bWZ0LT5kYXRhLT5tZnRfc2l6ZSA8PCBHUlVCX05URlNfQkxLX1NIUik7
CiAJfQogICAgICAgYXQtPmZsYWdzIHw9IEdSVUJfTlRGU19BRl9BTFNUOwogICAgICAgd2hpbGUg
KGF0LT5hdHRyX254dCA8IGF0LT5hdHRyX2VuZCkKQEAgLTIzMCw2ICsyMzIsMTMgQEAgZmluZF9h
dHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKIAkgIGF0
LT5mbGFncyB8PSBHUlVCX05URlNfQUZfR1BPUzsKIAkgIGF0LT5hdHRyX2N1ciA9IGF0LT5hdHRy
X254dDsKIAkgIHBhID0gYXQtPmF0dHJfY3VyOworCisJICBpZiAoKHBhID49IHBhX2VuZCkgfHwg
KHBhX2VuZCAtIHBhIDwgMHgxOCkpCisJICAgIHsKKwkgICAgICBncnViX2Vycm9yIChHUlVCX0VS
Ul9CQURfRlMsICJjYW5cJ3QgcGFyc2UgYXR0cmlidXRlIGxpc3QiKTsKKwkgICAgICByZXR1cm4g
TlVMTDsKKwkgICAgfQorCiAJICBncnViX3NldF91bmFsaWduZWQzMiAoKGNoYXIgKikgcGEgKyAw
eDEwLAogCQkJCWdydWJfY3B1X3RvX2xlMzIgKGF0LT5tZnQtPmRhdGEtPm1mdF9zdGFydCkpOwog
CSAgZ3J1Yl9zZXRfdW5hbGlnbmVkMzIgKChjaGFyICopIHBhICsgMHgxNCwKQEAgLTI0MCw2ICsy
NDksMTMgQEAgZmluZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4
X3QgYXR0cikKIAkgICAgewogCSAgICAgIGlmICgqcGEgIT0gYXR0cikKIAkJYnJlYWs7CisKKyAg
ICAgICAgICAgICAgaWYgKChwYSA+PSBwYV9lbmQpIHx8IChwYV9lbmQgLSBwYSA8IDB4MTgpKQor
ICAgICAgICAgICAgICAgIHsKKwkgICAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZT
LCAiY2FuXCd0IHBhcnNlIGF0dHJpYnV0ZSBsaXN0Iik7CisJICAgICAgICAgIHJldHVybiBOVUxM
OworCSAgICAgICAgfQorCiAJICAgICAgaWYgKHJlYWRfYXR0cgogCQkgIChhdCwgcGEgKyAweDEw
LAogCQkgICB1MzJhdCAocGEsIDB4MTApICogKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8IEdS
VUJfTlRGU19CTEtfU0hSKSwKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
