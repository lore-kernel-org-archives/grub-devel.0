Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CE91AEC8758
	for <grub-devel@archiver.kernel.org>; Thu,  7 Sep 2023 20:01:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qeLAv-0005Xa-D5; Thu, 07 Sep 2023 16:00:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qeLAu-0005XC-FL
 for grub-devel@gnu.org; Thu, 07 Sep 2023 16:00:24 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qeLAr-00067T-W0
 for grub-devel@gnu.org; Thu, 07 Sep 2023 16:00:24 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 387Jfq1j021511; Thu, 7 Sep 2023 20:00:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=5puitY4V8B3v55E/oCF7ZvszCoK3p4ByMdo2BbiFZgs=;
 b=0GgLOrXrSHf5kQ4GQM7hEAunpXyVb+vk8KXsyaBpS1PbZYVSvBzP/upL3G9ozR4cnaiJ
 ZfBPqYpHMcl/wlBYnIGi9UlaPyQYicymq+Th1AyK3vHOvBy9TXCtzzHOwy52ogDcyr/Q
 VcaZXyNE44Dq73qbtQd35de0nmE3zJ5aZiSayfkvdHJqFxOaQJmlfurGbVlMvOQiPat5
 F62KD8+hYbDmjGgFTKH9H22Iry3gJgKN7NqBaXdNsuh9K5JpBZ8sFTZMZNmOfj2E7qaN
 eMShkRsixdbTzZOSUCuMTeJfP5GvmjnYpeXYTHjkmDcaXUCn//LDYHDO2WvvKhBvzYRa sg== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3symwc8126-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 07 Sep 2023 20:00:19 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 387J4imo004557; Thu, 7 Sep 2023 20:00:18 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2173.outbound.protection.outlook.com [104.47.55.173])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3suug85xk6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 07 Sep 2023 20:00:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PC0nT0IXFsEzl+7S39c/4bAm54n3zPzzwGBnIU9iYYvLU1PpxhWJZAHhXgKKqq2IorqMpL9478L7KwInEvSMLQNYCheFdSt9+dRj5hgHk2n+MTkv7l+x39mczBACBSmmSCVoSIPXjjliefvE/oPVtUOB3v9FtYrWjiS9xmMPBTBAclWoR6KrPvOP1uMLs6V5LUdun1LavQ97Lt5+taP/gwX19IdR25gq1VORQ8k0X1cvyoUL4s/ONk8aUgHa/up30qW4sal6jV891ard7BBS0F7T//v5DCqr0Jbe1BOC0cSHkfAk3CaP/IeCw/t9vzdIuvn6cz2QPRd3T99p1W/jsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5puitY4V8B3v55E/oCF7ZvszCoK3p4ByMdo2BbiFZgs=;
 b=JNuJqjDNaO7AbgG1ZG5APjMbfC5xeSzXqVKVD2Tt9hAq957Pg07EUDmmnnLjKCqhw6LtTbI6JWy2BCQsiRtKSdoXev68KAx9/8VGWtU0c2daPZExtTrINnohK0Lp4L3LxGg1L907UIAURQX75IigAxbvrlW/CIm3ib7XMOazvYLkLroWcGsSeEE1SQuKgS2VyNqmUfU0uIOEGvd9lOsZ+3M8nCWhtWvFqNBTnP8WIQnIcTCb+iFIRXCR6YNKNePbD4YIbAmycfLBb+7j0aD6FjhNXrxkEPnWu7h98jJm5Vt2UhTNHQQ6I/9BrcxTzfsJYLbO2vn20vamaJNiwc7AqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5puitY4V8B3v55E/oCF7ZvszCoK3p4ByMdo2BbiFZgs=;
 b=cnHLF9wGDguklKnYXeMOiDp5wMNAxD3mxJ4DaKeRhru+/7hkZwhtXu/ubn3rZrnZ96aqeLVMX6+tV/IXcMzKsPwFFPfjhk7BJCXQW4HnEvQAAPUywa8pqgA0TxiNDzLFVpVATdsGvM5xyuwEH6bdKQxbq7BfwLHEA3a9zHNCbOw=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by MW5PR10MB5852.namprd10.prod.outlook.com (2603:10b6:303:19c::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6745.34; Thu, 7 Sep
 2023 20:00:14 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::7540:7f6d:b62b:90c4]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::7540:7f6d:b62b:90c4%4]) with mapi id 15.20.6768.029; Thu, 7 Sep 2023
 20:00:14 +0000
