Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 56176CE7A89
	for <grub-devel@archiver.kernel.org>; Mon, 25 Sep 2023 06:04:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qkeh2-0002QX-7k; Mon, 25 Sep 2023 02:03:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1qkegv-0002QM-59
 for grub-devel@gnu.org; Mon, 25 Sep 2023 02:03:33 -0400
Received: from mail-he1eur01on062d.outbound.protection.outlook.com
 ([2a01:111:f400:fe1e::62d]
 helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1qkegs-0000cN-Cn
 for grub-devel@gnu.org; Mon, 25 Sep 2023 02:03:32 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=XSQcnnHP48jbDEfI4ZsSeUJKSTiSM52SIAJRsPD7sA0iADRoZJzQJj1uB5h7oCDP/tgJy+ZJVCS38IL4hyRd1M9EnC+yxdLQcD8iqdPBp5wfk+CtIUslRjORq42TPS0lUQyt+7do+auGIonAuS+QH15EZMXyChA0rGbzS8Cq5MjcTUv/6esNGmbUEjhKYA0rVLmzhSrxddxFgtf6zWDIdG5VPOazT/QeOf7AnkvjW8gjG+c8ZaM2lRM9LO9CC7dqgUzHMkHKzVh/XkUX0V1UAEP7YpiQEsn15fU4OqZA6P/L+GtJEyWwxRVqVmTqTjcsFN0JKRoj7zZbJXUBZRXthA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tnP0tt6zZq0JIKZM1vxOL2P2YH+X24RPosk5otjSnYs=;
 b=Rwp0QhPBxrl5n+CAMA3Pyg4+QSD0+cUw71x+ec6VfCObLsA3CX0LyxeZmgaAf8gAX6yY2OSIoFkhUqpcNaFhTowwnekbVjcGRNQhMdD1T6nIzwR7umfmpDAMUceh+TiBFTVw6YQwPNJ3660DmXzp49spCmnbNWWjNPbiTyaCqpsm9qM9rbz7xU97+qW2jPS13bO/HpOzGfuXK7UwoEagSdRMToE3pElIXgutJCJe1StkdbQ4c7KrO3W4uNv0o+q3qjQIeNdAgCeeDZBseBOYfYnbAPjctvf5pQOpMfBiphxTkylI08fYpdvM0cKTmxyUVwtj4yruJeY5dEzf8jP1Eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tnP0tt6zZq0JIKZM1vxOL2P2YH+X24RPosk5otjSnYs=;
 b=d1INsWJQXndp9jN7C91RjXRk1iYMiXF5sYUMimzr4rgd3f7RlliV/wDnCLLRrWaH9+XEQhD1293C5H05t1+xZKe2111i7qZR5X6LuJ1BcK91p9H08TrNVVbMWEYPdhhl74nQkSpGV9bioYvG+Gihs3W3D2YoxP6FFAO4Ux23NO7R57egUadPJM2TMpHNAs0SUoca+SzpxLcKSHa5CkoLhqlSO17pZvIQKC5GtOOtqtEamS7wII0V1gqp65TumrKtEo3AbLFMOdvvkHuZXWVutLw6TGmvSTweJUatAMu6jFU06AwEX5+XI1kSdQ48vCJTSyV30v0PewEVfYDNUmaU5g==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from PA4PR04MB9390.eurprd04.prod.outlook.com (2603:10a6:102:2a9::17)
 by DUZPR04MB10039.eurprd04.prod.outlook.com (2603:10a6:10:4d9::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6813.27; Mon, 25 Sep
 2023 05:58:22 +0000
Received: from PA4PR04MB9390.eurprd04.prod.outlook.com
 ([fe80::d858:ee82:1173:777d]) by PA4PR04MB9390.eurprd04.prod.outlook.com
 ([fe80::d858:ee82:1173:777d%5]) with mapi id 15.20.6813.027; Mon, 25 Sep 2023
 05:58:22 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] acpi: skip NULL entries in RSDT and XSDT
Date: Mon, 25 Sep 2023 13:58:18 +0800
Message-ID: <20230925055818.29376-1-mchang@suse.com>
X-Mailer: git-send-email 2.42.0
X-ClientProxiedBy: FR4P281CA0073.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::13) To PA4PR04MB9390.eurprd04.prod.outlook.com
 (2603:10a6:102:2a9::17)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA4PR04MB9390:EE_|DUZPR04MB10039:EE_
