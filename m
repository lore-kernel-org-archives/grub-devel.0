Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C446AEE49AE
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:41:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6N-0006NE-GC; Tue, 22 Aug 2023 17:39:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6M-0006Mr-NO
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:50 -0400
Received: from mail-db5eur02on2126.outbound.protection.outlook.com
 ([40.107.249.126] helo=EUR02-DB5-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6K-0001Gq-K8
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:50 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=WpbYW5q4PAXM1WTvTwPmYpgG1VOHu6yCU4mIWDtPWlLwiwQmXulp2vivN2JJytQWx1xICqbUYm4/hD0QEXBeD5n9bvWRdYU6SI7xlJ10J7wbGW6N79pjuyOSRCEOy/6PXgdvFOd979ct0AWiZu2fSlGRoi+Iep/SMO2Kdig60Hgbc5NLUg2ly4TnQ3MxmZ2OxgSKTmLU1JJvq7PZvmj90uQv0XbA21YKoA283IBVPXrKSH1mL5/wrJ1QFVJ75N0KVaJGivqV1nl3WXlOrfW/cOuxq3SJC25bvistv3vqC4i7vYStEW781tSG3BJlKbpXRcSOSZvkeei8b88lYgAyOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fa9ihfrl340zXV+p3lCR7IwzcVlf9lK/KqF2IC9wx1A=;
 b=VSfVQsm7QOvnWRb5XGAv+e/eMxFBS+2x/h+adfaHxG4+9zsPUaBgo8PCL0/LT9pCDXoHGIvGKapLb3LcLrzBgnkL05XUjSJomWtpONIpFTsALB7iZ97hsJqIplw19gf1KQfcwTEZESHrhpy1iO6DE33rRPk6dm/SZXqfOcVt+WiMNTTngOWEb2ulw+RPncoWAWmNPWXJ95bUNlerqrYib8xUwMCmRlt9Ft8zCJr+xhYFpUA/GAFQGHb4PTeXG/IhEDxWcXU5lvTJRn/oqETuGUHT3KB3QGMi/2CidpFyLet9erjCSuwUWdp6Yi3spSWOAit6uUIakG7WbOhmVAw91Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fa9ihfrl340zXV+p3lCR7IwzcVlf9lK/KqF2IC9wx1A=;
 b=WzbEQjVQ4V1+7X3K3HzzRdEukHd0rSI43IaQNERyGZiEWbJSzCQ2A5kZqiqF+OQ0WgUxpRT7uOl7Nq/ZMb4EIWva4fO4pUExLWVFXLQh1TXSN1LofFZJCDcs3BD3zdTsXswlYnhkfp+71rN+rjw9d8/vjG2xlPECm84bql9lT3s=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DB9PR10MB5526.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:309::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.24; Tue, 22 Aug
 2023 21:39:34 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:34 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 08/16] include/grub/charset.h: Add
 grub_utf16_to_utf8_alloc()
