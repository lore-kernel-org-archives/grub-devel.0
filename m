Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 36BA7E75433
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 08:42:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnayR-0005ka-2J; Tue, 03 Oct 2023 04:41:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnayP-0005WK-5P
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:41:45 -0400
Received: from mail-vi1eur04on2079.outbound.protection.outlook.com
 ([40.107.8.79] helo=EUR04-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qnayM-00039n-FS
 for grub-devel@gnu.org; Tue, 03 Oct 2023 04:41:43 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Z5hVvW0VDLoxDxchSkrfEoBAFCP//UYtCKNjwJKBj751yZbS1BAHWuwh2pZWcUEbzxibhr8eL6R969SDGIT/54EnhES7pr3NxqdzKZciJ37KMqjcErqbtKtGSy99bE/tgxHNx9yJ7MLsM+ekBLOMFFoEvFVA7n6mJ2cpCiNvygKGIn6qHGIzbV9jzS0oJpUG4zSU2+wCT8HYex2qhM/fkEWdqBmP4HZkEdaNJ6tRsgSQLAfYvRGpecxgP6mH/TsRrrCqQpaepeoI2uO8g1AGlZo9Cm4Wd3KO8YYibgCi8MHbEmFO+20lZJ2t1B0rMqdEl4GY/o8xed5kjILFpqUpwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P014tAEcHvY3uzLoM5Gw2fWOgeG2LGzbd5TCKbumFxk=;
 b=ZxBCpZ7Z5k7oSEowRrD2bPd9Qi1ItC61cvuWS8+f5jyDmGX5J62fR6fW59nOU3r0Ukev7RgbglPR9Dh3OvnZU6GcFHyyFJurw/sVz7684SnpKc8nC70ITfS9QKGJANkFKrGTH3H07fcSXqwxoI6felq5lKvTGUaJNI5HP8DoD5B84/npn5htK7No3hpM7fbV0AKgsfEod1Z4A1EzyvwIoXak8/DpIac7cOZrgKFf/dJmAhRSR6zfdwFWRaD4yxFc1f57+2GYBjDSowiOtwJmn1tz9XtYjM8ybUtMJ3p1/pCxsmyAeChN/F8OSS/mri0ZsslcZShEcZKF1ZiPUbIn1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P014tAEcHvY3uzLoM5Gw2fWOgeG2LGzbd5TCKbumFxk=;
 b=AKuK4ZyLyt57HYJM6DeVZUrhDYhu++4M7QhHgvWwJS9IxdnEt7HWs1JcwJylvoMt1Psp2KPqvTYWsK8PHfkzDOddNVfJKVAZPJfHzMS7zKsz4lEDMSC+CvtubNZpWWL4sFXPggWXTTDFiBWpQWlwk2UIRho66/Imn9/4QeVARQAh6JuULnNEV8LFTidzjO6dMut7XJl/Cs4/OP0OgywVuH0GBDtU1WrTRlb6SbsSbtOQsCTZfjJ1p49fQAAv7WqZXCJC9o4/8vf6bujLX69T6xGb+pldedzs1pzcV93gmt8yjePwbXUOIhUBjGPhtJTo3WVnA/hXKQdfuIabBOq7QA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AM9PR04MB8196.eurprd04.prod.outlook.com (2603:10a6:20b:3e9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.28; Tue, 3 Oct
 2023 08:41:39 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6838.016; Tue, 3 Oct 2023
 08:41:39 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 19/20] cryptodisk: wipe out the cached keys from protectors
Date: Tue,  3 Oct 2023 16:38:50 +0800
Message-Id: <20231003083851.30111-20-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20231003083851.30111-1-glin@suse.com>
References: <20231003083851.30111-1-glin@suse.com>
X-ClientProxiedBy: PUZP153CA0016.APCP153.PROD.OUTLOOK.COM
 (2603:1096:301:c2::18) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AM9PR04MB8196:EE_
X-MS-Office365-Filtering-Correlation-Id: e087c4dc-416c-4d7f-b8b4-08dbc3ec8fba
X-LD-Processed: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba,ExtFwd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: QPsQrGFFJsD+iz2C7BqSXodTfVbZqb76PZ7hB08tQlQicIehisNZE69L3vxEURZQAZKcqJjkjIzks/3R/dLD71QCK0gIjvTZjtFoPON4FQ62EOt9FyamOo+pxjzpouKAJ96Ca+QEpElp3qGFHbihYxT3ObcJWHm4QgCPiBYuAgK0UKXbmN00Kfil8yxRFIGDr9Iu2FETR5r0UFrtDEry2VVSntCJAAa6JNT/7k7xPq0S4iAJpeM5UeBjWop5UsKqmI9nCKWz75tPiKjPcOQBO+LaPGZ+zxbkUbrBjmu9ov2ASm4WxCbsM400sic0VWlrlBYZ6NamJJFAvc00n5H7lAXqfkg1tSiSW64J7eepwBO38QCemKYq+NgrrQWQIMsSu3jrtU0UyTL4tQkJTNESqbbyaJ3F6R7eqDlAd557TSEhziEVhI+1XvvcW63f5T/UBNF2TkjpLRz9IsKRjxQv/mukBnJ/kN3iu+jU+v9K1ooF5FSUUBzwBmNiq+41gP/XBjh/2R0cOTC+m+Z/DXNqd23eHu8elRvcsPWsSG+FxDXmmq3jFcVV3CMcP/PUZ+3q
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(396003)(136003)(346002)(376002)(39860400002)(230922051799003)(451199024)(186009)(1800799009)(64100799003)(2906002)(38100700002)(5660300002)(4326008)(7416002)(86362001)(36756003)(6486002)(26005)(478600001)(6512007)(83380400001)(6666004)(6506007)(107886003)(1076003)(2616005)(66476007)(66556008)(54906003)(6916009)(316002)(41300700001)(8936002)(66946007)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wO0jvAiHJupFfsOjJfy829FCHN7H5fNb5LB5kTFKyyiqZRsqBfsGFsg4vvp7?=
 =?us-ascii?Q?/OByakB3+CE5jomyMDNmtQetTmpi8dfydDcQnQmY1Aw4LAn7LWXvyYBzzz+9?=
 =?us-ascii?Q?KcVuqGPM9e2eaIE75a3xjU8uighkbQEKyX9Ugl3LRAKbPR6RQXKFd6EDNfnj?=
 =?us-ascii?Q?aQ+C+BgBcXcyoEwiv0RD/tTyQpVHnXKgPe1U1XPBd9mntGEszO2xncgzBSoQ?=
 =?us-ascii?Q?JO8YcFUoTUXn+32fyq0G2TShBhKRox0M+5xrl6QDkl3iEymzfYd3MhI/HqNu?=
 =?us-ascii?Q?5DxFgcuwt8eH3iY1A/2oy9za3Gj6nKQJ2ZP+bu1CLW4bwIj2Y7lIVJOr0raU?=
 =?us-ascii?Q?LWPuM5bqDQglebaNejXsSe44lT7sdw5NJ3XqZVAuEgCvEfM6ab3XCzhhZBzi?=
 =?us-ascii?Q?SbfUBt5AoKW7O9HrqLFHBqASi4ZN9SRVS5hvS5TJnXW2GkTuXWwMbwt95iof?=
 =?us-ascii?Q?yUb+KA2MWyAmIf78EQasGb3B5FfmsmM0oER41pJJD/Zip0OLoNKtzLX0F/08?=
 =?us-ascii?Q?n2eqv7PNQsVO8Chc7e4is7aTs6gc/Aq/v36bt2QmaGHMSrawSXP/tgmYVTvY?=
 =?us-ascii?Q?katCZgiqVkuKUnqCDhKhx0W4tUk6Ok0o1t2zMnrJHKWiP0Y3qMN0EsBvmFvv?=
 =?us-ascii?Q?PWVLd9/bhQuvsvprSj+/ijunY1qm5pv1SdG0kGGoSvdA50jC/g690IjQLn0l?=
 =?us-ascii?Q?EBswyABJzUN2Ffun0TnNu1b8FEYVnJBVBvCZgbiDurwICIcypfnCS+95teWt?=
 =?us-ascii?Q?kdSXiLElppRhHa+0/QuyJh5ci1ViWCcf4LFs8AZShWOTMLKwpzQREYr0sjmK?=
 =?us-ascii?Q?3tYBe9lKzHXarrVofdiEfsW9KFjGsw15U6AafdsZj1QHr08LKtnsokbSl67D?=
 =?us-ascii?Q?aZWzAsZIGPvWgivMwBDS5zesXbzSA4nwE8SOYl4XB+MUaYRcYrOHZ9RuXh2g?=
 =?us-ascii?Q?RsS8FmwqxXZK+pT9EdGlax3BGj3ZmmkuWwWfZWR4EpF3cU/pN8LSGzqhjck3?=
 =?us-ascii?Q?U9eGJEyBKQeAMaOBgeBnTXWr+L6F7M0IvaxGZUoFyesMB/g0qs1bVJ0nSrl/?=
 =?us-ascii?Q?nzUptP9qJRgu/+FlrZAlS5K6I3Ln4hrnjRkSXEBFu2wlqXK86CGilxbXmL/U?=
 =?us-ascii?Q?5QxI56PqyiDV9RkyX9iWs/eR0EfhHr766GUBNEFvdd/Zw/41k70PPeaOgSEr?=
 =?us-ascii?Q?ScCaMABRBbMarnfi0E1JJvFvnNjh+AvXh+cl/fYje9/3toa4W80kWNj+8Im1?=
 =?us-ascii?Q?a1E+HnG77VyrZgkZhda+TiUphOs+gYdOAeRjOaEsPepqEYH4+C1j54rQMvmJ?=
 =?us-ascii?Q?lPhWnnP6LrnlagZRxAVUEUqXcIwJFMH6jpGYOjUwRUqawTzQi7Xst/S69mh0?=
 =?us-ascii?Q?4JMHEumQSXlKE4EtyE2s34JQbRGWBelpPzwjhqqH2UbuZ9jzhUEoaMfg529C?=
 =?us-ascii?Q?4OrT23SKE1TWCvTxUGHHm5GhGkxZIRGQVU/n9aGefNorvrQ9QCs2ztZaiM1a?=
 =?us-ascii?Q?wKFuyBfsQvM4kBeB0jJn+NTsHthATdA5WuAGwvrERsTiUGlZQquJdIQ8cVjm?=
 =?us-ascii?Q?r7kAixVtkqwuAwuH0M0=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e087c4dc-416c-4d7f-b8b4-08dbc3ec8fba
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 08:41:39.4954 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ntcSBTjYvalBb2lbOP3xXyfqlTu9In1OlojhuJFyCAdJVpmuHsh5FJ6/RQp3m5J9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8196
Received-SPF: pass client-ip=40.107.8.79; envelope-from=GLin@suse.com;
 helo=EUR04-VI1-obe.outbound.protection.outlook.com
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
 mchang@suse.com, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIGdydWIyIHRvIG1vdW50IHRoZSBmYWtlIHJvb3QuIEV2ZW4gdGhv
dWdoIHRoZSBrZXkgZnJvbSB0aGUga2V5CnByb3RlY3RvciBmYWlscyB0byB1bmxvY2sgdGhlIGZh
a2Ugcm9vdCwgaXQncyBub3Qgd2lwZWQgb3V0IGNsZWFubHkgc28KdGhlIGF0dGFja2VyIGNvdWxk
IGR1bXAgdGhlIG1lbW9yeSB0byByZXRyaWV2ZSB0aGUgc2VjcmV0IGtleS4gVG8gZGVmZW5kCnN1
Y2ggYXR0YWNrLCB3aXBlIG91dCB0aGUgY2FjaGVkIGtleSB3aGVuIHdlIGRvbid0IG5lZWQgaXQu
CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KQ2M6IEZhYmlhbiBWb2d0
IDxmdm9ndEBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA2ICsr
KysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2Ny
eXB0b2Rpc2suYwppbmRleCA2NGZhMDc4NDIuLjg0NGVkYTQ2NiAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2Rpc2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpA
QCAtMTM0OSw3ICsxMzQ5LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0
cnVjdCBncnViX2NyeXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3Ig
KGkgPSAwOyBjYXJncy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3Mt
PmtleV9jYWNoZVtpXS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ld
LmtleSkKKwlncnViX21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5r
ZXlfY2FjaGVbaV0ua2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVb
aV0ua2V5KTsKKyAgICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0g
CjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
