Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mD8GJ-00058d-Qa
	for mharc-grub-devel@gnu.org; Mon, 09 Aug 2021 12:36:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54092)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mD8GG-00057e-SJ
 for grub-devel@gnu.org; Mon, 09 Aug 2021 12:36:25 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:49680)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mD8GD-0004HB-TS
 for grub-devel@gnu.org; Mon, 09 Aug 2021 12:36:24 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 179GWPRT017616; Mon, 9 Aug 2021 16:36:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=pG/uu1Hnx4jIK50pCtMM1o6FnwuF1PpPqDuo5K8smlw=;
 b=Bp2sIRzntyuDOepdOdJEKlfBcoqIR1/Adt0PHaN1rha+Typ7IXlIWR7Lb36YKlF7ITFT
 PF/p+uKtJjP4JUl+k80yahh8rRqjHw4BsMLv3MzY2aeM5CGQLxhWMCjtgNo/Aw8g07Vt
 xc7D/KzHFl3N8fiVmFVeRZ2827YfRQ+eDEUYBX5QUwKIF5mjLjxcWF2fMJukKXR8g4+o
 j2RaL9hsyevIsjc203/i1A7tYoSFjNDCDZNFJsrm9O8G5mSSgBttOgKUxfZxhvRRobrR
 yDUZ2dFmPTqo5RjnharQz6vTxKpCa2sMiK7/OFXZyWOK/YH802Q771Zmcv++WS5ZFM3N QQ== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=pG/uu1Hnx4jIK50pCtMM1o6FnwuF1PpPqDuo5K8smlw=;
 b=lc5yqsvN/jp+TzaWsU1XOuc2SXB2NF8yqrp9cHg+Kk2BGgWnEjmb2Ip8VolBAjgaFZoB
 zUb+qb3oRBpnFnXOSE50/XPZhoqYtWIXvTJDSAf48lGdQJJOdh/KAOvGyR12JE+/q4Mo
 YMARcXYaOakVvCATsrkWkXB7AFfIwUtgKgYBbVR4iCZXMAPypRozUVjipJDEIrxS84TO
 mRWo2MDuTcKVky1KUb2Sk/1edkRKz6c/ie6VO07hPPngkoid9M0lkINwNhnTKdEpUVC4
 tQx/WT4hLS3p3fFoQh+M/pg8fpmeruEDKfdal1iDTnZvBZyQcaGG7OOSwnwmz+xlCB6g Yg== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3aaq8a9svh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 09 Aug 2021 16:36:14 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 179GUaE8066312;
 Mon, 9 Aug 2021 16:36:13 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam08lp2048.outbound.protection.outlook.com [104.47.73.48])
 by aserp3020.oracle.com with ESMTP id 3a9vv38dss-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 09 Aug 2021 16:36:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=NvD9+4jD9efJB/GPsYnFXp6E122KTqsai9lEcB5sn9rKH52is1gUW1CblSfuF9cH7+677FcdCPvJgsAvrasr3BYKAECNCAYtW7l9qR6vD1k4lqG+76EnjbTSHZjaQFppkUPV9BqXKMAQGl0kY3Q2pf05j0QXQp42ieySLOibT+gm3fQH60RDQtqXg3THSNfAxQpIJ4O+K1hCw1htHPuAeUMdSYmVI8wp8+WvFKYLX9WuKZNP/g8iapTzaTESOtTIrxcnd0CJwKdL0+dfiNXPuENpU0VVa7mowN20BG3atcjQooZcXy0o1TpXK1nqseoCBTrYY2PgHh2tIvQY4KenDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pG/uu1Hnx4jIK50pCtMM1o6FnwuF1PpPqDuo5K8smlw=;
 b=FFVEg7ldh2WjaMfaq5gThlSEgWg//9BR+s8l3RZg5xoXM3omcm8YtUKT+jLxcmx3CiRwuWztMv3TN0LsM4kVGMOiosMmKGKI/S6I3zToRz0Jrs98Lo+L0PWnmdwJYjohaiz+Wkzesa7qVxb5CIfX1zjQ+onHYrJoF8gw2X1wgBTswndeZo/FAHw0kBq2KzZuAj2yL8VQLjCrscNUJS9WhfexZk0Ju5kOIN6H1acxt6dQw4pH1SSzPVVuIN7FnvXeQJbcdxAxOByjbhdtf0bDSz/Y+osz6g6ARLOEyAwHppVTonwmkdLcFKVKBBH8PL2TlQBEK54LCa1RmoH1/YwzMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pG/uu1Hnx4jIK50pCtMM1o6FnwuF1PpPqDuo5K8smlw=;
 b=HAe6O4HAJSJigAt9hCWwZ7e0sV6XCsbd2CwX20sVmMsNwM+GVYgQmsc52AfiA+DIT1P+YfZr3/YLbybjU4SmVgHD4rQ1jwNDP4clYmHVakFbuCRwr0qAWjIpuBHDqlMfut7YSD6KUosWe5EruI3ESGgK5luyRI4Gd9jY7c+bYHg=
