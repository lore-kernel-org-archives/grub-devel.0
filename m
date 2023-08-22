Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9315DEE49AF
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:41:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6P-0006OT-97; Tue, 22 Aug 2023 17:39:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6O-0006NU-45
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:52 -0400
Received: from mail-he1eur04on2135.outbound.protection.outlook.com
 ([40.107.7.135] helo=EUR04-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6K-0001Gu-SJ
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:51 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BKZpV2HAgzA6UzZZCuUX2TQIAwjnHgKSQs4ab8Jl1EGa9VAv+18mF7CkiJyyd3LSw6ZHl8SdWO0BHsX2pXl+K3SJh06mvKgTZklcm40xADm+yoTGn9QsMPzk3qSbswyzHHsL3pHNJVDR0JEjls0uLHrwkRM1NQQ1QJIANkNwMoO/9UWvM7DFCR3razp5M97WhZ09GRa3vLpqUNg7NNRuzHYrN3amakgZIEL+8dZLivsjMqFxCbVnChR9kEKG7sMcGFqCFk8BCOaFnWy4uwKy+drW4U7lMd+tAPWXIYicmB6eFeUI0GqKb7zeqaBvMesFxPebs7UV7Tx0wQXc70UPFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PvfqGOuTbrmMXclvDupWZdws6xiXngltXIL6yA2TAbA=;
 b=VGsVZ9SxBOTKNZtHZSvTREGsrQRP9vSYWKHLg2TFdFS5roocwBYKzZENrmMoApD5bdrr6NQy9eVM3Wp9a1rBt9O7vbPFTHotLvycxbrsO1IN4VZB/h4pjkHO843TFR+MY/2VfX2wE8eCLSa8gExrch/+Brl2cTSZlICsKnGV9xVcTszYfo3UrePdnxk7SJXFGHXHhwUTZwSUH4eBauRRjQkHdfsJ/KNFgRoTmhUDQN6jZW/+kUpdXMvvQprKel7QVHPePJxtVCEP5jGXRxNPE/+if+BrBx86ooOdwWCHPS4YbS1VCcmPABSkNJXgyvLlefzVg+3kyw/NBYtYy9t/0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PvfqGOuTbrmMXclvDupWZdws6xiXngltXIL6yA2TAbA=;
 b=lh+bjjKyVnh0cMHL3F/XE1qV304Ey9ZZz/oxxx50x3vAZEnzqT1g8iJ8wx74tuKd5G4heRYqEX3QGBlS6d2YDlv7Qnh6uE1XHU5mi+5QWsWBUapj84lv5+sfMOUx+C16UrwaMp0G1HuisNv9lxvvqk7V7/6H60HyX2Peeib5cj0=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DB9PR10MB5526.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:309::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.24; Tue, 22 Aug
 2023 21:39:35 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:35 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 09/16] partmap/gpt: Add grub_gpt_partition_get_label()
