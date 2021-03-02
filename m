Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nn-0004u1-CV
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33874)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Nk-0004mT-Ft
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:28 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41188)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NY-000089-IS
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:28 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx25L182176
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=IwOfFhCODbLEnUerefecED3GgD4TC1jfBOuNsH1uIQc=;
 b=EfrEYkMaeL/WBwhT86zWfhbTNd+1+Yy3b0BDMqJXG7ae4jqZbuyTW2eZ3Dl/bUVIK7V0
 a+lK0OZnIFeN9+95vTfPPFBQ9IQ3z9XCq0wUZk9nH1VoPW9+WYGZ/OqOvSfL1bI09AE5
 T+r7nFKVB16kIw1VuZQEfJlgjfDSsCbPSgJ2wM8hzzuXazpfB8RYHg26W92voGlKaiic
 Q8JfxqqyOmwpjw532wuTpH+8mJhIDJqp3R7kEVzDhJd7J4hkXJ81Sn5AE4/dVhBbw5yI
 3J8rdxmS9GF5nJCPbIuCvnsxUQjRnqbnDymgFlmTqui93qhdTQudixU1RIAue7JoU1qQ uw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 36yeqn0jw6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:12 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0XUq067511
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:12 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2056.outbound.protection.outlook.com [104.47.38.56])
 by userp3020.oracle.com with ESMTP id 36yyuscdwv-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LAgcjp5a78hp2oKSnpsOsjFMA0lfN1nFg7ki+Uo/volOTbY02ww/MqQEirmjPLcqfZvrPeGkzQ++8DGrv168o+U8g2CoPYoVL3m/DUXu3e7tDRf3PEIU8SnlnoUYSKtY0R35bOpMDNSjOWcp+S07yw1zANaoH0SIR3iOaLkSSm1T0GSonEQ574dRNQnH4qEsLpDh11dlzsMBz649l2D15eTJmgfgylu+bgkGzOmva7gR4pc8eUb/1NUkbBhNR4rFGP/jIajYwbIQsxiSTirsLXSAUGUoj1Qep2hZqBp/uHUoRjQdXjvhLjdn33bpz6+DieA9XnQ7Bg8iwzxRz0bYig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IwOfFhCODbLEnUerefecED3GgD4TC1jfBOuNsH1uIQc=;
 b=WjQgJRVc9ZiJSViYhj44lQBRbAAUAlHYTN6ZCIWP/Nx43dWkIUpBTTbVPgMXnde2DpW6al1//Sv5Sw+b3DhSVTCTFD0sarO4+6De+4nSuAsPuoJuvKIp3mdAHhN7ZAXh6Slw0QKmdvNREED7peCvfCwqnDqiymRVrseMj7kvgtB8kpsQGsftWsXrWuTNTtv8VFimBcLH32/Ru1EjOQgphAJgxIIiPzoCM5tuz3bNbtazZpagaSBlyf59FhcST3oUFdFi1Pecf2/rDOwTDRKHBKp+t6reYtWLugmr8B1s5+WpeKqMZE0ZC9fmHlPEelrWkWCT2TffrOYqi5W5M5I1lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IwOfFhCODbLEnUerefecED3GgD4TC1jfBOuNsH1uIQc=;
 b=MeGWY+sryrxpNxLu5nIQx/XnKy9wmE3vEhvZYYW5iOVEh9+gO8ld3qYp0t2gp8K+bU4X5HSYNW2BC5GUTHseHI2Bk9R4JYxODC9LE7C6YArS4MymTjVnIhf8+trAMAGdGuQ7KmcuAikrcjzGHU2Z049IzQXTcNF5ca9oe93uGbg=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1937.namprd10.prod.outlook.com
 (2603:10b6:404:102::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:11 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:11 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 070/117] term/gfxterm: Don't set up a font with
 glyphs that are too big
