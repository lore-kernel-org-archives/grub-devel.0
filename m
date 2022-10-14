Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ojMoj-0006OE-RR
	for mharc-grub-devel@gnu.org; Fri, 14 Oct 2022 11:41:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54758)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1ojMoX-0006KD-Nb
 for grub-devel@gnu.org; Fri, 14 Oct 2022 11:41:37 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:37500)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1ojMoV-0003mG-0R
 for grub-devel@gnu.org; Fri, 14 Oct 2022 11:41:33 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 29EFP26H024329;
 Fri, 14 Oct 2022 15:41:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version; s=corp-2022-7-12;
 bh=NAJ1amFc7tRMLmjQ2pF+FBeebspnaP1asocqvcIm+SY=;
 b=RmdnJQfjW/AZi5qrUalwEfUHN/XIVZyOMYKs7rUfh5G6BC1KD+k2klxicbZM9TSMIayD
 v2ebR1uH4mZCD3fx/GJ7fxbPsYEzk4CxkfuzcO5FXiDjT40HOlc5ogQkzC9DyOiuhZ2x
 jWs3TEcgH5gMRq7ltC79Q7e2IYFfJ8hSe47woZGFJTmthjzPKqL8UqzgDKTo4XG/ujpp
 jDghVE2u92m3OaiOzigbWPsiIrMNqD4FWK+A0W29MhT6dvx9l1epGUAb+eLGqVj9V+Ud
 TLZhXrILgsu7spnmeNGJkJC43mMbqL1vphL2uJyYt3J+ysfreNt2jP7c3if4c/zu/oPn sQ== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3k795k0aa2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 14 Oct 2022 15:41:27 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 29EEPnMW030058; Fri, 14 Oct 2022 15:41:27 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam07lp2049.outbound.protection.outlook.com [104.47.51.49])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3k2yn76vxt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 14 Oct 2022 15:41:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Sw9VjzSW9HFRtKCGZYriP+bhqfHLkdWGmU5tlP6pWN9Vxys1CUgcZZgU5EXZJ+aNNKEdHPNqULXvJe+Wq/IfEqFadbt+j8MxkIEeffcvePN0JckwIDWdjkGWpQzlO4tbg97MReqUvWgvk4R38rbt+mYE68P0DN2AzLeHToeEX/8tmYmV5qTx6285Lfjr0jOZAMokDqjahRPNgynosKGxphjx+1Bib5LwGOz6wJrWJDZfBpj07732hxnMhMjKktw/bhkdBRywjlPrT8e/WFHe9fZFFi0yy91zX7q18flXHsTXmMxOcmIUTJaHPRRXnQUjK0nhgbpAeuAwjEzIT68X9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NAJ1amFc7tRMLmjQ2pF+FBeebspnaP1asocqvcIm+SY=;
 b=Xu+Wff68RrVDDIBojKr8wOEeKaVpcWtNYJFgkjFNqJc7INT8Ssr3tRP81vS5BXJJlPAinieeUF1byf3Z4KtR0dnGietv/ch1RW7fkzKrAB6A9VlzFsu8zpxDurYDuiY74rpkibhYPcUaPiYFBk3YUr/DTWdRxmhcXq4n3oYMHoZuWp0cNZjiOf+qUmIOyArRmg3nEeSJ0nKaNG7HiRadTBIGq9Z6DxtCaa+ANnJR4DaW6ZOu1s+uj80horYBNcQURErvwjIa7Kimyx9FHpnUG/YJ+zTJoA3VKKBzCnbQFGrlOqr0ZUwfOt/YYsshl6IICQm2jXWIOj/6UYIwr0ckkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NAJ1amFc7tRMLmjQ2pF+FBeebspnaP1asocqvcIm+SY=;
 b=lT1zYPE06QABS4smjqGFK5NxkmvTPj6fqHfhA2qZc6w3LlJBlx1Ogfma51sgL0RBBYmj04bCP/aN+sX52I0lcUYY5HKFMr5I1KoYmduQ93zaNze2MaWqP4mQj7OIdf8V0bXxA/YD7JD+lPqG22+t595p1AlXw9krDpDfCr20q2k=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by PH7PR10MB6626.namprd10.prod.outlook.com (2603:10b6:510:209::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5723.26; Fri, 14 Oct
 2022 15:41:24 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::c843:ed24:5250:26c6]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::c843:ed24:5250:26c6%2]) with mapi id 15.20.5723.026; Fri, 14 Oct 2022
 15:41:24 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Robbie Harwood <rharwood@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 1/2] gnulib: Provide abort() implementation for gnulib
