Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A7215EE49B1
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:41:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6L-0006Lg-4X; Tue, 22 Aug 2023 17:39:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6K-0006L6-CL
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:48 -0400
Received: from mail-db3eur04on2121.outbound.protection.outlook.com
 ([40.107.6.121] helo=EUR04-DB3-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6I-0001HU-91
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:48 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RLSVqKoFnSZrDgOkj1vkB1JzdZMDKQaWg01DhIecZp1rS23FYWjoPIH9kVXHitVYzrNIGOckGvTNEPoo5QWuJK9j++WLvb98p4DCP+PyF+O0oicOcw5iqW92aPGgWkjJ3aEtQEEZ2xrjAOtNyXF6viDPCzGQV/nj3wLuutwqvNPCVOy/PaRkWg3JC5qY8RTqG6piW28QH8EJ1qfkWH2ywj3gWDBsqiXFjFppqsloA/dhXj1HUaweAU5g/xsl0d41uG43qYTBlcG1gTtjfpGP13zr3ZUc+1D0Ibhj4E7qOH6QQ07HtV5a+zYIYaCm65LxGWzKK7hAxXTjwAVUnpQi6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bUNFrEFm6ihsjKnw3xw+zxgV7wMjg59c7/NrBMYg8fc=;
 b=Jvh5+ajSDLaogjbDbZj8d1YomrAs4vy7i/RG+HNVXR5YLKK+PHmx14kjvWzsMXg99gBmHKSXS0veDdRuxUl/TNMy36jq9AAsqS3Y9Hek3GClnROB083fRDI9UTuGBVIffjzK5nKEUVhsJ5x0kA5R2zldUrTRywxGQC0DbK97aD/VCKZ0PvEJaLgwgXwVQlocYgJGxEq6H0R2XgBxbu2c8TZ/QdyP4U6VTTTMtk6qd0GgAJkosE+rySMLY/Rz/NWTPN6HhMBHnDNChVkdkw/C4vWtqocSWdeRjcA3EKfTPjoUMKUCIIPOmqhm44+s/WrxpzyK8b7szK+vnC5BKJn/kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bUNFrEFm6ihsjKnw3xw+zxgV7wMjg59c7/NrBMYg8fc=;
 b=WOcEynyBcIIWtsr19WMTfjkogCiAXYqAZR+wmalc5sfATfbHoXi4xYunATCTi5gdxvRy2SKxWSdhH0kSU8O2f7q7kcp12I1tpqAH5Ml9cY82QOd+WNCV9Tbc6bPCYYRxMH/pulOgRIy/2cD8XAiAaG1a4yaW4E3kmcK2srsio5Y=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by PAXPR10MB5184.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:287::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.20; Tue, 22 Aug
 2023 21:39:37 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:37 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 13/16] fs/f2fs: Simplify to use grub_utf16_to_utf8_alloc()
