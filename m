Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0Gt-0001na-6x
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0GM-0001QF-TD
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:27 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0GI-0007X6-5m
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:21 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFHU6CO016537
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:02:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=N0yYQJxR8nrmsQw7SpxmMomlFUuVSUI/WbZ6hM13Doc=;
 b=w4cLg7KPh7jneKQUpXpE97MC0xrJLTbGofypuiXOB9/tJOK1ktpxywdjfJ+xJ8H1PWzh
 229+Ep6WCbhnVcToJAAMws06Tk4pGjjVXO440iMHUANtwn7Ph6mvfOk9qjGbO0CBb2xv
 sJ9EXM3nW8Ar++BMunWZYSEDGcMGu7KDr6utbYHbr5MdMWGiDJsBZbmuVFV8yg0WCwsH
 vv1G0Tu/cfMIP3MXB0DQX7JyrN0Ut2/oFT7lkU2SzmaXD0LA76ao/v1ZJsr48j4Ctukb
 m6jhtWp5V3Gh5M2kAreQ4oNsFpCwPyNgDG9yZjC4UIOIhXE/rJE+rKeo+aYasf3NYG/d zg== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv8ykhjgq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:02:06 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFHEY2w010314
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:02:04 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2169.outbound.protection.outlook.com [104.47.55.169])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1xce7nb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:02:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=A1f/xuvQZjh31tPZ6AIr3qLmvCMB4a2R4/dxdONmVtFPUUGOuwwaBpUa0+5bguM/xfOgCi0nLN4FWsI0RDuRgKofNMntSh4rOZXNmCufb3IXNYpyIdxbzH5pg18/mQGnPJtIwN0h1YiTOW4oHoSJFwAWPedP0P7Es8+EmKqEaBfkwdEnWzszrhswa1nrxpW0sv9dGSKlw1GhOFhn2bbROi2bp/ClQweRVqMFAA00rumSLLfix0kxS+J9mdfSE9jg4aIborczBemI1NxRXEw3lxEVoTQZN81Helt3nBcQEaNDfYQ6iTSsMFIU3y2XiIfZ1Enqa0s6ok7uUjBQVmnTzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N0yYQJxR8nrmsQw7SpxmMomlFUuVSUI/WbZ6hM13Doc=;
 b=hm/w8ipLS22JT5SZijVeE9C/SezReIr8bZ7vRBJha7YyhVmZvPwcCU6qMpEy/2yNsTg8H+avkUzaL3REYt4Vxd+Er/veMY9EgVQSPdcrB0LZl4In5HohJ1gzbzvg7Qi0kNsvr0fzQKvvQA6zOF5W6b03EBdPZr/NxwZHV99vXyyKTPZfBWnTwbNSDEcd+U7Q6hqB4ReXxcHmrv74zVEO+mkIkObAKv5PgVXViYT3AsiN/lIdlg61b7mo7I2IPVAisPPUT1zryaqJs6QWPddi1VVt5NsuljgZSoESFqyzoYdd2zIv+Tx0fq2Hro9+C94/P/vFNT8zA0JWkRlyWDQKPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N0yYQJxR8nrmsQw7SpxmMomlFUuVSUI/WbZ6hM13Doc=;
 b=W0K7siGoJAfGMjj2NJBBmeboolpHU6OR1dqZd8BBlLSNfqPCjfnyWOfb7OEXtD1ZGmkwoBq3YRGWA9opMuR3lkTapOwF2DNRJpOIEEdfjb9/2RPSKFRWO35UhO22qRO+XwYIpGSh5BTtu2ATe+BBGc0Ycsj+hmwdKEpbUEW6isU=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by PH0PR10MB4711.namprd10.prod.outlook.com (2603:10b6:510:3c::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:02:03 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:02:03 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 13/13] normal/charset: Fix an integer overflow in
 grub_unicode_aglomerate_comb()
