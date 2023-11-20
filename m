Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DE07FC54FB9
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 07:19:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r4yXv-000125-24; Mon, 20 Nov 2023 02:18:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXt-0000rl-Hz
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:18:13 -0500
Received: from mail-am6eur05on2072.outbound.protection.outlook.com
 ([40.107.22.72] helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXs-0004dg-05
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:18:13 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=NM1jn2EKQ/xyb+rpOLRoXrTjElfWKrRExJF+JpcpEMoi+BzaAyOzbk+Ue+Lh3gY/NWVl2jJ3MJs1cqvefhpULqysNePFGxvJ5POyjk8MHgdz4HKpD/KqSON84PZj8we0U15NmiGcwYwm/90tI5JkF2eC8A/qY606f3c7itMvorsyR8tvMpvlrq4CarwutdAx6x7hd0xuQdx9RvzHif4iybg2QU/j7t73zJ+inv+ptuVjkaStXSYOmXtNgQs2O2TOJyIQuUb/JUE05bj6nydSelSsbfHBfFFN0B+X6ZfyzT+ZT1727wKJmRKrrxeOaC0VUaG+CEmzH4S+p+Ax+QoAQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mr1uV5+UlReWmwO+3A1ee/ySWI8GWm6NzWRll35GtAU=;
 b=eErf1jcdUfgy9uWEcE/943gM8G+H0X8ETO5aTXq9xyiRJgqdVwROWLmXbHt0qhallOljwnHZA20X2bG4Z1NTqIwc5JGndUUMx7K9bCvFGgv60qhi8NojI2UYnsPNu0j6RQZiFp+FJwmIOKQoVwZ4aSgJt+vBRpttc+VCs9ib813FzRBBSmzIcSQtK/ccidZiSa4Bs8SII93BKmq0e8jl5vWYihhSS38/Qelof/aJ+LFjB3zazjzh4LlmiXT8KGiKx3nNoZR1qN0nXyspW/rcNX1PswYsNmDO1r3EQYQQV9OqmLhiuu1YJYiGXSYu+wvIuVKzN7NAYGKs5CbaydmbsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mr1uV5+UlReWmwO+3A1ee/ySWI8GWm6NzWRll35GtAU=;
 b=lNIwPw9QMNGpWQK1Wc/cLBnQftJbL3dBgrC8XqXGk+cK1LPrrVPEOL/HGl0GJLZNSh1lDg+aHGgqP8Wp0V9mpROLXTDt/iPUEWiSHxQiBFuDlatEhsU8xBXdfsIMiiD5yYyNY7NV1BklV8bkBR300Zzdg0XIt/Cw/GCZuOFDSRySSM+1UL7mZGDh/QtkoEp2VL+TyBBmXTWINhia9MXTEFaNWpd5pozlEuX88hcNs9hZqjAwyvpOrAOO9pbbRNLhfjTrJms3yQ7IbXcIjqAQeHaF2/qfw1/6fi8fvHw4doNoX9TsWcE8wGB/jrLOADOWZAuAZDbpc0TbDUg44MdD3w==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com (2603:10a6:20b:2a4::10)
 by AS4PR04MB9435.eurprd04.prod.outlook.com (2603:10a6:20b:4eb::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7025.16; Mon, 20 Nov
 2023 07:18:09 +0000
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c]) by AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c%5]) with mapi id 15.20.7025.015; Mon, 20 Nov 2023
 07:18:09 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v7 19/20] cryptodisk: wipe out the cached keys from protectors