Date: Thu, 7 Sep 2023 22:00:07 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: grub-devel@gnu.org, Julian Andres Klode <julian.klode@canonical.com>
Subject: Re: [PATCH] loader/i386/linux: Prefer entry in long mode when
 booting via EFI
Message-ID: <ZPorx1dPFAeS8lJx@tomti.i.net-space.pl>
References: <20230803132409.2259897-1-ardb@kernel.org>
 <CAMj1kXEkRSZvd-txte735EZSaB2ff-_Kh+TyYJSEmik=+kMDNg@mail.gmail.com>
 <CAMj1kXFZ_oAHHgFSJtV6R-D7+Bfow7=7Xs5unoHj9oeFZsZ8ew@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CAMj1kXFZ_oAHHgFSJtV6R-D7+Bfow7=7Xs5unoHj9oeFZsZ8ew@mail.gmail.com>
X-ClientProxiedBy: BE1P281CA0390.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:80::24) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|MW5PR10MB5852:EE_
X-MS-Office365-Filtering-Correlation-Id: 6cb19dbe-3c0e-4207-039c-08dbafdd0cca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: b8H3Ofmc/L8TukCjH60hd74LCJPjHH3kjrkEK8/9F7ayNCFxRdx5gD+OcpwaMxhnijR3xYp5cQQBK/EIzvxhe/GmmzllLymt7g7NmqvW/I6pitacK8P9T62TyMtkukt7r4/UzBby5PjVorM2IPMjm2hkAr3+3rgxUi4Ts2VBaRv3Uy8lQ/Q2hbR8RWZbfbvkJxsTLTzWuUX+8dnqPBj5gg3t8Ri87QMu2N4QbxDfZPIWcTbvWIDt0JaVrYK6Un/p0rf5l+eqTWJ1rD9E5QXV+Kd/zCdUOe0SZU0gnw+peccWCIGZD2M4McJip/oLsTrOX8fvPjZMVok0Ua8K/H52FYQzTcXIhnv21uV9ZfmSGmyCt/ztHGieqFHSKWn7J1YKL/8xqdhTk47yLECk6RXqUOcQ6GsdnOZTc9qsToPvpNC+9D/Qc1L5YJVEQ5W652J50w84NoZ0uXdzQB+s22hfUVFLrT8QPpo5AOU+RJtzkzket8xgTDVJG1cNrbzUi52IzuN7qrYSA5l8nnURq7v1iEswwu7hIjODH51IluKvUoM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(136003)(39860400002)(366004)(396003)(376002)(451199024)(1800799009)(186009)(2906002)(66556008)(66476007)(66946007)(6916009)(316002)(38100700002)(966005)(478600001)(86362001)(41300700001)(44832011)(8936002)(8676002)(83380400001)(5660300002)(4326008)(9686003)(6506007)(6512007)(6486002)(6666004)(26005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7sUiDLjh6pXkc1Iua23dCALUD01EawlBUGKtheK2u9Ar7C6gm9Q4jcnzv1/U?=
 =?us-ascii?Q?WUx7dbERHBh82d4nLTjqXvb1ntBh/sQCRZyTjxI7yJ8QupHwJmBQUsda8pg0?=
 =?us-ascii?Q?kvn6Td/JJD6raE3oBDEcIs+MZBuM9foFPO6FpfzCkUNga1TngQqsoFGSotcE?=
 =?us-ascii?Q?Y3iC9ta+AlEDG7qFSYR54zIGAOrb8H4ofzup0u0XEZPqWb06QJMf9lWklDaU?=
 =?us-ascii?Q?SkUetZg0OS2C9cfv9CIzeM9soMo8eBgywhWK7OVbyFYUcHkG8NoZEjdKZHKZ?=
 =?us-ascii?Q?7GxqHP9QL6nRBHLA9AeeEIWO0F/Ab0wJj90X4wWxvK9K6Im/uaF4x02Sps0x?=
 =?us-ascii?Q?eN0qHRq4JHmBdCK5M2h1NMBHo5ZgefZJvDXiVnVCAyy0IALwF5CGFR/YF3iN?=
 =?us-ascii?Q?3eulMT0POs7JWqCZ/53IkvUk0KLoE4lLNgBTK2wIbVAJQ+dh+PfLHDEgLMrw?=
 =?us-ascii?Q?7fXtUozuivIdPaYwVoTc+1MK/YtfDwmQVrCPNt6f2JjHvGPXBbk9Vln4pvqU?=
 =?us-ascii?Q?a5zXIErIkHVsIx4z6pDhJ3cTUmua/9w3ZWRvv7vdbFZjT8ooQC5MNAv2jSk/?=
 =?us-ascii?Q?8WEs7m9H4k5q5hKgpW19dG1LV7jJin0q7LdTi7MI+KXH9SQlRG7V30FsRx4d?=
 =?us-ascii?Q?vVXHM4fxuRQMmP3nqDHIhO5uluDP1IPNqAVrEB0EO2StflltQ4W/O//i7wLI?=
 =?us-ascii?Q?RMYSE/D0flwDCI9yLXDGDD0KNH6bIvEVBAw0Xbw77nq+8a2k+mgg+WXzUDmO?=
 =?us-ascii?Q?kX20aHNUHL5cZSuNt6wTFrJdBLA5jdIIjCfy2ZW+RCR8qS7yWz6m44VnXV/u?=
 =?us-ascii?Q?UWKUfEIdVfxwruCNKVJNQmSLojbMcYDXA9jh1Pd3gu+d/tk/Ea0BeRvx/DkN?=
 =?us-ascii?Q?r5LWErvZfnjKwxqBaXcoyNduka7bethUyTMR//0Zx7zXi7AICuURrih0Bv5D?=
 =?us-ascii?Q?f7yrgMB7tTkhgKLPBNCa69zo3Lop0U5qqbDL0t1iKvDbC+9QAy0B5iCmQY38?=
 =?us-ascii?Q?WCE2fYGGgi455OLr+PtDkC9EHcF/JOAYSUUFV0OL4LCVCdpw5nB6Xx8MQlw8?=
 =?us-ascii?Q?+0KsICepSggKuYyH+5P6yLbh61c7bZQbm/fbZKH2zy9fSxsRrZPrArGsG8p1?=
 =?us-ascii?Q?hNiRjDaTxY5MvjL44Y5lBtaoa3NwKJ4ZjD5TAvvlDjy7CIcSlN5fbx7JYDyi?=
 =?us-ascii?Q?gZXQbfPBRu8ZatwMDNKWCzEplj3hA58tR8mlR5ukzGzi3ajOEtH5Bxk8jVN9?=
 =?us-ascii?Q?KIjnme5xruaRgkSTABimHanbxzsTHfolzdl0aJhKDZolVXDpW7+OaUE67dYV?=
 =?us-ascii?Q?uOrvw6VP11+F/PONM4QQuHdbNXIkfk9vB0YRNddYEZ1nlS1p0ARMkRsXd7D3?=
 =?us-ascii?Q?vm87trYQl9aTtciidCH0qP50XBhwE8z7CsqzeR4Pbu/6E64vhzzPHW7arVWw?=
 =?us-ascii?Q?fi2NUh2gfzLvU8RQDqOxmxsOpIAnfqgUXo8pk7cPkPe/3Kq3j6mgjbZt5AAk?=
 =?us-ascii?Q?8yCbtRCmmTXoKkzTkJtlT7OdMmwEFUZZ0+3mY4jTzScC5QTB+lYq/muWGKxF?=
 =?us-ascii?Q?eSyfx2c8iwE0t8Ok7GwRJ88EEon1pmDM1Fpz5UNR?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: vxf6u1UrSowBScYJzSKjeEhaIGQjWk/s94m8UmeUllOKxwnk1PqoUaypTN28C3fDVrMJ6/Zo14WNrRuIYMp+vB+F4zmerou2odWOJuaxqrnxp8DC6r5VYccdOk2+raySvMS1byySnVuenGH7tfs0UjyLuxPtiD1JYoDANL9Ob6S0/1pPMeQfLSPVIevVyxbPj3KFIWn9BBHHE473ngv6FEkIv1kn5548UehLloD5nQLujZIXcYDWrrbyes28X+MqgMwiJ4BWjQhLhjGwAl5CJ4WDirwD7euPfHdFwex62HV0J/mjqeC1xmF1HDb+T1svQirLprRqV2FLyzmfHQvEnGs8MzGhzoOOHvRokz/2r6BV7q1hYV3+sKDrFt13idoSJ2CBi8naEwMTRpKpMi45/Y6OZTd6Mi9dmub1STy1ZhNJwvYavx0tfeDJOUw4yx0RCwcHHTv5115WdErwwk6+qNULTZPcVbHfI9Ea9cBTecmGtG+n9ejDTBCcYkwmEv3MpgJLLz+aaa4bx3AwLhIDKWpJht8D+fSS3+478hI5lemkf2LWazmxlT2qQ2lxah7xnGjtAQ+Fy6BM4llkqmh1bJUlKshD2djms46WI1/lR+YeEvcG0h0GjA+vY3Tjj8SvNyiOOK2vOcWzG4SbTmEcpKsof7Dkde6hzVTjstJkmCMJ7oaaOZOSO1yM1sSgnXzqEPPepOH2pe9rErKenOkT3o0ZKPxgwLVwTIoykri4k3P1tespgfwsZOXSZHIHdp6ZyouVGF9JR+soI89eUrVQAkr/19zp86otdjeAE6/EL2EefQukgw2Gi8ufvRavGlVl
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cb19dbe-3c0e-4207-039c-08dbafdd0cca
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Sep 2023 20:00:14.1640 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UzJ9NPHiykgE1BYAmL6oHaHLboztEZdR10bKTnkwIsdNwM4/V7hyloyGE+ssT2gC9k34Mdv4AfXgWERfdyh39w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR10MB5852
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.957,Hydra:6.0.601,FMLib:17.11.176.26
 definitions=2023-09-07_12,2023-09-05_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 suspectscore=0
 bulkscore=0 mlxlogscore=999 malwarescore=0 phishscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2308100000
 definitions=main-2309070176
X-Proofpoint-GUID: OB48M3gfb7kqEX9fqGMSZJyT0DVWcK1i
X-Proofpoint-ORIG-GUID: OB48M3gfb7kqEX9fqGMSZJyT0DVWcK1i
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

T24gV2VkLCBTZXAgMDYsIDIwMjMgYXQgMTE6MTk6NTVBTSArMDIwMCwgQXJkIEJpZXNoZXV2ZWwg
d3JvdGU6Cj4gT24gTW9uLCAyMSBBdWcgMjAyMyBhdCAyMDoxMCwgQXJkIEJpZXNoZXV2ZWwgPGFy
ZGJAa2VybmVsLm9yZz4gd3JvdGU6Cj4gPiBPbiBUaHUsIDMgQXVnIDIwMjMgYXQgMTU6MjQsIEFy
ZCBCaWVzaGV1dmVsIDxhcmRiQGtlcm5lbC5vcmc+IHdyb3RlOgo+ID4gPgo+ID4gPiBUaGUgeDg2
XzY0IExpbnV4IGtlcm5lbCBjYW4gYmUgYm9vdGVkIGluIDMyLWJpdCBtb2RlLCBpbiB3aGljaCBj
YXNlIHRoZQo+ID4gPiBzdGFydHVwIGNvZGUgY3JlYXRlcyBhIHNldCBvZiBwcmVsaW1pbmFyeSBw
YWdlIHRhYmxlcyB0aGF0IG1hcCB0aGUgZmlyc3QKPiA+ID4gMUdpQiBvZiBwaHlzaWNhbCBtZW1v
cnkgMToxLCBhbmQgZW5hYmxlcyBwYWdpbmcuIFRoaXMgaXMgYSBwcmVyZXF1aXNpdGUKPiA+ID4g
Zm9yIDY0LWJpdCBleGVjdXRpb24sIGFuZCBjYW4gdGhlcmVmb3JlIG9ubHkgYmUgaW1wbGVtZW50
ZWQgaW4gMzItYml0Cj4gPiA+IGNvZGUuCj4gPiA+Cj4gPiA+IFRoZSB4ODZfNjQgTGludXgga2Vy
bmVsIGNhbiBhbHNvIGJlIGJvb3RlZCBpbiA2NC1iaXQgbW9kZSBkaXJlY3RseTogdGhpcwo+ID4g
PiBpbXBsaWVzIHRoYXQgcGFnaW5nIGlzIGFscmVhZHkgZW5hYmxlZCwgYW5kIGl0IGlzIHRoZSBy
ZXNwb25zaWJpbGl0eSBvZgo+ID4gPiB0aGUgYm9vdGxvYWRlciB0byBlbnN1cmUgdGhhdCB0aGUg
dGhlIGFjdGl2ZSBwYWdlIHRhYmxlcyBjb3ZlciB0aGUKPiA+ID4gZW50aXJlIGxvYWRlZCBpbWFn
ZSwgaW5jbHVkaW5nIGl0cyBCU1Mgc3BhY2UsIHRoZSBzaXplIG9mIHdoaWNoIGlzCj4gPiA+IGRl
c2NyaWJlZCBpbiB0aGUgaW1hZ2UncyBzZXR1cCBoZWFkZXIuCj4gPiA+Cj4gPiA+IEdpdmVuIHRo
YXQgdGhlIEVGSSBzcGVjIG1hbmRhdGVzIGV4ZWN1dGlvbiBpbiBsb25nIG1vZGUgZm9yIHg4Nl82
NCwgYW5kCj4gPiA+IHN0aXB1bGF0ZXMgdGhhdCBhbGwgc3lzdGVtIG1lbW9yeSBpcyBtYXBwZWQg
MToxLCB0aGUgTGludXgveDg2Cj4gPiA+IHJlcXVpcmVtZW50cyBmb3IgNjQtYml0IGVudHJ5IGNh
biBiZSBtZXQgdHJpdmlhbGx5IHdoZW4gYm9vdGluZyBvbgo+ID4gPiB4ODZfNjQgdmlhIEVGSS4g
U28gZW50ZXIgdmlhIHRoZSA2NC1iaXQgZW50cnlwb2ludCBpbiB0aGlzIGNhc2UuCj4gPiA+Cj4g
PiA+IFRoaXMgaW52b2x2ZXMgaW5zcGVjdGluZyB0aGUgeGxvYWRmbGFncyBmaWVsZCBpbiB0aGUg
c2V0dXAgaGVhZGVyIHRvCj4gPiA+IGNoZWNrIHdoZXRoZXIgdGhlIDY0LWJpdCBlbnRyeXBvaW50
IGlzIHN1cHBvcnRlZC4gVGhpcyBmaWVsZCB3YXMKPiA+ID4gaW50cm9kdWNlZCBpbiBMaW51eCB2
ZXJzaW9uIHYzLjggKGVhcmx5IDIwMTMpCj4gPiA+Cj4gPiA+IFRoaXMgY2hhbmdlIGVuc3VyZXMg
dGhhdCBhbGwgRUZJIGZpcm13YXJlIHRhYmxlcyBhbmQgb3RoZXIgYXNzZXRzIHBhc3NlZAo+ID4g
PiBieSB0aGUgZmlybXdhcmUgb3IgYm9vdGxvYWRlciBpbiBtZW1vcnkgcmVtYWluIG1hcHBlZCBh
bmQgYWNjZXNzaWJsZQo+ID4gPiB0aHJvdWdob3V0IHRoZSBlYXJseSBzdGFydHVwIGNvZGUuIChO
b3RlIHRoYXQgTGludXgncyAzMi1iaXQgc3RhcnR1cAo+ID4gPiBjb2RlIGNyZWF0ZXMgbXVsdGlw
bGUgc2hhZG93IG1hcHBpbmdzIG9mIHRoZSBmaXJzdCAxR2lCIG9mIHBoeXNpY2FsCj4gPiA+IG1l
bW9yeSB1cCB0byB0aGUgNCBHaUIgbWFyayBzbyBhbnl0aGluZyB0aGF0IHJlc2lkZXMgdGhlcmUg
YmVjb21lcwo+ID4gPiBpbmFjY2Vzc2libGUgdW50aWwgdGhlIDY0LWJpdCBzdGFydHVwIGNvZGUg
cmVwbGFjZXMgdGhlIHByZWxpbWluYXJ5Cj4gPiA+IG1hcHBpbmdzIHdpdGggbW9yZSBhY2N1cmF0
ZSBvbmVzKQo+ID4gPgo+ID4gPiBBdm9pZGluZyB0aGUgZHJvcCBvdXQgb2YgbG9uZyBtb2RlIHdp
bGwgYWxzbyBiZSBuZWVkZWQgdG8gc3VwcG9ydAo+ID4gPiB1cGNvbWluZyBDUFUgZGVzaWducyB0
aGF0IG5vIGxvbmdlciBpbXBsZW1lbnQgMzItYml0IG1vZGUgYXQgYWxsIChhcwo+ID4gPiByZWNl
bnRseSBhbm5vdW5jZWQgYnkgSW50ZWwgWzBdKQo+ID4gPgo+ID4gPiBbMF0gaHR0cHM6Ly93d3cu
aW50ZWwuY29tL2NvbnRlbnQvd3d3L3VzL2VuL2RldmVsb3Blci9hcnRpY2xlcy90ZWNobmljYWwv
ZW52aXNpb25pbmctZnV0dXJlLXNpbXBsaWZpZWQtYXJjaGl0ZWN0dXJlLmh0bWwKPiA+ID4KPiA+
ID4gQ2M6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gPiA+IENjOiBK
dWxpYW4gQW5kcmVzIEtsb2RlIDxqdWxpYW4ua2xvZGVAY2Fub25pY2FsLmNvbT4KPiA+ID4gU2ln
bmVkLW9mZi1ieTogQXJkIEJpZXNoZXV2ZWwgPGFyZGJAa2VybmVsLm9yZz4KPiA+Cj4gPiBQaW5n
Pwo+Cj4gUGluZz8KPgo+IFRoaXMgc2hvdWxkIHByZWZlcmFibHkgYmUgcGFydCBvZiB0aGUgcmVs
ZWFzZSBzbyB3ZSBhdm9pZCBmYWlsaW5nIGJhY2sKPiB0byAzMi1iaXQgZW50cnkgZm9yIGNvbmZp
Z3VyYXRpb25zIHRoYXQgbWF5IGhhdmUgYmVlbiB1c2luZyB0aGUKPiBoYW5kb3ZlciBwcm90b2Nv
bCBpbiB0aGUgcGFzdC4KCkkgYW0gYnVzeSB3aXRoIHRoZSBvdGhlciBHUlVCIHN0dWZmLiBJIHJl
bWVtYmVyIGFib3V0IHRoaXMgcGF0Y2ggYW5kCndpbGwgZ2V0IGJhY2sgdG8geW91IEFTQVAuIFNv
cnJ5IGZvciBkZWxheS4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
