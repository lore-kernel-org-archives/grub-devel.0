Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71DB9CD4F21
	for <grub-devel@archiver.kernel.org>; Wed, 13 May 2026 16:37:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wNCZr-0008JC-IY; Wed, 13 May 2026 12:36:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Zhao.Jiaqing@amd.com>)
 id 1wNCBs-0005GD-9j
 for grub-devel@gnu.org; Wed, 13 May 2026 12:12:08 -0400
Received: from mail-westus3azlp170120001.outbound.protection.outlook.com
 ([2a01:111:f403:c107::1] helo=PH8PR06CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Zhao.Jiaqing@amd.com>)
 id 1wNCBq-0002F8-Bt
 for grub-devel@gnu.org; Wed, 13 May 2026 12:12:08 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KmCgRfeBIpwU+dI4yuJxvNCRcGcssfihGBf3/tRLbG8Wgf0Kwwyr1QZ9vmbadrAK2IIHgWh3ZuWj+vHpiiz3g0KDPQ0kGZzAR/EleIObr6XxJVnkmfHkOMIE5S7zcu6/WOd8fw9n9J04X19QzVmQNzw5m07fsYKrUa/nQ2wj31POA0KTTcfIQGuu2AOIgs6+ylijc0Z1L/T9vKy4VtvYkZp00ImGqepxrnkJ6Ssnond2ian9XZyb9BKKWGNvonrAphGsY60sPtRaeGuXVIkmuSBFf+rxPxiCiJJoZcuwmVmqtOOWLIk3jJaI36UYGmIjPm69viGB1/wYz8lL9D19+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xnt8poe9HvV943QnJYCJ02yBBVdiBMw/7BPvYDG0aiU=;
 b=A9hDMWWuNgAQMHNqfJ7ryMXljafjGtktvxOXqbhG6q8TLHF1ON2qUOyMjmtg52VJYf1GABOKCUi10wtBaiq7dcsqRqT3XBCF63enEufIRbrcbBDCZbzZbYeyPsX72+SDdMFRWknL49MQYdGhTW9hQ/qKrk5n3ywCTKGx4ve+q0bgFqiTRVvn7wd+bGxE/tOod4eaSOqfPQLYZIJLrBBPYjUJNGk3coqXffmb5h9e4i4kgOAv9N74tge3gewh+w3tkjCjEkkMQMkSsYU6WQqnujGk+EZAV1R0H7Gu5rSbzy6mIQLUUzxuYQXm18yw5uYL9YGV9Vuklyq6r1tAP/W0og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xnt8poe9HvV943QnJYCJ02yBBVdiBMw/7BPvYDG0aiU=;
 b=htbEsfUo9TOoidtwIgcTVbYgIruDxeWhrCXzXgV+/JigbFn7wvWXZRj2WD9w1PaDc7qJaOQxP47MtTP53fTnGz4SiLdf1AzjUvIuUUkaROGjwK+YiU/TJfc0aJyIEzCoxWYg9f8dLjxHaRr40H0fzpmw6yvVQ96ZozUn2XKrMCE=
