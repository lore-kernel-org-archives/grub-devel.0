Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EC7C9E7AD78
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 17:13:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnix7-0000fX-6E; Tue, 03 Oct 2023 13:12:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qnix5-0000dN-SC
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:12:55 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qnix4-0003Qx-4m
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:12:55 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 393Dwr3q010083; Tue, 3 Oct 2023 17:12:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2023-03-30;
 bh=z6GyV1iA8+sBlnkyHyCAli5kC3+KT4cNBaUxJ0ER/5A=;
 b=F8gC+nS+MDiI1MMYrbdomYfiqQCCb76iNkeRJJ5Bcy4Wn26siewjnaupzYcurQ67FNPg
 2Ft3Nrz0uVomB3IHXozlcm55iPJu66XBM9WglnZJmAZMRWJwt1lQrbs2Fpjscj+hpQwQ
 VEpzVHpvMWzxtNIijDC0PSptaTvcOnb35XL8WrYrzuBtJw09sZhwrsuerZELrePT1in9
 hOOwxz2aYlKtG9Ko8pFN+8XRYdmsWRuUtm/jyVGsH1HxQKWDzbMly+sQy7Zmu405Cnn6
 OAc0bylcafwg/s3DwECLAXRHynyS3ojOO8rRv2/IiEh74Wt1QhKOsxzUPKHv/bzTqK2T vA== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3teb9ud8y0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:12:52 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 393GiXRr025774; Tue, 3 Oct 2023 17:12:52 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3tea4crbpa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:12:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=L5LqYXy9/405nVXd8L2J5MltcRlTwtRyOYiM19h626DesI1kVw9J45l76pKYppwZqqYwQSMms4qGKwc1+cY83lkhu7a1BfAw1OF43OzwH16vo7h+RedkdYO4RvSGpAm/2d69c2L46dQJXDwBKi6OJYS2u0vpVEescLch6DIE2xc+2pug/ORI7s9TTguVx08XhwRDdRRFyLC/2Ny7bzEf8ug4oeHdwj4w7KSvSyQ+TiK849wqxVqCkDP8pOfVUpCJ086N8FrwmVBz2pkYvZi/48M5PRIaAr1Y/tn1AzAJjUaZuPr6rWZ+Qq4hxTPAc7k6KD4ZNXCuRN87uoqXc910rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z6GyV1iA8+sBlnkyHyCAli5kC3+KT4cNBaUxJ0ER/5A=;
 b=mMV4uJAd6KTVHU57qML6a1wQ+B1QSerinl1r84yhFxq0glo3E5bQhj/bEKdWnPxtu9BqunxC4RZlmZCvCwH2dYY/w8wd5J7PSIn0P/iF+3CrdHFUMKklXQdOY0PwQH20LNDQwKznWZezWiBVD0peyfI7ppZqUDyILmoG8ykN1JKsG8qPQoZjRFD+sre3MmYkVZndAHt4nEseWf6/+QYU9fjsuMTE8kh9So7CdSgcdX8I++Lr7drNgyWVTqK6o3CbjL6s4BW1KCRRzMgJuyIxIe8XNZynW3WgdTbD0XeVR2ukrxKLrNc1pbYTztf8muKAmd4ndeQODY+EEa2KwVeS1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z6GyV1iA8+sBlnkyHyCAli5kC3+KT4cNBaUxJ0ER/5A=;
 b=lOQ9TXGAsZuXS6Bh79tKvTF2zh/5EqoHEADNCYA3qWjhFVL4z360dQqj222lUdOZi9goYEf/1c3BbTtFMk+VafBngpQ4IvhK7d1uuJrYWVgOmKA51UorUzdaoMgjI/xCJK1TkxVmQg9XtFyRSMKzoTXnTGFHnN8ZjaPFRQy+8q0=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by LV8PR10MB7968.namprd10.prod.outlook.com (2603:10b6:408:200::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.33; Tue, 3 Oct
 2023 17:12:49 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9%4]) with mapi id 15.20.6838.024; Tue, 3 Oct 2023
 17:12:49 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: dfirblog@gmail.com
Subject: [SECURITY PATCH 4/6] fs/ntfs: Fix an OOB read when parsing bitmaps
 for index attributes