Date: Tue, 22 Aug 2023 23:39:17 +0200
Message-Id: <20230822213924.183321-10-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|DB9PR10MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e2ef728-108d-476a-3bb0-08dba358471d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: wLXPQ3aYFcsNAZDiTLCH+I7LJnQWEqOlCY9N+y+nuxf9p8IRmjreIXe260keI1bUzEDkxQ8czKDFR9GXk7JiCnpfsiqRBGSDg1s0rMy6fdauSZKMsiLJbInJuuBevarJWVLxZN+xQT9bDime5rzfLruSzEVU2M6RkCn+ipIAHN8QeAlmrKhu3gYEWS8Fo0CdpoidZ2Y4EIye0AQo/b7Yt+qDt6ZKgTYRpQ7qObIAHZ0RnwJK4EV1t/oKy6jPS6upl85VsPovEikUeKztzWfBtDkOhjLgd+VqHsP5Tciwwq2cS1PCbomqWcgogC2ZHRf7WOAf5Bvu7cYrKX6+FphS7zUy29qxVI3FJl19FKtsqfeTvDwPMRxmypFlK9HmToeGWrkC23vgXOdyTrOUEkJEc1wtG9kJL3Sky8JcLs8C3+IyGg8mgxJTvYnBppiHIVl3FVmZzt3zIey5bIjOk41Uy87HtdUS9WOophpVTU2Sy1z3TGYZmSKgqcoEI8GLlSFd+mu8jxsR3Z96rMIBkM3Dw3WHJZXqx7WJd8lYqpxq4j/F1ct018JXrYosX9JiGLABppv6ph2VcvrHTO6cbt9oMkPqASxi6ZgCSu3PMkT0QHa2xaPeJZjfKzrnVXN42NCf
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(346002)(376002)(136003)(396003)(451199024)(186009)(1800799009)(2906002)(52116002)(38350700002)(38100700002)(6506007)(6486002)(83380400001)(5660300002)(44832011)(26005)(86362001)(8676002)(2616005)(8936002)(4326008)(316002)(66946007)(6512007)(6916009)(66556008)(66476007)(478600001)(6666004)(36756003)(1076003)(41300700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BoE0yHotwe3EQGvYF76Ard+Xn0W2+uDlKOPZJIvjYnlMPsFqPRB9TkPocr85?=
 =?us-ascii?Q?DwpLbp6jFC0SQ/s1nuOj4bUIcv+scXYEFw3ZzZZr06hmeOlQjJp31lvcW5cz?=
 =?us-ascii?Q?x4EhbGMhyOTRASIGJZEzfRo9y1py/qhhU14lEfgkPJLzj/rzr6AQVl6/DRW6?=
 =?us-ascii?Q?shH0i0LA4JOJnp0KAcvyTGKeSwZ3Umc0d5sL88FgRXnkB75etii2AdzDtFPO?=
 =?us-ascii?Q?XVGXgYHKd1UA/jr0EVRSiNlt9hSUVdEzRTEhrf/QA0UCw01zUZ7QXmhRCrpr?=
 =?us-ascii?Q?F+pt93ay7O5Efemp6Q6qZidLxb8WGBUjuaOVoxtHChMN3QnEA30hpAYYIAdv?=
 =?us-ascii?Q?Ok5MGEIjOkXklLkt01A0IeWj1oxdPEI3XC0H/xR4oD88CvD56nheZmHAmGOb?=
 =?us-ascii?Q?AbOOmK912mvkl/KbvaTYA3WOd8J1TPp8TXcud3KodEwIzddm6IzSU2ZoPw8I?=
 =?us-ascii?Q?XQQkEIY/U7mfutFNHat16vfsBDsMhDuXcNQBlGC8MGqG1UUxmEktrovLAEZS?=
 =?us-ascii?Q?mYwwxUQs8KnpECkqsbX7dL35hJgnxmx0JnrgA75EycTg6OzwiF0fF4Vnt1oO?=
 =?us-ascii?Q?ydovj5NrpudtiuSAc0eEORE8H/Ft/7ti4PyY9ms5qGGkpf2ozZfdN+XpA57p?=
 =?us-ascii?Q?dlHSE0DdShYTVH/iP6poUo2tfBtw4E0k1/5W13Hsyld1dE1ify5kqtOkfQH+?=
 =?us-ascii?Q?zQpEV7L3LZwGm72XZ4iuz4bCmIg6jpz3ICSj6Ef28YDaEiYVoC1wOTskiV3L?=
 =?us-ascii?Q?bxLECXeT2FX7NmZzUo8iusjp+lgIJwGaWgfJcLJ6PdVEI11w7CxS2Swvt9Z7?=
 =?us-ascii?Q?ACDJxLrUl0J/Y/JfwTvmgqKTNEYRgBuOKKt2WKJTsIzpIVyF+x0WokYO4rIt?=
 =?us-ascii?Q?fSzgbZFEQrQF8qT1ZL2OeWf0BIdX6e1SZ5n7lY+vHk7SO1O+4nh/qhM4vN8G?=
 =?us-ascii?Q?esUO4w0TZGncG4LPQncRJncKI/1TVaPm5ENJHSTHuTKYa4FwIRtJ7LtjmsbD?=
 =?us-ascii?Q?/kyD2MhE5rKuFjMKzV7PVYcZh4qgeiwaYDlf+R0Djsw1+qfpb5B1W16E5+fA?=
 =?us-ascii?Q?I3Bm20T0Bxlk4ZguXqi4YgvqWX9uk3quUkpeodWK+AitL4JIZm/NqRnY2j/U?=
 =?us-ascii?Q?fFwsxbZoM4sMF1U+/MK67HvAkiUo56MR4PvWyql/i1kJALDU6xz7joDntPOB?=
 =?us-ascii?Q?5GNjJh4YcQs7UC0TjSzyV2wbQGGUq3TeJLU98aP5QafI1Fnptbc6L/3UvaQc?=
 =?us-ascii?Q?RFcX4SRwkm5eApHtTKNSGCTaID650eTa+CZjnl6NPYUJDAqRbj5dUWDTpRnI?=
 =?us-ascii?Q?bElL3/JepLn9XLc8ilWd4TXihKaL8zXggg/C8jbzDQGtH8M7X5bjvibsLcKe?=
 =?us-ascii?Q?vsCE7QdU0Ndg3AZQBIWKou2SEFGIdEj9ByYoQ/Hz6L3KA2jsz5rw3gXLN4Ej?=
 =?us-ascii?Q?Su/5aVtloVI9nSLqjdmULzgPL2ya5agyXFbBT+lceq6jVvVL4J4faOMzUmYh?=
 =?us-ascii?Q?trdloyRrXXDZXoXK2o9HsewZ0w0iPqxycsg1fNBGWHhbvM5rZ6+SdgKzeibA?=
 =?us-ascii?Q?iUTfTt5ImgwcmIHTeLH1rxrw9/qyM4id3acJJORR+6X8E+DXkWJAgJxT4WFV?=
 =?us-ascii?Q?yg=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e2ef728-108d-476a-3bb0-08dba358471d
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:34.9478 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 15ji1h1TAoJSyYCzDFtjG4Yz0yjmWSh+CA0RcDTIPK6FfIqvtVvnUW0EssFbc8+Wahyro4t+EEcQ2ZeAa6tu+rHeWbeckjd1lH2CEK6X9P8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5526
Received-SPF: pass client-ip=40.107.7.135;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR04-HE1-obe.outbound.protection.outlook.com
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

VGhpcyBwYXRjaCBhZGRzIGEgZnVuY3Rpb24gdG8gcHJvdmlkZSBwYXJ0aXRpb24gUEFSVExBQkVM
IG9uIEdQVApmb3JtYXR0ZWQgZGlza3MgYnkgZXh0cmFjdGluZyBmaXJzdCA3MiBieXRlcyBvZiBV
VEYtMTZMRSBlbmNvZGVkCnBhcnRpdGlvbiBuYW1lIGZyb20gY29ycmVzcG9uZGluZyBHUFQgZW50
cnkgYW5kIGNvbnZlcnRpbmcgaXQKdG8gVVRGLTggc3RyaW5nLgoKU2lnbmVkLW9mZi1ieTogVml0
YWx5IEt1em1pY2hldiA8dml0YWx5Lmt1em1pY2hldkBydHNvZnQuZGU+Ci0tLQogZ3J1Yi1jb3Jl
L3BhcnRtYXAvZ3B0LmMgICAgICB8IDM2ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKwogaW5jbHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaCB8ICAzICsrKwogMiBmaWxlcyBjaGFu
Z2VkLCAzOSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3BhcnRtYXAvZ3B0
LmMgYi9ncnViLWNvcmUvcGFydG1hcC9ncHQuYwppbmRleCBiNDNmNDY5ODcuLjQ1MWNhMjQ0MCAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3BhcnRtYXAvZ3B0LmMKKysrIGIvZ3J1Yi1jb3JlL3BhcnRt
YXAvZ3B0LmMKQEAgLTUwLDYgKzUwLDQyIEBAIHN0YXRpYyBzdHJ1Y3QgZ3J1Yl9wYXJ0aXRpb25f
bWFwIGdydWJfZ3B0X3BhcnRpdGlvbl9tYXA7CiAKIAwKIAorc3RhdGljIGNoYXIgKgorZ2V0X3V0
ZjggKGNvbnN0IGNoYXIgKmluLCBncnViX3NpemVfdCBsZW4pCit7CisgIHJldHVybiAoY2hhciAq
KSBncnViX3V0ZjE2X3RvX3V0ZjhfYWxsb2MgKGluLAorCQkJCQkgICAgbGVuIC8gc2l6ZW9mIChn
cnViX3VpbnQxNl90KSwKKwkJCQkJICAgIFVURjE2X0xFKTsKK30KKworY2hhciAqCitncnViX2dw
dF9wYXJ0aXRpb25fZ2V0X2xhYmVsIChncnViX2RldmljZV90IGRldikKK3sKKyAgc3RydWN0IGdy
dWJfZ3B0X3BhcnRlbnRyeSBncHRkYXRhOworICBncnViX2Rpc2tfdCBkaXNrOworICBncnViX3Bh
cnRpdGlvbl90IHB0OworICBjaGFyICpwYXJ0X2xhYmVsID0gTlVMTDsKKworICBpZiAoZGV2ICYm
IGRldi0+ZGlzayAmJiBkZXYtPmRpc2stPnBhcnRpdGlvbiAmJiBkZXYtPmRpc2stPnBhcnRpdGlv
bi0+cGFydG1hcCkKKyAgICB7CisgICAgICBwdCA9IGRldi0+ZGlzay0+cGFydGl0aW9uOworICAg
ICAgaWYgKGdydWJfc3RyY21wIChwdC0+cGFydG1hcC0+bmFtZSwgImdwdCIpID09IDApCisJewor
CSAgZGlzayA9IGdydWJfZGlza19vcGVuIChkZXYtPmRpc2stPm5hbWUpOworCSAgaWYgKGRpc2sg
JiYgZ3J1Yl9kaXNrX3JlYWQgKGRpc2ssIHB0LT5vZmZzZXQsIHB0LT5pbmRleCwKKwkJCQkgICAg
ICBzaXplb2YgKGdwdGRhdGEpLCAmZ3B0ZGF0YSkgPT0gMCkKKwkgICAgcGFydF9sYWJlbCA9IGdl
dF91dGY4IChncHRkYXRhLm5hbWUsIHNpemVvZiAoZ3B0ZGF0YS5uYW1lKSk7CisJICBpZiAoIXBh
cnRfbGFiZWwpCisJICAgIGdydWJfZXJyb3JfcHVzaCAoKTsKKwkgIGdydWJfZGlza19jbG9zZSAo
ZGlzayk7CisJICBpZiAoIXBhcnRfbGFiZWwpCisJICAgIGdydWJfZXJyb3JfcG9wICgpOworCX0K
KyAgICB9CisKKyAgcmV0dXJuIHBhcnRfbGFiZWw7Cit9CisKIGNoYXIgKgogZ3J1Yl9ncHRfcGFy
dGl0aW9uX2dldF91dWlkIChncnViX2RldmljZV90IGRldikKIHsKZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi9ncHRfcGFydGl0aW9uLmggYi9pbmNsdWRlL2dydWIvZ3B0X3BhcnRpdGlvbi5oCmlu
ZGV4IGU1MjgzNGFjMi4uODkxN2Y0MGFjIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZ3B0X3Bh
cnRpdGlvbi5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9ncHRfcGFydGl0aW9uLmgKQEAgLTc0LDYgKzc0
LDkgQEAgZ3J1Yl9ncHRfcGFydGl0aW9uX21hcF9pdGVyYXRlIChncnViX2Rpc2tfdCBkaXNrLAog
CQkJCWdydWJfcGFydGl0aW9uX2l0ZXJhdGVfaG9va190IGhvb2ssCiAJCQkJdm9pZCAqaG9va19k
YXRhKTsKIAorY2hhciAqCitncnViX2dwdF9wYXJ0aXRpb25fZ2V0X2xhYmVsIChncnViX2Rldmlj
ZV90IGRldik7CisKIGNoYXIgKgogZ3J1Yl9ncHRfcGFydGl0aW9uX2dldF91dWlkIChncnViX2Rl
dmljZV90IGRldik7CiAKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