Date: Fri, 14 Oct 2022 15:41:11 +0000
Message-Id: <d72f0df7885ce1cfe35848a1852d29c6aee81827.1665761421.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1665761421.git.darren.kenny@oracle.com>
References: <cover.1665761421.git.darren.kenny@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SN7PR04CA0091.namprd04.prod.outlook.com
 (2603:10b6:806:122::6) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BLAPR10MB5138:EE_|PH7PR10MB6626:EE_
X-MS-Office365-Filtering-Correlation-Id: 94b735aa-ccbc-4a76-fabf-08daadfa8d06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 78rgy1CKMsNtulQ/OBKZkuK7Gc5RSWeVKURYhoayBoAGRi3Lr53ZiIhnO9z1cgZewhthhdWZKfi6GIRVKP+ofUOslBByBu7dl51LGHKgxsuKUjIrl9Iv4Kd2KbLu2H2fB5uFTjurSbIXMLI2FMnYhzq7Zc0vQSDh/ylo9Pb9xf67pY7Pdr7q+iiKjTZscsOG3gugiknDLM8oSY07n0UwdICzsJ+anPczAJNYvmTHbEfP1qj6Re+O0gsn543G4u+1lBpOEvYuw5suSWToTz0/BuoWHoBMg9hJwIFnvkxqi99+9Deb7TlWkxfnzZXgmhc6pXmmjJwGzGnpTAbQvmDSj3TKWvZsy3h4Ci4vZx+KoxKRCA9LiaSfzdk5zF2yhurfQRua7DP1x05h+o6u+Dv/vDfYLr9XnuZZT9lIMQJauZbOT/1erzxi70UikL6qx8m4EgKbVDlSTPaW/yrRjGQDnuSDzbGEOxYU0PymI9S0rR4X8nolR2Uc5maANK9qJgm2awHWxhH0iGppkhhfl5YHnazeCOXriFmkKIhh5V5kjZUhc+aTkLofDoknSwnJ10LIlRvdIj2AD87neJyDu/MUzVQMRua56QxbGa2jjmGv+hZu0FZ7NOyPWvRLVKNbT2Qs9siRDaTRR9osXLLRepEKFDyVeTEO+sCqIGtlw0vKub+R8AQKgqXXC/Raih3Z2v4lhxxwRvIUicvluzuEJGrJ6yK4AErL9cqkFs5Iop5KpRtYpAHPzexryO211pI7ICOB
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(346002)(136003)(396003)(39860400002)(376002)(366004)(451199015)(36756003)(2616005)(52116002)(6512007)(26005)(186003)(66946007)(316002)(6916009)(66556008)(54906003)(41300700001)(66476007)(86362001)(4326008)(8676002)(8936002)(38350700002)(6666004)(38100700002)(107886003)(6506007)(478600001)(5660300002)(2906002)(6486002)(44832011)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?g04mJx0md9hGdyTKrUcCikBLm3HolQC6p+gUjhyqN+Drst53Lh9JZ5bas7b/?=
 =?us-ascii?Q?LEMMhYZlr5XfKQTB/AlLfXz7MoRJX9/Isn49Oa7cUyPcolDk34JaeVn9p7aY?=
 =?us-ascii?Q?sPbqgXHZ9xJyTdSnkh14bo83cus1XqK7l/9ktONLl1Q7FiBNBp1BJnMHWa0/?=
 =?us-ascii?Q?v7m2bxHdyxfWxXknj26m7BoU24WPvBsLX/5kZvmuA/h8z5Bo6aVwCbk1Ab8B?=
 =?us-ascii?Q?0cVnB+DCtdBunUtVIPVNrKwtiZIE7bxlnB8cfjCH/EHrQU8YRQcxpPUSfhXR?=
 =?us-ascii?Q?O63EdxJJ+QgdmwUz/wH9wu6lRGvpH0xV+/k6dDtJVtUYT/KYyk958Cx108u4?=
 =?us-ascii?Q?W+xqMgTux96qGoL/oF0g69ICe4JRqX7v6Uib3ANBh/qjeBsgEcuV8dzqX/Yj?=
 =?us-ascii?Q?Uty9CCgMOfEaFIeIkheSfJjb7qr+RXib4JGv9YQ8bVI3gZevDaqUCZRubEFe?=
 =?us-ascii?Q?Wow/QbfvWEApDZS8wNEE9f8XcwA2CJlwkhqOZeZwWTKPNxD1Qi0nhWw5lNtq?=
 =?us-ascii?Q?2WxMnoicLrx+3+jpPAuKAUAHfUy/oLFaUrSmqpflSlMbhP0CQWlN6TOELp4c?=
 =?us-ascii?Q?soo4aCqHw7t5ir1D9zR8hXeRkwlFzgthspTPgbFXBAEzhyOVaOMsGJCGkq82?=
 =?us-ascii?Q?Ne5qbgv5nLvrk+FIsOFWFxIKNBnA4RBucX3mVtO/0KBc1w+ptaBKDQLN6/Pp?=
 =?us-ascii?Q?E+JkwqX26Zlfni+GxTpwCXXIsKH6EEYUkNu4aiP1GTTX8Z4EKNCKIk7ct5Q6?=
 =?us-ascii?Q?n9mGLIwO27WBSBZsS8PvuC7YmnjNf89aQ4gkODQZrxFqy8gVJBoKZ1SOnbGK?=
 =?us-ascii?Q?pdCqbt2WWwr4s8V+Dj+g/vby7rZvOQO9x6/u+EB1c1fhWEWHWhRtsJxjg9vZ?=
 =?us-ascii?Q?hn7p4TwEhnpQ3uiY552VnypKo1Pk7KREIaoAN2Cs66A0f0N+iVCuwnI8MKkS?=
 =?us-ascii?Q?QCieBNxxsf8FEjgQTxzFajM850IjlAaFE89v0R1HEHDYA+4ovyRMYJF73hvI?=
 =?us-ascii?Q?igHYjOkQpfjtfZphUUoIh44FCBVONq7AMM5r4qgXb9ZJLAwI5pjwFJjIKsRr?=
 =?us-ascii?Q?c8dwGr74p7ov760iQ+HPvXhCwOQzANo5kdy0uugRopyg4EarSu/MBybBfPyr?=
 =?us-ascii?Q?1J2uShsjZF5WcIuIp1HXoM7KobjdDmz8MchFZ4EhMIxE1wxYDOlvYeKmn2vu?=
 =?us-ascii?Q?Cqh16SJsvu5vpUyl73jr7rotZ79Z+g1CagzgXmRVoDa5y+hSFAxTPcoIhNz9?=
 =?us-ascii?Q?s3eSIJk60kI81eJJ1/WcagpkX5SJUMYXhqWN+jg2ryiNyK/rbDvWGMwxmI3F?=
 =?us-ascii?Q?ahaIqP6gbj4FRtdd6E3dtx5csIRHc3Z3N61TY7t9GY5V+ZrOa70p8BLTmIZf?=
 =?us-ascii?Q?7z/udK58G30hr0lUvGqNuQoR6LzyApxbL/OtbzI9Hf2yn10aXP/CpbBWwCXb?=
 =?us-ascii?Q?7KwzobaKSXtjg1WpznL2ZRE1iqQZsOy6JttGr/7a3+wrVedR7rQemsHbhDCp?=
 =?us-ascii?Q?U3mY2uhDmlWpc2O6Caobb/DSLbu2PoJSPjngnkxPzmIFkmKb3PLt7kmdFbUP?=
 =?us-ascii?Q?Q+PZQlDeZJLAEGhrch9ymIc8SqJ22T+phAVNSBtBcd83jk1G5OxGuMsS9TVO?=
 =?us-ascii?Q?tw=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94b735aa-ccbc-4a76-fabf-08daadfa8d06
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Oct 2022 15:41:24.7394 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /ZizjeNjPEhW2qzD+1fsmUijUcBpy4qGJiQVpHzS1MJ6nLvlg3isUk46UpcYMeYuomRG9URJCHsg+x7+v86Nkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6626
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-10-14_09,2022-10-14_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0
 adultscore=0 malwarescore=0 phishscore=0 suspectscore=0 mlxscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2209130000 definitions=main-2210140086
