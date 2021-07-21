Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m6D4S-0000Ik-EB
	for mharc-grub-devel@gnu.org; Wed, 21 Jul 2021 10:19:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45532)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1m6D4O-0000Er-T8
 for grub-devel@gnu.org; Wed, 21 Jul 2021 10:19:34 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:2342)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1m6D4M-00008d-Ci
 for grub-devel@gnu.org; Wed, 21 Jul 2021 10:19:32 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 16LEAhld013148; Wed, 21 Jul 2021 14:19:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=MzUipfqKxVbHjmyUS1jBjOS0iXNkNW2u3PpHBChd4ss=;
 b=GfELJFAkNAnJM3Z36ZbecXu3bsZ+JfRXwEZrgSIYLhEK+K6Foxq45/qTQdtyv/B7TS11
 sqM+OMwbJa4ACFw66QBpoTYsS4mySV8QWcM9KWuz396NAh9iS8161QpOlmnjwQrf22aE
 UxDLFXvWoYxs4ibTtIuYxu28KyWOcAxHq2jjm+MK0JiJ5vDsJSdujRRVfPcGX67+SCIx
 g7afGlmWa4hh/LtX3XlkvFDiGO+tHgk2zmm4QA2zqlVxQVWosZadAtDvAWVKwFaw6oZ4
 rkUvRhwFf0osQBzMfM9zMgeB00AsLJzYVgKNB0L6xpqWrViHsG1cQaXJIVTjEQXxezll Tw== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=MzUipfqKxVbHjmyUS1jBjOS0iXNkNW2u3PpHBChd4ss=;
 b=fHDEYN2rV5eWcHcryB6XvAarKWVB8UgzrPhRVAeCIocBeXTxrfTgcbnrIecDP+51NGK2
 mjqhqM2j+PkI1q0RCUhjcB2dH97FkeHLS5xw0tR0aH/rTQl6rotzQQexM9Uiuf71WEc4
 gLDdruakwySJn1bv14XuteXyTSYYxHKrWl4Q02l5BMgDeckfyrFlemf6WKCDSMb/D+tf
 /12w0ejxKhu53NZB5jEYcgNKhpQdth9qW/lQSotrrp7wZ5sm+aNYbFEFqxujAqb8MxMx
 z+CJx92pc5ZhVbvzX23Wvu6W2/K3HCjJz2DBadXWWbB+DnR53cmOigcXbMC6UobOB2rQ /Q== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 39wvr8ayy1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 21 Jul 2021 14:19:19 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 16LEGO1o009270;
 Wed, 21 Jul 2021 14:19:18 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2047.outbound.protection.outlook.com [104.47.66.47])
 by userp3020.oracle.com with ESMTP id 39v8yxgfy8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 21 Jul 2021 14:19:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=chITOYPFr2i2U4ZXobhILj6qe9DatvFKV5cOkfC2BxvYIqKouL8XnbGGS/85w1zdhs4jy9bYJ4l4uXsMgQLaibi7JPgswEXEyA8RAlyRv8HgfQAFmakPN4VsA2GIZUXRrwi+lwtO1/qKMixorLfO5/02d/BZxz7JpRqOChTnBOOph+L19pYPzwkbE/EO7vGQJsPYGfWRE3kWbYso3Bl5I5w42SJxeqtQai7Zjg3Sxv1exS18FfDLaYUn7H/C5h1kZzTl9yxnEBBFoXU5oEqEVMRCNeWRf9um8t5QU1fSDdQlQ6Yr2zzLd/GKegp2s0grSJJJ6yGCNNCNHQrByT+4hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MzUipfqKxVbHjmyUS1jBjOS0iXNkNW2u3PpHBChd4ss=;
 b=PWtMdI8The8cb0/4llxX1x63T4jB38MHxC6fbDyDvcbKrG4+VuVsYCwKYzrR2kuicgjZMK6avYdy+hRsv13CjWrIcdF/Nz4izgRb21qoIDesiCicwUHNh4I+psJEjKWPJeQZTu7E+7gR294jF+4kBk2YezipObhjEcCNgBcgZpMMJZi6y7VN5SKrGVbiYW+RqZqRN/YyzjYDEKhG3t/bfM8CjXHAEHM6z0BeEh7LZnc7oWrKGkt3+DPTIgQi9mFqVKgr1swHBjHM+8tdy2l5PV5UgKZj7wbgeXT6EJQxPxHj7ClqY6TLzMCOKy/sW0SZcVlzakrWQ6F6mv3TfcnnaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MzUipfqKxVbHjmyUS1jBjOS0iXNkNW2u3PpHBChd4ss=;
 b=0Q+kdtF0GI69UbF9goBuEINjWgj8AQbxas2s4PyieWUdnnc+NvCgdieLCIv78InBiOZzsbtBLMZiGsK3H9h0BFQcvq60BtZgZLc5Zr8UC1lnNADM82hGPcVSbGmCA988Mt4HCtRr7wS+qXQhpOtOg1PjA2oE0DODjulbviCG3Kc=
