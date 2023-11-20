Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 441ADC54FB9
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 07:19:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r4yXm-0000Ca-W1; Mon, 20 Nov 2023 02:18:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXh-0008Gu-L7
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:18:01 -0500
Received: from mail-am6eur05on2058.outbound.protection.outlook.com
 ([40.107.22.58] helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1r4yXf-0004a1-N0
 for grub-devel@gnu.org; Mon, 20 Nov 2023 02:18:01 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=kS2DoZxXQmfpg5NGf8cj6kkUsw2kHlNKTzmBYQMvd9QRfak1kUDvOfY6b99KNvtJS5kRyfsuo1DUuPzlFTdR3QsDIDACs7hzWdg8oS88wkI3RXNTNHPMrW64kV/+mLyk3PqHRBBOTYVQbjvWUjR7WLL+EW2clqBpmlNHJuqXypwSmjATJ+DavexHT7QYga0E+ZAgLLiJhgkjQ8URHiN/i6EkN88f/3OvT7dzJFRgYtP6Ch38arSfQGXZCI6TIFYYjOQr8qclqvgkZq3a7DoTFqaj4JAI5hV1HcmGzinhfhO7kkjE6xcXLrzVYxxL4jQJ2lECYEyxQPuHuGpKAYQdSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/vBvbbMCn3SX8ZdMLfQ2hQGWuzvGS8gskIzifFQ5C/s=;
 b=APqGzzNcCvxKWCSIb/NQCERaUOBGdbSpkmz9nsnm8Z2knUbfvUtc6JI9kvlSPsYo1dkeSGbhrh2sdr2OSXlCmvKjWOe+hAwIAs6NClqjyAURTNqwzuNNeUqKNTBclCF/P7bsgfP36Sc7beybf4ae+WUAwr24S16t38OeNr6nlUXsyUG3HF6UO8V8HzHm3YCEYfteTuu8D2AZsUrZoMfCoRV1m3X6mA51wa5rr01S1JsZgUmD/JzEDhTeI0G8hEu5knXEAILYnsVMjOmsx5CKJK6lA3PcLWM2CUs1IG5BrPtyA745TiKbyHiyzxdQ0BZkjg1lTVdRNwuu1xjwlLTlZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/vBvbbMCn3SX8ZdMLfQ2hQGWuzvGS8gskIzifFQ5C/s=;
 b=BV5hSnsrvTK7sfPMSl/txIh+AUt5WuzzfCE1Nqzr5pG9bcn5hmv4+ZS7difXXnDZOggIeG5wK4CvtXROaiZJz7StXNeS3cwJf2lCCCLiH7RsU4bXeRphWdrW3IYCTWIIcSklC2gg81JN9NgYOOPGYOo1sfFNPbmlnUv60oslyq1fdRsflcimIQ1ttR03FFsAFytNEvIhkBM3P6G1Im9+8a7IBkhJPh9WDgM8rVHPmLXkootHhQlBYue38KnF2uZY2eWDOH/WpxRK1sj/9ktQB5rUcOOyJjXKo8Z+Gatqa2OuIOnzBjr/bb2mWN0L3018gTgnWC9qephuVt4EIChlLg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com (2603:10a6:20b:2a4::10)
 by AS4PR04MB9435.eurprd04.prod.outlook.com (2603:10a6:20b:4eb::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7025.16; Mon, 20 Nov
 2023 07:17:57 +0000
Received: from AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c]) by AS8PR04MB7813.eurprd04.prod.outlook.com
 ([fe80::f68d:64c7:25dc:6e8c%5]) with mapi id 15.20.7025.015; Mon, 20 Nov 2023
 07:17:57 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v7 16/20] tpm2: Support authorized policy
