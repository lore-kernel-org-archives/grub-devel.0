Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3BEE1CD37AC
	for <grub-devel@archiver.kernel.org>; Wed, 13 May 2026 16:37:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wNCZu-0008Vj-Bx; Wed, 13 May 2026 12:36:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Zhao.Jiaqing@amd.com>)
 id 1wNCBt-0005GX-AR
 for grub-devel@gnu.org; Wed, 13 May 2026 12:12:09 -0400
Received: from mail-northcentralusazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c105::7] helo=CH4PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Zhao.Jiaqing@amd.com>)
 id 1wNCBr-0002Fa-9b
 for grub-devel@gnu.org; Wed, 13 May 2026 12:12:09 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k6wzMse3p0sf/MS22J7+hu5ZMGc1AwQhCpJ2Bh8iy2Xw/2UWtS9YpaBEgHfNdrvWMRA2pRa6dT8ELtj/4VlUaA908nQLZ6TFcXG3LUXMjge1QDNpVheL6muX3I+9dMIylXrFBFl5paCOeupZhFb8UgIi5FYimepsihwBFNw5N9d7jEgPVL794clh+FJIFUaoXKRnsH+Maup+5TiungN1cWsVqAa8/KMBIEea1YEDMo31n7WR5boNME4ULSBZlsx07sna7fERedEteU70sv/iZdjqN2eSeahsup7kU4n4sD8ggvXy2/+1q+aI4wjPKa8lotr42TkznZWAPoq8K7PLiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pFYbDQlSeqkuDs9OECTdi5O/w7qSshrFwM7eKa1740s=;
 b=Xo64TZ1dFW266DhcVYEjSOV1KchPIrLcf43sza2jJb+m/MgA4ASxRduC1/cTzAoWHY84DtxKtluf7n5xey9oF1Jejmq6Wz6VBMuG/t8RX1oRzwuuRaxkVLsR9ui5fGo2FGiAuaobdb1K+4o59wMcMwWEJdJGVWjULfbdtWvozWy8868GDUhDpU5uMPuMIV8hnjzlxeSy6c8w5PloflNedSdN7AXTds0jnOumr0sMC8bS2kXZ7DjlZuwNnYhfmEddkcU6yaO77S91MLHNdJ/U4hNOuGz08RoX9Td/z1IFyGbSnvRjzLLOxJswTvefeunnpKUA73+aay+fPCAvkd4SvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pFYbDQlSeqkuDs9OECTdi5O/w7qSshrFwM7eKa1740s=;
 b=5CdA2YBaDHvV8Ory+vtZDshjfWb5WrILma5Wn/zb4oNYhPeTTBG9z8IcPa8qwyZRwM9YAYd7JbyNSVFHUoOGxzOBHk3rMrGvgpVMmudyZktrPR+1dXsxlj00yUKHw6IWITEEZe9+EbTX+oCmlkaPEfwgLXq0xtcm9djJJ5FMvYs=
