Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ABFE1C54FB9
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 07:19:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r4yXE-0007Lc-0E; Mon, 20 Nov 2023 02:17:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXC-0007IG-Ss
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:17:30 -0500
Received: from mail-vi1eur04on2058.outbound.protection.outlook.com
 ([40.107.8.58] helo=EUR04-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXB-0004Vy-Ay
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:17:30 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=TaoxLldJ1KxNOm7LqAmXTBd3S2Iu7Y3Da/0emwxPc4r1iM0ufnWzl0vAlZtkKPf528i2rDCyxe+aIZ8ZU9AF8jypNFtcFU2VcPpJvkqftQi2lM2eKDI0mIcqKpztIz8RQ+h92XxS+ufI47GEyK9ysa4Z50AHkP8U1Fqj9A0VKxtIvZXPmYj2rbO/N/jj3QQ4A1YSE8yUbLoRLmq4s8iGc6pL9cLd2GBMixUmU9d81g5bfPwQRdy9VIfuf68b/ef3hsuBBy4PGKvk5eI4LiVMDBLg13wpmz8rQr1HrJpOmMOPVNIdgU1t4hS+S02RSyMWSA5BzrH0E6vXuBw7q/0XKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=atyNcncebyX9Qi7C4WswmlRzKMoI1LdmOrESgcKjd/E=;
 b=itLBhPf2DqRgQRuCEQlYYjJV7N278xWPvggCLaAc7Mje7eH5lz27F1M/I/gOyA6A3IhiqgEWcLtL0rjcEBQV+FrQ7cE/th6vOlsXFF1b7oinGBq08vblKjiYcdnB0QtivRDkUeOrvswMmgLtbGqrUkHG4u27Qap9KeTpJgPiF5/7EpmwuvJFg8FSAZYqnPFl9z5hvvO0o3aASzkbDBnl+LaycuvqMdFlDWhlw7xIUzPEM9TsKgma2IbRXOCx9IsIZFljGdW3bs6syFHC4Rx02DsNfHIFL9+EZyXVIn/PWD5t9UsWoXB8SwCgHf9+ru+xttMKt8CplE9N0Lc0pMbuPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=atyNcncebyX9Qi7C4WswmlRzKMoI1LdmOrESgcKjd/E=;
 b=F7DmvaVSgPhmWKF/Dsz0Z7LOjy9/5/Zo0SSudym1ZofA8nZjhBn7gzAoJXQ5waZ1TNpg/mR3bx5qGvLHR81aJ9ybvNm/nyYWxQiD8lZGX88yXcH0afo2YnzWdCg+TxDnjApA4B/ZTLIx5gBYJVokdU6P4erptFaYDLHLifMKyEJi8nKnPQRh2dvQSnea3hYuxHNaUhQ2Ue8TnuFIQ99KgPIleXy+S7zkcMQRVJxB8awZIOTqMbPCWJuX3RpdXZU5Rxmf41PB01rjwx7xdS3nhXMprmtJLarcmD3DwOGk2iBEjeZd8OfdVyGqGeRJdPFJeEqJ24x1v7va6D0ohYAvfw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com (2603:10a6:20b:2a4::10)
 by AS1PR04MB9503.eurprd04.prod.outlook.com (2603:10a6:20b:4d1::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7025.16; Mon, 20 Nov
 2023 07:16:52 +0000
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c]) by AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c%5]) with mapi id 15.20.7025.015; Mon, 20 Nov 2023
 07:16:52 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v7 01/20] posix_wrap: tweaks in preparation for libtasn1