Date: Mon, 20 Nov 2023 15:16:40 +0800
Message-Id: <20231120071644.14547-17-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231120071644.14547-1-glin@suse.com>
References: <20231120071644.14547-1-glin@suse.com>
X-ClientProxiedBy: FR0P281CA0154.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b3::11) To AS8PR04MB7813.eurprd04.prod.outlook.com
 (2603:10a6:20b:2a4::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS8PR04MB7813:EE_|AS4PR04MB9435:EE_
X-MS-Office365-Filtering-Correlation-Id: e7883e8f-6419-4684-a695-08dbe998d200
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: gGLjoUz+04PJpWeGMfIICU2mM6Eo5ugsSRmNJv2q2MtPFNrxaqBpilNalcVw/0b2SbX9M2x5AERuITbLZlbbB04RAlk3ZZPu4PkgNuu3ii06CF0i4Zn865qaQNQq9s3dKsN0iTvWZ0n88zuRJcPhrjB1M8EcEEwbK0Dcw8y0vKLVuOv039kcx5CN9MR81lD4Z6M6TP5TpmTXyRa6i8Dc6NeBGtPdu9BtgwOag67kRp9tsZ0ulXQTkEl6IY43oAoR+JYXgtBfJ2FnOzN+oXARCifWOYFXlfX4P17/wfmqRFkZ1IptI8msSYIt47cheWQZ+SKa9k+ugog0e1jOGQ+tkwBlVpMQIr6J0jHWngRFsIM1Jsul4O1h7LE/o0X//VqrUXQBvHBJI2S4tzV70i9X+04O3YUnPn71Oyzz5h06xmoN1OxhEaCAynAyvpY7GxbpxT9H1FoNDLwsBrdF1fUyLrYeuhgj+/1ZTwZHK7APkUeSQMbqikguJa1FVFAGFnuU+rNhIRwroezMy+PHCy3jne32ASHGhczOD8gjf757xhr/poPlLEzJHER+/2SfSOkW2RC1CO27OI2uOF6Yz3BgWp20KqscR9kNtApjOHDMHCoNlFp0IRWC8ACdXDjgtRLJ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AS8PR04MB7813.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(376002)(136003)(396003)(39860400002)(366004)(230922051799003)(230273577357003)(230173577357003)(451199024)(64100799003)(186009)(1800799012)(107886003)(7416002)(5660300002)(1076003)(2906002)(26005)(2616005)(4326008)(8676002)(8936002)(41300700001)(86362001)(83380400001)(36756003)(66946007)(54906003)(66556008)(66476007)(6506007)(6916009)(316002)(19627235002)(478600001)(966005)(6486002)(6512007)(38100700002)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Vi8//s4AvAiVDBWzYa+Pnqq1Y+f2eIZ4Rlv3rydeFqXGYZOorrZkHXvDBm4X?=
 =?us-ascii?Q?wPMmUhVf+VZuucylNjZg1S+HksAlWE1N7dGI/3/WLOdIfk+AMs3FwrbdmbET?=
 =?us-ascii?Q?p9RDkbUIIfIxQ0DdSuKvlxomjCtbLw3jyBhqPYE5ZMuBAU9EbdRONJBEjFZ9?=
 =?us-ascii?Q?jmF6IkklBkWrvPudf9v6WVH0zeYIHrLaAONTSFNJsBhiL1lwTLy4FI+r6+NQ?=
 =?us-ascii?Q?gKEDRM1v2lfPRkBHEpC9TZphqaqmUM+kdJAFdaPOY4nJAu7621dUJfC3bxbt?=
 =?us-ascii?Q?zMKspK1NTS4alK0BOxUZfgZiID9SeQIoqsP6t6LdGvCgfaLzAl7k4qo0ztFq?=
 =?us-ascii?Q?CF2+sbc39TSUQM4Y9YYPmJxuiUM8RVD6mJHfKhEPx8zZwpSuEAKzFcstdVY/?=
 =?us-ascii?Q?dPQBGpOAPNwCsg9CEaAObrnTp5ExGKopYf8ibNZ5e/fOv26H35xPomk9fjlt?=
 =?us-ascii?Q?Oi/3OroOVDP+n8ArmYhoYHsyKu10V+nhi9rBaEQwrLrpipWNugByCSkQOYcs?=
 =?us-ascii?Q?t0jx3WPpKp8wxEB7miAILxRLSiduUEFwvAIHZOtOxuFUcmHWTwEnZWTpYvJt?=
 =?us-ascii?Q?cGr7IaFBIlAhZJURXvN/iruVqNAcreN88ntQrTsceS5oIFPjKqXkjkiiDNRy?=
 =?us-ascii?Q?b2hHFfhQNPsAdYYve6tcamCmPsXY/Ctrxc3TT3Atp0f6qM6HCdlar1hCE+xu?=
 =?us-ascii?Q?9z+GmitIVAody2wJVsM7tH7+oonJbRKIlLxYlBtP1DgyM+SM7huin/4zx8R6?=
 =?us-ascii?Q?5VynmImBJJ5XqGF77rvPlCaok3G7cIFa04MSG4t02oRPtCjitWLbHEJx4BLb?=
 =?us-ascii?Q?WHo1IHrtck7WnKYso7c6hyslVNRVdLsf+ltC3j3/hmmTRAAQgY/C/kkm2sEp?=
 =?us-ascii?Q?yU4B6DiNcCALXZ/TWuVIS1TQ0nu/dVpiOCAffM8iiK6n7CBn7ojQNpq9t62R?=
 =?us-ascii?Q?6hWDdNsI58r4JKf36hgeTGO3ygt8cGpToHiy6viOclcGyMufHh3nNjdh9mod?=
 =?us-ascii?Q?1X6e1fiZee+/jH9tlcm+p9u88EArRy/h+GxzRcC8u0UR89Ox+OvX/CLqcmJu?=
 =?us-ascii?Q?IGd7x0wTxPlUWRoyeq5GMibwbB1kKduZT/Hnal7rPFn2dkLuanGMcGfE5uEZ?=
 =?us-ascii?Q?aS9sp4NUzkHqtNy1OuAElyw58Ql4goje0BdBl5XOlYs7HDucBgtBPeDqd7iC?=
 =?us-ascii?Q?uCWCwedvGEX+CGtJaS8EDgXIxqB+CkbCw62Z5qegK2C7jDJfVf2PWtNt3BXn?=
 =?us-ascii?Q?Wm+5xsCJC/V+NyUfFhzk8ezU5TxJ5piatzUrddoD8cUqh77dBshlqTpIXYAi?=
 =?us-ascii?Q?jKG/1qQampQS2WAg04OVWMNLhOonfMedVzg4on13vXFrgQrNoZR/C/MnTndl?=
 =?us-ascii?Q?BK2OP6Ds90KgFfpeSrjlgKN314hHWSPVOLfKqqYduuEnqSwIzacOvEPDO64x?=
 =?us-ascii?Q?NKWopiNrAtupku3xZBRS4tJQYZAgqbHxhx8m4AwcMe/D+kwTELYQywnHlLcr?=
 =?us-ascii?Q?1R/xLN+gHpJcWeFjg65UDx0gWKmbFYlntHbMsLCwklkxY19l1G6FZFpE60fH?=
 =?us-ascii?Q?OkIYJoqdX1amwIe6whtBoump4zP9frkSKyPN55aa?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7883e8f-6419-4684-a695-08dbe998d200
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB7813.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Nov 2023 07:17:57.3632 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1ES2+kEGO/wrAlqrv/mifZhdls9vwjY8Hm8j5uWSkoRnBOGZY60I1zJ1NXENf7a6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9435
Received-SPF: pass client-ip=40.107.22.58; envelope-from=GLin@suse.com;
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
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBjb21taXQgaGFuZGxlcyB0aGUgVFBNMl9Qb2xpY3lBdXRob3JpemUgY29tbWFuZCBmcm9t
IHRoZSBrZXkgZmlsZQppbiBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdC4KClRQTTJfUG9saWN5QXV0
aG9yaXplIGlzIHRoZSBlc3NlbnRpYWwgY29tbWFuZCB0byBzdXBwb3J0IGF1dGhvcml6ZWQKcG9s
aWN5IHdoaWNoIGFsbG93cyB0aGUgdXNlcnMgdG8gc2lnbiBUUE0gcG9saWNpZXMgd2l0aCB0aGVp
ciBvd24ga2V5cy4KUGVyIFRQTSAyLjAgS2V5IEZpbGUoKjEpLCBDb21tYW5kUG9saWN5IGZvciBU
UE0yX1BvbGljeUF1dGhvcml6ZQpjb21wcmlzZXMgJ1RQTTJCX1BVQkxJQyBwdWJrZXknLCAnVFBN
MkJfRElHRVNUIHBvbGljeV9yZWYnLCBhbmQKJ1RQTVRfU0lHTkFUVVJFIHNpZ25hdHVyZScuIFRv
IHZlcmlmeSB0aGUgc2lnbmF0dXJlLCB0aGUgY3VycmVudCBwb2xpY3kKZGlnZXN0IGlzIGhhc2hl
ZCB3aXRoIHRoZSBoYXNoIGFsZ29yaXRobSB3cml0dGVuIGluICdzaWduYXR1cmUnLCBhbmQgdGhl
bgonc2lnbmF0dXJlJyBpcyB2ZXJpZmllZCB3aXRoIHRoZSBoYXNoZWQgcG9saWN5IGRpZ2VzdCBh
bmQgJ3B1YmtleScuIE9uY2UKVFBNIGFjY2VwdHMgJ3NpZ25hdHVyZScsIFRQTTJfUG9saWN5QXV0
aG9yaXplIGlzIGludm9rZWQgdG8gYXV0aG9yaXplIHRoZQpzaWduZWQgcG9saWN5LgoKVG8gY3Jl
YXRlIHRoZSBrZXkgZmlsZSB3aXRoIGF1dGhvcml6ZWQgcG9saWN5LCBoZXJlIGFyZSB0aGUgcGNy
LW9yYWNsZSgqMikKY29tbWFuZHM6CgogICMgR2VuZXJhdGUgdGhlIFJTQSBrZXkgYW5kIGNyZWF0
ZSB0aGUgYXV0aG9yaXplZCBwb2xpY3kgZmlsZQogICQgcGNyLW9yYWNsZSBcCgktLXJzYS1nZW5l
cmF0ZS1rZXkgXAoJLS1wcml2YXRlLWtleSBwb2xpY3kta2V5LnBlbSBcCgktLWF1dGggYXV0aG9y
aXplZC5wb2xpY3kgXAoJY3JlYXRlLWF1dGhvcml6ZWQtcG9saWN5IDAsMiw0LDcsOQoKICAjIFNl
YWwgdGhlIHNlY3JldCB3aXRoIHRoZSBhdXRob3JpemVkIHBvbGljeQogICQgcGNyLW9yYWNsZSBc
CgktLWtleS1mb3JtYXQgdHBtMi4wIFwKCS0tYXV0aCBhdXRob3JpemVkLnBvbGljeSBcCgktLWlu
cHV0IGRpc2stc2VjcmV0LnR4dCBcCgktLW91dHB1dCBzZWFsZWQua2V5IFwKCXNlYWwtc2VjcmV0
CgogICMgU2lnbiB0aGUgcHJlZGljdGVkIFBDUiBwb2xpY3kKICAkIHBjci1vcmFjbGUgXAoJLS1r
ZXktZm9ybWF0IHRwbTIuMCBcCgktLXByaXZhdGUta2V5IHBvbGljeS1rZXkucGVtIFwKCS0tZnJv
bSBldmVudGxvZyBcCgktLXN0b3AtZXZlbnQgImdydWItZmlsZT1ncnViLmNmZyIgXAoJLS1hZnRl
ciBcCgktLWlucHV0IHNlYWxlZC5rZXkgXAoJLS1vdXRwdXQgc2VhbGVkLnRwbSBcCglzaWduIDAs
Miw0LDcuOQoKVGhlbiBzcGVjaWZ5IHRoZSBrZXkgZmlsZSBhbmQgdGhlIGtleSBwcm90ZWN0b3Ig
dG8gZ3J1Yi5jZmcgaW4gdGhlIEVGSQpzeXN0ZW0gcGFydGl0aW9uOgoKdHBtMl9rZXlfcHJvdGVj
dG9yX2luaXQgLS10cG0ya2V5PShoZDAsZ3B0MSkvYm9vdC9ncnViMi9zZWFsZWQudHBtCmNyeXB0
b21vdW50IC11IDxQQVJUX1VVSUQ+IC1QIHRwbTIKCkZvciBhbnkgY2hhbmdlIGluIHRoZSBib290
IGNvbXBvbmVudHMsIGp1c3QgcnVuIHRoZSAnc2lnbicgY29tbWFuZCBhZ2Fpbgp0byB1cGRhdGUg
dGhlIHNpZ25hdHVyZSBpbiBzZWFsZWQudHBtLCBhbmQgVFBNIGNhbiB1bnNlYWwgdGhlIGtleSBm
aWxlCndpdGggdGhlIHVwZGF0ZWQgUENSIHBvbGljeS4KCigqMSkgaHR0cHM6Ly93d3cuaGFuc2Vu
cGFydG5lcnNoaXAuY29tL2RyYWZ0LWJvdHRvbWxleS10cG0yLWtleXMuaHRtbAooKjIpIGh0dHBz
Oi8vZ2l0aHViLmNvbS9va2lyY2gvcGNyLW9yYWNsZQoKU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL3RwbTIvbW9kdWxlLmMgfCA4NCArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDg0IGlu
c2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvdHBtMi9tb2R1bGUuYyBiL2dydWIt
Y29yZS90cG0yL21vZHVsZS5jCmluZGV4IGRmMDcyNzIxNS4uMGNiZmQwNmU4IDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvdHBtMi9tb2R1bGUuYworKysgYi9ncnViLWNvcmUvdHBtMi9tb2R1bGUuYwpA
QCAtNDUzLDYgKzQ1Myw4NyBAQCBncnViX3RwbTJfcHJvdGVjdG9yX3BvbGljeXBjciAoVFBNSV9T
SF9BVVRIX1NFU1NJT04gc2Vzc2lvbiwKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9CiAKK3N0
YXRpYyBncnViX2Vycl90CitncnViX3RwbTJfcHJvdGVjdG9yX3BvbGljeWF1dGhvcml6ZSAoVFBN
SV9TSF9BVVRIX1NFU1NJT04gc2Vzc2lvbiwKKwkJCQkgICAgIHN0cnVjdCBncnViX3RwbTJfYnVm
ZmVyICpjbWRfYnVmKQoreworICBUUE0yQl9QVUJMSUMgcHVia2V5OworICBUUE0yQl9ESUdFU1Qg
cG9saWN5X3JlZjsKKyAgVFBNVF9TSUdOQVRVUkUgc2lnbmF0dXJlOworICBUUE0yQl9ESUdFU1Qg
cGNyX3BvbGljeTsKKyAgVFBNMkJfRElHRVNUIHBjcl9wb2xpY3lfaGFzaDsKKyAgVFBNSV9BTEdf
SEFTSCBzaWdfaGFzaDsKKyAgVFBNVF9US19WRVJJRklFRCB2ZXJpZmljYXRpb25fdGlja2V0Owor
ICBUUE1fSEFORExFIHB1YmtleV9oYW5kbGUgPSAwOworICBUUE0yQl9OQU1FIHB1Ym5hbWU7Cisg
IFRQTV9SQyByYzsKKyAgZ3J1Yl9lcnJfdCBlcnI7CisKKyAgZ3J1Yl90cG0yX211X1RQTTJCX1BV
QkxJQ19Vbm1hcnNoYWwgKGNtZF9idWYsICZwdWJrZXkpOworICBncnViX3RwbTJfbXVfVFBNMkJf
RElHRVNUX1VubWFyc2hhbCAoY21kX2J1ZiwgJnBvbGljeV9yZWYpOworICBncnViX3RwbTJfbXVf
VFBNVF9TSUdOQVRVUkVfVW5tYXJzaGFsIChjbWRfYnVmLCAmc2lnbmF0dXJlKTsKKyAgaWYgKGNt
ZF9idWYtPmVycm9yICE9IDApCisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9B
UkdVTUVOVCwKKwkJICAgICAgIE5fKCJGYWlsZWQgdG8gdW5tYXJzaGFsIHRoZSBidWZmZXIgZm9y
IFRQTTJfUG9saWN5QXV0aG9yaXplIikpOworCisgIC8qIFJldHJpZXZlIFBvbGljeSBEaWdlc3Qg
Ki8KKyAgcmMgPSBUUE0yX1BvbGljeUdldERpZ2VzdCAoc2Vzc2lvbiwgTlVMTCwgJnBjcl9wb2xp
Y3ksIE5VTEwpOworICBpZiAocmMgIT0gVFBNX1JDX1NVQ0NFU1MpCisgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsCisJCSAgICAgICBOXygiRmFpbGVkIHRvIGdldCBw
b2xpY3kgZGlnZXN0IChUUE0yX1BvbGljeUdldERpZ2VzdDogMHgleCkuIiksCisJCSAgICAgICBy
Yyk7CisKKyAgLyogQ2FsY3VsYXRlIHRoZSBkaWdlc3Qgb2YgdGhlIHBvbGN5IGZvciBWZXJpZnlT
aWduYXR1cmUgKi8KKyAgc2lnX2hhc2ggPSBUUE1UX1NJR05BVFVSRV9nZXRfaGFzaF9hbGcgKCZz
aWduYXR1cmUpOworICBpZiAoc2lnX2hhc2ggPT0gVFBNX0FMR19OVUxMKQorICAgIHJldHVybiBn
cnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsCisJCSAgICAgICBOXygiRmFpbGVkIHRv
IGdldCB0aGUgaGFzaCBhbGdvcml0aG0gb2YgdGhlIHNpZ25hdHVyZSIpKTsKKworICByYyA9IFRQ
TTJfSGFzaCAoTlVMTCwgKFRQTTJCX01BWF9CVUZGRVIgKikmcGNyX3BvbGljeSwgc2lnX2hhc2gs
CisJCSAgVFBNX1JIX05VTEwsICZwY3JfcG9saWN5X2hhc2gsIE5VTEwsIE5VTEwpOworICBpZiAo
cmMgIT0gVFBNX1JDX1NVQ0NFU1MpCisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JB
RF9ERVZJQ0UsCisJCSAgICAgICBOXygiRmFpbGVkIHRvIGNyZWF0ZSBQQ1IgcG9saWN5IGhhc2gg
KFRQTTJfSGFzaDogMHgleCkiKSwKKwkJICAgICAgIHJjKTsKKworICAvKiBMb2FkIHRoZSBwdWJs
aWMga2V5ICovCisgIHJjID0gVFBNMl9Mb2FkRXh0ZXJuYWwgKE5VTEwsIE5VTEwsICZwdWJrZXks
IFRQTV9SSF9PV05FUiwKKwkJCSAgJnB1YmtleV9oYW5kbGUsICZwdWJuYW1lLCBOVUxMKTsKKyAg
aWYgKHJjICE9IFRQTV9SQ19TVUNDRVNTKQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VS
Ul9CQURfREVWSUNFLAorCQkgICAgICAgTl8oIkZhaWxlZCB0byBsb2FkIHB1YmxpYyBrZXkgKFRQ
TTJfTG9hZEV4dGVybmFsOiAweCV4KSIpLAorCQkgICAgICAgcmMpOworCisgIC8qIFZlcmlmeSB0
aGUgc2lnbmF0dXJlIGFnYWluc3QgdGhlIHB1YmxpYyBrZXkgYW5kIHRoZSBwb2xpY3kgZGlnZXN0
ICovCisgIHJjID0gVFBNMl9WZXJpZnlTaWduYXR1cmUgKHB1YmtleV9oYW5kbGUsIE5VTEwsICZw
Y3JfcG9saWN5X2hhc2gsICZzaWduYXR1cmUsCisJCQkgICAgICZ2ZXJpZmljYXRpb25fdGlja2V0
LCBOVUxMKTsKKyAgaWYgKHJjICE9IFRQTV9SQ19TVUNDRVNTKQorICAgIHsKKyAgICAgIGVyciA9
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsCisJCQlOXygiRmFpbGVkIHRvIHZlcmlm
eSBzaWduYXR1cmUgKFRQTTJfVmVyaWZ5U2lnbmF0dXJlOiAweCV4KSIpLAorCQkJcmMpOworICAg
ICAgZ290byBlcnJvcjsKKyAgICB9CisKKyAgLyogQXV0aG9yaXplIHRoZSBzaWduZWQgcG9saWN5
IHdpdGggdGhlIHB1YmxpYyBrZXkgYW5kIHRoZSB2ZXJpZmljYXRpb24gdGlja2V0ICovCisgIHJj
ID0gVFBNMl9Qb2xpY3lBdXRob3JpemUgKHNlc3Npb24sIE5VTEwsICZwY3JfcG9saWN5LCAmcG9s
aWN5X3JlZiwgJnB1Ym5hbWUsCisJCQkgICAgICZ2ZXJpZmljYXRpb25fdGlja2V0LCBOVUxMKTsK
KyAgaWYgKHJjICE9IFRQTV9SQ19TVUNDRVNTKQorICAgIHsKKyAgICAgIGVyciA9IGdydWJfZXJy
b3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsCisJCQlOXygiRmFpbGVkIHRvIGF1dGhvcml6ZSBQQ1Ig
cG9saWN5IChUUE0yX1BvbGljeUF1dGhvcml6ZTogMHgleCkiKSwKKwkJCXJjKTsKKyAgICAgIGdv
dG8gZXJyb3I7CisgICAgfQorCisgIGVyciA9IEdSVUJfRVJSX05PTkU7CisKK2Vycm9yOgorICBU
UE0yX0ZsdXNoQ29udGV4dCAocHVia2V5X2hhbmRsZSk7CisKKyAgcmV0dXJuIGVycjsKK30KKwog
c3RhdGljIGdydWJfZXJyX3QKIGdydWJfdHBtMl9wcm90ZWN0b3JfZW5mb3JjZV9wb2xpY3kgKHRw
bTJrZXlfcG9saWN5X3QgcG9saWN5LCBUUE1JX1NIX0FVVEhfU0VTU0lPTiBzZXNzaW9uKQogewpA
QCAtNDcyLDYgKzU1Myw5IEBAIGdydWJfdHBtMl9wcm90ZWN0b3JfZW5mb3JjZV9wb2xpY3kgKHRw
bTJrZXlfcG9saWN5X3QgcG9saWN5LCBUUE1JX1NIX0FVVEhfU0VTU0lPCiAgICAgY2FzZSBUUE1f
Q0NfUG9saWN5UENSOgogICAgICAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl9wb2xpY3lwY3Ig
KHNlc3Npb24sICZidWYpOwogICAgICAgYnJlYWs7CisgICAgY2FzZSBUUE1fQ0NfUG9saWN5QXV0
aG9yaXplOgorICAgICAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl9wb2xpY3lhdXRob3JpemUg
KHNlc3Npb24sICZidWYpOworICAgICAgYnJlYWs7CiAgICAgZGVmYXVsdDoKICAgICAgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsCiAJCQkgTl8oIlVua25vd24gVFBN
IENvbW1hbmQ6IDB4JXgiKSwgcG9saWN5LT5jbWRfY29kZSk7Ci0tIAoyLjM1LjMKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
