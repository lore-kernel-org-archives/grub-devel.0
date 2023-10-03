Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 384BBE7AD78
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 17:13:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnix3-0000d0-O5; Tue, 03 Oct 2023 13:12:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qnix1-0000b0-PS
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:12:51 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qnix0-0003Lr-3Y
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:12:51 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 393Dws7v016048; Tue, 3 Oct 2023 17:12:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2023-03-30;
 bh=txsQgtOTeDOO0ZQX+q7nmWFlaGb1Pr/UQWqGZrcZwEI=;
 b=BEMKx1o83RHzz3glH2b6qi631R2P1CxYko5sXjsCHLBNoDYf819Uy9Q4lPSHMxER5ymk
 OmRqgFiFuTMCRyTn9vGjuDbQCaKGMhIYZSSyBDZQfagY7u88CORm0+NE3IFluYH0yOjL
 AFWgaIiIHJWfQpP3K9vknh6yrQIt+6eITXKH0XozpNABjZBVQ7bH70CzANsRdzgdmq3G
 hClanR385C8oygeeVTsRdeIak+DgLiA0VacJz/W80bg3hy+W+mi7xK8m18PUBclCELh+
 1StVgTbk1Ex/6NAO62sVnYxu9sxfP/+9fU1E/mZj3RJ5xeU/POEsu/PzWwHsN5Q3N43B wQ== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3tebqdw9bb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:12:47 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 393GkZfS002970; Tue, 3 Oct 2023 17:12:46 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2108.outbound.protection.outlook.com [104.47.55.108])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3tea46ahsu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:12:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QgByoh2RHHNIWasoHzMw2Xeck5XkjZgheaZH9bSqRdH6ro7xfxSxOm9rl3j0arVLwB3ckN+CISDHwt9+68W22xqF0KvCWjMLUydqH+ynUmFWbPLXDHR8s59/hhUv+J7S5O7Q4mopMGkNn3Z92qrO1ROmfroDc9CqybKg0DbEMq79lkaIvXN/NbvMrQg0Ggj7OOKmEM+YPhI0OUZBn+KcH2B4P0Y/CvpNugcyXRToqHpvzMhn/kOp54NSZmyS/XgNGjQ3DZpX3ISAhXYzVryMAI1TT42Zr5jcbLQ0ZwVrbt0y30XmMuOGZL5xjryk+4o4UM9q9g+0OnXIP3zvGe5JOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=txsQgtOTeDOO0ZQX+q7nmWFlaGb1Pr/UQWqGZrcZwEI=;
 b=g4A1iy6Ys+M70eGbFZYsebDw4fW42JkffWscv39ry8WOjkckd2h4iSzpCQpTEMXMZ6WIYvb3Ko4XqMhxoILpOeOAoEBXuysjaBwVtiobdWYp8gY7Zi6KQrV9HTiAr227XskVFhMXynXvZe7SlFJTMcqCKAuaiOoX6t9Oev85lGB2xV/QqO+FIqdRTknYXLUaAmI38BSnY+D9MXBqkihimxveuxikjQ3jlqVPu4potr6Q/lLio/SA+dLEHWV+dRl+pcGni2i4W/aRK3Kiwj/EZBpaL79oIcf7dkcSGi4/Hsg1xTLvC3Zpc8zizDxSTUF0r9PFvDsPp2eFEmtFFGhMag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=txsQgtOTeDOO0ZQX+q7nmWFlaGb1Pr/UQWqGZrcZwEI=;
 b=CdC1zyZekEcwlBcv8auaBnCvVc3EwNTWPf71r5vaFdPAHHpG3jzKtyAV1B/4C/aXbZhOMsAs3VqkXE+OL9gVzknNy/O2fnXwe8kLkxnXTIhSJ71T4YN4oqUh5kpkUA4XaQpcz6dlhXpXqhxdbw1+J+M3plRzAn9AePKmHrKyijQ=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by LV8PR10MB7968.namprd10.prod.outlook.com (2603:10b6:408:200::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.33; Tue, 3 Oct
 2023 17:12:44 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9%4]) with mapi id 15.20.6838.024; Tue, 3 Oct 2023
 17:12:44 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: dfirblog@gmail.com
