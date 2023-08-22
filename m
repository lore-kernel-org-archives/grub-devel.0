Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5C24EE49AF
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:40:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6Q-0006Oq-5l; Tue, 22 Aug 2023 17:39:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6O-0006O4-Jr
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:52 -0400
Received: from mail-db3eur04on2114.outbound.protection.outlook.com
 ([40.107.6.114] helo=EUR04-DB3-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6M-0001HJ-Fv
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:52 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FSY2uPZImhb+ZEmVqK4rvBgydQfgP3UHwA+dA/zMBr+xeu0133QI1r1dzfN1HaYdEb5lYnTxvFPxN+5bwlNI2SNM289n/flXsV1BNXDxRykKbmRbk2xzkUh/V58RglnZrfOHGhEP/hEJifBF8yoNmxn0kWsqCP+ndW2fN+KiDJ87XBVbSvEhwfAcumS1WDjzM2heXCyC1nGy1P4Vs0ZeczcItVmuXTbmCz9diLDr4XT9IMbg2iPul+7C8mZ8AHqneSKAtET/hWTKvmBpPweIrARjVMovSOyzOYO/SZTR7zg4iRVT5ZD96iSTxsfcnH3Omd3aD2LUpnj5UU5GRGxcWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A7PuyBe5XXNy9gNzZi7TpE7AqsbB5W1PZjIcCMEnL9k=;
 b=Kof1j8Uzz49zoa8jeqb3Zl330CZrnHIxXewsyKLPvN3Aw1rEiOWc7dM21phYtgayzpzc6faWNsYpQp6aCDEqIJVTGYSCBQ2sIAHPincMlQUq7vfGfL8uEOWkQ5FB5QqTU+Aon1P71UamFKI6B6quhByf7x5TeD3IMrSoeDlIXSO0sC9nAFGtVB9KVMbxLIpY1l9Aa/xgI3TquzrVRQBjJ5HCAnGqD7j2ZzdKqXpHrngmwueG7cXf+RXYuRroVo6wJiy0mx7E/naK7phnnC87KTP03MbcDZ9o1LBAUWJ7pg0lpsHFBpuHjMoOdWg0yLOxLH1oB7ozO7+na+kr8yCzHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A7PuyBe5XXNy9gNzZi7TpE7AqsbB5W1PZjIcCMEnL9k=;
 b=aoEsPPrdgSILOrFr70igiUh8pTxuOFRMca3x9GogkGuXfi/hVsu1Y3beido5fJzqLWPZ+jDCqcoUXlThXKEzwC3aQDiLgmCMJCFUy4FyjgrpJrOjTi8nKA4tO1qFNC0TxF0O4+/b+i2shT9gSAIFZ2DiHh/vnkSk8oHvYf8GE8Q=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by PAXPR10MB5184.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:287::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.20; Tue, 22 Aug
 2023 21:39:38 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:38 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 16/16] fs/ntfs: Simplify to use grub_utf16_to_utf8_alloc()