Date: Tue, 22 Aug 2023 23:39:21 +0200
Message-Id: <20230822213924.183321-14-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|PAXPR10MB5184:EE_
X-MS-Office365-Filtering-Correlation-Id: a6e2037f-3410-41e4-6026-08dba3584810
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: rD4rLo2+lmcspa9ij3x1SPA9lEPFPvvfKvOhPrDakQuN8t2M6ndnq/XpCL3XIi9iqhEK14QVFKwGlrvNXSAWLzOen1H9q3QwKfq9MCesKLaVPU/vlNGqH1KFU0Kfn55d0Yo6r8SmJC1sRaujGRtROrxr5c/wM9Xrgd0QjIaVGaU54T2af/wjh/oZKjNjpPkS/XHr0syrFdpc0faAxhfB9z9ZG8hQ+hCJarUMvM1n0/8UlCyVaZxvclJBuVu/W6SD5bJ7Skts7nD3HYCwkYyB71UQCUfVvJz6L7iEwc7peai4bjB15lRWs8SvMJ5ojLnMMOnIpx9XNAq/MTwhnJ+I2/xXsO/dpoYj9Y+B7FsQI3MHcd4RRPZTjisnRBCrummxl7gCtn2J/HM57smUKbpbDUAthQXMCxhZt0ljYoFRWRQwWX3fxzbCkxtrI3Un4uP6VTxaASphxNk9zAA9AndbOxEMiV8U9P2oZG0b3XAdJ0HCipO1yyELUi4CeV5/yxgdshkyqzMSQuSNx+9oKhYzxrRj6U9O3tNj+3MW05VfdEyEi0znZwBJanr5mrq3Z7on0Aiymiz+tRfA2LyuDLYvYL9N34gTwEwGI/rE1v8HC6pD2aNoB2f2qVxNwunu/Oe6
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(346002)(39830400003)(366004)(376002)(396003)(1800799009)(186009)(451199024)(6666004)(38350700002)(6486002)(6506007)(38100700002)(6512007)(52116002)(83380400001)(1076003)(36756003)(26005)(2616005)(66556008)(66946007)(2906002)(6916009)(316002)(66476007)(5660300002)(41300700001)(86362001)(44832011)(478600001)(8676002)(4326008)(8936002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KB5xa6n4yUBRPF3iyEQ8ODIXaOuY0eELU2DgGUgySip3xXUlMbJa4b0kaEz3?=
 =?us-ascii?Q?oTGcU2IemDXn3y3mMYQ4eiM3tsSKQHIiR1kgI/t/u+KxNs0FTZJl5UM4w09e?=
 =?us-ascii?Q?azDIvT43Fwgigg5m7CB2g0EicMWZp1vzZQT2QGhPDZQKKBJpJNHUUivZjU3w?=
 =?us-ascii?Q?gz2qOowyQjq1PMedYv86e1n72WV9Rh7oR68NDgGJNhVaw7ll/EfNWSrJLVj/?=
 =?us-ascii?Q?9HVWNmAMHN9bphgOQT7MeOf3hPbyg8FoI3fXvRu2AQDpMobgZ4diNzFmlqe+?=
 =?us-ascii?Q?z4a+smtY/UMahu6QWLISPv6thYMNQ+6YqnBk6UoGhmTogw8MekuV5/vLV99P?=
 =?us-ascii?Q?bMvB7mZK/oygEEGkLivero3llnZq+IqQ10DbpsibjILtfLz8JalqiWAHdDRz?=
 =?us-ascii?Q?Rf432J92hJyxDLmpgkBIlaEd+xG4Tfq1NoxSoNJYKsjX50QsSTWruD9cjG4G?=
 =?us-ascii?Q?hbGjk9icqvPZwdB/m0+Lu2PE9K444fLtU/qYgF48mBWUuLZqNc8vXq7etIuk?=
 =?us-ascii?Q?/dlv5eyOpgGa6U7J2yQuSW/79IUQKcY5G/mQTF+8Uo2KNq/XPsw59IsWqqm5?=
 =?us-ascii?Q?zJazdMXu0jUnRCuXfG93aP725NjDFr99RWQK+ukCJfR8VomXhhgQ43k26nes?=
 =?us-ascii?Q?5/dtDgHHb+5u0AZrbAZfcL/FZQpkyuQccJbvi5VJ2/po7li3HlP2ON53I4qO?=
 =?us-ascii?Q?FVPPunpkpYz/9jAyg+6TjWxVV+9U+J3bFasxWZsxsRdqzlD4EYs9bAKIJmhH?=
 =?us-ascii?Q?DI7u2rMut34pP0jNO1Exc694VTf14oRDdoacbTrpILroV6cG0Y1BHpbljSZC?=
 =?us-ascii?Q?8DIatk3WRYl2jNzvfJvjBB/GjU9y1nMqNgopwt2V6Vx74KOjPvA0qUayshj0?=
 =?us-ascii?Q?vPoMJx9FJCdwLCU2tw2X5kLDxMtEFWbEfCF/2zXL9eLQ8iniYwHXTt+2MTqI?=
 =?us-ascii?Q?bUrWwkfoe1OZqNzxVWzqegtNo20rU6EKoCwS0+5COxX2bA3Jd/6rrV/YoDCW?=
 =?us-ascii?Q?OP47kfUmpoRaus4d1RtkSuUGleJibOAH9FQM7Bm3evt/S/JYJYrMALve2AI1?=
 =?us-ascii?Q?1Fgq3tgBeS3coU3cT7PwzPt1f689+YxmO6FT8BfQQihNL8K/wPS5Gs/TcNqv?=
 =?us-ascii?Q?dgeKJ6j9xROxonImX+Qp0M0cXSyx19BRWdAIZgQ3tFhsmuFH6GR76dRVj2m3?=
 =?us-ascii?Q?StvPvO+WmqyqEsHmtGj+oHFER16i5NLGHcMySPtBdFodfN8dnaQ6aEaNgKvC?=
 =?us-ascii?Q?3G0xNJjeG7HgnKSpp4RiSpbn5Z+X3C9NAc7uBmnw467sH8B37+a3qtc7Oicz?=
 =?us-ascii?Q?ymKbmSV/tYmIM+Segx1i3JT07lrjjEsx37IPRUK5YaTHE4koSb92IodQWPZH?=
 =?us-ascii?Q?OBazq8oJa02H7xgO/L+8Bn1JupcdToWY4FrCY5QQlHH30K4gCPGZPqbc/MC9?=
 =?us-ascii?Q?2spFpMgwFrx1I846nJ/+YixOyfRAQ8rMVwlJyDxAnA+Wo2Ag+Fhye4A+djMi?=
 =?us-ascii?Q?DAY7Jvfhjtk/cVaEq2MdJcIm4kjK5m3FT/tu1vIG1hxIR5NV/H3jJOMlWoHQ?=
 =?us-ascii?Q?QPgBVjUFhufG4KlSn0HrTPbcOZQwGOKwxFL+uRnJ8X6SRX//PHgllkTBXoAI?=
 =?us-ascii?Q?/A=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: a6e2037f-3410-41e4-6026-08dba3584810
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:36.5262 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gud+3iaN52e+2wh5qwu+T1GwTD4XQ2eVjx7k9sZQ4g76SMYcIJrr+Edz2WrgdNVvynkf84rGpwwcc+qsHWEhgGt6ixJjZLEA0WSsy68u0II=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5184
Received-SPF: pass client-ip=40.107.6.121;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR04-DB3-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

VHJhbnNmb3JtIGdydWJfZjJmc191dGYxNl90b191dGY4KCkgZnVuY3Rpb24gdG8gdXNlCmdydWJf
dXRmMTZfdG9fdXRmOF9hbGxvYygpIGhlbHBlciBmdW5jdGlvbiB0byBjb252ZXJ0IHZvbHVtZSBs
YWJlbApmcm9tIFVURi0xNiB0byBVVEYtOC4KClNpZ25lZC1vZmYtYnk6IFZpdGFseSBLdXptaWNo
ZXYgPHZpdGFseS5rdXptaWNoZXZAcnRzb2Z0LmRlPgotLS0KIGdydWItY29yZS9mcy9mMmZzLmMg
fCAyNCArKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlv
bnMoKyksIDE5IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9mMmZzLmMg
Yi9ncnViLWNvcmUvZnMvZjJmcy5jCmluZGV4IDQyOWEzZGI4My4uODI3YThjMTk2IDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvZnMvZjJmcy5jCisrKyBiL2dydWItY29yZS9mcy9mMmZzLmMKQEAgLTEy
NTEsMjUgKzEyNTEsMTAgQEAgZ3J1Yl9mMmZzX2Nsb3NlIChncnViX2ZpbGVfdCBmaWxlKQogICBy
ZXR1cm4gR1JVQl9FUlJfTk9ORTsKIH0KIAotc3RhdGljIGdydWJfdWludDhfdCAqCi1ncnViX2Yy
ZnNfdXRmMTZfdG9fdXRmOCAoZ3J1Yl91aW50MTZfdCAqaW5fYnVmX2xlKQorc3RhdGljIGNoYXIg
KgorZ3J1Yl9mMmZzX3V0ZjE2X3RvX3V0ZjggKGdydWJfdWludDE2X3QgKmluX2J1Zl9sZSwgZ3J1
Yl9zaXplX3QgbGVuKQogewotICBncnViX3VpbnQxNl90IGluX2J1ZltNQVhfVk9MVU1FX05BTUVd
OwotICBncnViX3VpbnQ4X3QgKm91dF9idWY7Ci0gIGludCBsZW4gPSAwOwotCi0gIG91dF9idWYg
PSBncnViX21hbGxvYyAoTUFYX1ZPTFVNRV9OQU1FICogR1JVQl9NQVhfVVRGOF9QRVJfVVRGMTYg
KyAxKTsKLSAgaWYgKCFvdXRfYnVmKQotICAgIHJldHVybiBOVUxMOwotCi0gIHdoaWxlICgqaW5f
YnVmX2xlICE9IDAgJiYgbGVuIDwgTUFYX1ZPTFVNRV9OQU1FKSB7Ci0gICAgaW5fYnVmW2xlbl0g
PSBncnViX2xlX3RvX2NwdTE2IChpbl9idWZfbGVbbGVuXSk7Ci0gICAgbGVuKys7Ci0gIH0KLQot
ICAqZ3J1Yl91dGYxNl90b191dGY4IChvdXRfYnVmLCBpbl9idWYsIGxlbiwgVVRGMTZfQ1BVKSA9
ICdcMCc7Ci0KLSAgcmV0dXJuIG91dF9idWY7CisgIHJldHVybiAoY2hhciAqKSBncnViX3V0ZjE2
X3RvX3V0ZjhfYWxsb2MgKGluX2J1Zl9sZSwgbGVuLCBVVEYxNl9MRSk7CiB9CiAKICNpZiBfX0dO
VUNfXyA+PSA5CkBAIC0xMjg3LDcgKzEyNzIsOCBAQCBncnViX2YyZnNfbGFiZWwgKGdydWJfZGV2
aWNlX3QgZGV2aWNlLCBjaGFyICoqbGFiZWwpCiAKICAgZGF0YSA9IGdydWJfZjJmc19tb3VudCAo
ZGlzayk7CiAgIGlmIChkYXRhKQotICAgICpsYWJlbCA9IChjaGFyICopIGdydWJfZjJmc191dGYx
Nl90b191dGY4IChkYXRhLT5zYmxvY2sudm9sdW1lX25hbWUpOworICAgICpsYWJlbCA9IGdydWJf
ZjJmc191dGYxNl90b191dGY4IChkYXRhLT5zYmxvY2sudm9sdW1lX25hbWUsCisJCQkJICAgICAg
TUFYX1ZPTFVNRV9OQU1FKTsKICAgZWxzZQogICAgICpsYWJlbCA9IE5VTEw7CiAKLS0gCjIuMzQu
MQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