Date: Tue,  2 Mar 2021 19:01:17 +0100
Message-Id: <20210302180204.23887-70-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:03:39 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e6dafe9f-9822-4466-3dbc-08d8dda58234
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1937E49B7338ABF53B4F9F20E3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: MfGUcBGcG4yi5J6s+tPuu5joSYXpvrDyvGZV1afpPgjgQ1Mpb6kPZWwSvIzkvEsM7JDm9Jhbravyh+IvRfy/l/pYk7zOnRynKnoEiiF+ugm0h5Czgkm48waEPoNcDzb2ZRGHX4g/ug4v77qm0qJN1yhiBDDLfKKayGky/gwaT+dsTd6SBdlKNptbWWTnlvkWt1JezfYbMX63rVnjYK+A1mRYBGz+EciSfWW8dob1zIoEOU3AdJf1LRsyktLrP6yi3jZYj0bisgOUxi4KG/ZBvFi1S0FUlkRxrm32rEk1zjPm7PzTDg0C5/WUAA+pCX/pcvYz0Sz5qjl6PtGCbn8p9/c/++c+SPmdwVZuJJdQIpiTVqWc7ThHYVu3jJQ9pAHp7lYXBsGUv0BuJnE/TlDX9qvvHeccOvOWAMp4mvXG3dE+1CdrT0naH7xVe5G86lkVEdHr/yEPnomMSGqg0aNPJ/CBrb2l19e+qXpkT2H87rM3ZC3dwax2Ug5aLy+tTNsoRLUfcwQaSBB4sIEyTxabkA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(83380400001)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?WQAkz1iOtbMyUUhjBEIqfNr5fPlwb47EK66sf4kO/W149OiyUOgP1c9+rmb1?=
 =?us-ascii?Q?hPbY7HW4kUUljttUmGVDgKDMK7eSoS/0A/7GJlpBDx1+5B1TIUqYDgsx6/ni?=
 =?us-ascii?Q?3cOVWQ5IfJuW3wwgWpoax/3zCX2LZC2MEW/8dTs0dcJCMcBjqNu1ErcFHmEz?=
 =?us-ascii?Q?2GvJxq8hpKUAJmVQjDZzhdGQWheYopd81l1LLgnrkxSnka8g0nhwG7jSNOgF?=
 =?us-ascii?Q?qLkYVtnEa0juj58KeoRNZ/U+O9umcOxt1sj4uzXgdebDjmP36OQLqZARRkYP?=
 =?us-ascii?Q?YyllMxa+ir5JfL4pa12VoGwzeul7oyOcWmhuV1RjQyriVOOBd+kzB78trXxo?=
 =?us-ascii?Q?stING1aMjFjk2joX1IuXASTeHF4FsCOGiwRuT9hqj/t6L0K8n/ai40rMc4ih?=
 =?us-ascii?Q?I1noMjKE9mP3Sv/WxuEqYIyGm5Flz4Xw0pODTOchWSLdF1SHmlhhKo3Q0OnY?=
 =?us-ascii?Q?0RkS6B4shpeV4+DLiIks1UvZM8quFQfvTqHqMR+WB97uP9JN2CPWYIGOtfwn?=
 =?us-ascii?Q?ZYSEyRf/SdYIYIdle1Ijr46Mk46Noqq9B8z8oSRw+RGDaYnLGvN4zzN2T3ck?=
 =?us-ascii?Q?w9CFbpBwWWUh8Subrz3lr+CJYiMax6q4ok7D0U+f0OpNGMR0vM9OUsN0vUE5?=
 =?us-ascii?Q?nPc1YDNNSsDRh1SSTllLGeMWBt7I1gOHH4kVo1UOInt4zOpekUVvJ1lsp3Qz?=
 =?us-ascii?Q?1luy7KY7zFACyGsapO7FkXyR+bR7U5aboE2w1FAWZOKq/TvVG4jnLGiCVo3J?=
 =?us-ascii?Q?gAfvJY0E9aNkyBmH8qHWMlm8Wi+Ad0HLU6LNi0tki6BE7zkPSxB1P8NS+qZj?=
 =?us-ascii?Q?Desfus5w4MujDoTs9/onT1x/3EPxYyjrCT3ouf0tArff6zD+YHFsyNdxgi9y?=
 =?us-ascii?Q?+TGOhs9zCHCjbKR2rcos1JHIfSfKKOTwMQksKI9gE+SrqbMAW4oP4Rys6Pgk?=
 =?us-ascii?Q?Sr6B3NiIVBZdUej/M1ttg3RYsDuSRJsMG6319hhMdUH7ySPTq/ytEHyIO/Ki?=
 =?us-ascii?Q?poyIYGIj2r2n1RpLr0JHAeZsKSuSrBfxMthBzjAxO6TIdPlUuNOMhTr5mcnX?=
 =?us-ascii?Q?1XXAA5XzuPFpA/R6NujSLS9a2CUXr130Jw62Rc8E0mRmJhWLX67FQQL/pkxd?=
 =?us-ascii?Q?dkZ4Z37cxZvGI5PVdgGRDT/P8J//8qApo4UL6b4Kq/vGYHDKinKt7e74S8Yq?=
 =?us-ascii?Q?ntom1zLheu1k5xKXJ38HGPBRN+85Zo2eQqpL5Chp1u472nIUo7+Hn4Oy+Q1k?=
 =?us-ascii?Q?IEmuGV01snLHZLIPWU+aBO7slhIfDbZR7t4wJWo5brcZ8PmMmj79OoaAUaPJ?=
 =?us-ascii?Q?6hVXmreoEMxMTxuU7pYvt8mH?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6dafe9f-9822-4466-3dbc-08d8dda58234
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:39.7928 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ew7nja61Q1oim3unpVOVEc45en8txGrUXel2Bp2dh5nAleHE0WPlVpfuTFDX8ZiQzRxF8oFT8zA8ATJl4G38IQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1937
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:28 -0000