Subject: [SECURITY PATCH 3/6] fs/ntfs: Fix an OOB read when parsing directory
 entries from resident and non-resident index attributes
Date: Tue,  3 Oct 2023 19:12:25 +0200
Message-Id: <20231003171228.17251-3-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
References: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0029.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::29) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|LV8PR10MB7968:EE_
X-MS-Office365-Filtering-Correlation-Id: a2c2fb2e-18bb-4759-9940-08dbc433f55c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: yIzywK20n62XkAK0Zs1qaISQoPWln8vjsL29qorCJHR2BaBTHYFUXdQ4EFYlPZ74Krw++B1waDNlAqeHq2MtyMT/bqhhp7ABvSQGLk3zEMn3TANnmP7Tmj8iiDyNPmEYZOPTxyd2TyEKCFSrWxwd5C6+ji77mNkmr+sJAkhSqOnegkgl40x/K7FVxwrxD9i7m2noR9OWKKhGM9DfA+WklniA6/6pl/2SAE8sa4+ZIvQv56+dM9JEXn4URF0VPw1s9ZAf2lrvRCtx0QfQaxRNzbvQUajZNg9OXSBgiD760/D9UgTBjq6RxJiU2rw0VZ7Wp66DKyzS1CBgPfvGOqfxGWLFo+juCq/F6QgBSuHv8I7UENO0jPPFtvoV19NZQBSTQloArqVtGI1cwWHgpfkPa3MlFxJn2XKbh/0U3AHXda9TNGaxV8ji5ekh3KIeRi7sSgWvgokxuukJ6AxId8G3s12HQ0Ir9FUE4X7atu5O0455iivqQ09ZBTjYr9k6XWK2jdsQtWFAZmbcP2Saz3ISX4mufiFvDiYHkq5JmbXdAixMzHVsvY9808tkGhrKhutv
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(136003)(346002)(396003)(376002)(39860400002)(230922051799003)(1800799009)(64100799003)(186009)(451199024)(6506007)(6666004)(478600001)(6486002)(2616005)(6512007)(26005)(1076003)(83380400001)(2906002)(6916009)(41300700001)(66556008)(44832011)(66946007)(5660300002)(8676002)(8936002)(66476007)(4326008)(36756003)(316002)(38100700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pL9JbDXNKh2INVTg/L/cVFd0MPkKkD9fv/vo50HiZW5gZEDyvQJ7nfxjZLzw?=
 =?us-ascii?Q?xiTMkfIeHrB+pcg1/qE0uT8qKL3M8BGwp5C3aagzCp/RfjgKn9oWWANg+Tsa?=
 =?us-ascii?Q?MjxnS6n3oo6OfbureiC3blK0FokKbGKRIYICj3/Hhx+6dPPsM3IpKgngcYRB?=
 =?us-ascii?Q?xGMAbFmaNNk1ras4t9I8y5ikvVHETvvP1HglnD3iM7i6jhT1Be36BoJ+rNQt?=
 =?us-ascii?Q?fX6B/zKadV3PYsMsojsbgw4cb7Tx5C/UGXiA03CW7Gp6AEUg++xIDNys4A1/?=
 =?us-ascii?Q?FHmdjDMTVaGGvdhGsFYZQIwBvL24Pf77xLVQisFhkRqfzy8KweM/tVyeUMjS?=
 =?us-ascii?Q?TjdGnGl14YQ0zafSzkOTvjXSzN7O8Nv7Rtq9kM+Xju7A99iUYWGkKRt3GywA?=
 =?us-ascii?Q?Wyu4zXAyCcpsKOyjj8ZcyzNKJzfxY4459D8m/zzHs5dmnzDylF3ymaTSJD3s?=
 =?us-ascii?Q?m1LY9KEB/oyrcrsqaXRrKTUscqLbjgQJbO1mslkVRvqQExaRsCYd+AoKk6aa?=
 =?us-ascii?Q?Fxf3v+86ITqzLSdqhtCgiv5H8FLkPv04whJB3fX9y+ww/LdvrqXHuW+EPhii?=
 =?us-ascii?Q?6HxypjGeUATTazPHqmZMBI9V0P4Xl5e1OkUPgvyxxk2TS0nDIkAIH+cvVpHJ?=
 =?us-ascii?Q?+XqPgEWUY/7cUK1wTgaX8JzWbmO4R57AHL6UW+YMs+cWRVOlAgDS/6/TbNav?=
 =?us-ascii?Q?cqDPsUs+r9ItJ+kybYuzCOLaGqkEzHYo8ZxbbMsRhMjTJ8X9kF0NJCh42WIV?=
 =?us-ascii?Q?xLkEBM2EsvlYMIAuojmvdqs/URdx2orKR7dhotQeh6W7tcOvp5dAaBF1OubR?=
 =?us-ascii?Q?TK8M1fsP6q6Ec1t13pRzjvZ/UIJclJ6/jNC8BcibMG+s2bsnStmeqHG67A5d?=
 =?us-ascii?Q?VuRfawiEm93s5SyNAXKVH2H3e7peDLhlY3AOhJrkibMMK6zKSWX5Wx5pWOvA?=
 =?us-ascii?Q?ebJqo5auZFV6jkjsNffCNilzteCNoFZP7OiPGh7WKAXtZY37QsYDxvMkuLrF?=
 =?us-ascii?Q?gMs6WQ7GNVo92dGwMVDhwqOi/RVu8iD+Ih4DpcOKrtB/P0iFRJsShpBxGSLb?=
 =?us-ascii?Q?OtX5zWIDYdDL/Dt3rR/wQk/ip4MWsMFenmP9PzSSiGq96ldJngBHbx1lRS0X?=
 =?us-ascii?Q?vpm/dS6smRmG57pFTLB2D+IoUZAmSMXwoAgIIbp12vl/Lm+uuuZYeEb8/6RH?=
 =?us-ascii?Q?dWbX1ojzP3enRHqaOe6zDURHlNZz6ew3SsPEhHJjUsFtb8ZgAZB8csRH02GB?=
 =?us-ascii?Q?1CYdCoDb2IjgjhXzYkOq3WTl++BfoaWnSjoX5ohzdjAEV01FnwI/FQbBQr7t?=
 =?us-ascii?Q?f68yJUk0FzUIzgvfIgp4bkR67GzsJ8QbNGfnpko1fmTqyLGHhBk9Qg3AR/wN?=
 =?us-ascii?Q?IZQ5ObYb+ZkpKNA/OiGfFlm0HSkXNG5IkcMnZSGMI1ZRivH53wpPMB8XbCv0?=
 =?us-ascii?Q?4dQTJb5GnX+ZaE4BW/ENS3bDh2XteAaf2i40ymY/uHAeKNd8pSdRn+tr/ePm?=
 =?us-ascii?Q?05gW2Q0qwSTPn4KBf0fTwg1TLzFsWVK73b2yQIxMJ+d/R7pSPtiGPd7f+fki?=
 =?us-ascii?Q?XA34kRLE8sCGTmUFh3p0pcmWMyvHj4CSfbySizrx?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 7I11bXP2XwAaIEch47TCuJvBaQ3Mr8GcVXfH88rg4d2uChNm4+nbyqpqIi4uwaabEoRPnEnduSPoZh/QUN5WN2EaqiaxFhl3oQeE6oanANNRUGIk5IGooItXic1C1muxX4M29abpXgbaxaOQo1HGNFo7W6cciCC80WTOXrM4TN5fgNWMDChjVdiRm9StgoTpUCNSLO7EPDhY6fHq/eKLjFPhxrJHM/6YnvwxzgoKLhT+DiHkPQSv9/14JNY9Qiyb+tTkwm+8qnJiA72mg0NgBXK9pOKyiJpSWRbsXjcbe7nEquxWyRG47dt8Qv5YkT8wrUnsCoqpqRh8kK3rIy6sZsKeo7m6IwpIYUBou5JcMLxsDOZunNz1+PPu7LslCkUT8N+qjQm+xFk5irhMV4tTjxsfRg9SqcAq+NJ1boxBv19OO923sxHq0ouDFLdge0uhBkSozrnMq+H9s85Tutuh6sByc3Y9nUoezUwlyLVMnvVYEbIduVkMgi9wop9rVLFjC3PE4N7uVj0cgx6d/hMWk3c3/7DGS0WGVZBcXpkvxb1IJMs6UytOX4HGVk15E4EDmBS+OakIXH0gcTDT4ANnOJlt12DFi3rQXm/MuKWmMibkqyde7L4kcXHWqVWWxuhP8YUdrEpNvK3fQFfZfqfHXM5bhTZW1z+qNkpqqWx8fPk+JHQQj0LqTsPsLC7FEkXVxDtiovxy+6s6yaGkLMINNqpD1JVuVpuTe9V1OZTHvPAJ5qRFTuA3IOlXbbc7kLwsU80HV/c8n50RwavJoFczMw==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2c2fb2e-18bb-4759-9940-08dbc433f55c
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 17:12:44.2631 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GcNunbfL5JiGvBDC9jZ+KifbNzhuVEYiI7qvZdAL45iHahp4NCELh1U7+lXLTAGCvGOpisdmvQygbxqM+9NQBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7968
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.980,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-03_14,2023-10-02_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999 mlxscore=0
 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2309180000
 definitions=main-2310030130
X-Proofpoint-GUID: lS3lPTN57-D1EomwFOal-V38lbKHwzDM
X-Proofpoint-ORIG-GUID: lS3lPTN57-D1EomwFOal-V38lbKHwzDM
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
dWNlcyBjaGVja3MgdG8gZW5zdXJlIHRoYXQgaW5kZXggZW50cmllcyBhcmUgbmV2ZXIgcmVhZApi
ZXlvbmQgdGhlIGNvcnJlc3BvbmRpbmcgZGlyZWN0b3J5IGluZGV4LgoKVGhlIGxhY2sgb2YgdGhp
cyBjaGVjayBpcyBhIG1pbm9yIGlzc3VlLCBsaWtlbHkgbm90IGV4cGxvaXRhYmxlIGluIGFueSB3
YXkuCgpSZXBvcnRlZC1ieTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBNYXhpbSBTdWhhbm92IDxkZmlyYmxvZ0BnbWFpbC5jb20+ClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9m
cy9udGZzLmMgfCAxMyArKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvbnRmcy5jIGIv
Z3J1Yi1jb3JlL2ZzL250ZnMuYwppbmRleCBhNjhlMTczZDguLjJkNzhiOTZlMSAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2ZzL250ZnMuYworKysgYi9ncnViLWNvcmUvZnMvbnRmcy5jCkBAIC01OTks
NyArNTk5LDcgQEAgZ2V0X3V0ZjggKGdydWJfdWludDhfdCAqaW4sIGdydWJfc2l6ZV90IGxlbikK
IH0KIAogc3RhdGljIGludAotbGlzdF9maWxlIChzdHJ1Y3QgZ3J1Yl9udGZzX2ZpbGUgKmRpcm8s
IGdydWJfdWludDhfdCAqcG9zLAorbGlzdF9maWxlIChzdHJ1Y3QgZ3J1Yl9udGZzX2ZpbGUgKmRp
cm8sIGdydWJfdWludDhfdCAqcG9zLCBncnViX3VpbnQ4X3QgKmVuZF9wb3MsCiAJICAgZ3J1Yl9m
c2hlbHBfaXRlcmF0ZV9kaXJfaG9va190IGhvb2ssIHZvaWQgKmhvb2tfZGF0YSkKIHsKICAgZ3J1
Yl91aW50OF90ICpucDsKQEAgLTYxMCw2ICs2MTAsOSBAQCBsaXN0X2ZpbGUgKHN0cnVjdCBncnVi
X250ZnNfZmlsZSAqZGlybywgZ3J1Yl91aW50OF90ICpwb3MsCiAgICAgICBncnViX3VpbnQ4X3Qg
bmFtZXNwYWNlOwogICAgICAgY2hhciAqdXN0cjsKIAorICAgICAgaWYgKChwb3MgPj0gZW5kX3Bv
cykgfHwgKGVuZF9wb3MgLSBwb3MgPCAweDUyKSkKKyAgICAgICAgYnJlYWs7CisKICAgICAgIGlm
IChwb3NbMHhDXSAmIDIpCQkvKiBlbmQgc2lnbmF0dXJlICovCiAJYnJlYWs7CiAKQEAgLTYxNyw2
ICs2MjAsOSBAQCBsaXN0X2ZpbGUgKHN0cnVjdCBncnViX250ZnNfZmlsZSAqZGlybywgZ3J1Yl91
aW50OF90ICpwb3MsCiAgICAgICBucyA9ICoobnArKyk7CiAgICAgICBuYW1lc3BhY2UgPSAqKG5w
KyspOwogCisgICAgICBpZiAoMiAqIG5zID4gZW5kX3BvcyAtIHBvcyAtIDB4NTIpCisgICAgICAg
IGJyZWFrOworCiAgICAgICAvKgogICAgICAgICogIElnbm9yZSBmaWxlcyBpbiBET1MgbmFtZXNw
YWNlLCBhcyB0aGV5IHdpbGwgcmVhcHBlYXIgYXMgV2luMzIKICAgICAgICAqICBuYW1lcy4KQEAg
LTgwNiw3ICs4MTIsOSBAQCBncnViX250ZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVf
dCBkaXIsCiAgICAgfQogCiAgIGN1cl9wb3MgKz0gMHgxMDsJCS8qIFNraXAgaW5kZXggcm9vdCAq
LwotICByZXQgPSBsaXN0X2ZpbGUgKG1mdCwgY3VyX3BvcyArIHUxNmF0IChjdXJfcG9zLCAwKSwg
aG9vaywgaG9va19kYXRhKTsKKyAgcmV0ID0gbGlzdF9maWxlIChtZnQsIGN1cl9wb3MgKyB1MTZh
dCAoY3VyX3BvcywgMCksCisgICAgICAgICAgICAgICAgICAgYXQtPm1mdC0+YnVmICsgKGF0LT5t
ZnQtPmRhdGEtPm1mdF9zaXplIDw8IEdSVUJfTlRGU19CTEtfU0hSKSwKKyAgICAgICAgICAgICAg
ICAgICBob29rLCBob29rX2RhdGEpOwogICBpZiAocmV0KQogICAgIGdvdG8gZG9uZTsKIApAQCAt
ODkzLDYgKzkwMSw3IEBAIGdydWJfbnRmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90
IGRpciwKIAkJCSAgICAgKGNvbnN0IGdydWJfdWludDhfdCAqKSAiSU5EWCIpKSkKIAkJZ290byBk
b25lOwogCSAgICAgIHJldCA9IGxpc3RfZmlsZSAobWZ0LCAmaW5keFsweDE4ICsgdTE2YXQgKGlu
ZHgsIDB4MTgpXSwKKwkJCSAgICAgICBpbmR4ICsgKG1mdC0+ZGF0YS0+aWR4X3NpemUgPDwgR1JV
Ql9OVEZTX0JMS19TSFIpLAogCQkJICAgICAgIGhvb2ssIGhvb2tfZGF0YSk7CiAJICAgICAgaWYg
KHJldCkKIAkJZ290byBkb25lOwotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
