Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 87DEAC54FB9
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 07:19:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r4yWz-0006vO-5N; Mon, 20 Nov 2023 02:17:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yWy-0006ue-Bm
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:17:16 -0500
Received: from mail-ve1eur01on2071.outbound.protection.outlook.com
 ([40.107.14.71] helo=EUR01-VE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yWw-0004SB-JO
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:17:16 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bSutkgFaKmWZTd+2bo0SetNBOFzeU9XSuh02Nw+k1/L0FJMq538WsbjeVJ1l0vyAma69PCOSL+YBnRyoBshAfYSiemEB0tX6jvfuXxJ9P8VFdJD2rAXvdYqIvEqOFuzXhATEByDmaO3yDCzLvMcfXjB1JGDM9xrGuZcbfwLnsmI6bJcaxywTLBYxisdNz0GoP9kvwtVP7iv4hu2JVCgICqqEYn3+zgOu0WnnQ5boMjJbQtuRKSG5u4ITeXZSFWEMx6oYnM1HXAzuyBTVsd12j4X6Up0r8kWLL1Mtgx7+2kTFjdAzEJBKu3G4aHcLPVom4BlsJyiFSHRtaxhaUUVu3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xOoyNaWG4hn1+K/PCIhhMwNPR+y/567TupywAaTUMc=;
 b=UsJV13yA3UKHqvCYzfNJHcKt4pzAHjWb/9TgvPrzhW4/Ib791NPvpBbkVN5zikgLMW1Xx5e4LOnNVtWaj35rQbvS358R/6rbuWa/yhoQfy1BXtNjw36dCCkaoDtxByXfK8DvxU3BaZtMcfkZYP/7InVX3e9LCLjZpcTVByLeRH1rG3pus/BpKeRIPXbBNPhWm9hjLtUShk48iF6fvWwloozVz8JXLY6lm5Oa58M2MC/uoJbFp3GFQDQlap8QZyW7uO8DyVuo6+YEjzKxjfN+ifFk4OeMRRjQuEF3UrsLqyq8x98f/eto7ypR8EDCTtyeiCHkDO9DCeypXs2DHV+jTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7xOoyNaWG4hn1+K/PCIhhMwNPR+y/567TupywAaTUMc=;
 b=UfEEBM9hTePsE+l0bD27d4bam4afi9cx2RDD/vjNMcHPZrKBglZUpwvTYROamy9TmN/Seyw7PflFmLZ3Efghc2M+R4qx7IPBZizho8PwHdCYfGCsF8wxqJvFaQCEbL+z3v2C/LJS4Y4gqlNYflaD6TN+kPTtVF8ZnqfocamAAG2Re+iFUqkG3Hcsr0WNVAoZXWbaXne2FiKLTySieiiHXemV6Ct6auxwbfJJ0/EIO+PAb9T9UU320uCX0DKR4JdUJyny+3IAXD+czuCotrAzg5vcdDEEWrrjQ/JKShGMK9/nDPrcUk6qGw6Bgeqj8Wjjyafwm0w7KU7n+LssnY6k4Q==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com (2603:10a6:20b:2a4::10)
 by VI1PR04MB9764.eurprd04.prod.outlook.com (2603:10a6:800:1d2::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7025.16; Mon, 20 Nov
 2023 07:17:09 +0000
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c]) by AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c%5]) with mapi id 15.20.7025.015; Mon, 20 Nov 2023
 07:17:09 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v7 05/20] libtasn1: compile into asn1 module
