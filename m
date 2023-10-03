Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0E159E75434
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 08:42:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnayA-0004l5-Ue; Tue, 03 Oct 2023 04:41:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnay9-0004hY-7D
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:41:29 -0400
Received: from mail-am6eur05on2043.outbound.protection.outlook.com
 ([40.107.22.43] helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnay7-00034g-Iy
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:41:28 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MbUfszeVIE+bTrtdOpH19Eq1ShOevrWq7ZwIBWJQKC2WtDPJKLNEWP7sgQRV159q7Yzuf9yvJ3bVUtT8zHjKJt7t45rJCJrwjKP6KYvLrswlKS19gHzq4GkNIJpPEvPEhecHFifofql+j7WKQvtEqq1kF0AW7ySQ3xaINso/pDbwJLytTTKbDSH5pJBx8Ht1PevLsq8uu/02iMfdDohgFmRF7j9TZCmyts9VZqhpETSaeBKszYmSV3HUKtmWwkFUUch303pdm4TPe7UDf9Y1oN9TRL/PpULkKPBBdO63kAFV08RuHIs5JTdwDM/JIZK3k9rEx+Xp5oPxz6BDAyjQ0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ASMWn2xNc2IrNEsxVemxBpfkWQfay1K0SYGxOwmZCqM=;
 b=koOQyi7zNHUrgtCR5u2XervN5y3ZoUQGxwv/8qRDhS8wtPjsSLtjjUZvqwilswz9wWMEKx6HQBOqyEUaHwTyCEJiU82DjKmCKvEmhgqborzvkdvNkWQjgabSY9OSl3KFw3woiEyKR6BIUWVpmeRCw1H3epWCUQrXW5SNLW9uKsFl+zFN2kq6Auz1xeRA3y4sbB+Zx+93B54x1E5MawP3OD1/cc/uFtwXE9TkwA17xZM0+9LQmaKxPYa2fqdWuu1QfDN2va602RGiNFrLZHQELWqRyIA44spn0To/kDmOhdArXP4ovEB0isdtjIkrqNEqOGHB+BI80ikwWfvGSVtFpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ASMWn2xNc2IrNEsxVemxBpfkWQfay1K0SYGxOwmZCqM=;
 b=3rqNAiUISdNm+arCTr3VpiyCEJnHLEJmho81d3azudutTwm16y6sW53g2FhlizBrQOebYKG6DGtV+UJ+hzshH5t+WShP/olniLZX6ViNUSJ2USMDQXuulbkPX1DfABpgdR7gHuIx88Pr2f57g2o0JtXbNCDqSpL/MZVo74o4a+Gj6AekiXHF3a1WUUih7kOH2R7bdpVCP1tretr01w9ZPABlev/MPb8xQ8wO2I3buyHzzyiT1PM9e4yTEPIMOJEHONY3DbOrLZu+B6LclQwD5CwzhhvHsc9Nuiel/wwVdhBXSWL1Ymf6emKuolxLo25t0Ucn6a+MPvK0QhWjYDfyHQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PAXPR04MB8476.eurprd04.prod.outlook.com (2603:10a6:102:1df::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.33; Tue, 3 Oct
 2023 08:41:25 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6838.016; Tue, 3 Oct 2023
 08:41:24 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 17/20] protectors: Implement NV index
Date: Tue,  3 Oct 2023 16:38:48 +0800
Message-Id: <20231003083851.30111-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231003083851.30111-1-glin@suse.com>
References: <20231003083851.30111-1-glin@suse.com>
X-ClientProxiedBy: PUZP153CA0002.APCP153.PROD.OUTLOOK.COM
 (2603:1096:301:c2::12) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PAXPR04MB8476:EE_
X-MS-Office365-Filtering-Correlation-Id: b883fe25-dcce-4e11-1f2d-08dbc3ec86fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: plUjRPV8e5o+hFFo/puh8/TjmFbNpuDpc/ZegGoLhjAmrdZgRNa8uuHZ8PsAuI5qkAMMcXLJDV6HkWYUDL6J4fopfzCuy7IP2MBUy35LJ+A4QhtV1q/vgUT3rmX/JphEo36Xlm8+TiwYQyJVYSypyOz6s9QJskOX2imbhCGlGrkoC768Af9Ocl1ix4Y2ZbvjbqFjU+ziML2Eu30cTQxvOjHwq0dl0AHwL1nnsVHkFdO7EAFPXZWaahBK5ju4OWTWIqCNPz99HukjBN9uqUVtSqB1WDl/ygNkRdDPjp08VYkNNxPH7fgrPdw6VBsI87BQ52CiIbUwKBHSsNJInGaQWYEHn3O+D6BvQoDsWx7sSkfShv9IaaH7+vuy1nwInbDefP44u1GyMwMUOlA+efwbO3WE4txItewHUHJXw1Sw2eYf/pKjT9oQqMqNwsLpUb6fdpD1ssYiPIUc0MJ02EBpjKIUGsbQ2mTlpt0kOXUp9R/V7iRopK6b3QI9cfp92t1vB51okhb1jQC6lAWoqxRgWhDXKHpECnntyttjLuwAltMSn9w6jFAoloFd3W2QjZFt
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(346002)(396003)(366004)(39860400002)(376002)(230922051799003)(451199024)(64100799003)(1800799009)(186009)(41300700001)(1076003)(6512007)(6486002)(2616005)(6506007)(316002)(66946007)(66556008)(66476007)(54906003)(6916009)(4326008)(8676002)(8936002)(26005)(5660300002)(6666004)(478600001)(7416002)(2906002)(83380400001)(36756003)(38100700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7uWN3FtYwRyYMaOGl5JHGL73CY85/XOokuDnk1hclfB/H0xf746Po3AyaOg7?=
 =?us-ascii?Q?OT63QbJ8G24wwsw/ROpL1dcMFWLyomrts10n+Nic2EQLBsXTRCPFJLIQu0CR?=
 =?us-ascii?Q?BUc6xsqbqAQdoEjwcXikjcqWJArwKy5ax2KATW700xniWf2m9oKgzxElwKL+?=
 =?us-ascii?Q?fnk+cvoop/SoqrZ1CrGR4dpKI7+AQBksVkyLDkI1H3elXeIbfTG/jEOgpT7y?=
 =?us-ascii?Q?gq0KsTXXTb0qIpvg2OSoP3hfpHECFo+j3GKuKi0xjcz7hpA+jE+QBe9IojaJ?=
 =?us-ascii?Q?SJu809R6TkHV44jwWbmLU3E6tZvtgtuo6eNVdolRhD+scvlyJ28XIit+tesx?=
 =?us-ascii?Q?d7HCJWtu2xBAVIBlMFDBnYYca+8L5k13s8HblfJUBLa/BOdsNjcQU1g9NJfA?=
 =?us-ascii?Q?eZyx51idwEyC2h29nPgg+7nKO+xCn6to/Mydj+yKhe71ylk7ucfjLic0Kzs0?=
 =?us-ascii?Q?aXhnCAhk9+6ts7M00Z98XdwYLriiHOuHltkmpIE+VT0YPfVtLkPj07L+WdQ9?=
 =?us-ascii?Q?5iWQl8ugICY1GoWtKgraZpjV2YHDG+QhUq/Ez5IZd0/WjiYLVWQYpKlTQik4?=
 =?us-ascii?Q?sSJZGnsrQHYcTC/QWFTglgNGaClXL0qkdnjr6IqA74muBtjGlnfK67PnN5KV?=
 =?us-ascii?Q?61LDq4MNz8Ia3oSEcDTyn6Y5V/YxeBxnqr/PKFuGj+FxIsaNKOBBN9vVu7fg?=
 =?us-ascii?Q?mBZKiUzNVrh2fjw8kbe+aWqT6NBLNe+xcV3VcQUFgkQgqcUKdLCIy6GT5t7p?=
 =?us-ascii?Q?NXN8596gQjrLIfedX1hfTp3X6Tzj8vgIZrPQEvhfo9CPPrvytUc+eyNlml9U?=
 =?us-ascii?Q?DH9peReP2Q5eyWFVjUojZSyPJZCxZIUmf6BFYe/RKRaScNwPf62vrmbdwcC0?=
 =?us-ascii?Q?CEZcCjRADEksmjKaBkL4hWbQmHyi7R7SomVyqJkbv1TQSIg/0ox57zjioYaM?=
 =?us-ascii?Q?fYy6DAsGCVOpcyr4fVzJSFKTtnEO3KdArSQpn8qnGrgmnFY/HJMyLa9GAOrJ?=
 =?us-ascii?Q?UZdILEllossZx7tKQNZrl8anroPbfbTZMdUMxjyXs+TXFsOv7ZlurY4SY/QP?=
 =?us-ascii?Q?tzjGu18jcbM3IS5LjRnYOT6OVXZ6ZPWsaZjX5zjWMJv7Kyqtavx9PEcA2nlr?=
 =?us-ascii?Q?WhdbJmxWTX01QbzYaNmr5Vl6483ysKGAFgxAAqjg6GkyYU/5c3mJc6Xb5ZLd?=
 =?us-ascii?Q?uXyKPLfitOG3bTSiUGxM8fYUZk1rM91apLs2Ghg1i1w1Tv01amCU1tCfbISa?=
 =?us-ascii?Q?PxtPv3e2k6OxAFk5cR+Fxaj9FcgGrnQut6yhN/eujp7PpJOxpu5XVUKdApIq?=
 =?us-ascii?Q?ewka7QUK7VqWiAmj2IkpcbMfJwelQPg6cAkLcp+tkDd+C13erQg15XV3gjkl?=
 =?us-ascii?Q?1n2QeJcCN0rkMN0xGz/I9LEY0cq54f/Um2qAsEiiv5HV2o/turpIJsMY+dc8?=
 =?us-ascii?Q?WKX7EaSQZ4dCNyhD8o2f04VfGzbSIKLZpVG9c7aGeDfUdv7dgWWAbyqBbfBS?=
 =?us-ascii?Q?KwbTuK/tn5S7nnFKRUjUACo7w7KFklHd2okJDljZrXDXvXPwlUQVvn5/km/6?=
 =?us-ascii?Q?OQz2Kde814kNCgMUNd0=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b883fe25-dcce-4e11-1f2d-08dbc3ec86fc
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 08:41:24.8612 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TjliM4uRk9bjZQHJ3ry7pFmFU05fKyQ1RmxTUcTwnnNqG8pMZ1iFMqrn+50RSrQZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8476
Received-SPF: pass client-ip=40.107.22.43; envelope-from=GLin@suse.com;
 helo=EUR05-AM6-obe.outbound.protection.outlook.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.587, SPF_HELO_PASS=-0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, 'Daniel Kiper ' <dkiper@net-space.pl>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, rharwood@redhat.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, Patrick Colp <patrick.colp@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCkN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCk5W
IGluZGV4IHN1cHBvcnQgaXMganVzdCBhIHN0dWIuIEltcGxlbWVudCB0aGUgTlYgaW5kZXggb3B0
aW9uLgoKTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGgu
IGdydWIyX3Byb3RlY3QKaGFzIG5vdCBiZWVuIHVwZGF0ZWQuIHRwbTItdG9vbHMgY2FuIGJlIHVz
ZWQgdG8gaW5zZXJ0IGEga2V5IGludG8KdGhlIE5WIGluZGV4LgoKQW4gZXhhbXBsZSBvZiBpbnNl
cnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKCiAgIyBHZXQgcmFuZG9tIGtleS4KICB0cG0y
X2dldHJhbmRvbSAzMiA+IGtleS5kYXQKCiAgIyBDcmVhdGUgcHJpbWFyeSBvYmplY3QuCiAgdHBt
Ml9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hhMjU2IC1HIHJzYSAtYyBwcmltYXJ5LmN0eAoKICAj
IENyZWF0ZSBwb2xpY3kgb2JqZWN0LiBgcGNycy5kYXRgIGNvbnRhaW5zIHRoZSBQQ1IgdmFsdWVz
IHRvIHNlYWwgYWdhaW5zdC4KICB0cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQK
ICB0cG0yX3BvbGljeXBjciAtUyBzZXNzaW9uLmRhdCAtbCBzaGEyNTY6NywxMSAtZiBwY3JzLmRh
dCAtTCBwb2xpY3kuZGF0CiAgdHBtMl9mbHVzaGNvbnRleHQgc2Vzc2lvbi5kYXQKCiAgIyBTZWFs
IGtleSBpbnRvIFRQTS4KICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4
IC11IGtleS5wdWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KICB0cG0yX2xvYWQgLUMg
cHJpbWFyeS5jdHggLXUga2V5LnB1YiAtciBrZXkucHJpdiAtbiBzZWFsaW5nLm5hbWUgLWMgc2Vh
bGluZy5jdHgKICB0cG0yX2V2aWN0Y29udHJvbCAtQyBvIC1jIHNlYWxpbmcuY3R4IDB4ODEwMDAw
MDAKClRoZW4gdG8gdW5zZWFsIHRoZSBrZXkgaW4gZ3J1YiwgYWRkIHRoaXMgdG8gZ3J1Yi5jZmc6
CgogIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9MHg4MTAwMDAw
MCAtLXBjcnM9NywxMQogIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3RlY3RvciB0cG0yCgpT
aWduZWQtb2ZmLWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvdHBtMi9t
b2R1bGUuYyB8IDI1ICsrKysrKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
MCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90
cG0yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL3RwbTIvbW9kdWxlLmMKaW5kZXggMWQ1ZmQ2ZWRhLi41
N2U2ZWRhNTYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90cG0yL21vZHVsZS5jCisrKyBiL2dydWIt
Y29yZS90cG0yL21vZHVsZS5jCkBAIC04NTcsMTIgKzg1NywyNyBAQCBzdGF0aWMgZ3J1Yl9lcnJf
dAogZ3J1Yl90cG0yX3Byb3RlY3Rvcl9udl9yZWNvdmVyIChjb25zdCBzdHJ1Y3QgZ3J1Yl90cG0y
X3Byb3RlY3Rvcl9jb250ZXh0ICpjdHgsCiAJCQkJZ3J1Yl91aW50OF90ICoqa2V5LCBncnViX3Np
emVfdCAqa2V5X3NpemUpCiB7Ci0gICh2b2lkKWN0eDsKLSAgKHZvaWQpa2V5OwotICAodm9pZClr
ZXlfc2l6ZTsKKyAgVFBNX0hBTkRMRSBzZWFsZWRfaGFuZGxlID0gY3R4LT5udjsKKyAgdHBtMmtl
eV9wb2xpY3lfdCBwb2xpY3lfc2VxID0gTlVMTDsKKyAgZ3J1Yl9lcnJfdCBlcnI7CisKKyAgLyog
Q3JlYXRlIGEgYmFzaWMgcG9saWN5IHNlcXVlbmNlIGJhc2VkIG9uIHRoZSBnaXZlbiBQQ1Igc2Vs
ZWN0aW9uICovCisgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3Jfc2ltcGxlX3BvbGljeV9zZXEg
KGN0eCwgJnBvbGljeV9zZXEpOworICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCisgICAgZ290
byBleGl0OworCisgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3JfdW5zZWFsIChwb2xpY3lfc2Vx
LCBzZWFsZWRfaGFuZGxlLCBrZXksIGtleV9zaXplKTsKKworICAvKiBQb3AgZXJyb3IgbWVzc2Fn
ZXMgb24gc3VjY2VzcyAqLworICBpZiAoZXJyID09IEdSVUJfRVJSX05PTkUpCisgICAgd2hpbGUg
KGdydWJfZXJyb3JfcG9wICgpKTsKKworZXhpdDoKKyAgVFBNMl9GbHVzaENvbnRleHQgKHNlYWxl
ZF9oYW5kbGUpOwogCi0gIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9OT1RfSU1QTEVNRU5U
RURfWUVULAotCQkgICAgIE5fKCJOViBJbmRleCBtb2RlIGlzIG5vdCBpbXBsZW1lbnRlZCB5ZXQi
KSk7CisgIGdydWJfdHBtMmtleV9mcmVlX3BvbGljeV9zZXEgKHBvbGljeV9zZXEpOworCisgIHJl
dHVybiBlcnI7CiB9CiAKIHN0YXRpYyBncnViX2Vycl90Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