Authentication-Results: suse.cz; dkim=none (message not signed)
 header.d=none;suse.cz; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3363.namprd10.prod.outlook.com
 (2603:10b6:408:c7::33) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4331.21; Wed, 21 Jul
 2021 14:19:16 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240%7]) with mapi id 15.20.4331.029; Wed, 21 Jul 2021
 14:19:15 +0000
Date: Wed, 21 Jul 2021 16:19:07 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org, Michael Chang <mchang@suse.com>,
 Mike Gilbert <floppym@gentoo.org>, Jeff Mahoney <jeffm@suse.com>
Subject: Re: [PATCH v2 1/2] osdep: Introduce major.h and use it
Message-ID: <20210721141907.72rm4tbsghmcn5u3@tomti.i.net-space.pl>
References: <20210715153528.16233-1-pvorel@suse.cz>
 <20210715153528.16233-2-pvorel@suse.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210715153528.16233-2-pvorel@suse.cz>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM5PR1001CA0019.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:206:2::32) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5PR1001CA0019.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:206:2::32) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4352.24 via Frontend
 Transport; Wed, 21 Jul 2021 14:19:14 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e51df0fe-09ba-4ff2-93f9-08d94c52851c
X-MS-TrafficTypeDiagnostic: BN8PR10MB3363:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB336344B286F219EDF0C27EE3E3E39@BN8PR10MB3363.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6790;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: sriD6G3xh6Xh3ZYrIr1aTfs58AcgHyYF32W2650CkSbyyVt5JJBxmdhKckIATQlHgqrQa9qN+hHKmQ2Vuh/PZoNIC7/VEJp/Rrdzv1gB20C/nTynbXc3c8i1+FxsxgO8Z9Dafc7XsPRTu3nHde6tCO6yQtQZYtbMVFZIjDaj5ioza6Wye6IL3MEHGVoXwAzv/60ECZe9+6v3uGF+xtfLBoQEOoErPij9RybW3gFedwVr7Sa4O52o6Zq8ghM4Iz8Pg6w/bRzikG1+saLB+kMzJi4qCJ/KAB5OW4NEIJn6UfB0nsLwGSKJpYaSdz9Y7/3Dr1svNpV7ALCH6UC6L3ngRA5j0kL8tJ6QRLXqIzIYKRHjtTG912zm5JcWWegTBtYQhyeF5Zml8ca6hghVm9iwWgBAqKigY2lsWz4zPdebJoMIdOn82X/XJ4cE17QPHeQ/zs55UQj/XiNY4Ko7KeF3Qy84RrxNRSsDVYT9nUWdNSjhiPyD8ybTU+/O7b0VXB1hEAVijuwqQmJr20WXVk8uBvTke6mmNMNBcixV9g4Gbj9KKKTSIRv4gJNEowXxwdTGDqgox5g/O+cmfPAc6QmAsO4/C7SCYd4I2V/rSzVmpMyPHlsZkzwIgQTcWVuLMcGGH0MfjYT2QwWbcwOojqBtuZLGwtnQPiS2cxawRYVlSZEd8V44J3wn4tASNIFtFrltBeRsXD3+uq1yN+7iYAXovg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(376002)(346002)(366004)(136003)(396003)(478600001)(1076003)(4326008)(66556008)(66476007)(66946007)(9686003)(6506007)(54906003)(2906002)(8676002)(86362001)(5660300002)(956004)(26005)(55016002)(6666004)(38350700002)(186003)(52116002)(38100700002)(8936002)(7696005)(44832011)(4744005)(316002)(6916009);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fWHRaHT74qhTOhKDyamTY1ElsEZbHNgn26w9d6IWsdILqyYtoNA6GdY6iM/9?=
 =?us-ascii?Q?h1xPnQsGC+KT1vkGbSNxvUE5fLiZ93Ink33deTUEJaccDUdDJTjlXrprEr0g?=
 =?us-ascii?Q?vqU3qjVCArUwYRnDAQ5gFfE9lNfr4pYLbid8DBpIp/91ofTfF6Ts3dnsXiYQ?=
 =?us-ascii?Q?94JYt/7/DKTq/cH8FsQaGZWst7bTbM8HJAQr/smgmT54ixMHjY/xgnAsMstc?=
 =?us-ascii?Q?rKtNSBwqGH+Fgn9zHtnrIdzuhMUVZUc0b88c56dS/oWZUvTtdHdLbtjfip71?=
 =?us-ascii?Q?RwyHFlFUCOnWwSD2vJKberxGLRqbPlv2CVIGJHvFdvyT92vtI6TOSLHc5AEo?=
 =?us-ascii?Q?Z/J5xCCtrXfn1Olmxf953aDinlz6fPmv8tQSDULXrtusDxXaTguf3/bkHIo4?=
 =?us-ascii?Q?VmrN/DHuLawi7gAugMzomtKe0wia4cBjSeNoGaAbJK4Hnulj6C88JFRaKTzc?=
 =?us-ascii?Q?T0y47+ML4HY64iBxL5S17sbOHMCeS6gU42ck4yddtOhn3gGxQj8kPvN0RA11?=
 =?us-ascii?Q?O6HJoW7p7qYNmOvPLJ3DVBIWG1bUKdhcqi0g2bT4vwoBBI5PUubvl2Q6T9ao?=
 =?us-ascii?Q?PNfyT5kUXMJsm5987ZkC3qesfa2OJ9fHppxxCTkzTEVq5eAxQZJ1M4ACa8Ho?=
 =?us-ascii?Q?dNYtYY33+yYY02crI1K6w4H80ndG6STYchP78Ha45r0tmo17ExjQfHUYBu+C?=
 =?us-ascii?Q?eyg6RWp1xqglRKBV1stxJmxhtPwTMgb6loCKc4Bm//dESKzeLjSzIRK+GjCJ?=
 =?us-ascii?Q?dqIE3g1bKFyXNSVJHmJCYX+huHe776pO7pYMHQoYwsjA5wYJQMPlPfS+T7X9?=
 =?us-ascii?Q?w8+OQVNIe+WVXAkcS37lQebsbhJPPLH46sB3vU800Qlt1VGUfDbayoOFQJWO?=
 =?us-ascii?Q?+AT9fWnduweKULAFBiw6VOnDd2UteiAybqauhiotN2tAHaGs87oPnCSrU0Ht?=
 =?us-ascii?Q?f2p+0V6JEBX63d3yk+7ayctGN6NuqM+yXsFVGpzR1ZqI790xr9UFf2pzq9qJ?=
 =?us-ascii?Q?1WYuNyV5Dh6pr2zwOEl5l9hvAIRjDAQeh06sAM0go6Hmn6eBP8Al+cqnq/Lz?=
 =?us-ascii?Q?M1Niz3qOr4vFpOxXvWWJdRFgk1R0JVNCKWZCGZEilQlkYybuUlkXqh4mkovz?=
 =?us-ascii?Q?j0UVB6cPaPEmTd2jXPi8k2+ylvthJUj90gf3jGE+q6Sf2D1h1NL/K1K2iqMa?=
 =?us-ascii?Q?7Yshn2gwVgKsZf3gako8C9GtKuaEjy4E93NAI4ejrJF5iJ3q9U5lK1/bkEao?=
 =?us-ascii?Q?HAlYlJAlvEh0RMWkrkeRBw7Oe4sPk7qyJO0O/SjoIt3UjlzcGwplWicGlC8Q?=
 =?us-ascii?Q?3plJlsxMaf7IjweZ1z/R2YXG?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e51df0fe-09ba-4ff2-93f9-08d94c52851c
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Jul 2021 14:19:15.8305 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lmtp2vLq2FOyjjwu5UNFcMT3DMJzJyBPV+7nLhXt2jopMx75XASHXKQQXnbygisotMgKOyMMtvPYRdLk1CAulg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3363
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10052
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 malwarescore=0
 adultscore=0 phishscore=0 suspectscore=0 mlxlogscore=999 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2107210083
X-Proofpoint-GUID: 7lafFPmoC91oGj-gDlDpUceMOWcMVxwj
X-Proofpoint-ORIG-GUID: 7lafFPmoC91oGj-gDlDpUceMOWcMVxwj
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 21 Jul 2021 14:19:35 -0000

On Thu, Jul 15, 2021 at 05:35:27PM +0200, Petr Vorel wrote:
> to factor out fix for glibc 2.25 introduced in 7a5b301e3 ("build: Use
> AC_HEADER_MAJOR to find device macros").
>
> NOTE: Once glibc 2.25 is old enough and this fix is not needed also
> AC_HEADER_MAJOR in configure.ac should be removed.
>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