Received: from CH0PR03CA0371.namprd03.prod.outlook.com (2603:10b6:610:119::19)
 by SJ1PR12MB6025.namprd12.prod.outlook.com (2603:10b6:a03:48c::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9913.11; Wed, 13 May
 2026 16:11:58 +0000
Received: from CH1PEPF0000AD82.namprd04.prod.outlook.com
 (2603:10b6:610:119:cafe::c) by CH0PR03CA0371.outlook.office365.com
 (2603:10b6:610:119::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.20.9913.12 via Frontend Transport; Wed,
 13 May 2026 16:11:58 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 165.204.84.17)
 smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0000AD82.mail.protection.outlook.com (10.167.244.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.25.13 via Frontend Transport; Wed, 13 May 2026 16:11:58 +0000
Received: from zjiaqing-ubuntu-vm.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.41; Wed, 13 May 2026 11:11:55 -0500
To: <grub-devel@gnu.org>
Subject: [PATCH 1/2] relocator/x86: place runtime-patched stubs in writable
 section
Date: Thu, 14 May 2026 00:11:34 +0800
Message-ID: <20260513161135.4359-2-Zhao.Jiaqing@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260513161135.4359-1-Zhao.Jiaqing@amd.com>
References: <20260513161135.4359-1-Zhao.Jiaqing@amd.com>
MIME-Version: 1.0
X-Originating-IP: [10.180.168.240]
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0000AD82:EE_|SJ1PR12MB6025:EE_
X-MS-Office365-Filtering-Correlation-Id: 17279b90-f2d4-4b09-9586-08deb10a5bd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|82310400026|1800799024|11063799003|56012099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 2RnU4QRzCS9Jbt7B90X7nPykkU3e1jdphw7cwu8x02N/iaLFq2ODR4WXuM1MLuiP0zKxp2U2ER6sfqfpwllXpHNGFyBfi5FiolAdV5/Pgli99KIYTy1u19QeXDbS7Sbs+W90pxZLeR3AADYPGO0LNysVT3smmPQeFqblxqpQ42ELyAm6dFlRafoZjVKlmppxVvirG+LA8j0FS1xxw2PNIjclOQt4HYB4of4j3GexZPS/C3lRQh2/7Yib/edoZaRfk/Z4B3LrSjmaDzqGSaABNeBkY4ofBAA48Yzsf/LC+dslEf09TZMX9lmK/jA4p8CYr2Jj3UPATw8sO3VUo31gzbc8TjpPZ5tV4kkMgkQNNfzjf59MG6Qv68DqMPuJL2paVEsNW17wekJ69CD1JhIYGeO2m5pvqy/fubxjDOOscIIhrQJyH+J39GYEJoxV9iNHr6YdVYkLT8nLtlehdFJoX3dJ872I7eEW77Ye1wMezpl+91Lf4KkyhlivsINHAk7y874UsSPCGwOYwB4/C7NNQCJ+E0CAv/hRXT45pjtqygwJbQ22NLclcLdvUltQGK3DlWFjwuoGr4tSSTdJjrSTUQgjyf0fW2lxNdFCOzYScYrwBaGkxNO2JZ9x6NMUV1UVh7d7tvdzrZxp6m4uc15vGmmmSI/GRZS/qGsS85+7f2ZQZ5IgPNeablDMeP5+T1z0BqYPDgRzMfaYB18VohqsvNvJbebNtft6G62KqPAKTXI=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(82310400026)(1800799024)(11063799003)(56012099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BbkmgnU9aN7P1f4/o5iHwTdQ89XYnOXQslOvUfscGtxECc1abng9eo5jdJ/y3KQsVIKyD01kQbW8JsItgcfil1dNp37adB+qpPKlZT2jKL77G2isO8uhQdQt+b2vO76CPAXirDwB0CNH/zIumUqp2BWq8gpmiLW50/AOnP72F0LqUqEyeGfPytUPR7kWQHzXHdUCZRr8nevGH+heYxSQGWnpkRzo1WNIzfPTq3IRH4p3DAcUfeBBWMcKWZ/4gw1pK/QMu5EWg53Vllud/46CAl+RXO9wWspM/hJdG9yY37UwONdKxApy9cZXQN3zIpRrt6F7v+kQVDupHUQN2Qaps4o6sbT/IVpKBQBzRHUjkl0f6tIf1/X1/U9KEZzPhsGJ1fuvZJLeASMHwJ1NgweLaDXpj3m+clbiD7DJNn+7N7hRyWe5jaBCoPTF1zaHC77i
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 May 2026 16:11:58.1195 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17279b90-f2d4-4b09-9586-08deb10a5bd2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0000AD82.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6025
Received-SPF: permerror client-ip=2a01:111:f403:c107::1;
 envelope-from=Zhao.Jiaqing@amd.com;
 helo=PH8PR06CU001.outbound.protection.outlook.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.445,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 13 May 2026 12:36:49 -0400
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
From: Jiaqing Zhao via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Jiaqing Zhao <Zhao.Jiaqing@amd.com>, Leo Sandoval <lsandova@redhat.com>,
 Marta Lewandowska <mlewando@redhat.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHJlbG9jYXRvciBzdHVicyBpbiAudGV4dCBzZWN0aW9uIGFyZSBwYXRjaGVkIGF0IHJ1bnRp
bWUgdG8gcGVyZm9ybQpib290IHdpdGggcmVsb2NhdGluZy4gU2luY2UgY29tbWl0IGQ3MjIwODQy
M2RjYSAoImtlcm4vZGw6IFVzZSBjb3JyZWN0CnNlZ21lbnQgaW4gZ3J1Yl9kbF9zZXRfbWVtX2F0
dHJzKCkiKSwgYGdydWJfZGxfc2V0X21lbV9hdHRyc2AgYXBwbGllcwpjb3JyZWN0IG1lbW9yeSBh
dHRyaWJ1dGVzIGFjY29yZGluZyB0byBFTEYgc2VjdGlvbiBmbGFncy4gSG93ZXZlciwgYXMKR05V
IEFzc2VtYmxlciBhbHdheXMgZW5mb3JjZXMgImF4IiBvbiAudGV4dCBzZWN0aW9uLCBwYXRjaGlu
ZyB0aG9zZQpyZWxvY2F0b3Igc3R1YnMgdHJpZ2dlcnMgI1BGIGR1ZSB0byBwZXJtaXNzaW9uIHZp
b2xhdGlvbi4KCkZpeCBieSBtb3ZpbmcgdGhlIHN0dWJzIGludG8gYSBuZXcgLnRleHQucmVsb2Nh
dG9yIHNlY3Rpb24gd2l0aCAiYXd4IgpmbGFncyB0byBlbnN1cmUgdGhlbSB3cml0YWJsZSBhbmQg
ZXhlY3V0YWJsZS4KCkFzc2lzdGVkLWJ5OiBnaXRodWItY29waWxvdDpjbGF1ZGUtb3B1cy00LjcK
U2lnbmVkLW9mZi1ieTogSmlhcWluZyBaaGFvIDxaaGFvLkppYXFpbmdAYW1kLmNvbT4KLS0tCiBn
cnViLWNvcmUvbGliL2kzODYvcmVsb2NhdG9yMTYuUyAgICAgfCA1ICsrKystCiBncnViLWNvcmUv
bGliL2kzODYvcmVsb2NhdG9yMzIuUyAgICAgfCAzICsrKwogZ3J1Yi1jb3JlL2xpYi9pMzg2L3Jl
bG9jYXRvcjY0LlMgICAgIHwgMyArKysKIGdydWItY29yZS9saWIvaTM4Ni9yZWxvY2F0b3JfYXNt
LlMgICB8IDMgKysrCiBncnViLWNvcmUvbGliL3g4Nl82NC9yZWxvY2F0b3JfYXNtLlMgfCAzICsr
KwogNSBmaWxlcyBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9pMzg2L3JlbG9jYXRvcjE2LlMgYi9ncnViLWNvcmUvbGli
L2kzODYvcmVsb2NhdG9yMTYuUwppbmRleCBlOTIzODExOWIuLjY4ZDUxZGQ0YiAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2xpYi9pMzg2L3JlbG9jYXRvcjE2LlMKKysrIGIvZ3J1Yi1jb3JlL2xpYi9p
Mzg2L3JlbG9jYXRvcjE2LlMKQEAgLTI5LDcgKzI5LDEwIEBACiAjaW5jbHVkZSA8Z3J1Yi9pMzg2
L3JlbG9jYXRvcl9wcml2YXRlLmg+CiAKICNpbmNsdWRlICJyZWxvY2F0b3JfY29tbW9uLlMiCi0J
CisKKwkvKiBTeW1ib2xzIGJlbG93IHdpbGwgYmUgcGF0Y2hlZCBhdCBydW50aW1lOyBwbGFjZSBz
dHViIGluIGEgd3JpdGFibGUgc2VjdGlvbi4gKi8KKwkuc2VjdGlvbiAudGV4dC5yZWxvY2F0b3Is
ICJhd3giLCAlcHJvZ2JpdHMKKwogCS5wMmFsaWduCTQJLyogZm9yY2UgMTYtYnl0ZSBhbGlnbm1l
bnQgKi8KIAogVkFSSUFCTEUoZ3J1Yl9yZWxvY2F0b3IxNl9zdGFydCkKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9saWIvaTM4Ni9yZWxvY2F0b3IzMi5TIGIvZ3J1Yi1jb3JlL2xpYi9pMzg2L3JlbG9j
YXRvcjMyLlMKaW5kZXggMDljZTU2YWQwLi41YzBlZmRmMWUgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9saWIvaTM4Ni9yZWxvY2F0b3IzMi5TCisrKyBiL2dydWItY29yZS9saWIvaTM4Ni9yZWxvY2F0
b3IzMi5TCkBAIC0yNCw2ICsyNCw5IEBACiAKICNpbmNsdWRlICJyZWxvY2F0b3JfY29tbW9uLlMi
CiAKKwkvKiBTeW1ib2xzIGJlbG93IHdpbGwgYmUgcGF0Y2hlZCBhdCBydW50aW1lOyBwbGFjZSBz
dHViIGluIGEgd3JpdGFibGUgc2VjdGlvbi4gKi8KKwkuc2VjdGlvbiAudGV4dC5yZWxvY2F0b3Is
ICJhd3giLCAlcHJvZ2JpdHMKKwogCS5wMmFsaWduCTQJLyogZm9yY2UgMTYtYnl0ZSBhbGlnbm1l
bnQgKi8KIAogVkFSSUFCTEUoZ3J1Yl9yZWxvY2F0b3IzMl9zdGFydCkKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9saWIvaTM4Ni9yZWxvY2F0b3I2NC5TIGIvZ3J1Yi1jb3JlL2xpYi9pMzg2L3JlbG9j
YXRvcjY0LlMKaW5kZXggYzgwNTM4ZTdlLi44NTdjYjZjNjMgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9saWIvaTM4Ni9yZWxvY2F0b3I2NC5TCisrKyBiL2dydWItY29yZS9saWIvaTM4Ni9yZWxvY2F0
b3I2NC5TCkBAIC0yNCw2ICsyNCw5IEBACiAKICNpbmNsdWRlICJyZWxvY2F0b3JfY29tbW9uLlMi
CiAKKwkvKiBTeW1ib2xzIGJlbG93IHdpbGwgYmUgcGF0Y2hlZCBhdCBydW50aW1lOyBwbGFjZSBz
dHViIGluIGEgd3JpdGFibGUgc2VjdGlvbi4gKi8KKwkuc2VjdGlvbiAudGV4dC5yZWxvY2F0b3Is
ICJhd3giLCAlcHJvZ2JpdHMKKwogCS5wMmFsaWduCTQJLyogZm9yY2UgMTYtYnl0ZSBhbGlnbm1l
bnQgKi8KIAogVkFSSUFCTEUoZ3J1Yl9yZWxvY2F0b3I2NF9zdGFydCkKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9saWIvaTM4Ni9yZWxvY2F0b3JfYXNtLlMgYi9ncnViLWNvcmUvbGliL2kzODYvcmVs
b2NhdG9yX2FzbS5TCmluZGV4IGYyNzM1ODZmZS4uM2JmNDVjMmEwIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvbGliL2kzODYvcmVsb2NhdG9yX2FzbS5TCisrKyBiL2dydWItY29yZS9saWIvaTM4Ni9y
ZWxvY2F0b3JfYXNtLlMKQEAgLTE5LDYgKzE5LDkgQEAKICNpbmNsdWRlIDxncnViL3N5bWJvbC5o
PgogI2luY2x1ZGUgPGdydWIvaTM4Ni9tZW1vcnkuaD4KIAorCS8qIFN5bWJvbHMgYmVsb3cgd2ls
bCBiZSBwYXRjaGVkIGF0IHJ1bnRpbWU7IHBsYWNlIHN0dWIgaW4gYSB3cml0YWJsZSBzZWN0aW9u
LiAqLworCS5zZWN0aW9uIC50ZXh0LnJlbG9jYXRvciwgImF3eCIsICVwcm9nYml0cworCiAJLnAy
YWxpZ24JMgogCiBWQVJJQUJMRShncnViX3JlbG9jYXRvcl9iYWNrd2FyZF9zdGFydCkKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9saWIveDg2XzY0L3JlbG9jYXRvcl9hc20uUyBiL2dydWItY29yZS9s
aWIveDg2XzY0L3JlbG9jYXRvcl9hc20uUwppbmRleCAxMjcyOGQ4ZTEuLmQ4MjA3NTA5ZiAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi94ODZfNjQvcmVsb2NhdG9yX2FzbS5TCisrKyBiL2dydWIt
Y29yZS9saWIveDg2XzY0L3JlbG9jYXRvcl9hc20uUwpAQCAtMTksNiArMTksOSBAQAogI2luY2x1
ZGUgPGdydWIvc3ltYm9sLmg+CiAjaW5jbHVkZSA8Z3J1Yi9pMzg2L21lbW9yeS5oPgogCisJLyog
U3ltYm9scyBiZWxvdyB3aWxsIGJlIHBhdGNoZWQgYXQgcnVudGltZTsgcGxhY2Ugc3R1YiBpbiBh
IHdyaXRhYmxlIHNlY3Rpb24uICovCisJLnNlY3Rpb24gLnRleHQucmVsb2NhdG9yLCAiYXd4Iiwg
JXByb2diaXRzCisKIAkucDJhbGlnbgkyCiAKIFZBUklBQkxFKGdydWJfcmVsb2NhdG9yX2JhY2t3
YXJkX3N0YXJ0KQotLSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