Date: Tue, 15 Nov 2022 19:01:10 +0100
Message-Id: <20221115180110.26303-13-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE0P281CA0023.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:14::10) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|PH0PR10MB4711:EE_
X-MS-Office365-Filtering-Correlation-Id: 27b11ad8-30b4-452f-3a47-08dac7337fdb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: pENTIGt+48yBEi81xXOyT0QdxWjI3X5bxJwIR/NVPD0RG8FKeiNuJ31/RazbVWwr/fIw/P0GSVLeeS3iAsQREqnT6UHSeE/uVSrwLX06J0IRztbTDgh0+U+TJiIhVFUw7801KkKyHeXm9qt1q9Q32mqH1DLZfFZmEvAdKgLhc2XN6lgYvC5JjbXFj7r4GLN41lj2YtVj8ENCe373UJqFXQhYirHDi+/sq2bprymnJ4xho4A4Qbnq2b6WiWMpwioZuTtpvsGb6OQySFzhOkteJXVSpgTgCrBwCQqmkqIL6QAFGgOPIkhlMs+DE7QxswYX6wSO2oZC3dgWxlyz08Ut71lcHlv7qrL5tmRERSCwFpnQCDk2TJu+sOYwPiKitSPdPWF1Mz8R27swydG5OR0QzCUEce9tF/idpVAuPCwbc/9Egoph/6kYaJFBZGMj9Z6mL2nHdwRgGGbZRRUQxdeCtUE1zewFxaV+Yj3NppPiE2zNc9hSKaqhm7Jz//poHy4h7+X+jW2AtyVeBqbNUEQcIdMzhhE5fh3C0xziAgn3inl4HEU3AKSytwCvntB4i+JSVFsKNrOevNatHJUQhe4TZZFUAY5joyByvaHq4yjLIp++7LVepOztUFpvoD3yzY1H3b/XrxpPyCq/3saDaprm4HEl0QU6Q5TNSO1pWdwUSfXx+JE7RiFS0LsOAiT9dwxkeKbMBdGR6OmIDn021DF86A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(366004)(376002)(39860400002)(396003)(136003)(346002)(451199015)(36756003)(66556008)(5660300002)(38100700002)(86362001)(2906002)(44832011)(186003)(1076003)(66476007)(41300700001)(6506007)(8676002)(66946007)(6916009)(316002)(8936002)(2616005)(6486002)(26005)(83380400001)(6666004)(478600001)(6512007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UVvwEo47j/WlqWJZKpC2UvRjHCM3lrUcSEbTo6Qvy+t5idQmwxCcmUC+0RUx?=
 =?us-ascii?Q?a10+GXNFKaKkTLZyuzi08TvIYlvHCrKv+jA6ppNaMtYPndjQqXF+rYKi+rv8?=
 =?us-ascii?Q?spkhwMmTm25YP/cXcGdxYYSO4n2suO4BnLhh8BFoiSu6GSEmNFF39k6O/aZ/?=
 =?us-ascii?Q?im1ps5d4+KksEo8Ug6hM4G1z1VVtsW0KxOrpXI98co++rZKBFErYniNyxR/N?=
 =?us-ascii?Q?VdvQh3Al9O1pys8/VK6QiO6xc7uDklF2qqYTC1gXYsBLC2XUX4f+Yv4zrIFo?=
 =?us-ascii?Q?QOcymKfzQH+FsbkmpYG/ApAVhjs+mgn6MfIKEHK/l8PDGV447g+k/qoGKMeO?=
 =?us-ascii?Q?yI4aDBQdok5OIPjM1zUYDPs6y7TmpHEYpDT5ewBb7zYR+RhZUucOJrv/0kGF?=
 =?us-ascii?Q?q2vYh+nvyxZ40W+3CEvKp55TwjrFRxzS7YR4xXmJcmpiMHN1LaYjY8h9uyRH?=
 =?us-ascii?Q?3Vzo77mNjdL1bbjttV7njwPeMGUlSMrKdkL//ygIbDv+CsxlPnQIEks34WWg?=
 =?us-ascii?Q?/PRVqyFs0QiaMDkJx/tl5GtPLJhWlNGygm/iq97sAzPaCtkbqY5EXv4mluDY?=
 =?us-ascii?Q?g0DrZETJJea9qZd6fRGmf8GVPRYv/C8SRyZ1EQbDPInbZvwRjt6myaPuMFmb?=
 =?us-ascii?Q?NlVD2ECl5hUH0WmwvxJvAFkljTTkC3sybvd8qgOyBzvwFZKfi/iaKTJoMQEM?=
 =?us-ascii?Q?HhubDkcgkY5t6msOzX2+2ZoxOFsfxEbAKyY6dIeOCrOJwsTR721+GQEwpvBR?=
 =?us-ascii?Q?d+1Axhk8V8vdR2PxQ6TmaOGGUuGy5XqIgI99/CRUwcmWYJIHAML+x2aA5ud+?=
 =?us-ascii?Q?qQGTZBaql1dtE/6snr9iFHylDJ9O48eC3x62p82ALXGrBxlrzdpWSefcsYDj?=
 =?us-ascii?Q?tAeE8P1P6cBEOJAe3Haei/EiFh+n8OExRL+4rU7YByW0R2gJ390ZDqvlmT4P?=
 =?us-ascii?Q?u+8FhKgumyzZYvRon2ZsxLRMejH2TSzQ3tHB3NnXr9/sfmwVztKQU65Hzb36?=
 =?us-ascii?Q?2v7Z2c/Qj2YqPShS7ICCQ4VZNuklKWGQyneD/iFk+uoc8CQPHR5MzJkxrHCQ?=
 =?us-ascii?Q?AOspvVtMu5jiLaoWpU3tucegbAukcsnnHOyx2k/6EsrTYy4oczFFk1ENy4Ev?=
 =?us-ascii?Q?zUiI+ftn09k+DkrDMi5RQR6CLMhRMSWZSQHLJ7jLyR/wOJt6QFkL9SsHvnA0?=
 =?us-ascii?Q?3+UlHa2LNGVVo2hf/nvZe7iS1Rno4SZUocdqRQYBHTrRdBsKOgU7xq+I5DMZ?=
 =?us-ascii?Q?Gr0jnXC8xuWQ2//gR52YRQkAfojyMx5PrHwa4+5zxUfxwQJjrIGScsx2D9y/?=
 =?us-ascii?Q?JsPFK6Y3Rtm65xF091n8puyopRzz5K/LE9BYIYLKFshQVeGf8Dz0XziqYjmf?=
 =?us-ascii?Q?Jeb1b7eSsr9nDv5/1BKqv+8XyAKzdULWJ65REZ1DuKOKdlTdrMbFPTS6/SBp?=
 =?us-ascii?Q?755GZv8dw4peRpqQTpJIP7wwkbPaVv3JUVwfQrcZ+C5047QFIQGeTm0sQCko?=
 =?us-ascii?Q?MIWza8iWxe6/b6pYfgZL4HTdNmDp9eeV1gaVA+ag0GP/rdrt1SaQTd8QE+b2?=
 =?us-ascii?Q?slB+wJgDBqtWF6rNjHINJtuuJ5Oz7ayg3n8TyzYI?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Z4CajwkTGytNDjBBo611D6/E/i78N+AfugqFomJTyK/BkLzaik1d5gBSlPaTV2kuYYunnTy7GVa3cvGgehZdtE3gUxq5pruxWInsIQlZROE476T+FGNZW9itQ/FJsKisZPsYxbu6JYlHghUahXmxMmXvPPARoqar3sWIeJ0yImKalc79caVp/LpeMSP5NFNTw6JFJQ3q9N+Xo4W0tyDQpct8wlcfaJadk0yrDM6NRHV/svxZWVRItLxmYuLVc+HDPWw0yfhzA/3GuxbBnXWO9sTIY5wDdTeJkwwRQGwaOOW62wLGd7d17pXe8kIR8FL69Q9VyHLN8bW+IGCD28sVO5YrmdJ4aQmOor7W3g2Klmx6sd53vXxbCA0Nzqtq9XvZ28uI+Y9QNS/qdMVJw73SGovkId7g80AHT9eqyiEI53b1JJ4HY6JYvzvRKqC9gVlsSgjfuKY+TO4GE6TJG6+AWtcnwHlDbdJmCBLes2+o6ROifsmWoVys16mqdg4Y4WrVhyaNJ2Cn097YLpYpFvsRuBGJ3XfR54Mg/hsDLrcpgsxKYa1Ir2Muh11H1CBjiBpPlsKOujCfAwNnVxzqpH/cdTWilIHH3BOXe21InifUOCA1z8Yev/jGTYz95tNELwIhZNVMPhd9LElxWwWqNEzEk8REEGglHp9AiqgI/z6iEjSfm8FDPB1R2QdBD5dWRSMXRGH9FYS6baUUxogapHa5VPDbilatvGQc7qV8VwrJIgEUuYu5qYNkSog8M2hhtThy
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27b11ad8-30b4-452f-3a47-08dac7337fdb
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:02:03.0085 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9OKovI8jZ4nKPkcrluTRDO4VstiUsJFOxDQ9rRDYzivRjXlPsoO3VPMlutGrpuzNFF5w/0Cvt/mRlotmnQ5SFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4711
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 mlxscore=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-GUID: MgAUK3yPGPmgQoATDJYVeDdSYTCqMNHg
X-Proofpoint-ORIG-GUID: MgAUK3yPGPmgQoATDJYVeDdSYTCqMNHg
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 15 Nov 2022 18:02:39 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

