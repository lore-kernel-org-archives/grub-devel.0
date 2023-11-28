Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AB41AC4167B
	for <grub-devel@archiver.kernel.org>; Tue, 28 Nov 2023 17:01:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r81S1-0002DZ-B9; Tue, 28 Nov 2023 12:00:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1r81RZ-000299-K4
 for grub-devel@gnu.org; Tue, 28 Nov 2023 12:00:41 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1r81RU-0002mZ-Gt
 for grub-devel@gnu.org; Tue, 28 Nov 2023 12:00:14 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ASGiXEd006378; Tue, 28 Nov 2023 17:00:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2023-11-20;
 bh=ImzKdaRy5CNs9MxzmZjnmewI+Dmmksxny9iWxQK3zNE=;
 b=MiNrsW21l81oitNrIr3OoNV/eXqtHObqjVzRoE/M8aJvYRAVvqnmyi3JDoaAAWeiRAFA
 Dum/tDQAOmHPFcVUC0627AGmXKH15o3EQpngLGR1O1pkPRgK7rDoUKenOoUqMyt7StsS
 5aPwNSk+4hiNE5stz76nr9uDQF4DXpv4/VGwqO7vDJmgVUY5wGHcTpFMHBjCRFvJnOfZ
 bhNZzl5RcmLNNvxKqXQzgkHpyz80TM7C85G2M4w52s56dCmv/Z0e9J50dGPUd/lGKKaC
 9Q3MNYTShqkGDtnrN00JF1ruwH9N9TgV1TM8ohAKIkIHQXvAmosu7N7g/qGX8KAaWQGK /Q== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3uk7ucp9f0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 28 Nov 2023 17:00:01 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 3ASGKkXw012694; Tue, 28 Nov 2023 16:59:49 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2041.outbound.protection.outlook.com [104.47.66.41])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3uk7c7fg98-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 28 Nov 2023 16:59:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GZj2Q8eG6ew1mc7fnqluOHlFhy7Ga5s9+vHu+//XXz3OUsB5u8hJwcEeEawxL2pzYTmBBhIEG8Hx/U2PxFYbLtq/kEb9ZF5oe2YIL/K6h0K8rNn8enIFogOL9SOCvIcz72gDziqjF79T2o++PJmIne+edhdmv/mcaWYVEACmZ/AK+6FOk9+pDe4J0NGIST0iiq5OKfMJKhP40X1QELc8sISaWgsjqQuP1XHeokGTYV9B3Lmd5el4xSbgNmAk754xn1HsuhyBr2hcRGBPezeF+sEM/CZ/xr+7ts37pPsu9Prq8FnVuLLLZN7hpxkZBwJ37+8o6XUmWeqy2pXGaDxrEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ImzKdaRy5CNs9MxzmZjnmewI+Dmmksxny9iWxQK3zNE=;
 b=LX+59k1BEFzBweGeqF+JjERq3PQhAHvtTAYIPEEI1PlZw3Vz8LO478qU6UhsB/3joIU2aCLnInRIwccA0wNIJoGw6K3bR29RRqChV5+gVY/H4dkRO3DUSGwCfszxU46CQmDEleUnoPNpRTDTwHUnOSf4KKNiWMnlPUObq/2vR+Ba4V1q/7q3x2X3dJcjtRDMsgG/nkfb1V8XVckXktJ6Q6fjLufyj/Q9/qGRNCgbOjVX0uessKEGtxLxVQzMMdEDVwI/2MG6SB7Ko9j3uEk2z7F6eusZF2prtFuqajGGfJ9cHMFPcgtqCZglqy7GdQMbR4uMKoYiglVTw/407HHLsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ImzKdaRy5CNs9MxzmZjnmewI+Dmmksxny9iWxQK3zNE=;
 b=S39p11wGKxRoGVAvzwWIL4QBblU9TI3GBCIjz5kHlBYEo/XzL8LorOayNhDtU6xlhjbDpC35+BaVSirqLlWVm99LNXfgnugRDG5W2rG+kf5yJqCl4XlQfCdaHx8JTuYQdwuNjSiN1Zqx8hBkoUBSpbO2lSTegxVeFfGv5enhVdA=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SA1PR10MB5685.namprd10.prod.outlook.com (2603:10b6:806:23d::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7025.27; Tue, 28 Nov
 2023 16:59:46 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f%5]) with mapi id 15.20.7046.015; Tue, 28 Nov 2023
 16:59:46 +0000