Received: from CH2PR19CA0009.namprd19.prod.outlook.com (2603:10b6:610:4d::19)
 by DS0PR12MB6629.namprd12.prod.outlook.com (2603:10b6:8:d3::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9891.23; Wed, 13 May
 2026 16:12:01 +0000
Received: from CH1PEPF0000AD80.namprd04.prod.outlook.com
 (2603:10b6:610:4d:cafe::66) by CH2PR19CA0009.outlook.office365.com
 (2603:10b6:610:4d::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.20.9913.12 via Frontend Transport; Wed,
 13 May 2026 16:12:01 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 165.204.84.17)
 smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0000AD80.mail.protection.outlook.com (10.167.244.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.25.13 via Frontend Transport; Wed, 13 May 2026 16:12:01 +0000
Received: from zjiaqing-ubuntu-vm.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.41; Wed, 13 May 2026 11:11:57 -0500
To: <grub-devel@gnu.org>
Subject: [PATCH 2/2] relocator/x86: inherit firmware PML4 in preamble page
 table
Date: Thu, 14 May 2026 00:11:35 +0800
Message-ID: <20260513161135.4359-3-Zhao.Jiaqing@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260513161135.4359-1-Zhao.Jiaqing@amd.com>
References: <20260513161135.4359-1-Zhao.Jiaqing@amd.com>
MIME-Version: 1.0
X-Originating-IP: [10.180.168.240]
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0000AD80:EE_|DS0PR12MB6629:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fcb6339-1e4b-4cd1-0fe9-08deb10a5d9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|1800799024|36860700016|56012099003|22082099003|18002099003|11063799003|3023799003;
X-Microsoft-Antispam-Message-Info: Cq+zk35VwO5fnMku5mBwQE7ggB2EmM30SSG4GItpJaaaRswQwUCPg4J1d+yYw+LyI6UW58Kh7IOkOBvMabkD9+oq9cKCm2zqP9WcsjyXQss57p3oBOdJNSZ8lm+3guGITG5HwsCfIeJvrghFolB6LOpnqHY3N8OqHfkZIQnzuOPsAHFTJ4T0N00fNtjUGxi0Q87Px9/905+PFPg9slTPvXE59x1ey3bcogl3pAtdR5kBE0GvpURBtuufcQY9R7YQAM3UCuD2sSvj4ZywOQOMYyePk9QWjAobOrIV0EIRCircVfKvwcQZDpvCj0UTt0GtisB+XwwyeMRHOfb29O2PTykJaohCy3rOtaY29b0pRHv1nt14K73A++xYZle4I0Se7XIMN7Kn6xjPlnBTL74TzTejbHdHS5TIBU8tZpJUvKIpa2Dhh2eNFrXOJqwPhb2mud6dQbpM0MKBUBECytshaTJcaQQdU+YpeV7R+OabUIASPJTbuXCd1HS4dmPy6TfepSrImbeJXlPrg3yFvbx3ZnfiUupzW/SRFd+esQgYNv/vaTBEPJfgXd4jV9ppMmFfdFxbOftVoj5Qqw3mTv5fTHBvbRBmdyJzBWbUxK9L8wKfN2axPugUo7QCydEYa8x96rNs5ETTOpb0YzcbUMmZvBYXIu7gf9ZI9zVlQd3nw2XrvF2/oOgNqSaws6HBRju6Y13DmaGIX5NeHWtLD8Jhv3QxdRkgVTOMFeFyGp7+1j0=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(56012099003)(22082099003)(18002099003)(11063799003)(3023799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zeLrDwrg6SnHYZmjXPf4LhtZoPYZyIG+jTq0LzdfQcif+UNQal/41i0vegHnuT+8qXlTVeji+Pe812Uw2pwjGh3hqgBtq2DG+BkUpcMbU4uT7SHWAiXVh+G1hNoKpw1dMIyUBV62ovSy+cbsvF51SOFXjQRqHPbpdPaTR/oGsFltJezwlRT0atOM66WJuWY1yD+JrCwOt7U/AF/qPt6VBX4gREMw+nL/vMCoEm0+q5Ybn3UabL771r7lDvzgWHZFmoAhZIlXBjNGqwVuUhfG7M7jI7EP6BmxUzk1oUOWEaToMPkSRp3luzfUJyeXb7KOLOZYH/78TD1ZgD7HtRvGQfNYgMRG/SpRm2u3bVxttGokdDceMu/woNx5B3Nwpcg9t/4cys5dP6+s5lPXGvYyd6U/afw02QqkNYBE7V9YXtqw15RcQ/MfcWg5kHo2GkkX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 May 2026 16:12:01.0928 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fcb6339-1e4b-4cd1-0fe9-08deb10a5d9c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0000AD80.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6629
Received-SPF: permerror client-ip=2a01:111:f403:c105::7;
 envelope-from=Zhao.Jiaqing@amd.com;
 helo=CH4PR04CU002.outbound.protection.outlook.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.445,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 13 May 2026 12:36:50 -0400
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

Q29tbWl0IDY4OThmY2Y3NGQxMyAoInJlbG9jYXRvcjogU3dpdGNoIHRvIG93biBwYWdlIHRhYmxl
IHdoaWxlIG1vdmluZwpjaHVua3MiKSBtYWtlcyB0aGUgcmVsb2NhdG9yIHN3aXRjaCBDUjMgdG8g
YSBHUlVCLW93bmVkIHBhZ2UgdGFibGUgdG8KcHJldmVudCBjaHVuayBtb3ZlcnMgY2xvYmJlcmlu
ZyBmaXJtd2FyZS1vd25lZCBwYWdlIHRhYmxlLCB3aXRoCmlkZW50aWNhbCBtYXBwaW5nIGluIFsw
LCBtYXhfcmFtX3NpemUpIHJhbmdlLgoKSG93ZXZlciwgZm9yIGxvYWRlZCBpbWFnZXMgdGhhdCB1
c2UgRUZJIGJvb3Qgc2VydmljZXMgb3IgTU1JTyBtYXBwZWQKYWJvdmUgbWF4X3JhbV9zaXplLCB0
aG9zZSBhZGRyZXNzZXMgYXJlIGFic2VudCBmcm9tIHRoZSBwcmVhbWJsZSBwYWdlCnRhYmxlLCBj
YXVzaW5nICNQRiBvbiBhY2Nlc3MuIEZpeCBieSBjb3B5aW5nIHRoZSBmaXJtd2FyZSdzIFBNTDQg
YW5kCm9ubHkgb3ZlcndyaXRpbmcgZW50cmllcyBmb3IgWzAsIG1heF9yYW1fc2l6ZSkuCgpBc3Np
c3RlZC1ieTogZ2l0aHViLWNvcGlsb3Q6Y2xhdWRlLW9wdXMtNC43ClNpZ25lZC1vZmYtYnk6IEpp
YXFpbmcgWmhhbyA8Wmhhby5KaWFxaW5nQGFtZC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xpYi9pMzg2
L3JlbG9jYXRvcl9jb21tb25fYy5jIHwgOCArKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDggaW5z
ZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvaTM4Ni9yZWxvY2F0b3JfY29t
bW9uX2MuYyBiL2dydWItY29yZS9saWIvaTM4Ni9yZWxvY2F0b3JfY29tbW9uX2MuYwppbmRleCBj
OWM1ZWZhNzIuLmJlNGRhMWZhOCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi9pMzg2L3JlbG9j
YXRvcl9jb21tb25fYy5jCisrKyBiL2dydWItY29yZS9saWIvaTM4Ni9yZWxvY2F0b3JfY29tbW9u
X2MuYwpAQCAtMTA5LDYgKzEwOSw3IEBAIGdydWJfY3B1X3JlbG9jYXRvcl9wcmVhbWJsZSAodm9p
ZCAqcmVscykKICAgZ3J1Yl91aW50NjRfdCAqcHQyID0gcHQzICsgKG5wdDNwYWdlcyA8PCBQQUdF
X0lEWF9TSVpFKTsKICAgZ3J1Yl91aW50NjRfdCAqZW5kcHJlYW1ibGUgPSBwdDIgKyAobnB0MnBh
Z2VzIDw8IFBBR0VfSURYX1NJWkUpOwogICBncnViX3VpbnQ2NF90IGk7CisgIGdydWJfdWludDY0
X3QgZmlybXdhcmVfY3IzOwogCiAgIC8qIG1vdmFicyAkcHQ0LCAlcmF4LiAgKi8KICAgKnArKyA9
IDB4NDg7CkBAIC0xMjUsNiArMTI2LDEzIEBAIGdydWJfY3B1X3JlbG9jYXRvcl9wcmVhbWJsZSAo
dm9pZCAqcmVscykKICAgKnArKyA9IDB4ZTk7CiAgICooZ3J1Yl91aW50MzJfdCAqKSBwID0gKGdy
dWJfdWludDhfdCAqKSBlbmRwcmVhbWJsZSAtIHAgLSA0OwogCisgIC8qCisgICAqIEluaGVyaXQg
dGhlIGZpcm13YXJlJ3MgUE1MNCBzbyB0aGF0IGhpZ2ggbWFwcGluZ3MgKEVGSSBydW50aW1lLCBN
TUlPLCBldGMuKQorICAgKiByZW1haW4gcmVhY2hhYmxlIHdoaWxlIGFmdGVyIHN3aXRjaGluZyB0
byBvd24gcGFnZSB0YWJsZS4KKyAgICovCisgIGFzbSB2b2xhdGlsZSAoIm1vdiAlJWNyMywgJTAi
IDogIj1yIiAoZmlybXdhcmVfY3IzKSk7CisgIGdydWJfbWVtY3B5IChwdDQsICh2b2lkICopIChm
aXJtd2FyZV9jcjMgJiB+MHhmZmZVTEwpLCBHUlVCX1BBR0VfU0laRSk7CisKICAgZm9yIChpID0g
MDsgaSA8IG5wdDNwYWdlczsgaSsrKQogICAgIHB0NFtpXSA9ICgoZ3J1Yl91aW50NjRfdCkgcHQz
ICsgKGkgPDwgR1JVQl9QQUdFX1NISUZUKSkgfCBQQUdFX1BSRVNFTlQgfCBQQUdFX1dSSVRBQkxF
IHwgUEFHRV9VU0VSOwogCi0tIAoyLjUzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