The out->ncomb is a bit-field of 8 bits. So, the max possible value is 255.
However, code in grub_unicode_aglomerate_comb() doesn't check for an
overflow when incrementing out->ncomb. If out->ncomb is already 255,
after incrementing it will get 0 instead of 256, and cause illegal
memory access in subsequent processing.

This patch introduces GRUB_UNICODE_NCOMB_MAX to represent the max
acceptable value of ncomb. The code now checks for this limit and
ignores additional combining characters when limit is reached.

Reported-by: Daniel Axtens <dja@axtens.net>
Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/normal/charset.c | 3 +++
 include/grub/unicode.h     | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/grub-core/normal/charset.c b/grub-core/normal/charset.c
index 000e687bd..4f6647116 100644
--- a/grub-core/normal/charset.c
+++ b/grub-core/normal/charset.c
@@ -472,6 +472,9 @@ grub_unicode_aglomerate_comb (const grub_uint32_t *in, grub_size_t inlen,
 	  if (!haveout)
 	    continue;
 
+	  if (out->ncomb == GRUB_UNICODE_NCOMB_MAX)
+	    continue;
+
 	  if (comb_type == GRUB_UNICODE_COMB_MC
 	      || comb_type == GRUB_UNICODE_COMB_ME
 	      || comb_type == GRUB_UNICODE_COMB_MN)
diff --git a/include/grub/unicode.h b/include/grub/unicode.h
index 71a4d1a54..9360b0b97 100644
--- a/include/grub/unicode.h
+++ b/include/grub/unicode.h
@@ -147,7 +147,9 @@ struct grub_unicode_glyph
   grub_uint8_t bidi_level:6; /* minimum: 6 */
   enum grub_bidi_type bidi_type:5; /* minimum: :5 */
 
+#define GRUB_UNICODE_NCOMB_MAX ((1 << 8) - 1)
   unsigned ncomb:8;
+
   /* Hint by unicode subsystem how wide this character usually is.
      Real width is determined by font. Set only in UTF-8 stream.  */
   int estimated_width:8;
-- 
2.11.0