Date: Tue, 22 Aug 2023 23:39:24 +0200
Message-Id: <20230822213924.183321-17-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|PAXPR10MB5184:EE_
X-MS-Office365-Filtering-Correlation-Id: 35071f18-48da-478e-75a6-08dba35848d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: iSwh4tB3zSVZNwcz9XIWkF3yXPeU3RiC1yhGLoLHPxXXjZOHBBRL/oTmN+yWVBiNW8+4RdS3IhRCAgDo8ZnB7Odw1GJPMtm5NEV8kO9TLde4HVo9UnT9uX1/OzoodTEXPIjJNXhUY/d+MoqOHTg61LdOZhU65nS2ieSDrFm7GjM3QlUAJSD73blOVN2IR8W5sacij96V4GVtM84UVDhBc7rtPWTThJ6gbu0KaRerraIOO0GE/MWmkshVAXIYR2tTKDE1nM6wLdn8bEmbJ+wcgBdf6OtyQCDKaBNhP4mnZFa6krJ+YrYdbnflkKeoYi0p4INT+hRuxSvih2WN5nxCACdt3ZwVop1sYVSIrOuFgzLpS9oahL9YRlPcN8DfGophXgcK4b1vV4LU+WooaWt/bIyZtJQh/oHDKjrJEsAPpl2/MtFFsH3nfJjDRhutqlEutNUpgxbPJtm61grDij/o1PyT3xAsJb7Ncc6DgM7pe9/+8VcXeRuhGn5bCKwxsQJfB2MD94uS3pRTlkVg375as4oAQJrpcHZlz9l1hMv9NemHEY88aexWhxyYIFeRxhpZqTI5XWTR5//rvkr0dT9cKtSl4QlADHGTrjKg3q92gcUGSRmFzH+LQWu+wSmX3P0V
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(346002)(39830400003)(366004)(376002)(396003)(1800799009)(186009)(451199024)(6666004)(38350700002)(6486002)(6506007)(38100700002)(6512007)(52116002)(83380400001)(1076003)(36756003)(26005)(2616005)(66556008)(66946007)(2906002)(6916009)(316002)(66476007)(5660300002)(41300700001)(86362001)(44832011)(478600001)(8676002)(4326008)(8936002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Rap1TFdYjCeelZM9nrv/RTbX4zJ6WeYQIby85cbhCV152H09I6SbkObslU/2?=
 =?us-ascii?Q?1FLQlq7QKeEZ/xeI5XObMs/b8S4kxSxNmVznT/Lz/1ednHfSYrNk0eRj9CLD?=
 =?us-ascii?Q?+KE+z5ZgfUj+6nXJ7M1RGPTRpairh7WZ6lTF5jRCE1QBmM9aylNd2fx5AwLR?=
 =?us-ascii?Q?b2ZM6vQNH8yl4bFEk/c5G98qLPnbs4etmkgjQJ3/RPYQyvnHsXwkPtPMg4ef?=
 =?us-ascii?Q?u+CbwNBgfkHOsIl7CHfzFEzzStoGY1oCGg5al+F6JasOMeKrSZhnNTcfNlBQ?=
 =?us-ascii?Q?8/JsyXI7Y1nY4bALfdFFowhVYeySaS8+Ug3vPtyPqXoHLoz9aVRgIR6U/Xxy?=
 =?us-ascii?Q?YtNcWWmPjO+AKPP4FbzT2DTualibuKGR5VH7upiXwemcSyFV3crwfpWrWJMS?=
 =?us-ascii?Q?MbFjafK/D+2Fs0mu2+57MbtNqF8uUT9ui7jqyjrbDpG8Vp8f0BvU5gqnfcUU?=
 =?us-ascii?Q?ZXMtupMroHaZ0XlWHxtjYkNUiL4o+eRqQVFee0ZTVbOBYm9aCZyKM3Pbkols?=
 =?us-ascii?Q?CeTOLFMjG9OxualIcyrVpEPtoFJg9Mbp1cOhp9ap/1DMlV35fY2n+Vo9x9eA?=
 =?us-ascii?Q?u+SKrd+/KTGNwQAABLVwb4FHBNw18mzWG58aGG7ZKSBHDfyFtt33i6EeeV3J?=
 =?us-ascii?Q?mtLQILy6jJ/z78vmNdrOFuqEHyj7Vx/wSOnjyX/2r1WiD5TiBAAmiLCp9Pql?=
 =?us-ascii?Q?aUo2mSep9ApfJ+zSY9nUthXtOkpf101HD3AKDwE4nAFxY8Ou/0ywZHTYxHhG?=
 =?us-ascii?Q?4L0hQNNhL8KO+wrSajWacxygEmhjWogslxIdi2VYI1b6BzKzvqvjF6/yKgmx?=
 =?us-ascii?Q?1pHFebfvx1WrLGIZRFtVh8LBlaFI08S4Bp8Wi3xKTedDg42gyu2Xwkn/6eBY?=
 =?us-ascii?Q?p8L97xMRH8gztHJpGulYzOWRmSsVGwkIo8Ar/6r+NEsiprEY6vRM7VWQVJV4?=
 =?us-ascii?Q?CV6zmxLMkDgALExnkHUT5AsqQ5gGwbcQcrtkPnEA91NMCsobkydVIXYnvbrB?=
 =?us-ascii?Q?XEnskG+/ny2jdIIM7/ldV+4efytnCyxNp37zSLWdDpnfMYGb0Do/Wv+LhpbL?=
 =?us-ascii?Q?5dEutZya38eixY7M+jT7maLE/6Z0Dn3c2AnsIf2BpNGa5yxR3lok8om00tUG?=
 =?us-ascii?Q?UPZ4pR7pKSgwSF9gIqOzIj8kMbm77Bj2JqYdxKIEQ6I0UBjKSFvmuxCc+j3x?=
 =?us-ascii?Q?Xg0TzDmBo5/Slt5+vqoJhGHypCEmPLs+vXQQVAURnUwEnk5YRJLYfFLcMooJ?=
 =?us-ascii?Q?8K5QwMzlgLFVNIfPwxhbkT05xOZu0KRwLfH0IUzUav9Le7i6sEX1JXys7ALH?=
 =?us-ascii?Q?NvXZ9mLNcVksGxUtrxs+ymhY/DwhA/dHIngcjih3M67d4xRPQPjGGIhAmHjn?=
 =?us-ascii?Q?AFRPol16/G/vsr6ND1luBY1om2Vl7gt15RKNGTbXjXx50sZgk7NFEX3Imc5P?=
 =?us-ascii?Q?2C0f4P6jfFu/CQUGXl2nxtvzQ8U0nLYXcDzpMk84/B5apY3nXsxL0dFShSM6?=
 =?us-ascii?Q?jp5NlaLeLNztlGdsAwIxNJDivItO5ffMNDpoq1j3QESblIPZib1EjcdXZXz5?=
 =?us-ascii?Q?DRQYVlTuPZbIcN308jI+MRCP6immciIUcDASKmUcJCVTPSAzlSv4018Yh1Ib?=
 =?us-ascii?Q?FQ=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 35071f18-48da-478e-75a6-08dba35848d1
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:37.8627 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yS7NnWV4GPAJVRe0GMvxO3Dq8Sn7sDzI7ABP0ismwv/3eIyW66BE58FAi51n19OeYFyYKhd+HbihG93jHaBMW2Rfg+A/85MGDw0rr4gHxog=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5184
Received-SPF: pass client-ip=40.107.6.114;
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

VHJhbnNmb3JtIGdldF91dGY4KCkgZnVuY3Rpb24gdG8gdXNlIGdydWJfdXRmMTZfdG9fdXRmOF9h
bGxvYygpCmhlbHBlciBmdW5jdGlvbiB0byBjb252ZXJ0IHN0cmluZ3MgZnJvbSBVVEYtMTYgdG8g
VVRGLTguCgpTaWduZWQtb2ZmLWJ5OiBWaXRhbHkgS3V6bWljaGV2IDx2aXRhbHkua3V6bWljaGV2
QHJ0c29mdC5kZT4KLS0tCiBncnViLWNvcmUvZnMvbnRmcy5jIHwgMTggKy0tLS0tLS0tLS0tLS0t
LS0tCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDE3IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9mcy9udGZzLmMgYi9ncnViLWNvcmUvZnMvbnRmcy5jCmluZGV4
IDFiZWUzNWU4Ny4uOTI1OGVhODM1IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvbnRmcy5jCisr
KyBiL2dydWItY29yZS9mcy9udGZzLmMKQEAgLTU1MiwyMyArNTUyLDcgQEAgZnJlZV9maWxlIChz
dHJ1Y3QgZ3J1Yl9udGZzX2ZpbGUgKm1mdCkKIHN0YXRpYyBjaGFyICoKIGdldF91dGY4IChncnVi
X3VpbnQ4X3QgKmluLCBncnViX3NpemVfdCBsZW4pCiB7Ci0gIGdydWJfdWludDhfdCAqYnVmOwot
ICBncnViX3VpbnQxNl90ICp0bXA7Ci0gIGdydWJfc2l6ZV90IGk7Ci0KLSAgYnVmID0gZ3J1Yl9j
YWxsb2MgKGxlbiwgR1JVQl9NQVhfVVRGOF9QRVJfVVRGMTYgKyAxKTsKLSAgdG1wID0gZ3J1Yl9j
YWxsb2MgKGxlbiwgc2l6ZW9mICh0bXBbMF0pKTsKLSAgaWYgKCFidWYgfHwgIXRtcCkKLSAgICB7
Ci0gICAgICBncnViX2ZyZWUgKGJ1Zik7Ci0gICAgICBncnViX2ZyZWUgKHRtcCk7Ci0gICAgICBy
ZXR1cm4gTlVMTDsKLSAgICB9Ci0gIGZvciAoaSA9IDA7IGkgPCBsZW47IGkrKykKLSAgICB0bXBb
aV0gPSBncnViX2xlX3RvX2NwdTE2IChncnViX2dldF91bmFsaWduZWQxNiAoaW4gKyAyICogaSkp
OwotICAqZ3J1Yl91dGYxNl90b191dGY4IChidWYsIHRtcCwgbGVuLCBVVEYxNl9DUFUpID0gJ1ww
JzsKLSAgZ3J1Yl9mcmVlICh0bXApOwotICByZXR1cm4gKGNoYXIgKikgYnVmOworICByZXR1cm4g
KGNoYXIgKikgZ3J1Yl91dGYxNl90b191dGY4X2FsbG9jIChpbiwgbGVuLCBVVEYxNl9MRSk7CiB9
CiAKIHN0YXRpYyBpbnQKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
