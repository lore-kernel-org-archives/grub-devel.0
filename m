Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0Gt-0001nE-0p
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0Fo-00018V-02
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:56 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0Fj-0007M2-MK
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:46 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFHBEHG003865
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=sdlZR4Jx95XrXg1QfiJFjBd2UshYEx2su04D+6lCSXI=;
 b=VPQnyxN2LZL1QIzHbpXblpbUMKv32+LFQhfLx3OY+7zMeUYELDEc43yotLD4LaLxKYP/
 DGEVa5htym5S498j0cdbxKFraWG/LwU9n8Au200olDdIasnqkpcd2ZQ0XVG0UWMV8UMx
 8+RACTzTx10Wcrmenr6BfmsZj1gxckfB+9NtaksUpeyuGif+77HjSksrxewiOrhVAjll
 IF74PlA/FMYYyrxkYZ1DANpShbOOmXhxye01U0Q8jDpvohYWQdvfWqa4/Rzq7C03PqjY
 lYLjDnqLzKInSHSSKo2c/9CHhfSs+A4JrSJdMcZo/XLmbTmR3R2kHGpNiOpHLrCT2nkW /Q== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3n12ca7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:37 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFHUwh1004738
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:37 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2102.outbound.protection.outlook.com [104.47.70.102])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ku3k6xhwt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=k0D1lwwPgRcT8f02sxTGXypC/3U8tTMUQ7megGHgl2RE+rkaCaADMpobAu11iuSf+Bey/JbrTxSCd14ANMdwkx7kLTmNuIScsc5rS5oWYwgILp+hwtUVl8K2rKmNzI9G+MCtDR/jtZplr5Lq/lq0e/YLyINyRgmzPD9UotpvryrqBVuqm/dHZIBJvgxCipLoETempyZxO3rrAzSZ9o7Bw0fU1BcOrVIoHU2qNcwKh3A1n2uil84lkh4JHdMf5WtbLQGrPS1d0spewIT+bU57GbEyWTxccF+3JoEjvWQrOyUhQ04a2Exn51o1fDKwHRlqwMC05brVFb/lRgThX+WF9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sdlZR4Jx95XrXg1QfiJFjBd2UshYEx2su04D+6lCSXI=;
 b=HU2S3hn0/7K5trvGh5zZ0LEuv23j8QCCG5knPE3kYbao1zweAdsoXxMtAnR3GWkD0S+9uywL2mM7tqRYSfpjvOfBbk3WdROGC0dWI+uvVBJQxV1sMaQbY7nch04FEXU0YNiZHnphnCtFaaEZoEuI8pQ0skxRdZqifvFQMb434KBU5eF9i7cvL6zP7lzWvuIR0ScKVZQTVgL/5hMu38lsFnxSJdwYLWDswCKRsdjGEqI5QBh3DOEex01K32uDmRFyO19RYnwnGk4mzb5sOX6H4AOZTcjbXELB3dezgxY3zgZci6rrBqJDcMZCqDqqO3t8ZPr/z93/R8TdrhEblzcnlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sdlZR4Jx95XrXg1QfiJFjBd2UshYEx2su04D+6lCSXI=;
 b=ONmlXF8WBoWUrRrQeuxsWgxw9MrxscjGu4ZbAvG1C5m9Gw6zxVI/QlI6yR7QKLW2utLv6hW7uMrxZGlCkyR9SCS8VsNxatajihBD1r9ugP12B68wLHVu5bLXRlvbZ94FtyrGMQcmI77k9+vETCETE5SjyJDkLgbPDly1ZWyxppo=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5583.namprd10.prod.outlook.com (2603:10b6:a03:3df::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:35 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:35 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 06/13] font: Fix integer overflow in BMP index