Date: Tue, 28 Nov 2023 17:59:31 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alec.r.brown@oracle.com, amakhalov@vmware.com, arvidjaar@gmail.com,
 chris.coulson@canonical.com, darren.kenny@oracle.com,
 development@efficientek.com, dja@axtens.net, git@xen0n.name,
 jag.raman@oracle.com, jan.setjeeilers@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com, mbenatto@redhat.com,
 pfsmorigo@canonical.com, phcoder@gmail.com, pjones@redhat.com,
 ps@pks.im, ross.philipson@oracle.com
Subject: GRUB Coverity x86_64/EFI and ARM64/EFI runs - 0 outstanding defects
Message-ID: <ZWYcc6RJ8GbmngAb@tomti.i.net-space.pl>
Content-Disposition: inline
X-ClientProxiedBy: WA2P291CA0028.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::23) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SA1PR10MB5685:EE_
X-MS-Office365-Filtering-Correlation-Id: 3eb3a7a7-0cf5-46a5-a300-08dbf0336ce6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: NKmVNaIXnOZ9BctY+nnfZ2sacEURhbC3EYNdhmbaksmrh6q8+OnS9Xr515+E+fG1TMBf2j6sfVZ6TVKGsZQ5wafnK4ztBV708AuzdgJtFBhkaUpppr/0x4Tpsbs7y/XpJ9wpumsUf2pL4iUMojfo0in0Q0+3Xa8XxV+iEaP1dyv8bf8w/wn+QU3TBPVQjjbS24sNs5wxCzqZSJctmaarqEZaElIK+ZobixZS55Zhr/b1KRgAmRyw5c8M3/nn8bUkNY1Ng3hZ5ubRSr16PUcuvxtnhms1W6qunYkcNXQPLlZK2ioZxVMy24X0Dw+JYzSXzRg0m1d73EnSOqIBKdu8XDpLTXws4xT0gNYMedrZLmMjEzvToAq72TdOfN5g0qus+sdWNr0Tik9C6Xx5JtCObTe0eDLS6E/yW9xRJHQEt1Pn7B8023MtW9LomWL3UJQxgBevmZWvs4WS1a9CNN4pM+A5CHMieBaFtv4E5ElCp40SJt5V3cYu6lvKXeAKWm7CO+kbMl0HFcZeRnqbmFW1qmSpHHfptl0pj9qu9WDKkDJwKozW66xr0r5CWurCvHP4
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(39860400002)(136003)(396003)(376002)(346002)(230922051799003)(186009)(1800799012)(451199024)(64100799003)(2906002)(7416002)(44832011)(5660300002)(9686003)(6512007)(41300700001)(66946007)(8676002)(66556008)(66476007)(8936002)(6916009)(478600001)(6666004)(4326008)(6506007)(6486002)(316002)(26005)(83380400001)(107886003)(38100700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?U7bE/u1/jXi9Pe7mG0VQkyj1u0pFswn/cNrWJ7/iANp2FQszwZJj9hcA4YkE?=
 =?us-ascii?Q?s2Mo5UoFksn6rr5s1nW/G6sr3ZeFGcK+/NC9MBlaEsDJm3bvgfie7YwHmG9L?=
 =?us-ascii?Q?fSdHv0S8bpNIyyk3S/uM/NHsbbsu0HF7Ym01xUYtRlTlWjKb382d3In03jtQ?=
 =?us-ascii?Q?hpCmV3giDX7lCs9JPN6b3D1F/fpQ3BHk8pDPEl9bL4ITYC23KN/MGz6RmfcL?=
 =?us-ascii?Q?fKHRC61QvrRNrId42X7Z2bd8mE3rQw07lnSRbMMyFY8c6m1NvneWao06P5Wa?=
 =?us-ascii?Q?SAtr9EwS4qONgt5U6XrDd9+v/4/5DE2xSIv0bmnCTN97fsad9d/35gU4D84W?=
 =?us-ascii?Q?ejUxu7JoPRY1u/VvWxmAgENlCrR2cSXDy0vgBebLpGTuhjnLjGSjldZliEs3?=
 =?us-ascii?Q?kVE+WuAw2WfJX0YzDb6xSnAX669ohbPhKwkVqxbbencLf9CZ1cHXkAme8OyS?=
 =?us-ascii?Q?zu15ZdO3WKlYBgRJRY7VqrzYumYBqSrJZnj5ZpqxbkEvVbkEwDsmrvdtu2kR?=
 =?us-ascii?Q?jZtwJXmTUnX2GoeIlwOogTeKTR+EtB7t12M4BvwtTFndhkLRM/yewWcrEScQ?=
 =?us-ascii?Q?It6ZwEBtkBgV3jwxkBFJJxjG5QZ3e9WUmeqjpWOhejiKe+Toc3uHUkkZYpQS?=
 =?us-ascii?Q?8swmnfo2GbWU4kf93KjMqRwawiIEcI3YJuYJGnQZalEHgCfjtdBP2vWstJT+?=
 =?us-ascii?Q?00WSojpY75/NGTGZGgWri4iGKaxpCorE8UB+9ZL91ma6s+cmBHigXLRne12K?=
 =?us-ascii?Q?z1+SppgQze94ZvwX9IJAz9noXa2UWfZG3Yu4sdEmX9dYgLixm6wwDthNU/C7?=
 =?us-ascii?Q?B20WvzSmG3M6rgFpAiaevyZ5dQaXj/YdFGCILWFFVyIi73iFxbX3sasizeA+?=
 =?us-ascii?Q?ndG0zRmh/MoyHWxnirza58uR77NpBrG5JY8KFH4qzQl9cefkcr701Gff5R9/?=
 =?us-ascii?Q?J9QqAHznzqPJ+gbbhgrr82mvbvzu7Ntj6Jn0QCH5afgPLuMkJlKBd76PP22/?=
 =?us-ascii?Q?ZhpZSA5/2Qwc7bZP1Wn+pISnt+Dk0MfZUNShzg7OLqg1ekr69u8Y3LJJqwO4?=
 =?us-ascii?Q?Y2dzbz/c3QD/rNkEfmQ3Jf3zdr2ZxDxbcXKB+7ysUfUYgTppHPTuXmyaNSSO?=
 =?us-ascii?Q?mJ2/uJ9A0f6l2tefQ91mtzTJkt6QFig5atluoYaKgNOesvxo/wxORDpDCv/h?=
 =?us-ascii?Q?a54YhBY5gKzXVy36O7w34qnsdEFxQfY/R1p4cf9Plya/ks3vdyrHVSZ5aG29?=
 =?us-ascii?Q?ekfxImWt+zz7/HA10oiqRwrLwQLm21JmngdkiCONSPMpo//dHOIWw06suk/D?=
 =?us-ascii?Q?4HwDrRmz49m/W7WJ9vdXElvpiouAsv1vDuaYBzmk6o1Y494zrHSEG/AK0G11?=
 =?us-ascii?Q?J8IcXhjFdcp9MV2yJlKBp/HUsw+d897L+XsO4TwcdksE6SLtg54Gdttwwdkl?=
 =?us-ascii?Q?YQ4ColZu4G6/u6x8IdqmIV0g7Ja/d5R+wjtQvj0GuLTnDNGgNWk/UphADKC4?=
 =?us-ascii?Q?HwL5zOPKgmAivKOCLM2BVJeDUguqnKTr8sf2BlTPRpHK7LHr0QRlv1OwrQ+i?=
 =?us-ascii?Q?HodI/69WBdQlCBblcR5rL78k7r67k8NG1uLk5CVl?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?XGll5sce4q0gAm55mLjdiDIbysIuNnDrD2CL9v+kaPgdP76IGsWuqvbAqFnp?=
 =?us-ascii?Q?sI3EUF0amMvvzexb5AwrmS+cKpSnhwE3xGvE0Bfp9Oz0U6h8E7EVvJ8cwttm?=
 =?us-ascii?Q?6ojMhrYosANp8Z2LV2f4EdeC5FiZLOpypxCJhkbKL7LqGnYJq1f1lDWVJfHN?=
 =?us-ascii?Q?nRDmIQmR++lvXbc8y3eR4d4YkMfNIg5B/A7Pev8UeU6+SUY8MVuY34dEOQCJ?=
 =?us-ascii?Q?+PiUL8I+FrAJELSBHQ1l9Ck4DYKlyyW2qmh72fLCUhgXleaH/5gQ+yVOzg/s?=
 =?us-ascii?Q?abIIbibAYi1Q5UmVs9LmypjRjknZWTy06ayNnbO3ivRIhYFubp78LSPrikfj?=
 =?us-ascii?Q?pbUH8MeeBg+za5RX2Bej18LU2R+aPN9oNMifQVSSNtOSK+jOfNYa24aIwlEv?=
 =?us-ascii?Q?yzDGrgLt6/UYd00aFBsR6EhZQz4XsiC8TNbEg4vJP8T9xk9RciOm6J6p+i2g?=
 =?us-ascii?Q?QZuyEQ/nzPsMdCD0f3ngtKlZptDJhyLKDXap6mlyQSfibVONVZLWzQjTKrtC?=
 =?us-ascii?Q?2wQhjSpgj7qBtHmBuIRIlVOizs9DPq3qJ/8qPvAqjTJqX2rnfMWNNztUDwcx?=
 =?us-ascii?Q?fZ238VGlWrZANRoDmWsA+9nC+KeHEUN1zSuqg+Y/AweDaDHpKx6tTm++cbKc?=
 =?us-ascii?Q?ISe01wrmP/9q9kNCDEEn6uB5zXW4tEyvZeO+XQANySbpcquzP8TcG6kyFx5q?=
 =?us-ascii?Q?wIcAS8dwnEuyzRqSkjMSa6lPdlD0NuJ0UyiQz4xa+NRR7qF0XukPRhF4wX2+?=
 =?us-ascii?Q?6OhIwUWBbBLGUHUszx34DSF2V6DofM6XDSrbers5QHCotV14MC8QYcE533z3?=
 =?us-ascii?Q?hkLS7wu71EQqViMdLFs8rndFLGn1M99nwJz4Gv+KOvTs0XPD0JPXnGWWKLOG?=
 =?us-ascii?Q?Oht7Z2joBstIatreK2anLHkeuPTqAGe4EWnKBXsWTbc1yS26joTKeH7FAjTa?=
 =?us-ascii?Q?PSundibyizmy3+cjtdMYEkejBMJJO8/YwidQVO76Kkg=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3eb3a7a7-0cf5-46a5-a300-08dbf0336ce6
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2023 16:59:46.5088 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bv83lYGPsTWYPbVFloqM3Di1JrDvH+8pddq1nOpO7Fqqi2SSQ5dQVXdLru2wp39pTCei4dKkoyd154Q0wvQCZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB5685
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-28_18,2023-11-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0
 suspectscore=0 mlxscore=0 spamscore=0 adultscore=0 mlxlogscore=999
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311280136
X-Proofpoint-GUID: uVQg4t1bYKxIVCqKpAoiAR9-tUX3wJtt
X-Proofpoint-ORIG-GUID: uVQg4t1bYKxIVCqKpAoiAR9-tUX3wJtt
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SGksCgpJdCBpcyBvdXIgcGxlYXN1cmUgdG8gaW5mb3JtIHlvdSB0aGF0IHdlIHdlcmUgYWJsZSB0
byBhY2hpZXZlIDAgb3V0c3RhbmRpbmcKZGVmZWN0cyBmb3IgdGhlIEdSVUIgQ292ZXJpdHkgeDg2
XzY0L0VGSSBhbmQgQVJNNjQvRUZJIHJ1bnMuIFdlIGRpZCBhbmFseXNpcwpvZiA2MjkgaXNzdWVz
IGFuZCBmaXhlZCA1MzUgb2YgdGhlbS4gVGhlIHJlc3QgaGFzIGJlZW4gZGlzbWlzc2VkIG1vc3Rs
eSBhcwpmYWxzZSBwb3NpdGl2ZXMuIFRoaXMgd29yayBhbGxvd2VkIHVzIHRvIGltcHJvdmUgb3Zl
cmFsbCBHUlVCIGNvZGUgcXVhbGl0eSwKcmVsaWFiaWxpdHkgYW5kIHNlY3VyaXR5LiBXZSB3aWxs
IGNvbnRpbnVlIHVzaW5nIHRoZSBDb3Zlcml0eSB0byB2ZXJpZnkKY29ycmVjdG5lc3Mgb2YgbmV3
bHkgaW50cm9kdWNlZCBjb2RlIGFuZCBleGlzdGluZyBvbmUuCgpUaGUgQ292ZXJpdHkgYW5hbHlz
aXMgYW5kIGZpeGluZyBvZiByZXBvcnRlZCBpc3N1ZXMgd2FzIGluaXRpYXRlZCBieSBBbmRyZWkK
Qm9yemVua292IGluIDIwMTQuIExhdGVyIFZsYWRpbWlyIFNlcmJpbmVua28gam9pbmVkIGFuZCB0
b2dldGhlciBjb250aW51ZWQgdGhpcwp3b3JrIHVudGlsIDIwMTcuIFdlIHJlc3RhcnRlZCB1c2lu
ZyB0aGUgQ292ZXJpdHkgYW5hbHl6ZXIgaW4gMjAyMCwgd2hlbiB3ZSB3ZXJlCmZpeGluZyBCb290
SG9sZSBzZWN1cml0eSB2dWxuZXJhYmlsaXR5IGFuZCBvdGhlciBpc3N1ZXMuIEl0IHRvb2sgdXMg
MyB5ZWFycyB0bwpkbyBhbmFseXNpcyBvZiBhbGwgQ292ZXJpdHkgaXNzdWVzIG5vdCBzb2x2ZWQg
ZWFybGllci4gSXQgd2FzIHZlcnkgdGVkaW91cwpwcm9jZXNzIHJlcXVpcmluZyBodW5kcmVkcyBv
ZiBob3VycyBvZiBjb2RlIGFuYWx5c2lzIGRvbmUgYnkgbWFueSBwZW9wbGUuIFdlCnRoaW5rIGl0
IGlzIGltcG9ydGFudCB0byBuYW1lIGFsbCwgaW4gYWxwaGFiZXRpY2FsIG9yZGVyLCB3aG8gdGly
ZWxlc3NseSB3b3JrZWQKdG8gbnVsbCBvdXQgYWxsIGRlZmVjdHMgcmVwb3J0ZWQgYnkgdGhlIENv
dmVyaXR5OgogIC0gQWxlYyBCcm93biAoT3JhY2xlKSwKICAtIEFsZXhleSBNYWtoYWxvdiAoVk13
YXJlKSwKICAtIEFuZHJlaSBCb3J6ZW5rb3YsCiAgLSBDaHJpcyBDb3Vsc29uIChDYW5vbmljYWwp
LAogIC0gRGFuaWVsIEF4dGVucywKICAtIERhcnJlbiBLZW5ueSAoT3JhY2xlKSwKICAtIEdsZW5u
IFdhc2hidXJuLAogIC0gSmFnYW5uYXRoYW4gUmFtYW4gKE9yYWNsZSksCiAgLSBKYW4gU2V0amUt
RWlsZXJzIChPcmFjbGUpLAogIC0gS29ucmFkIFJ6ZXN6dXRlayBXaWxrIChPcmFjbGUpLAogIC0g
TWFyY28gQSBCZW5hdHRvIChSZWQgSGF0KSwKICAtIFBhdHJpY2sgU3RlaW5oYXJkdCwKICAtIFBh
dWxvIEZsYWJpYW5vIFNtb3JpZ28gKENhbm9uaWNhbCksCiAgLSBSb3NzIFBoaWxpcHNvbiAoT3Jh
Y2xlKSwKICAtIFZsYWRpbWlyIFNlcmJpbmVua28sCiAgLSBXQU5HIFh1ZXJ1aS4KClRoYW5rIHlv
dSBmb3IgZG9pbmcgdGhpcyB3b3JrIGd1eXMhIFRoaXMgc3VjY2VzcyB3b3VsZCBub3QgYmUgcG9z
c2libGUgd2l0aG91dCB5b3UhCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