Date: Tue, 22 Aug 2023 23:39:16 +0200
Message-Id: <20230822213924.183321-9-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|DB9PR10MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: 8bc03ad8-c871-468c-4169-08dba35846df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 2kheWAHbYvWtELkctsd1N8l91kjneeiuh8KtMTBTUkZeH4dpVeMdopQ4a0OxMg95iD77PakyrVSd1E7vcLt4V83aklXBYwvwCgf+T3yCu61iaEco/SOh7CpQ+YEzNtd44cv0qIXDRZZw5GagsH0kGyr/hS6//7OZp00s8pz8ysdRdQ/l8HgS5B/avWll4vNp4OYl+PQGncUSmRUvIDDHqSY44ta8uUzNFN0OXwt6SyRXaAnK9MvG4MOp6WPU1Oz4DR1ewlMtvH77dJkSNpo/R+qBgPn6R0/r0ZU2CyL/SSMjSPLtMnBxf91hqb5kuD4WzAmhz0rcdQdwlxXIZr+8HoEJtAJR5wBqgCFzPuS8tQkMqL1Pr5/uPOG416nGzGzeShLbamRYPkTNQk3dcgEyO32yxywnc8ZOrVpKMhwJuUwzA18+D+nKFceG6kLOT424sbCzBRT5KEoVPT0i7+/zXN3STtlrRr5t6DkkEXLYm4zfOvQUzo5XZP88UlDIFWCOlK+1pD/3BzQZrcstOKfo0akX2uFogquZLGuHGAq+ZkvRRciawzyDh0KxVM1ZUQMJThuYXuafi6sVcUSgBVrwbEovwEfe5xMOXXDzfmVC5PXCnEzgCfvZaNo0/cEV23mn
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(346002)(376002)(136003)(396003)(451199024)(186009)(1800799009)(2906002)(52116002)(38350700002)(38100700002)(6506007)(6486002)(5660300002)(44832011)(26005)(86362001)(8676002)(2616005)(8936002)(4326008)(316002)(66946007)(6512007)(6916009)(66556008)(66476007)(478600001)(6666004)(36756003)(1076003)(41300700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?y7zEQjxm3lamyC8IrTftTAX+UTxOT1n8dOcIVstP5W8k77H0EscvC/pmlebg?=
 =?us-ascii?Q?P7a7YwGwN+9OYQFnmuTR2/smWrwLP+tBXW3t6ouI7my/bDiIevFRaYrTDTI0?=
 =?us-ascii?Q?VStjBj5oQ0hgUdfuW+Pwxxq7XrJV1kCXsoGVLzsnm+WtjYTpqsoooF09IlSo?=
 =?us-ascii?Q?REAsbOAC7Fva3PfE2zuuv6jNGriQOaiM6ZY1EjEWF4AR93xP+BPQVs2DrFUU?=
 =?us-ascii?Q?XE3BcQ17fL49OReUZ6aQ7MI1690IPujQUky7+pGpDzc6unZYEKNwAP90Ky7H?=
 =?us-ascii?Q?hTJlsh/5TgbpXaPwnokqEGW7s2wGazJu6KqUOOc0n2T2JtpBwGUCMDv+TJPO?=
 =?us-ascii?Q?T1gCe3mPID8CaGlOPo71Hv7WKMIwetzhf568WQy2cphSa/SyUzWSqR0U2ku+?=
 =?us-ascii?Q?n/JYIRuDRQH5fEVN8x+VQPTfXuRXkqt8AUvudMaleIyBF/MStVQBCjU3SE6V?=
 =?us-ascii?Q?1mpu4JFfsgos+jT0dDpuGN+uHdaH5XvQ32Y7kbb7kXhy9RUGxkzk48zwyNkL?=
 =?us-ascii?Q?vOugyLMhuBV7YFV3D/pt2hGNfDnKBjuem69yzczhl641IlPM7DtL0wyFsxnP?=
 =?us-ascii?Q?aJVl4yzA/V6yTEqhgINAt76afbHOdGzasn8nWLjmTG6KSxlVjJCbZcLzz/ZJ?=
 =?us-ascii?Q?9f/md5mLDytXJ2ZzMa15tcn8cHTR71gRUK5n96fe3Osq0e1YmU61zOYptUrK?=
 =?us-ascii?Q?omrKt7k22f+PDrmoTTrNc222J+q4+HMpnTFoPHHt3NKRZSxHikzdqi6Mq68y?=
 =?us-ascii?Q?Taf+N4KdlgX6JkOKLUQCALmd8gO55cOOq3Y1vSHisRcGSr3jhqlY+7KNx3zW?=
 =?us-ascii?Q?yygcV0GSGkQtQddc4pcBTYoktZMEPKLrsu5TC9GzWXSCOQirHdB/JcBcJy99?=
 =?us-ascii?Q?gX7F9JAVe69V0o6NddO1y3M/1kKEbw64wVhFTwptrEemBLZyWNBFjqjBwChM?=
 =?us-ascii?Q?hDTP/Pvo2T5b/xu5tvGQ1aBXfyplVH2YMuWlL5pcHcjQqp/3VdBp4o4dZ8tj?=
 =?us-ascii?Q?e6ec7JaoPGY5J4gb2zDZrIgJgfqGOQ49Xn+xd0DGOMKZkn4Tf86WXIwXwNjU?=
 =?us-ascii?Q?HK7tyCKoKxr51517CRpJ7v+Zkpm5WgB7ogU5NVa2Pd55psMdmGVb+a+Tuk6R?=
 =?us-ascii?Q?DKer3mdy6EeJ9jeRHVed+9LLsItCutZFzu5LLAVBx0X387Dtfg/tua/Pa0ry?=
 =?us-ascii?Q?hGevAvUAmW7+MbAWuLRpkRGiKQcBLUtP1E9+5QqhYrtlnQjpUFIuTlEcfubj?=
 =?us-ascii?Q?hHf+3Wkn7n9fofhXXuxwaMEjEI74WBbCdwDwl+lgObcL17PoE4zeh8jHFAr8?=
 =?us-ascii?Q?d3hjbp0JjjF9XJ4zhNeajKmLP4h4J9ApCaj2eH4+EMT9ILySVhGqBimsdF9H?=
 =?us-ascii?Q?4C3oLFt2/PDsMXg48yj5HqVGTNSyNFoFEaqQBwqFdLmoSPh9oZIKnow+VXpi?=
 =?us-ascii?Q?6Zz/L6p33a6hH+pDKpDmMIYB9kpWRkPaHofczE5jo6OF3B259kD2XszUeroN?=
 =?us-ascii?Q?N+hGX9Z3h0j+h7JgTlFW2f7QExSvFqB8OpPScsGGM4kFYtg1PdhD3CbmYgY5?=
 =?us-ascii?Q?bydtQdrQy6TKCE4oXF8nZK6FlRaIrdf1KPWIsRFpGiZ1dltpBRz0Ppy4UZIB?=
 =?us-ascii?Q?+g=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 8bc03ad8-c871-468c-4169-08dba35846df
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:34.5348 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2hRqfAi+6S6Rnr2BtvBZ9CVFWfkX1Rk8jWdFwENvCmbhl0dbW1CRVU50x7ARCWxD3JgpkGFPqoxFuYV9tkF7jsdlPuIHPzb7mUriMcUat+c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5526
Received-SPF: pass client-ip=40.107.249.126;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR02-DB5-obe.outbound.protection.outlook.com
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

VGhpcyBwYXRjaCBhZGRzIGEgd3JhcHBlciBmdW5jdGlvbiB0byBwZXJmb3JtIGNvbnZlcnNpb24g
b2YgVVRGLTE2CnN0cmluZyB0byBVVEYtOCBzdHJpbmcgdXNpbmcgaW5saW5lIGZ1bmN0aW9uIGdy
dWJfdXRmMTZfdG9fdXRmOCgpLCBidXQKcHJlLWFsbG9jYXRpbmcgbmVjZXNzYXJ5IHNwYWNlIGZv
ciB0aGUgdGFyZ2V0IGJ1ZmZlci4gVGhpcyBiZWhhdmlvciBpcwpzaW1pbGFyIHRvIGV4aXN0aW5n
IGludmVyc2VkIGZ1bmN0aW9uIGdydWJfdXRmOF90b191dGYxNl9hbGxvYygpCmluIGtlcm4vbWlz
Yy5jLgoKU2lnbmVkLW9mZi1ieTogVml0YWx5IEt1em1pY2hldiA8dml0YWx5Lmt1em1pY2hldkBy
dHNvZnQuZGU+Ci0tLQogaW5jbHVkZS9ncnViL2NoYXJzZXQuaCB8IDI4ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAyOCBpbnNlcnRpb25zKCspCgpkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL2NoYXJzZXQuaCBiL2luY2x1ZGUvZ3J1Yi9jaGFyc2V0LmgKaW5k
ZXggMDk5ZjIzZmJlLi40MzI0ZmVmYjggMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9jaGFyc2V0
LmgKKysrIGIvaW5jbHVkZS9ncnViL2NoYXJzZXQuaApAQCAtMjAsNiArMjAsOSBAQAogI2RlZmlu
ZSBHUlVCX0NIQVJTRVRfSEVBREVSCTEKIAogI2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KKyNpbmNs
dWRlIDxncnViL3NhZmVtYXRoLmg+CisjaW5jbHVkZSA8Z3J1Yi9tbS5oPgorI2luY2x1ZGUgPGdy
dWIvaTE4bi5oPgogCiAjZGVmaW5lIEdSVUJfVUlOVDhfMV9MRUFESU5HQklUIDB4ODAKICNkZWZp
bmUgR1JVQl9VSU5UOF8yX0xFQURJTkdCSVRTIDB4YzAKQEAgLTMwNCw2ICszMDcsMzEgQEAgZ3J1
Yl91dGYxNl9zdHJubGVuIChjb25zdCB2b2lkICpzLCBncnViX3NpemVfdCBtYXhsZW4pCiAgIHJl
dHVybiBsZW47CiB9CiAKKy8qIENvbnZlcnQgVVRGLTE2IHRvIFVURi04LiBBbGxvY2F0ZXMgYnVm
ZmVyIG9mIG5lY2Vzc2FyeSBzcGFjZS4gKi8KK3N0YXRpYyBpbmxpbmUgZ3J1Yl91aW50OF90ICoK
K2dydWJfdXRmMTZfdG9fdXRmOF9hbGxvYyAoY29uc3Qgdm9pZCAqdXRmMTYsIGdydWJfc2l6ZV90
IG1heGxlbiwKKwkJCSAgZ3J1Yl91dGYxNl90eXBlX3QgdHlwZSkKK3sKKyAgZ3J1Yl9zaXplX3Qg
bGVuMTYsIHNpemU7CisgIGdydWJfdWludDhfdCAqdXRmODsKKworICBsZW4xNiA9IGdydWJfdXRm
MTZfc3RybmxlbiAodXRmMTYsIG1heGxlbik7CisKKyAgLyogQ2hlY2sgZm9yIGludGVnZXIgb3Zl
cmZsb3cgKi8KKyAgaWYgKGdydWJfbXVsIChsZW4xNiwgR1JVQl9NQVhfVVRGOF9QRVJfVVRGMTYs
ICZzaXplKSB8fAorICAgICAgZ3J1Yl9hZGQgKHNpemUsIDEsICZzaXplKSkKKyAgICB7CisgICAg
ICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJzdHJpbmcgdG9vIGxvbmci
KSk7CisgICAgICByZXR1cm4gTlVMTDsKKyAgICB9CisKKyAgdXRmOCA9IGdydWJfbWFsbG9jIChz
aXplKTsKKyAgaWYgKHV0ZjgpCisgICAgKmdydWJfdXRmMTZfdG9fdXRmOCAodXRmOCwgdXRmMTYs
IGxlbjE2LCB0eXBlKSA9ICdcMCc7CisKKyAgcmV0dXJuIHV0Zjg7Cit9CisKICNkZWZpbmUgR1JV
Ql9NQVhfVVRGOF9QRVJfTEFUSU4xIDIKIAogLyogQ29udmVydCBMYXRpbjEgdG8gVVRGLTguICAq
LwotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