From: Daniel Axtens <dja@axtens.net>

Catch the case where we have a font so big that it causes the number of
rows or columns to be 0. Currently we continue and allocate a
virtual_screen.text_buffer of size 0. We then try to use that for glpyhs
and things go badly.

On the emu platform, malloc() may give us a valid pointer, in which case
we'll access heap memory which we shouldn't. Alternatively, it may give us
NULL, in which case we'll crash. For other platforms, if I understand
grub_memalign() correctly, we will receive a valid but small allocation
that we will very likely later overrun.

Prevent the creation of a virtual screen that isn't at least 40 cols
by 12 rows. This is arbitrary, but it seems that if your width or height
is half a standard 80x24 terminal, you're probably going to struggle to
read anything anyway.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/term/gfxterm.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/grub-core/term/gfxterm.c b/grub-core/term/gfxterm.c
index af7c090a3..b40fcce91 100644
--- a/grub-core/term/gfxterm.c
+++ b/grub-core/term/gfxterm.c
@@ -232,6 +232,15 @@ grub_virtual_screen_setup (unsigned int x, unsigned int y,
   virtual_screen.columns = virtual_screen.width / virtual_screen.normal_char_width;
   virtual_screen.rows = virtual_screen.height / virtual_screen.normal_char_height;
 
+  /*
+   * There must be a minimum number of rows and columns for the screen to
+   * make sense. Arbitrarily pick half of 80x24. If either dimensions is 0
+   * we would allocate 0 bytes for the text_buffer.
+   */
+  if (virtual_screen.columns < 40 || virtual_screen.rows < 12)
+    return grub_error (GRUB_ERR_BAD_FONT,
+		       "font: glyphs too large to fit on screen");
+
   /* Allocate memory for text buffer.  */
   virtual_screen.text_buffer =
     (struct grub_colored_char *) grub_malloc (virtual_screen.columns
-- 
2.11.0