Date: Tue,  3 Oct 2023 19:12:26 +0200
Message-Id: <20231003171228.17251-4-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
References: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0003.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d0:1::6)
 To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|LV8PR10MB7968:EE_
X-MS-Office365-Filtering-Correlation-Id: e3699db7-4d32-47f0-6093-08dbc433f8b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: F2z0QwWQ0z0xGYxL4purjmgfSkHkFm98eTVz9V3iiQi3KCByny540Nxa5/4oesBK2QZ5sXEYnYW+eMpriVXTh0xwCcpNLqB2Wz5woDKtjWDXmrrZIBCECvUIy0t/izR/fh4g/7u3fxJCAbBuPa9mEJH3UZCyhLW9WslQI3wvu14B4uiKCdj0JFNaPHauqMSWdSTQmEDKa0Xy2D2EbUPPPE/YGOv8eCjUa9gdR5+suQhuQSDeSUuN5Crrtw4fK9V8qKEKxNvoOA73mAbttKIYJqn4sM5piCKI3FJpt8fPnHBDRKdwiyd6g5TigEpIBs5bFTfTcMadyfooUSrnxFas1RVEHp/VFCeVNXYh8SelFzeh8/8VtJVhu3IiydWtQzAA2+BZvuJc/YO0s9CT+YkpeU6/bZZB3A6Aqqksa3WLLHIbK+Ylg3mwizHc6vTBf1uIOQ2Xag51Sm+bdFKMbsV5sApHmysCY8tXprvce5x2M03zjezov7XUs5n63KqYKZ90y9EdrKzZ3c3VgQ1CUU+vxZzpI1hbacRttta8HJ6rmGO7aff2FtNE2go7iAOElD57
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(136003)(346002)(396003)(376002)(39860400002)(230922051799003)(1800799009)(64100799003)(186009)(451199024)(6506007)(6666004)(478600001)(6486002)(2616005)(6512007)(26005)(1076003)(2906002)(6916009)(41300700001)(66556008)(44832011)(66946007)(5660300002)(8676002)(8936002)(66476007)(4326008)(36756003)(316002)(38100700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9RBnAtvHgtEhgFC1Q9SvMyEtZnsaNFrlBsSJSMD4lKjYCrdYnGNUlhK9quN6?=
 =?us-ascii?Q?1y6GQZWfp9ObUJuKO3VRtvAcq2lMtMeuC0OpyKV9yICqv40AwJ4CN0z3w9cv?=
 =?us-ascii?Q?84pR85IYTxcPljJwtyAZOPK+Fdz+ze6Te6U89J/ds4b0zlCzQLfUNL29L0S6?=
 =?us-ascii?Q?E45YeWUIVhebnImgFJwftZcZDV+R3Ho6QDc3/ld9HNFDON7n1jiVoIbACLJR?=
 =?us-ascii?Q?bAA7dQZ1TDaAAY5UuaiQeHztvWEPUqCR9gptov23a2gjN7Qrcjysx1j72SuT?=
 =?us-ascii?Q?YKzwaFbjjcJamjG310ZzO0nAQVuVc5vGbm6T82jlqnRNP1TzIknDcCYuKO2W?=
 =?us-ascii?Q?8MULUGZtBRLGjQncX0muVR4gexDrm27kmHSAY4LV/RGneIUWFirhJujt/QJQ?=
 =?us-ascii?Q?0vvxyJ5GtQGCoTTecA4HrDVxeZ6+nekpoZoUbCJPvGOAEv7PNhkLC45Ioiq4?=
 =?us-ascii?Q?vvWM3frnJ6sDTQs752UwojaVCuCZoYWARh8Uygej/xOmuA15YYE/fj3t89Hf?=
 =?us-ascii?Q?GwSkEvseDjGicjkd75ymqD0JT4OlIs+7gi0vyiMxHE9KNP/KUm0dfYiNVlrt?=
 =?us-ascii?Q?lJJjWHj4yQ1sDgZMdGy0xqcfOEK8GqbcTmxChQ2z7IpgZawRD6mXBwuouGGJ?=
 =?us-ascii?Q?zqaxnPFE5rYi/i/LYlNtBJdQztPfsa2fTCxmbEQfxKEAe6GzbpP+83aLt0b0?=
 =?us-ascii?Q?w1SmE66t09uFevCB+XeJ+eEmW92cIggkI3eCSDgekMJAUup+RbpbsUPB3UTn?=
 =?us-ascii?Q?MtTcQXH3uzVJ2kyCpjk+engyyDAkwH/3PtUTq1KAi1nGbTRYOWtf12VAo9Z0?=
 =?us-ascii?Q?owrd5SUgU8cTLKAiU+03+DDUM8Q4NY8GBybxfevcjcwh5PpR6EbGiz27JHhC?=
 =?us-ascii?Q?6mSgna51fPJzIUQCz0FxbUvCZ48HO4IP5A2W77jaBWz9x/mydiq367EzzxHi?=
 =?us-ascii?Q?5D+bnE0FdifsnE1Au6Zok4gwYzuXMUUy6T7DtfVV0NLIZxkbehR3oVp4LlcD?=
 =?us-ascii?Q?PGZDzfswxkzOeC/NC8LvcLNHJn6LGprqbBB+pSoTloORVrGN76tdEzymfXu5?=
 =?us-ascii?Q?LIRKF2oH/lramCzorZghGiJnz0QlLAeRNr6+LPvwrcbDx08QQP8KmOKSrTda?=
 =?us-ascii?Q?2an8Vtti9RlZLM9ydRPOcq4sMb2R6qf4YS9qq/8eAkn8lakUJBGugR5sj3iT?=
 =?us-ascii?Q?4N+q83TEC9VWjmvFOmJbFaWDcVCfkihyhVXUrBMyLUbQxIg3l6NqVgpdBSLL?=
 =?us-ascii?Q?bRdChK0K8Y8glVYLA/kgvjXCto+jWeEwHQN8+y94amB+TPagkq2VHL37sNXN?=
 =?us-ascii?Q?FGIrVFzJTd4x/kwqCuJRE5QbnGpJdRERLfyuUHYLdRdbxQ4vnEGT5X32lNfl?=
 =?us-ascii?Q?IuG37YCx4DP8ULYpfvbMY2mOk6ggXAGfFNadQPFwjQ4qqraopBGxJBnT9PA/?=
 =?us-ascii?Q?1JnYtoNCrNWsh1XFmvcaRFpF7Sy8ouQzNsqgkfgBYU2nghU3zh6c7VPqL6eX?=
 =?us-ascii?Q?7IHDVPa5MyU5s7pYLUs9YuZ5pH2YUzoagHo0TVYhzpDWqNYzOJavvAx1KW9v?=
 =?us-ascii?Q?Gw51IHkW5Ibt5IKhXr7qPOce5n/COCYwlnhHarRP?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: kFoAQSYkM+7a5udxkSFbLw9htUx95Rwi7HhsXSFjW2uQLOv6i+xwcZDqjYDP/svUqMTmxRLvVc+0dWPtPv87CW77xDCsiohw+Qd3cHGj0Jvdj/2JI39DSTX3YjkGXYkbBtjLCYhLOdX5avzI5jvFoXJMizni9h9cGcI0SJ3BUA3dFzRw9wIDdaQ4v5rmqpla0xWEhvrbks7K8qsWUkqFfhwEWBoPOnLwsspxD4pQGko4zuNwy1WmthRBnOseh1DLWHJLsGhLMtiMIjkq8+FNHuyGlsD6rKMc2brZFPNGVvxou/W7vEHkKI8II4jZPMKQpWzY7B6HDMjPGwDA/sS5jVtSJEzwe6o8CFc+2uSv31dWq4lyl9QmrL8QbM5aZaNlna3iAHY/ZFGJqfibQ3aGiJbmdfjlpEhigvRYqqBtW5+4+jbkdeolUOo8GPIQzH9mjdJZ1VUY52IJKkMu4XWPElsi5kAnkPbuX5EAJuCE3QZ5p3StpE3KnjdspUoAdjKlllLzMX199gEtxWCw0wtZXTBW2RD5FavgmBvZBbu5oHnhaYusmuLMYndXp/dqbi8qDk3ilAd/jyOOuk58e01Zs2lB7qWKglApl/IHYg8Bqv3fx8IJjVhOGiomTcI+y+vKUy4kCzPzz34/b/0YMnEjMP5g+1MDPJUeMpWrxgYOq4zwPsD0qlzx0FKiudtKKoR1Cn+1CgJFni4pj54ON3vgkM9ZykPSYJh1dIGToFtHVhmTqIiqFykjnxIEx581dIgKWM8HQnvAW5Usp4zG4VQjIQ==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3699db7-4d32-47f0-6093-08dbc433f8b9
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 17:12:49.8963 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7PsVAKbMUTBVDa5dQwBiOME2mbhCFK2tNRuCwf1cx/KvEKalBFcocTmmt0XRfLp94q3Dv60Lw0JHFiTNrv6dVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7968
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.980,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-03_15,2023-10-02_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 bulkscore=0 spamscore=0
 mlxscore=0 malwarescore=0 phishscore=0 adultscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2309180000
 definitions=main-2310030130
X-Proofpoint-ORIG-GUID: tEXKceQ-yAigSVV8Y40aQqWTdC3SwGJs
X-Proofpoint-GUID: tEXKceQ-yAigSVV8Y40aQqWTdC3SwGJs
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

RnJvbTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgoKVGhpcyBmaXggaW50cm9k
dWNlcyBjaGVja3MgdG8gZW5zdXJlIHRoYXQgYml0bWFwcyBmb3IgZGlyZWN0b3J5IGluZGljZXMK
YXJlIG5ldmVyIHJlYWQgYmV5b25kIHRoZWlyIGFjdHVhbCBzaXplcy4KClRoZSBsYWNrIG9mIHRo
aXMgY2hlY2sgaXMgYSBtaW5vciBpc3N1ZSwgbGlrZWx5IG5vdCBleHBsb2l0YWJsZSBpbiBhbnkg
d2F5LgoKUmVwb3J0ZWQtYnk6IE1heGltIFN1aGFub3YgPGRmaXJibG9nQGdtYWlsLmNvbT4KU2ln
bmVkLW9mZi1ieTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgpSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUv
ZnMvbnRmcy5jIHwgMTkgKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDE5IGlu
c2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvbnRmcy5jIGIvZ3J1Yi1jb3Jl
L2ZzL250ZnMuYwppbmRleCAyZDc4Yjk2ZTEuLmJiNzBjODlmYiAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2ZzL250ZnMuYworKysgYi9ncnViLWNvcmUvZnMvbnRmcy5jCkBAIC04NDMsNiArODQzLDI1
IEBAIGdydWJfbnRmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKIAogCSAg
aWYgKGlzX3Jlc2lkZW50KQogCSAgICB7CisgICAgICAgICAgICAgIGlmIChiaXRtYXBfbGVuID4g
KGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8IEdSVUJfTlRGU19CTEtfU0hSKSkKKwkJeworCQkg
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgInJlc2lkZW50IGJpdG1hcCB0b28gbGFyZ2Ui
KTsKKwkJICBnb3RvIGRvbmU7CisJCX0KKworICAgICAgICAgICAgICBpZiAoY3VyX3BvcyA+PSBh
dC0+bWZ0LT5idWYgKyAoYXQtPm1mdC0+ZGF0YS0+bWZ0X3NpemUgPDwgR1JVQl9OVEZTX0JMS19T
SFIpKQorCQl7CisJCSAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCAicmVzaWRlbnQgYml0
bWFwIG91dCBvZiByYW5nZSIpOworCQkgIGdvdG8gZG9uZTsKKwkJfQorCisgICAgICAgICAgICAg
IGlmICh1MTZhdCAoY3VyX3BvcywgMHgxNCkgKyB1MzJhdCAoY3VyX3BvcywgMHgxMCkgPgorCQkg
IChncnViX2FkZHJfdCkgYXQtPm1mdC0+YnVmICsgKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8
IEdSVUJfTlRGU19CTEtfU0hSKSAtIChncnViX2FkZHJfdCkgY3VyX3BvcykKKwkJeworCQkgIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgInJlc2lkZW50IGJpdG1hcCBvdXQgb2YgcmFuZ2Ui
KTsKKwkJICBnb3RvIGRvbmU7CisJCX0KKwogICAgICAgICAgICAgICBncnViX21lbWNweSAoYm1w
LCBjdXJfcG9zICsgdTE2YXQgKGN1cl9wb3MsIDB4MTQpLAogICAgICAgICAgICAgICAgICAgICAg
ICAgICAgYml0bWFwX2xlbik7CiAJICAgIH0KLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