Date: Tue, 15 Nov 2022 19:01:03 +0100
Message-Id: <20221115180110.26303-6-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE1P281CA0036.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:22::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SJ0PR10MB5583:EE_
X-MS-Office365-Filtering-Correlation-Id: 6851c6a8-52a8-4895-fad7-08dac7336f64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: qJQU+gm3IC5IgKqVEYKyVNtyUcWiUuFaX8V6Ps50NWkoSiT6qJ54Os70b9oQ96GYeUz07akkjoLse5pzDgc+vDxtQsLdcbj5rib9R1vL/v0r60ne0VLkzF5fxRgAnDoKCZDOdHPwBaZIDmUn2WtfnEfb13ZnFsTLtha25xRIY3EMw9BQk7GgYSya9epb6fwQJuofV5BcTxNU4nCtKuIeQJU1nnZPbpchn5qzqs2lGdHoibM5NYN1C/Lqc22Fl8nSf3nn4aebp8hN17EWs8B4KUU2YQVAsDGpecYPd5jnsTTbLBFXl9QNLlIjrbnVmvDR+8J8g+XRLEaphrRODZGRDaOl5liv2CQmMIySiT0HZ3Vyw8sm2A5DjOJBiWoaf9hNbWGSzy0WpzK6XiDH9IV3dSudSa0xmiM9XrxUntAWeYL6BZePQFEjnyJcyzpLOK2PKxyXOXha2OcMs61nx4nzeKzNrbPOF4zA3MF9kvtix3Ys2SFhATPwK6qpPQyOguF7Rjw0/EN32OYgGGAPwoyN2Rr9mRJcBGqXpMFXBLjPTseFcoFROhwIV/lHGwWBDlUjwGNGmCSduKiKM7xSVkKB7mKpoycLHd91g//Qk+yjDFPESKcSXgDpEcXyWUVHQyDgHarIUeYD3miHMuyGZMtcMKixYPimv7hVsneMehUkFdT/Rs4oGPKV5RVeikj2+auuo3K1AgTG9Ar9mqLhg+cFZg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(396003)(366004)(346002)(376002)(136003)(39860400002)(451199015)(2906002)(44832011)(66946007)(66476007)(66556008)(5660300002)(8936002)(8676002)(41300700001)(6666004)(6486002)(83380400001)(2616005)(36756003)(6512007)(26005)(316002)(6916009)(1076003)(186003)(478600001)(6506007)(86362001)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JR2OSDDsJL2xvq/7l27GBIeVfgUnPwKRSP9uHq2CO8dhHW84b7F021Nk2F+S?=
 =?us-ascii?Q?rMSwclA+c9JrSVhKwtk6sI1mRtEG3pxVdhTGLrvTjLz0Yd6t6ayv/5qtsooQ?=
 =?us-ascii?Q?UKc1FUEil2BAs3jJWoXADSAVeRlNdef1SSfzRZDdk93do+/7t1qeto2IDOvv?=
 =?us-ascii?Q?zhS/38ykY7Gqmem4uljPbvgmw3RdY1iHfuWvX9QBG/y4iRmH9KD4zy7brP+b?=
 =?us-ascii?Q?iyKJCntYYn4qejJ8LeppQgOsIKP3j++DaRNFy28z/EoN6ZzcoUJ8dw2innuu?=
 =?us-ascii?Q?3Kw/ElHHjU/HdxMuF+QQMOJWzAadqmLi49JrcAkKcK/5ocT64ebV7eM+WoNw?=
 =?us-ascii?Q?kg50BDiYknGStrh5s/U+sEG9E1m4uSqWjVM1HTlAj5JJihoi3ZBVRL++/H4e?=
 =?us-ascii?Q?bwR2EHipAXshaGHeKCAza4twRK5QagnGo/maDN7df1KP0csKW12YQSocjIzg?=
 =?us-ascii?Q?vcyx2CDJAHxsdol8PSTsoRMT8C7Qf8TG6UT6YnfEMTOultBV+koal97eGj1t?=
 =?us-ascii?Q?nVlJlp2DsuU4QW8whn2yQGzLSdgBnjlbM+K8i3Mha5SXTDLRsetko9OnlGhA?=
 =?us-ascii?Q?6G148x92idBov1RbKLcRNbt8HCzJcGDWszOlRwOqwfApjLBnmmBNzHIFonpm?=
 =?us-ascii?Q?10xgTRNdbI27crnQAj94eQRjsOTzV2gbiVQhDOf2zQdclJDsYlyVaidsTHrq?=
 =?us-ascii?Q?hwvt6eu1OJ8jLOqWx3XfoRGtampI26KWBPDNikC5wsilollKhyBAVXD59h4L?=
 =?us-ascii?Q?+EBlSgUclRDnFl6ryujWmlWBimXNaHOEFRTEoI0KypRuJKxt0Ah4rwgUUJam?=
 =?us-ascii?Q?PhAipi3dCAbX56JbCVUChtqDNP0prUMhZkeAtbKtzxgUr7la3d+NBNkpyKWx?=
 =?us-ascii?Q?zdMmfotrbtK1LqMsALmDwzxCEXxpFdyvp8pZfrdsho2Ur7vvVwNsVYcXjvoX?=
 =?us-ascii?Q?x4s0vYO/ALBFVkq2Th1lcVQwIvhkgr84lBvdotrqST5zHFCE7fud7J7ZGhYU?=
 =?us-ascii?Q?zxXnkuaAQTtEutVvzibDB9rM/tG8RME2DsFi75EN/xb8QPPJxqtzVZznm0mT?=
 =?us-ascii?Q?G+bemUvbbsxbKjE539cuf/CRd8RgFj58E070zOWXV/DwrWSQnK+3WMRcgROm?=
 =?us-ascii?Q?rPvIeXFChqU8Otrz98vEWN0ynUCQiEMDGOsA7+G6myDsMDkxM4k4hOf5Xa+T?=
 =?us-ascii?Q?E6IUo2hi5Y0E3L7xq5w/5RYhKSs80giLuH5vISTBdRAuu8qcFNNRv8B99MDM?=
 =?us-ascii?Q?vNggUPLQtKqD1Ne/6xg6JMlV8Tuyq7nq8P7vyalaM4P5zadr2EWMNAL0OLRb?=
 =?us-ascii?Q?lEpGuaL54llFCXUYfZ4MtVEkL3olTIYidiBd7TtawufgA8bOfVOCkaQUe9UY?=
 =?us-ascii?Q?qJ8XmCnJdS3b5yRxGtmaihmMzp2b7fjYF8qYDTZzUr2339IUOrd73WnOAmKW?=
 =?us-ascii?Q?GYAUXfLW3kHMbHRXIKF8nmpBN8qKzixS30vLGFBTCHy4zj3q4tEhllPCPQte?=
 =?us-ascii?Q?guQK+gQ+jRayTfzfXXzIQVHweNjALrJRkC92zKkN3w7ArHVhh6V/jCGC9nQ0?=
 =?us-ascii?Q?CcanFyefz4NInkNuSOgPK++hJWWj/UTqlVjGtvoJ?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: dJNKP0i1I1rVsQgc/d+BEPVqr4ZmqICdL3rfH2hE1XOPlTRJz5YVUHRPz/HmuOdMeAPS6OR96cLzzgKtrAkuMTkyDy/MAvqz0q46zQChzd1lNodemdsCgGT56kJLiliLKCIWV0VY4iP5leFNjYIwfKw08REutKYBmDecDVegnVBRrQMfUBdqAuUl47UXGOJu2+ZB7GGn/RKV38b9Mzw+tfZXsnl6N0vttlb4Vn9FuXzUWXrEzRvFYeCFbUOfQ8GIlCgLje3teZt8ABJ7oqhOsNEfc2Dma6cg0fB+F6+4ZCpee9puGa6o27Mh5FLNIj0MrgcdBKv3I67m+yKDErIagNluLjq+aAKK42t0H1E2mDOI0NyF0ufVvHZkKQ5prs8nHKnOq7XbIMg4TGCNpR/r2DbUhIsdtZxj8UtIq+eaevZpAFZ9iECRbPuNzIcjVCaTXedBYUNVKvvZ76ZNspXQ1NPlXDxG87DRJ6t2pkqmXivhmQGAktLrxQaViPcOjHFr3iRlF9Pk6JZqgNGmfvF1XIwbE0+ENGNNWcpa9ca6RWG0CBGPnFL9Lq0cdC0/KnlugIEomaYLYCgpyDgmU5gbxO/VfSspwDM0Sb3O6PvT3GnVt3DGDJGR+HmF51fT9zM0zE+fvbpE75VY8lzglf/zlmGQizPq010rbGKXzuiCgM/R2QLK4rkgZcWW7xkSovYpAXYloH841S50pwnbqMvI2j9C1mAYetYdNiWl2e/CXBjnAW9GlyDtPshG/KfIUXfF
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6851c6a8-52a8-4895-fad7-08dac7336f64
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:35.3432 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zjAdXTEwmHLUQG9DD4D8VXznAXm98gW88/+0H1WRawfCNwsMGd68frGYEK8pfX8EHKSMOERBj6+C0xqOmWixKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5583
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 phishscore=0 malwarescore=0 suspectscore=0 mlxlogscore=999 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-GUID: _6swAEzftb7q9O4nt3PbHn7R9rw60vFL
X-Proofpoint-ORIG-GUID: _6swAEzftb7q9O4nt3PbHn7R9rw60vFL
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 15 Nov 2022 18:01:59 -0000
X-List-Received-Date: Tue, 15 Nov 2022 18:01:59 -0000
X-List-Received-Date: Tue, 15 Nov 2022 18:01:59 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