X-MS-Office365-Filtering-Correlation-Id: b749795e-8a8e-4f37-6228-08dbbd8c6cff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 3ozxZ1VDAZ/AyHthDT3M0731rnhDx30IIqoTbK7Gp6iHeIsQVhaUpFLN6odE4i9bttgT28xj5ZYM4WFSzJqGRQ5iuI3efPbxuUkCW8TvbKF9J+7g+rHguRYra8bW0OAstKUr1NKUMBNAuG4xc0ME25Z4OzQGTUJZK5QnDcTIuRz3i7aEZrKm5FNNvmkByYaAqyBieORPOUp38zBHTA3kXirwIrO3sA21qJhvG/bvVnz3EOQ2zgiIhhPIRzPB4CCmUlkMhTsaRNtqmOx/eX1H6uZU5XlNQD/yg2dxAR+3FQuZvJ17DDRNf44mPJkDtVsRyFog6zeoSaqtGx7+0d7g9pHDjl/vggO3mDs2N0MxeJfCflr1h9NO257xbO2/1PCcyrmlvmNL+HL9HJNS6YUk305zkA91PFamn7q750V+K3NZ6ueQCzKTMDkNx7BaQl4FZVp8uvpclfA0JCqSjDrOKK82FPZilHhKCpwFUvKhlM6c6wmoNYe/3cuqgDxT5flvR4qOIqqG2StOq0swWNq43yGyhGof95FeA/zN+C1ofXk+ThRpXbaINGcWuLuI92Z9
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA4PR04MB9390.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(376002)(346002)(39860400002)(396003)(366004)(230922051799003)(451199024)(1800799009)(186009)(6486002)(83380400001)(26005)(36756003)(8936002)(478600001)(8676002)(5660300002)(2906002)(86362001)(6666004)(38100700002)(6916009)(316002)(66476007)(66946007)(66556008)(41300700001)(1076003)(2616005)(6506007)(6512007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Vc1c3dLyrHhkdyRg7fCXO2GP5XfF0Z7tpVjpIvkn6vQA1F4UdGpJnDDT8xxf?=
 =?us-ascii?Q?0kZqRZmaztWIl7ejlL1zTt9iyaA3fXA4+X4IwqqZiHsLm+1lVJAYxM7yEZTA?=
 =?us-ascii?Q?X5qr/v5ygoeI51UZma+txYCjJGfpS+G+DXxj6/DqUtrNq4+3eFdqtdLAe5gc?=
 =?us-ascii?Q?a4bkLslT3+Nh4TqWa+FRgeNVLprIjfDqzR63xzSa2TIDcG9pOmlMNxDSJVxs?=
 =?us-ascii?Q?Eeo/InyrvaNluaR0SKuKj2sxk8OmhCDW/ptdMGhRINhPvXjpOo4/t/b8cy+X?=
 =?us-ascii?Q?HJ7nPrEM/I7E90mtH7vHjJLcd6PX+Poz75kra0H8AQeh6WWov3/oYbicB158?=
 =?us-ascii?Q?glo+immz3nRyYlpI+U1btDE9nV4/hSaIPeY+0/21x0epdiotHbDSYG6lRlQZ?=
 =?us-ascii?Q?Y1kiDn4ZpTSPMYIc2TihMS/4xNv/CpboEoKKXYsS4lRa2v+lWR5/PzCm2MKV?=
 =?us-ascii?Q?dz4av/dyUReC8VhYWzeF6Op8ePqhsKmBh0PTIHXGYQ2KAwQASSkDKgLZTsP9?=
 =?us-ascii?Q?CUOW4iWah2VKFCniWrz8AGNgzrdZkgoCiH+W1CtTMLJiPT9tcYZeT2M6vRfd?=
 =?us-ascii?Q?f3b/nwxVTEpJUfOalLOyjQIZ4qUO8Vv9yDEFmstxMgHeDdj1vXx8YfIywPmb?=
 =?us-ascii?Q?7t/eJlcBduDSHdf21ZEsAtdQp2JD4x8+ltHgtw01IPQIRgJ1TwLZYDc0uY5q?=
 =?us-ascii?Q?O5lKIvFLmVACmZF1i/mflKWqlL5vL+xaobGb93qj7lRG83n0xHHBQh/PWfCB?=
 =?us-ascii?Q?W8Xk5757ebv5lM+1lFrNxa6KhhNvIaHVDghYtYaWUqOFkNAFJPvdtQld53Mz?=
 =?us-ascii?Q?EA/rhPFMpuCpyZtKoX3aAI77UoaTvnB3cGGXZYoftvkz8uOta4YalzrbR7yi?=
 =?us-ascii?Q?o32LLAlD2WxlcAUi9ANAsS/blLtIishrn/w82hl/bpFro+mE/xw1RoaOSjpd?=
 =?us-ascii?Q?ZnuXUhCkbemauKSl/6+FxEkclrqK/mjSk7JAUa+aR7Fl2f8qw3EuAJVr+Yo1?=
 =?us-ascii?Q?3X2yj5abpf9v46obzyjEH0kxMStqP+L1A+dNXMsXtFjKAs0+zm3DPxw3wFxu?=
 =?us-ascii?Q?FNu7YTtDbx+JUcLq4pxiO8VQeCcGBwKRWAc0bYTDbf97t58fDYKuVmXaP8JN?=
 =?us-ascii?Q?fxIQHdrT6ESQ4zR5KbZOVnmTmKT3sbmfFH1QLaHpZZR/ynf1aIlJtb3cR4iB?=
 =?us-ascii?Q?ecl3QlQgJeC/elU9ayuBqwnfU+p1VjOJ5oNZXJSktr+jJrFuKGW5yeR+2MJg?=
 =?us-ascii?Q?m97IgzQsoAzYFYRv7LRrd14UZOJY5jPBJxw+UHcaHvMT8VKtRlBrWK/x0X1x?=
 =?us-ascii?Q?NXdSE6WjlA4BT8HAEFhNq6R99N0MKkpXgUAr6AzgI9M1XZ6hOhxGcT2p0ho/?=
 =?us-ascii?Q?TQy0W4ytcI47QkFtgyhK1fVG4O/K9dAaK92Gr32ueeVz1DVmP4J0lPy9+OBJ?=
 =?us-ascii?Q?KBrzSPI5YzeUOxB07WDA/ZQYOVzZV82HhykILVldIYJzxmG7ijcMZyG0GZ8I?=
 =?us-ascii?Q?d527Brhewy6rv5prs41JxNCL+qJ3UGkSKlDGd8mmBYnL6gy9LjbYnvkUQIRS?=
 =?us-ascii?Q?w4O/3vpZNwxkXsc/YL4F/8PpgZgC9RVbbSkBScHa?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b749795e-8a8e-4f37-6228-08dbbd8c6cff
X-MS-Exchange-CrossTenant-AuthSource: PA4PR04MB9390.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Sep 2023 05:58:22.5700 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yXbbLAqvxcnWH5z6pG6YA54QB8THFClGR/v7P94FAN3Fo9eoNbx1uk+BuWvZaopL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB10039
Received-SPF: pass client-ip=2a01:111:f400:fe1e::62d;
 envelope-from=MChang@suse.com;
 helo=EUR01-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RHVyaW5nIGF0dGVtcHRzIHRvIGNvbmZpZ3VyZSBhIHNlcmlhbCBjb25zb2xlLCBhIFBhZ2UgRmF1
bHQgRXhjZXB0aW9uCmFuZCBzeXN0ZW0gcmVzZXQgd2VyZSBlbmNvdW50ZXJlZCwgc3BlY2lmaWNh
bGx5IG9uIHJlbGVhc2UgMi4xMi1yYzEuClRoaXMgaXNzdWUgd2FzIG5vdCBwcmVzZW50IGluIHBy
aW9yIHZlcnNpb25zIGFuZCBzZWVtZWQgdG8gYWZmZWN0IG9ubHkgYQpzcGVjaWZpYyBtYWNoaW5l
LCBwb3RlbnRpYWxseSBwb2ludGluZyB0byBoYXJkd2FyZSBvciBmaXJtd2FyZSBmbGF3LgoKQWZ0
ZXIgaW52ZXN0aWdhdGlvbiwgaXQgd2FzIGRpc2NvdmVyZWQgdGhhdCB0aGUgaW52YWxpZCBwYWdl
IGFjY2VzcwpvY2N1cnJlZCBkdXJpbmcgdGhlIGRpc2NvdmVyeSBvZiBzZXJpYWwgTU1JTyBwb3J0
cyBhcyBzcGVjaWZpZWQgYnkKQUNQSSdzIFNQQ1IgdGFibGUgWzFdLiBUaGUgcmVjZW50IGNoYW5n
ZSB1bmNvdmVyZWQgYW4gaXNzdWUgaW4gR3J1YidzCkFDUEkgZHJpdmVyLgoKSW4gY2VydGFpbiBj
YXNlcywgdGhlIFhTRFQvUlNEVCByb290IHRhYmxlIG1pZ2h0IGNvbnRhaW4gYSBudWxsIGVudHJ5
IGFzCmEgdGVybWluYXRvciwgZGVwZW5kaW5nIG9uIGhvdyB0aGUgdGFibGVzIGFyZSBhc3NlbWJs
ZWQuIEdydWIgY2Fubm90CmJsaW5kbHkgdHJ1c3QgdGhlIGFkZHJlc3MgaW4gdGhlIHJvb3QgdGFi
bGUgdG8gYmUgdmFsaWQgYW5kIHNob3VsZApwZXJmb3JtIGEgc2FuaXR5IGNoZWNrIGZvciBudWxs
IGVudHJpZXMuIFRoaXMgcGF0Y2ggaW50cm9kdWNlcyB0aGlzCnNpbXBsZSBjaGVjay4KClRoaXMg
Zml4IGlzIGFsc28gaW5zcGlyZWQgYnkgYSByZWxhdGVkIExpbnV4IGtlcm5lbCBmaXggWzJdOgoK
WzFdIDdiMTkyZWM0YyB0ZXJtL25zODI1MDogVXNlIEFDUEkgU1BDUiB0YWJsZSB3aGVuIGF2YWls
YWJsZSB0byBjb25maWd1cmUgc2VyaWFsClsyXSAwZjkyOWZiZjAgQUNQSUNBOiBUYWJsZXM6IEFk
ZCBuZXcgbWVjaGFuaXNtIHRvIHNraXAgTlVMTCBlbnRyaWVzIGluIFJTRFQgYW5kIFhTRFQuCgpT
aWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2tlcm4vYWNwaS5jIHwgOCArKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9u
cygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2FjcGkuYyBiL2dydWItY29yZS9rZXJu
L2FjcGkuYwppbmRleCBjNjExMTVkY2QuLjFkMWZhYTBkYyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2tlcm4vYWNwaS5jCisrKyBiL2dydWItY29yZS9rZXJuL2FjcGkuYwpAQCAtNTEsNiArNTEsMTAg
QEAgZ3J1Yl9hY3BpX3JzZHRfZmluZF90YWJsZSAoc3RydWN0IGdydWJfYWNwaV90YWJsZV9oZWFk
ZXIgKnJzZHQsIGNvbnN0IGNoYXIgKnNpZykKICAgZm9yICg7IHM7IHMtLSwgcHRyKyspCiAgICAg
ewogICAgICAgc3RydWN0IGdydWJfYWNwaV90YWJsZV9oZWFkZXIgKnRibDsKKworICAgICAgLyog
U2tpcCBOVUxMIGVudHJpZXMgaW4gUlNEVC9YU0RUICovCisgICAgICBpZiAoIXB0ci0+dmFsKQor
CWNvbnRpbnVlOwogICAgICAgdGJsID0gKHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICop
IChncnViX2FkZHJfdCkgcHRyLT52YWw7CiAgICAgICBpZiAoZ3J1Yl9tZW1jbXAgKHRibC0+c2ln
bmF0dXJlLCBzaWcsIDQpID09IDApCiAJcmV0dXJuIHRibDsKQEAgLTc1LDYgKzc5LDEwIEBAIGdy
dWJfYWNwaV94c2R0X2ZpbmRfdGFibGUgKHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICp4
c2R0LCBjb25zdCBjaGFyICpzaWcpCiAgIGZvciAoOyBzOyBzLS0sIHB0cisrKQogICAgIHsKICAg
ICAgIHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICp0Ymw7CisKKyAgICAgIC8qIFNraXAg
TlVMTCBlbnRyaWVzIGluIFJTRFQvWFNEVCAqLworICAgICAgaWYgKCFwdHItPnZhbCkKKwljb250
aW51ZTsKICNpZiBHUlVCX0NQVV9TSVpFT0ZfVk9JRF9QICE9IDgKICAgICAgIGlmIChwdHItPnZh
bCA+PiAzMikKIAljb250aW51ZTsKLS0gCjIuNDIuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