X-Proofpoint-GUID: Bzr62Kpz4B-q0Sln5UhLNwx3erzCj72D
X-Proofpoint-ORIG-GUID: Bzr62Kpz4B-q0Sln5UhLNwx3erzCj72D
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Fri, 14 Oct 2022 15:41:37 -0000

The recent gnulib updates require an implemention of abort(), but the
current macro provided by changeset:

 cd37d3d3916c gnulib: Drop no-abort.patch

to config.h.in does not work with the clang compiler since it doesn't
provide a __builtin_trap implementation, so this element of the
changeset needs to be reverted, and replaced.

After some discussion with Vladimir 'phcoder' Serbinenko and Daniel
Kiper it was suggested to bring back in the change from the changeset:

 db7337a3d353 "* grub-core/gnulib/regcomp.c (regerror): ..."

Which implements abort() as an inline call to grub_abort(), but since
that was made static by changeset:

 a8f15bceeafe "* grub-core/kern/misc.c (grub_abort): Make static"

it is also necessary to revert the specific part that makes it a static
function too.

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 config.h.in                       | 10 ----------
 grub-core/kern/misc.c             |  2 +-
 grub-core/lib/posix_wrap/stdlib.h |  6 ++++++
 include/grub/misc.h               |  5 +----
 4 files changed, 8 insertions(+), 15 deletions(-)