Date: Mon, 20 Nov 2023 15:16:43 +0800
Message-Id: <20231120071644.14547-20-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231120071644.14547-1-glin@suse.com>
References: <20231120071644.14547-1-glin@suse.com>
X-ClientProxiedBy: FR0P281CA0165.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b3::13) To AS8PR04MB7813.eurprd04.prod.outlook.com
 (2603:10a6:20b:2a4::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS8PR04MB7813:EE_|AS4PR04MB9435:EE_
X-MS-Office365-Filtering-Correlation-Id: 1fac4f98-30cd-4888-b572-08dbe998d965
X-LD-Processed: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba,ExtFwd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: aOlnpsWggrxsZgLdmLJ9+ybgWkW+6K+L7SQVMegqm0eyTOaE0S+xhNCWissChmkL3EfiY01Hk7jOKQ5y9cfBbXBxh/98+7ryWHTnR9XLW6fGmZSvJq5lEF5g34xc/xGpOhf5cmIt9jLuE9X5la+cF684/EJ7Anz2yRahEf02JbnNgAIOe76/4oLi1GbFCnvD/RTIeAg/gwHv6P2srFABLp2B/LJvs8Hn6Llh7im/aVrZ8Pq4hp8TrE9PzCc8YWGLSqfNlkrtFTzdVvoNUTZiYe7fV1DhXdGAK2aO2vyK965lPww7wbVX/CKgzxWT4bK5517kDfD+wkUjrCmfZxLBmBNeh6NxqQSH99jLYSgo9i5AtESbFkV5Y5s9hwb5V2u5ZF9nNmrQljBecJD0VQXtgmC3D5ytcOecMooacx97dONW3J4RoCZGvlLkC+v5Loo33ZeQI0srBFK5CJLEeHaXenHkLOsG2UrHQHdPag6EquqIT6mZxmhT+JArejYucxdjzXkKJItGHjjkqWyXANHlc7iPKVHoOmITEIda0NJS0TMs0MZ/hjnypffLu5vlkPU0
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AS8PR04MB7813.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(376002)(136003)(396003)(39860400002)(366004)(230922051799003)(451199024)(64100799003)(186009)(1800799012)(107886003)(7416002)(5660300002)(1076003)(2906002)(26005)(2616005)(4326008)(8676002)(8936002)(41300700001)(86362001)(83380400001)(36756003)(66946007)(54906003)(66556008)(66476007)(6506007)(6916009)(316002)(478600001)(6486002)(6512007)(38100700002)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qQZXx5ricyYn/M6qspIXpbMkEOBlqr3xD29UwVIKo/b7leoq29+H/ICAflmN?=
 =?us-ascii?Q?P+cYIjVgVa0kTAdBeHIMaZZ2pDKkhBmfKk4VPRL6CQbLcpwRZw8zdF4bt2hb?=
 =?us-ascii?Q?4qejJncgRPsSz0+FvJeyPj5bUU4pD+JI9VY5LCJ324itygwKCSe/wG7aZQB3?=
 =?us-ascii?Q?RTDZQ/IkDNo5DWnLVHLiswNCSI+RAtQmByWE/vI+1Yq7BFuRnCzLa9yqMD2O?=
 =?us-ascii?Q?Zo+pkEYi45WpYPiVvzZScJTcOFsKyzWvXEmlKA/vhOutMtTy5H9tMJDk+t4Q?=
 =?us-ascii?Q?9p/16ZKO0LSUqipt15IXG3IamzGEHUtXFCzDaZcA6c+Cy58qsTh7+Zg+M4D1?=
 =?us-ascii?Q?BEsR5UYXhQu4NGaWNB/b4H5dInH3zLztAudNo+TYgO5qFd3QNu2kggXEBzUS?=
 =?us-ascii?Q?1ugpuymNUB5Op1aPgbZ1hXyVyjrw8EQSRhGWCzcWl/tTSNg8dei8qffuNb0Q?=
 =?us-ascii?Q?mkKzzV73DFytlGp0M0HhCx1AkHQYdQfuZBnsJUTxytqbRawS1M6yxFO83p/S?=
 =?us-ascii?Q?CRpiWe9VOxv8t6CsYpDZIkBe5qWCKpatpMFFQyMlCjrSVd5ivxKnUXgxAtqI?=
 =?us-ascii?Q?2c62O1STubMUNL1r52nFLvEh4gbnwPFRj6jCiVnV7fJsubS8uen3WhRvBesD?=
 =?us-ascii?Q?R5b2+OnbU15PJ2GyTX5oHVwojdCHLNadalXrhlvpSEL87VY9e7loRZ0Zl4ou?=
 =?us-ascii?Q?AydWadfwLVbS0qH1TAY9/x9QdCR7kL+3/DbZjOycOvPhi4x4LtHlbmf70Nw3?=
 =?us-ascii?Q?a7X8/lWixe7iaGt0xrTpcYBVQvfSzR9aD3PF3TylqWw3Al3Epcfpmucu+LLn?=
 =?us-ascii?Q?YTJ45jg/W5BtDbPt63pEVRZiMURxf2v2t4LWuBgKENJxK1LVbGSuuKC/1M/B?=
 =?us-ascii?Q?dw4l7M4Zeqmkv/Zg9D4Xc/sgpCO2+r8WjhouYgDjgwLPR9sFS6QJXO7VvY6V?=
 =?us-ascii?Q?CcOKiPozFRW9fChShIz1HMuldJXX6FYXTQywy/3hfoLr7d10r5xfARQWRwbT?=
 =?us-ascii?Q?hRFUq8+nUVjO8mjoNu/mImcz4+oCkSWhhDivh9JHZExAhn7VqExN/zXU0IsO?=
 =?us-ascii?Q?HK6VDHbcWSn2f5xAJzjqC1EmjM8wQjf4m4Y3/EK/Sl0481trCvmmZ936GKcT?=
 =?us-ascii?Q?NooJzsZRNFSEmNF/VCJyD4z2w53rDw5/uSOhFw70yD3NaKz3Z2RzLD+PqBKL?=
 =?us-ascii?Q?dMWjYwC1bId5StPyvrqKl7GK4/zVT0u/bAmvcCU5g/TXWjo1X3a0ktzjAvlP?=
 =?us-ascii?Q?VGX7whBW5g7GczFxtj0dvOs9WWen8t+KCU1o/GUsFrdM07u8xKB4ITXoB+xx?=
 =?us-ascii?Q?h6WeB5GhamLl054S9YNRj3ACjZlPRpFy1GGKqSHWiTZyCbv0cxzasmv+x5xU?=
 =?us-ascii?Q?MTH3bnSmA50YObgRdkfQq0tE12zDogl52TomVFeNDlKz1adpVSEsi4H7gV3z?=
 =?us-ascii?Q?kI221OLCOmxzpFZFxnKv+J+vZnLo//O/yYiw59ObBAjS7fNg4CmXF7YvEASA?=
 =?us-ascii?Q?vzQdPjGMWmSzpXTnPIx2cLZqkcGXCa6HplLBfgaiVYqvxtSw4lD74mkzdiYU?=
 =?us-ascii?Q?g7ubolQ9o/7OFOPCKqf4PgVbRcYN3IQkquh9KXYI?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fac4f98-30cd-4888-b572-08dbe998d965
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB7813.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Nov 2023 07:18:09.5505 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VUqzH1N4dAEUpgbEpjgo/Lzz2NdUDuvV74IckIsS1jM7Sj5etBinv5zMGD/QApWW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9435
Received-SPF: pass client-ip=40.107.22.72; envelope-from=GLin@suse.com;
 helo=EUR05-AM6-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, 'Daniel Kiper ' <dkiper@net-space.pl>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIGdydWIyIHRvIG1vdW50IHRoZSBmYWtlIHJvb3QuIEV2ZW4gdGhv
dWdoIHRoZSBrZXkgZnJvbSB0aGUga2V5CnByb3RlY3RvciBmYWlscyB0byB1bmxvY2sgdGhlIGZh
a2Ugcm9vdCwgaXQncyBub3Qgd2lwZWQgb3V0IGNsZWFubHkgc28KdGhlIGF0dGFja2VyIGNvdWxk
IGR1bXAgdGhlIG1lbW9yeSB0byByZXRyaWV2ZSB0aGUgc2VjcmV0IGtleS4gVG8gZGVmZW5kCnN1
Y2ggYXR0YWNrLCB3aXBlIG91dCB0aGUgY2FjaGVkIGtleSB3aGVuIHdlIGRvbid0IG5lZWQgaXQu
CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KQ2M6IEZhYmlhbiBWb2d0
IDxmdm9ndEBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA2ICsr
KysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2Ny
eXB0b2Rpc2suYwppbmRleCBiYmI5YTU2YjUuLjU2MzRlYWVlYiAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2Rpc2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpA
QCAtMTM0OSw3ICsxMzQ5LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0
cnVjdCBncnViX2NyeXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3Ig
KGkgPSAwOyBjYXJncy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3Mt
PmtleV9jYWNoZVtpXS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ld
LmtleSkKKwlncnViX21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5r
ZXlfY2FjaGVbaV0ua2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVb
aV0ua2V5KTsKKyAgICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0g
CjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