Date: Mon, 20 Nov 2023 15:16:29 +0800
Message-Id: <20231120071644.14547-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231120071644.14547-1-glin@suse.com>
References: <20231120071644.14547-1-glin@suse.com>
X-ClientProxiedBy: FR4P281CA0048.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cc::15) To AS8PR04MB7813.eurprd04.prod.outlook.com
 (2603:10a6:20b:2a4::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS8PR04MB7813:EE_|VI1PR04MB9764:EE_
X-MS-Office365-Filtering-Correlation-Id: 9fdd0f43-5460-468d-d709-08dbe998b5ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: OSPfHUBbhLgwiF9eQNU5//JiTjpB1Bn7yF64kXGK6j1CHszShR05p/HRLVY668lnv0GbVY875Y1HuDpQ1CRA1JRY5UtF9WAGoVwGTLT9XLByIuwj7W6H2Ut0cZSeZQHlU98v128u+bqtZI7rAiZmuImy6h+Om/bCaJzzVnurKP4p04e5dmHlIDISulD67Kgg66cTBzH4vNnJZyYE6ksJRkXYhxRLP+q/gvkgezhICm9NCEs400aQGmHIqHv0lctcTDCA9STUyzVjQeh9HEZzSwIlOzzKpwjJxUHMMJGK9w1PmjrIthdgSTci2zcP+GMrV4X29CGAqTgq9wPgx5Gk4xw+VZH4cskDk0r0gXLX/1BjusfEWoFlx6VLsXkmxi6Ryrmuybhw05qMey0O5pvBT/k2Qdn6PxSxNfJshuugWuELKFF0RY37HAH1zHFuwkR4r1m2Kb01PfXcW9voERBqwuFyTGxXnx4JZPAa1We9yL7NgIVV+8SDNhqzFfrbPxhRGiivsj1mJh5QCECUjbnpe1pkMDWfSg5TWo0ETdPb6j/GdebIAg/WdhEQ/ZVqzWy5RkBkPnNDYYRGF2WkgYG4dmFD63iObZ4/3xu6EilO/++/Pr3/MB19vq+Ta62ccTduS64Lpi0PLInT4Y2Aar8KDQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AS8PR04MB7813.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376002)(346002)(39850400004)(396003)(366004)(136003)(230922051799003)(1800799012)(451199024)(186009)(64100799003)(8676002)(4326008)(8936002)(7416002)(36756003)(26005)(38100700002)(6666004)(2906002)(316002)(6916009)(54906003)(66556008)(66476007)(66946007)(86362001)(5660300002)(478600001)(6486002)(6506007)(2616005)(107886003)(1076003)(83380400001)(41300700001)(6512007)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2EJnL7SgiULdJwLbz60iZD47bbZ0/tMZJQxrDoCF0vAOH3ohFID6fXlli8Ar?=
 =?us-ascii?Q?pcNEJLFnPbllqm3ptGxc5Rx0ykesBdEpdRjxdxRONEqHPoARiThnCk0u0W/E?=
 =?us-ascii?Q?eXoVeV/9OJEYfE3zbjjnbfRcVzf+eBiHkf4Qhd6NX29ojuY8yjaRfUduAfty?=
 =?us-ascii?Q?KpY5f+ep2y2dlMDRli4poL/jKzbIF5DSYBg/76eKSWPwemAuHf8rXaU7zm9V?=
 =?us-ascii?Q?m4u1h993Sq06V0bZtJ6ro475Ikxo8JhztyrxZO5ggS9+1OAXOvWWnoyJAuj6?=
 =?us-ascii?Q?IWvPpBuZ0bVJ60HHAEcCepMHQcxVt8qZa3A7ozA1pozBlukjiHkkI+WGDXTP?=
 =?us-ascii?Q?4kHLVaDIHgfCiBF/nSrMRUctEZwdTqALXP69056l5F8kQUuXlBifO0hPc2v9?=
 =?us-ascii?Q?p4R1ULT5Z7D1G7xJw/RrcmshVsGKjZ/kYNw9QPyYoWu6WoOh2Uy98JtGE3YN?=
 =?us-ascii?Q?mxbFToPGA5dLKAlSXhAVAc6OrzPU6Uo1tl/foPXCKueoNd1Gm4IzKoTK5OUs?=
 =?us-ascii?Q?BALU8+t5DOrx1spHAgymZyFYKSuCyTvKpPv4PDYN/Gtls5nS4TQVy5HJNBvB?=
 =?us-ascii?Q?2Sq4716ZCbr946BSOqqi00qZBd+xaH3uom09l+zq/1RUkcoD1aezmTAjvmM7?=
 =?us-ascii?Q?yqQN9297+WnzUYWRXHWQDrq22aNPO/btiy/9uiFhRtUtgAt+TI4x2bychEIV?=
 =?us-ascii?Q?IIAJKMkNI5LMkOZVfNa2/zv17qd22g9vwCsU9j9/HcFz2c91xCWIGtHXaT5z?=
 =?us-ascii?Q?qE5qDp22uaViuncG6tmH9CwwDHs8y2imGOjwK7MNqzdq1VuVYRZx6Cot0o4K?=
 =?us-ascii?Q?W7gNS7DJtf24ziMgA8IBSX0pEGkoMexbAaqSKSVN70qJrdQ4pjuu0+XQ3r5E?=
 =?us-ascii?Q?kgBYH1jKhI0LGyDM2qq/bA9du1U/5EIPT10XsazYGUdTRXjXnQoQJP29kg0S?=
 =?us-ascii?Q?EF9E9T1hil5fNfTiulz8VD8bk7XxRIXIn1wKfwZTQajtP7OpbU8WsqidZFJl?=
 =?us-ascii?Q?YWRmkvmf7O/CLpiL+LsaAZLV4IinhCnDvKEZEdMvBCZ/935N71PdGMXJiuiM?=
 =?us-ascii?Q?QFb0hcLHRonCBHEr9fruRaxtUyG1+Fdi775PIy/nyciSdykva5bHtht9kj/7?=
 =?us-ascii?Q?HSMLOW4vTrusIHtycUVDaAjJydOSGVCn6e8y15e3iPlOQNVf1zXQQdwrFQzW?=
 =?us-ascii?Q?wcsP9HimIR45gDhXbQAe2yKJ2wNzccTOwFbQwIaefBwLQleWDSynjXgrchVP?=
 =?us-ascii?Q?0sjVGBAtEP4jiFnD0H2QEsmr5RwLo19A4xNRxlRupxvwzibHuGJDBElHs6Ih?=
 =?us-ascii?Q?5DXljyrpAkFFIfB1FZBpYueX600imGwoH/n3Nck20uEmSZElynTqrpFWA7bj?=
 =?us-ascii?Q?qfvcQgArnZYwmPQ+7qpAUE8/VWUvvum15FVN3J99cXAFb1UZtggftHrXkyIS?=
 =?us-ascii?Q?mfapyaZGvgyGSLHMSblwre8Whb7P/p9yvUU027MpNr+k2HPy/bOItFx+Xyhp?=
 =?us-ascii?Q?Eax7l7cF1/XVd6Vvd9x87u4k9TTN3RyX9eUA8BPsb1XFFpIr2XYbouo6jvkT?=
 =?us-ascii?Q?WQJLfcoyze8oidhTurZMutFmnysDdoGiXhmRDgSb?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fdd0f43-5460-468d-d709-08dbe998b5ca
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB7813.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Nov 2023 07:17:09.9084 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VfzuprEyKXAgG0RcRXdnSjqzTLVOtFuEuurBGMqbjruo7car5ZpAFeSnvoxhhWxg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB9764
Received-SPF: pass client-ip=40.107.14.71; envelope-from=GLin@suse.com;
 helo=EUR01-VE1-obe.outbound.protection.outlook.com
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
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpDcmVhdGUgYSB3cmFwcGVyIGZp
bGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNlLgpTZXQgdXAgdGhlIG1ha2VmaWxl
IHNvIGl0IGlzIGJ1aWx0LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdydWIt
Y29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgfCAxNSArKysrKysrKysrKysrKysKIGdydWIt
Y29yZS9saWIvbGlidGFzbjFfd3JhcC93cmFwLmMgfCAyNiArKysrKysrKysrKysrKysrKysrKysr
KysrKwogMiBmaWxlcyBjaGFuZ2VkLCA0MSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYwoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRl
eCBkMmNmMjk1ODQuLjhhNWNhNTUxYSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNv
cmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtMjU5NSwzICsyNTk1
LDE4IEBAIG1vZHVsZSA9IHsKICAgZWZpID0gY29tbWFuZHMvYmxpLmM7CiAgIGVuYWJsZSA9IGVm
aTsKIH07CisKK21vZHVsZSA9IHsKKyAgbmFtZSA9IGFzbjE7CisgIGNvbW1vbiA9IGxpYi9saWJ0
YXNuMS9saWIvZGVjb2RpbmcuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9jb2Rpbmcu
YzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9lbGVtZW50LmM7CisgIGNvbW1vbiA9IGxp
Yi9saWJ0YXNuMS9saWIvc3RydWN0dXJlLmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS9saWIv
cGFyc2VyX2F1eC5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEvbGliL2dzdHIuYzsKKyAgY29t
bW9uID0gbGliL2xpYnRhc24xL2xpYi9lcnJvcnMuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24x
X3dyYXAvd3JhcC5jOworICBjZmxhZ3MgPSAnJChDRkxBR1NfUE9TSVgpICQoQ0ZMQUdTX0dOVUxJ
QiknOworICAvLyAtV25vLXR5cGUtbGltaXRzIGNvbWVzIGZyb20gbGlidGFzbjEncyBjb25maWd1
cmUuYWMKKyAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19QT1NJWCkgJChDUFBGTEFHU19HTlVMSUIp
IC1JJChzcmNkaXIpL2xpYi9saWJ0YXNuMS9saWIgLVduby10eXBlLWxpbWl0cyc7Cit9OwpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyBiL2dydWItY29yZS9s
aWIvbGlidGFzbjFfd3JhcC93cmFwLmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAw
MDAwLi42MjJiYTk0MmUKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24x
X3dyYXAvd3JhcC5jCkBAIC0wLDAgKzEsMjYgQEAKKy8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVu
aWZpZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAyMCBJQk0gQ29ycG9yYXRpb24K
KyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3Vy
IG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQg
aW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkg
V0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNI
QU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUK
KyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAq
ICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3
LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8Z3J1Yi9kbC5oPgorCisvKgor
ICogbGlidGFzbjEgaXMgcHJvdmlkZWQgdW5kZXIgTEdQTDIuMSssIHdoaWNoIGlzIGNvbXBhdGli
bGUKKyAqIHdpdGggR1BMMysuIEFzIEdydWIgYXMgYSB3aG9sZSBpcyB1bmRlciBHUEwzKywgdGhp
cyBtb2R1bGUKKyAqIGlzIHRoZXJlZm9yZSB1bmRlciBHUEwzKyBhbHNvLgorICovCitHUlVCX01P
RF9MSUNFTlNFICgiR1BMdjMrIik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