The BMP index (font->bmp_idx) is designed as a reverse lookup table of
char entries (font->char_index), in order to speed up lookups for BMP
chars (i.e. code < 0x10000). The values in BMP index are the subscripts
of the corresponding char entries, stored in grub_uint16_t, while 0xffff
means not found.

This patch fixes the problem of large subscript truncated to grub_uint16_t,
leading BMP index to return wrong char entry or report false miss. The
code now checks for bounds and uses BMP index as a hint, and fallbacks
to binary-search if necessary.

On the occasion add a comment about BMP index is initialized to 0xffff.

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/font/font.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/grub-core/font/font.c b/grub-core/font/font.c
index 9e3e0a94e..e4cb0d867 100644
--- a/grub-core/font/font.c
+++ b/grub-core/font/font.c
@@ -300,6 +300,8 @@ load_font_index (grub_file_t file, grub_uint32_t sect_length, struct
   font->bmp_idx = grub_malloc (0x10000 * sizeof (grub_uint16_t));
   if (!font->bmp_idx)
     return 1;
+
+  /* Init the BMP index array to 0xffff. */
   grub_memset (font->bmp_idx, 0xff, 0x10000 * sizeof (grub_uint16_t));
 
 
@@ -328,7 +330,7 @@ load_font_index (grub_file_t file, grub_uint32_t sect_length, struct
 	  return 1;
 	}
 
-      if (entry->code < 0x10000)
+      if (entry->code < 0x10000 && i < 0xffff)
 	font->bmp_idx[entry->code] = i;
 
       last_code = entry->code;
@@ -696,9 +698,12 @@ find_glyph (const grub_font_t font, grub_uint32_t code)
   /* Use BMP index if possible.  */
   if (code < 0x10000 && font->bmp_idx)
     {
-      if (font->bmp_idx[code] == 0xffff)
-	return 0;
-      return &table[font->bmp_idx[code]];
+      if (font->bmp_idx[code] < 0xffff)
+	return &table[font->bmp_idx[code]];
+      /*
+       * When we are here then lookup in BMP index result in miss,
+       * fallthough to binary-search.
+       */
     }
 
   /* Do a binary search in `char_index', which is ordered by code point.  */
-- 
2.11.0