Date: Mon, 20 Nov 2023 15:16:25 +0800
Message-Id: <20231120071644.14547-2-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231120071644.14547-1-glin@suse.com>
References: <20231120071644.14547-1-glin@suse.com>
X-ClientProxiedBy: FR4P281CA0283.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::12) To AS8PR04MB7813.eurprd04.prod.outlook.com
 (2603:10a6:20b:2a4::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS8PR04MB7813:EE_|AS1PR04MB9503:EE_
X-MS-Office365-Filtering-Correlation-Id: d5b5e86b-c7f5-45f8-0d3b-08dbe998ab66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: MBKsG4K4a6YRy9xysgFC+wDV0sGzymvfDlR55kag4leCT0M5vbJNqPA+UPBAP2m8yDWNLXyvEQ0MPp675jGuQt+g6UTumYNjvsmHA644DcHJefqWTLptXszWAFdbbTAv9A3Z7xyQmsSun4EhjnxPvle7z6lA72B0rUp6SpdYFfKeRng8E0k0mqHdBgmfzoBchJAkBgiMilQCPw9CtM8hKfNLQPFTqvHaRDztOvWgZQcMwSfBpXxrNYeaVbtsLsV5PJaxxcaqm44LCE2s2uDewUkATUl8zVgI6uyhaRncMXZJPuAjxhgSutZWarIglpa2VaoYvI65MWGZuYB+AWZK3qEZRz7NLF6amK+DECHVR+rAY+FaCx0pw03O6wqFvcyD/8vJoDoR56MCtMW/9XXjJ2g0hY7EXjoQRptZXIEP7513kdazcs4OuRA4Mn2fBbODFZixeoOa7dMsCxff/9mOOVC0baiNGIbZC+mZxcN15obO6uAoBy7SPYhru9RgoLh15HNj7UuXwpgfBKInorKIj8F3UamyaMY5Meln3QNBUXunGgpgpi3NYgEoxzR9RMKP
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AS8PR04MB7813.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39860400002)(346002)(396003)(376002)(136003)(366004)(230922051799003)(64100799003)(451199024)(1800799012)(186009)(2906002)(4326008)(8936002)(8676002)(38100700002)(5660300002)(86362001)(7416002)(36756003)(41300700001)(6666004)(6506007)(6486002)(478600001)(26005)(83380400001)(1076003)(6512007)(2616005)(107886003)(316002)(6916009)(66476007)(66556008)(66946007)(54906003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FoCYiAi5pzfzlBFehQgH50kgLRRq6Irj4floHqC4DPrWod8kQQVyWCSqnrPe?=
 =?us-ascii?Q?n2Jp/ii7cYz65Mi+G/8rSfDv2nTTY/pKYkg5JidgkCQLydRwW4k3MIQhp4cJ?=
 =?us-ascii?Q?+e4VyPaezqgNm66zXSG8XMaaCRJYNXoKbqByPWOvL+RZXFL2tVlr7mpqS4dE?=
 =?us-ascii?Q?l+J1r9nBGU0OY4Mwjn6unQgX06+Au+eSaUfqqvF3w7VIXE+8pMtdFEvai+/g?=
 =?us-ascii?Q?4AMO5zHZQwuzHtI9wtXFVPGkh7bjSaCTRHfYLGP/LXMCcb0eA3GP0d8wkCBB?=
 =?us-ascii?Q?8k2YFTbBpUWGtnmciFEGpSVlBLKNeP9KKAi5hvk7Qrz1XPM1OSbx20SKIudX?=
 =?us-ascii?Q?DlM4yYxOytfD1moeeQXob+8SgQ/b/ZDjdESFb0kJMqO/6yHVxi37prizKbqj?=
 =?us-ascii?Q?FjMazz6Y9HsjzneqjhYTO7fFkhHWxIVCYaE+yl/2eteOrU4tpdKo7JRQ6Yqb?=
 =?us-ascii?Q?K39zUcrAFAGIVK5q09VAjkjBL8qLBC83lbq0BuRpUt9EKEGwXmZVS2eOXoyo?=
 =?us-ascii?Q?uDElRCTZkFI22aVU0dv/k1YmCZV8ApSAG2dF94ZQKHiO/rjUFKGzMDxDE6Xy?=
 =?us-ascii?Q?zIYo2XgFjCMulWpeyDxuZRbw64gh/avBUenKg2to1QnH3gj6DmVv5g+fhWd1?=
 =?us-ascii?Q?IiE2xqdsfl47HVfkSqHxSCyYDBUwSCgo82TZuftJ0T+h133O0km+SQVW/wBc?=
 =?us-ascii?Q?cK4O1SceH9hSbWHkhkbw54HmfF33cIycbrCGBT6CACMWqFbUmKYUmz0Gv4vq?=
 =?us-ascii?Q?1RlWejCQgAK4ifIiyNOhxdToplTpIb0FDbS0GOd4EAgfkPWeymESzfGFj3z3?=
 =?us-ascii?Q?zpwMXq3RwucGQ8PRAxL9Twdal7MSif/pHzDO1mMo/SU+5EMLPsrEQmcUsEa/?=
 =?us-ascii?Q?jJ8Xia2StVlZS3pcBPNfP7aR30AUJtsKAI2Osgf4uMzB+HQBUWvna5z7Lmrj?=
 =?us-ascii?Q?Bm3PamdXAzKszY+QxQbu+51oy/qrnjolkDQC9JoI+1PRYp85f1BuoCoWocUt?=
 =?us-ascii?Q?dfCD7l5oRNwJ0pxnlrESdR9wh+flR/Zo8+tYTQRxgc3scw4rHj75Kiad1Ej3?=
 =?us-ascii?Q?89TlqC/0FcXfQG0VuXRg3sZsa6qS88DygRVDNwY8i8bN/RENibMOuEX3LSvn?=
 =?us-ascii?Q?ho9rfLuMoNpBeoBSRIIBtwrm+GofWeMbGT6SjeqFUH+f2Si80TyGPCor8UHd?=
 =?us-ascii?Q?fTOGozxr0bwIQAb2qfjQPRjEFiK9upn3mJJIcY4+l8Bh9i3dv1zfzDMbMfIT?=
 =?us-ascii?Q?W29EcSEcbPG6DbCsi40koVbL5I6oRyqfcy4hmV4QVUhe+BSKVAI+wCVCZfkd?=
 =?us-ascii?Q?wZfTb0chJuvXrSWM0zs3FXH/CLIJWk/P2N20zdC2zbRfj8pAL05y95xm0qSN?=
 =?us-ascii?Q?AAXUuvDEMDaTU6yDEBVSJ/0DdN9+ZVn9GZsmwqe3GovzlOB/GJYymWjGTKIk?=
 =?us-ascii?Q?pCokQeIBw0eqMdO85sPTNGs3Ux4vKEYZsz42NAtcVpSRUY1KyNRZWGoPrGld?=
 =?us-ascii?Q?NCIG/z8aNb0+eVO8QJ8dLph//bfRSijDHvNBPf4JbJ7NLRnkcPamj0wzeth+?=
 =?us-ascii?Q?hW/Od2BKXN4ssVUCMOvmYKbJu6B7BFKwy7OB9gct?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5b5e86b-c7f5-45f8-0d3b-08dbe998ab66
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB7813.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Nov 2023 07:16:52.5938 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Oi69InzKtKuWhntBNV9PYIt6ot6k1sbv2zfgHDsl746flCeOPSbTyp5NCmQ/3RHx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9503
Received-SPF: pass client-ip=40.107.8.58; envelope-from=GLin@suse.com;
 helo=EUR04-VI1-obe.outbound.protection.outlook.com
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgogLSBEZWZpbmUgU0laRU9GX1VO
U0lHTkVEX0xPTkdfSU5ULCBpdCdzIHRoZSBzYW1lIGFzCiAgIFNJWkVPRl9VTlNJR05FRF9MT05H
LgoKIC0gRGVmaW5lIFdPUkRfQklULCB0aGUgc2l6ZSBpbiBiaXRzIG9mIGFuIGludC4gVGhpcyBp
cyBhIGRlZmluZWQKICAgaW4gdGhlIFNpbmdsZSBVbml4IFNwZWNpZmljYXRpb24gYW5kIGluIGdu
dWxpYidzIGxpbWl0cy5oLiBnbnVsaWIKICAgYXNzdW1lcyBpdCdzIDMyIGJpdHMgb24gYWxsIG91
ciBwbGF0Zm9ybXMsIGluY2x1ZGluZyA2NCBiaXQKICAgcGxhdGZvcm1zLCBzbyB3ZSBhbHNvIHVz
ZSB0aGF0IHZhbHVlLgoKIC0gUHJvdmlkZSBzdHJ0b1t1XWxbbF0gcHJlcHJvY2Vzc29yIG1hY3Jv
cyB0aGF0IHJlc29sdmUgdG8KICAgZ3J1Yl9zdHJ0b1t1XWxbbF0uIFRvIGF2b2lkIGdjcnlwdCBy
ZWRlZmluaW5nIHN0cnRvdWwsIHdlCiAgIGFsc28gZGVmaW5lIEhBVkVfU1RSVE9VTCBoZXJlLgoK
U2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYt
Ynk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdydWItY29yZS9saWIvcG9zaXhfd3Jh
cC9saW1pdHMuaCAgICB8IDEgKwogZ3J1Yi1jb3JlL2xpYi9wb3NpeF93cmFwL3N0ZGxpYi5oICAg
IHwgOCArKysrKysrKwogZ3J1Yi1jb3JlL2xpYi9wb3NpeF93cmFwL3N5cy90eXBlcy5oIHwgMSAr
CiAzIGZpbGVzIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbGliL3Bvc2l4X3dyYXAvbGltaXRzLmggYi9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvbGlt
aXRzLmgKaW5kZXggMjY5MThjOGEwLi40YmU3YjQwODAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9s
aWIvcG9zaXhfd3JhcC9saW1pdHMuaAorKysgYi9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvbGlt
aXRzLmgKQEAgLTQxLDUgKzQxLDYgQEAKICNkZWZpbmUgTE9OR19NQVggR1JVQl9MT05HX01BWAog
CiAjZGVmaW5lIENIQVJfQklUIDgKKyNkZWZpbmUgV09SRF9CSVQgMzIKIAogI2VuZGlmCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvc3RkbGliLmggYi9ncnViLWNvcmUvbGli
L3Bvc2l4X3dyYXAvc3RkbGliLmgKaW5kZXggZjUyNzk3NTZhLi4xNGU0ZWZkZDAgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zdGRsaWIuaAorKysgYi9ncnViLWNvcmUvbGli
L3Bvc2l4X3dyYXAvc3RkbGliLmgKQEAgLTY0LDQgKzY0LDEyIEBAIGFib3J0ICh2b2lkKQogICBn
cnViX2Fib3J0ICgpOwogfQogCisjZGVmaW5lIHN0cnRvbCBncnViX3N0cnRvbAorCisvKiBmb3Ig
bGliZ2NyeXB0ICovCisjZGVmaW5lIEhBVkVfU1RSVE9VTAorI2RlZmluZSBzdHJ0b3VsIGdydWJf
c3RydG91bAorCisjZGVmaW5lIHN0cnRvdWxsIGdydWJfc3RydG91bGwKKwogI2VuZGlmCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvc3lzL3R5cGVzLmggYi9ncnViLWNvcmUv
bGliL3Bvc2l4X3dyYXAvc3lzL3R5cGVzLmgKaW5kZXggZWVkYTU0M2M0Li4yZjNlODY1NDkgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zeXMvdHlwZXMuaAorKysgYi9ncnVi
LWNvcmUvbGliL3Bvc2l4X3dyYXAvc3lzL3R5cGVzLmgKQEAgLTUwLDYgKzUwLDcgQEAgdHlwZWRl
ZiBncnViX3VpbnQ4X3QgYnl0ZTsKIHR5cGVkZWYgZ3J1Yl9hZGRyX3QgdWludHB0cl90OwogCiAj
ZGVmaW5lIFNJWkVPRl9VTlNJR05FRF9MT05HIEdSVUJfQ1BVX1NJWkVPRl9MT05HCisjZGVmaW5l
IFNJWkVPRl9VTlNJR05FRF9MT05HX0lOVCBHUlVCX0NQVV9TSVpFT0ZfTE9ORwogI2RlZmluZSBT
SVpFT0ZfVU5TSUdORURfSU5UIDQKICNkZWZpbmUgU0laRU9GX1VOU0lHTkVEX0xPTkdfTE9ORyA4
CiAjZGVmaW5lIFNJWkVPRl9VTlNJR05FRF9TSE9SVCAyCi0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