Authentication-Results: suse.cz; dkim=none (message not signed)
 header.d=none;suse.cz; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5205.namprd10.prod.outlook.com
 (2603:10b6:408:116::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4394.15; Mon, 9 Aug
 2021 16:36:12 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240%7]) with mapi id 15.20.4373.026; Mon, 9 Aug 2021
 16:36:12 +0000
Date: Mon, 9 Aug 2021 18:36:05 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] autogen.sh: Detect python
Message-ID: <20210809163605.bwmvx3cfn5zaiv4p@tomti.i.net-space.pl>
References: <20210806064508.4489-1-pvorel@suse.cz>
 <20210806064508.4489-2-pvorel@suse.cz>
 <20210809115229.toe34etovoul62ss@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210809115229.toe34etovoul62ss@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6PR0502CA0067.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::44) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0067.eurprd05.prod.outlook.com (2603:10a6:20b:56::44) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4394.15 via Frontend
 Transport; Mon, 9 Aug 2021 16:36:11 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 7594f55a-51b5-4fc0-0d35-08d95b53cc7a
X-MS-TrafficTypeDiagnostic: BN0PR10MB5205:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5205FC02B7D34023A2C401B4E3F69@BN0PR10MB5205.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8273;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Mkpdxfn36b6jaODboz8JNmhAbgTIyE1G54b0jZ/lkLEnqAlh53ok1G+KTFTCOvixojquZ0EDYtIx8VF2ClVaVZW06nn0Xz31piS1EHTsWDt37O4xP8JZLdfdgizVHFRv7G9hrN7/tBOkIaAZhxG9qYIKJj/EBIA/Py3GKXP+yLVTRDBM/irsiECYEn6Ee47nsmcEkJ5Qr/fHE1bmQKY1OSwiiz/7PRKlMIo8XlY40sBsWQuqdEr/56ddCwn9dbRmafFr4QAkWoGsPWBFKGROHfnvrQfdIWDj+Bu6ZdqS10DEXr0Flfu/gKQ2P9XEmqd5uPYRlTScSlvOKnwTJmwIB1C0S+TpJruBDHKW6uGt4mPDAALfcTCvSzA8/DWg83P9SFBuGHsVW94OvM57k3HK3bPoowRGqGOImNzta5c3X4CXVzD4zxiEd7brDsx9tlU8uEY3I+tQJf2ZUJOHHdkxDdcFw73SwqHAek6j0IbCYPV+9nVV94t2ZsCGX5wDG1GEgcKI6xL628Mc91N7o3cBmhfBEGGJWkRgrJIeRFX71FL8dNOxbzq1CDiIDjJwoLlyHOumUqeXTvsM6YRTS4OzraviTkIyJPSY3SCu6dpxLsoj/ZOVW9G76SoTMzrYKP5mAJtTo/KeXGLcoh4mWPM8EVDOgUNk35+KVfNL3/h/TBIeYn6lGyW0wuQDwS0RGzjV9KZUDP3/PnV1LtsYZmAr3Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(4326008)(8936002)(38100700002)(38350700002)(956004)(44832011)(6506007)(2906002)(9686003)(55016002)(52116002)(7696005)(4744005)(8676002)(508600001)(1076003)(316002)(83380400001)(6916009)(6666004)(5660300002)(186003)(26005)(66476007)(66556008)(86362001)(66946007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?n/tnSEsZ1aMmATR60w150W2lGdY66809T4s0u6joEDcrfsPflOctYAZnm9or?=
 =?us-ascii?Q?fkDvSsptogJCwsozBOrGqQxzYvCgNSLlm+JC2QTtupzXeTBwzSqW8drOnXk6?=
 =?us-ascii?Q?Mh0cWW8Dbb/hWn+Ed05jWUgS5UrM26RE/JPNTcAyjrwq86lkUCzxsB+Q4uAa?=
 =?us-ascii?Q?XYQU0nXILKTfFSVyquzw7697xj3ZIvAKNYnq4H7QcG7Cpaw0f6XHuZKqkbEc?=
 =?us-ascii?Q?RtwLIYi4VGJKV0tmT80I5qD1iTGLZS4VAaNOIxuVXMmXXIBt+GS+aC9yaftr?=
 =?us-ascii?Q?9VQyagH4aHZdyc6LR2oMxRkAb9X9ABGDmc9BUCQu0c9imNwN63zCG0dFZKWL?=
 =?us-ascii?Q?JlBW1Cp8RWdwsf+KdmBIfEoCvVbsFmq4BWu5iX8CCCk0DCes0rfTNR2Lw4yU?=
 =?us-ascii?Q?9Lw7PkJ7Dw+4/9Og+xSGs0XzfP2wL1TjNqjBs15hBi9B6eNdlOlQIJMtABNv?=
 =?us-ascii?Q?CA+WzbrdW1SKR4rTyos6Wn8kD7C0Z7KB4Xsg0SUP/2PgFNwRxfcaIXnHmIzh?=
 =?us-ascii?Q?QHBGSOJWSoyx9V7RqvfMcd0/74KL27S84LAMSNkK2ZX+EMK0oyoxgZS4gPA9?=
 =?us-ascii?Q?CmRykUjfvU5TVjEVxAE+UCfFLfuajHnFFJtbTktfZMICmZuu34zazsjnkv+L?=
 =?us-ascii?Q?7TtzmMh096Cy5ltFFlVrj3KaQChHRSU2ZVRfsJ31pz3p0kmelQpm0dBH2o/D?=
 =?us-ascii?Q?FS6v0i1yahFV2Rfcv7BVvADXl9ymbe8nyrc1P3HzwxmK3f/u4nDmyx1DKRII?=
 =?us-ascii?Q?NPBxy8cymW3a+/ScHINOl7MRoYY33hPyQSv6VJHHyZGT/eCpHtQr2KBPkjhL?=
 =?us-ascii?Q?1PKE3myHl4F/la0IdgxgWmlpt67t1XLtX/JqZO426ym878/Bhld2iaYUwOB8?=
 =?us-ascii?Q?QnAvCn+LZlnUemv0ZTieE4pxpmvD78dFVddjyJDjYjLSAqPejIX4EwKh8CXz?=
 =?us-ascii?Q?/q10R+mHJ5msqtC8TllUl/7c5jCPZEyQETiWvNQq34zWXRFqAGuMlTIFG3jR?=
 =?us-ascii?Q?UCn6oZI73l22I8AT9BExOtCZfRg814trOL3AGY8ierFm+wJELhVWiD+qWx3Y?=
 =?us-ascii?Q?ruGpsvgAZBucYqZ4+MSUr9xRmkDswD07sV4tdMbjoK7E4qhkgCLFDgBFbXLM?=
 =?us-ascii?Q?DOdy9dVjePI7kfD5wStuuC92VTFgf4OkkYIxhayDjwPpnDjL3/KoycOw0wkc?=
 =?us-ascii?Q?BfyRVdFJ2ub1JNpiNAj8Sx5EdaswMUKiwjCIbf52r1YIT8/gtKUobzi8JS1F?=
 =?us-ascii?Q?Dm3foQT158f3jYgBZKWjxkm612Ai9rbADBM+KeeJcAwwg+BK7HecWUZmk6RS?=
 =?us-ascii?Q?cppTv6B1+IVbLl+HnJ3+7YmA?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7594f55a-51b5-4fc0-0d35-08d95b53cc7a
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Aug 2021 16:36:12.2988 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FDZy1z/fr3FlEhxYBnAFUCgkc9UNP8ifiXU5GUXG/vghG5SSaxz6SJhrD8P7TSISY5h7NSf7Ph1PVyZxfRaRqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5205
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10071
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 suspectscore=0 mlxscore=0
 phishscore=0 spamscore=0 mlxlogscore=794 malwarescore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2107140000
 definitions=main-2108090119
X-Proofpoint-ORIG-GUID: ECXzDkwqug-7mL1ZAGID8GNs-oit-T1-
X-Proofpoint-GUID: ECXzDkwqug-7mL1ZAGID8GNs-oit-T1-
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Aug 2021 16:36:26 -0000

On Mon, Aug 09, 2021 at 01:52:29PM +0200, Daniel Kiper wrote:
> On Fri, Aug 06, 2021 at 08:45:08AM +0200, Petr Vorel wrote:
> > It help to avoid error on distros which has only python3 binary:
> > ./autogen.sh: line 20: python: command not found
> >
> > Using bash builtin 'command -v' to avoid requiring which as extra
> > dependency (usable on containers).
>
> It looks the bash dependency is not specified in the INSTALL file in
> "The Requirements" section. May I ask you to add it?

...and python requirement is missing from the list too. Additionally,
please update autogen.sh python usage in the INSTALL file.

Last but not least, patch tool requirement is missing from INSTALL file too.
Of course this requires update to patch #1 in this series.

Daniel