diff --git a/config.h.in b/config.h.in
index 01dcbbfc82f0..4d1e50eba79c 100644
--- a/config.h.in
+++ b/config.h.in
@@ -137,16 +137,6 @@ typedef __UINT_FAST32_TYPE__ uint_fast32_t;
     void *								\
     reallocarray (void *ptr, unsigned int nmemb, unsigned int size);
 #    define _GL_INLINE_HEADER_END   _Pragma ("GCC diagnostic pop")
-
-/*
- * We don't have an abort() for gnulib to call in regexp.  Because gnulib is
- * built as a separate object that is then linked with, it doesn't have any
- * of our headers or functions around to use - so we unfortunately can't
- * print anything.  Builds of emu include the system's stdlib, which includes
- * a prototype for abort(), so leave this as a macro that doesn't take
- * arguments.
- */
-#    define abort __builtin_trap
 #  endif /* !_GL_INLINE_HEADER_BEGIN */
 
 /* gnulib doesn't build cleanly with older compilers. */
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index 6c0221cc336d..dfae4f9d7897 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -1249,7 +1249,7 @@ grub_printf_fmt_check (const char *fmt, const char *fmt_expected)
 
 
 /* Abort GRUB. This function does not return.  */
-static void __attribute__ ((noreturn))
+void __attribute__ ((noreturn))
 grub_abort (void)
 {
   grub_printf ("\nAborted.");
diff --git a/grub-core/lib/posix_wrap/stdlib.h b/grub-core/lib/posix_wrap/stdlib.h
index 148e9d94bde0..f5279756abef 100644
--- a/grub-core/lib/posix_wrap/stdlib.h
+++ b/grub-core/lib/posix_wrap/stdlib.h
@@ -58,4 +58,10 @@ abs (int c)
   return (c >= 0) ? c : -c;
 }
 
+static inline void __attribute__ ((noreturn))
+abort (void)
+{
+  grub_abort ();
+}
+
 #endif
diff --git a/include/grub/misc.h b/include/grub/misc.h
index 892ac6a42dda..ddac3aae8bcc 100644
--- a/include/grub/misc.h
+++ b/include/grub/misc.h
@@ -385,6 +385,7 @@ char *EXPORT_FUNC(grub_xasprintf) (const char *fmt, ...)
      __attribute__ ((format (GNU_PRINTF, 1, 2))) WARN_UNUSED_RESULT;
 char *EXPORT_FUNC(grub_xvasprintf) (const char *fmt, va_list args) WARN_UNUSED_RESULT;
 void EXPORT_FUNC(grub_exit) (void) __attribute__ ((noreturn));
+void EXPORT_FUNC(grub_abort) (void) __attribute__ ((noreturn));
 grub_uint64_t EXPORT_FUNC(grub_divmod64) (grub_uint64_t n,
 					  grub_uint64_t d,
 					  grub_uint64_t *r);
@@ -454,10 +455,6 @@ void EXPORT_FUNC(grub_reboot) (void) __attribute__ ((noreturn));
 void grub_reboot (void) __attribute__ ((noreturn));
 #endif
 
-#if defined (__clang__) && !defined (GRUB_UTIL)
-void __attribute__ ((noreturn)) EXPORT_FUNC (abort) (void);
-#endif
-
 #ifdef GRUB_MACHINE_PCBIOS
 /* Halt the system, using APM if possible. If NO_APM is true, don't
  * use APM even if it is available.  */
-- 
2.31.1


