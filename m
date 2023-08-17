Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2972CC2FC04
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 03:14:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWTSJ-0007qY-5O; Wed, 16 Aug 2023 23:13:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTSH-0007oJ-Qa
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:13:49 -0400
Received: from mail-he1eur01on2077.outbound.protection.outlook.com
 ([40.107.13.77] helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTSF-0006tP-NQ
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:13:49 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=DI2ZHNGJ9HZnFshTWBXBn3mUfbdbnVNRUNbgg9zco8TJDDOVJeUtyX1SkbD/phLQkPxwIvXxS2Hywvhcs7Nm6t8vkYJwugnHJDCCHLXGQb4wascl0FS4MxZNOnjVd2HfLOEddULw2adX63vx2nOoxEHvU6ekPTIbYOwgBSkQ968bbcuJvYGAZg2yq/RWbmn3j1Lv0nyjjKCZSxQdxdT4ZRN6Ns71auPXWK5TPpuN2IVeMwEhouTTeAx4OZzFq3peA0auKpFkVNtvYls6stOlSh3MS7w6yBqN3UOsjFChMvigs2AYBHrKOSQha8FyZkZ/wDJkZMT/h1og7INamM35cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JGDFWWlfxxkjpzqNGXX94drZX9NKLuBzqXs6Jn/9dus=;
 b=neUH9GCm8q7ONYv7B+13oshImZ5UeFRVkp+RHYfmPB3JXPxkOls52RrT1G+AcqIUIo23Veo5C6HNhN/lreud8E+Yx1IEWgk4/aPc+ZuLJDc3lfe8FlfOC8LkFjIu7ykaqPbMdGPm95KyjfNfrmTuZHkHnKr05rAxxTacK0SX5rkM23dkT0jqvhK3aaQbGB9vaTZz4VpQn62z9Y/ieJsFgrVySrx8gmA8DkBeG6eQWnrcxJ/tMRMh0TfL8y6S0IcMVeAWPPmROLcZMy3DNie3Go30wSqiqZufzvOYw9IKBFOoWeWyT/a9Vt0N1efSegRQ8I2PkCpLp/509NYYvtPmcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JGDFWWlfxxkjpzqNGXX94drZX9NKLuBzqXs6Jn/9dus=;
 b=oL7jMASYtwtKEs59Pgysu1DaKbjHRqhb32bpPtjVv0oXHz8udZuVcPPPVVEpaRSzwiJUk3Z5drmNVCGXilbHf1/di7ITDEFtQAg3QQHdyost+HOEpna6wxN/lsYY54a9KL/5/UxSpCNImimNoXDi6eRH8cgKebsWBnavqE56Ttu6zjpx71BDGqftxPqz67p8V7Y++ajn/loAXYpk206A4YfoenRLZEmIGwBOLKOn5NM3zbT80WIYE9N1SZMO6uwJB1eIDzAcRE2S0oXjblmwYkQwrLCythaXzLJDZgCjhcRXQMJ0dxJwwcXzH2gvQQp2Wgb4moXzBvHmjiRB3fz/yQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PAXPR04MB9074.eurprd04.prod.outlook.com (2603:10a6:102:227::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6678.31; Thu, 17 Aug
 2023 03:13:26 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6678.031; Thu, 17 Aug 2023
 03:13:26 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 19/20] cryptodisk: wipe out the cached keys from protectors
Date: Thu, 17 Aug 2023 11:10:09 +0800
Message-Id: <20230817031010.5299-20-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230817031010.5299-1-glin@suse.com>
References: <20230817031010.5299-1-glin@suse.com>
X-ClientProxiedBy: TYAPR01CA0131.jpnprd01.prod.outlook.com
 (2603:1096:404:2d::23) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PAXPR04MB9074:EE_
X-MS-Office365-Filtering-Correlation-Id: 1969b2b4-ad20-4e9a-81bb-08db9ecfec53
X-LD-Processed: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba,ExtFwd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: GOulTksx6aRXUyeYzHH7EyhlNQKbSCMe0HYom3UaUQTgP4rHcSESfBXIa2NQ4BikM0y2CUr081mtjX5U09B839MFOY2R6MTs5dPMCEiUewiujtb2bOpK7CiF2+nUQN+S4RuKcgQ0NpScs9Ykj/IE46bR/dfG5m+DGgL2S+/ZOT54tecb2ykQcqb/xgxgZXaXnZSgF74anqeldG/MKJCniWcW5sx9Kyx0BH5v4Wd4gm+2s++sess1Zobjs37qgrSCwZ4UG23kJhIwI91eVC/2je5hPFdS02r+TWMHYSrwwrzGnBdLQ7OK0jxauTUn3+KsycQ/QXpjaF2v6dASvk1vmsUTYOE+9nPl98CiDVbYD/rpBcH00JSHxJQlG6SJaJPTqwXkoeUxfLFDAuWxpA1xmPBMfUfN1bE7+jEqD6t2nlv2Fk2I1XDvVIS4pUbdJ/0YXKC9K0P9Cop0EE1qD7ZioetbOSud6H/TmTX076zVN0IhuTMreIqlGgVstNgZWVYzH5sACNxG26pgcpjm2E+/bDpQSYT/gRvXcASpt/ue2Hh2ECNJUL/88GhkHvJlbRL7
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39860400002)(136003)(366004)(346002)(396003)(376002)(186009)(451199024)(1800799009)(54906003)(66476007)(66946007)(66556008)(5660300002)(2616005)(1076003)(41300700001)(478600001)(6916009)(2906002)(316002)(7416002)(8936002)(8676002)(4326008)(6512007)(6666004)(6486002)(6506007)(36756003)(107886003)(83380400001)(38100700002)(86362001)(26005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ISnCSUbDfu98mRv1OMTJP0nVxVClhnbZunK/n0GLl5gS+NWLxt3Ni0Po1WHq?=
 =?us-ascii?Q?QLarxLtIGiykxOpb19WP55E/vlZmG0xHinKNJtLJ3uE7s5FR1mQDGou3TAzu?=
 =?us-ascii?Q?EtudNqKRw+n7yzQMmUJ+eyL6z9h02CcrIYMP6DSaJmDKw86eyotgYTO7s/yF?=
 =?us-ascii?Q?2RGVnMNw+pXC1asI3G0NF+H46pK94ptoHKQ8ZrY3h70T/5ATt6CUM8pvuMX0?=
 =?us-ascii?Q?Q2BhE+kUJQmV1gyaR9DQ0/pEQAh5OKuaiGsx0bes5XFfXS4ctUXJOudKvMKZ?=
 =?us-ascii?Q?0Kd4sdA4uoT5PDUuB39izfBaZheI9983FKB4SaCV0jZ/lFSbG6+dgWZ/BdAw?=
 =?us-ascii?Q?+O41rsNziIkI+U1BkCYZB4mATtsHJFfVqyc/ceUyMYE1GsORZjRC/WvBG9iE?=
 =?us-ascii?Q?6ecgQY+7stojxiKs3PJSlbXvxekp2Qmbx20czSx0CiywSuVtmfZQ3G2t3QCZ?=
 =?us-ascii?Q?DlljOE+S3vJpMF4Fydkluce2fI4f4vBUVemUNU00W00kmVu7Q7mccAjjX2Pr?=
 =?us-ascii?Q?tFj54x5yesZkg8/tV8B++b1//C38d+ENNBr7MDtf42W9my58p/l0OOPiqrP7?=
 =?us-ascii?Q?LeKBoAyAyWNojR3MekS7Tp2+Ey6y2qDWag57YbOlCaGX2tsaue/2Qk4Iz9M/?=
 =?us-ascii?Q?CuFrZaARFlqTHmzBm32RBHpt4YvEUsHUYhFLoLneWfOqaGkTRMAqkMfDK/gF?=
 =?us-ascii?Q?i2t7psG/7GdCCXIMhYJ/kp2Le0FnAZLEEuKQdX0kAsSbJuidhQlLznbXS1/B?=
 =?us-ascii?Q?M5qd/+KFHtvSIfWGxD5/PzxRUut2+uVLsxw99IwCtzIDQ1rDrTo8xI4+MJUZ?=
 =?us-ascii?Q?fo0Lcs931DKY3XLQPJO8Im+MzTw4chVIu6c43nJJul87PtBxugF6A/kxK2M0?=
 =?us-ascii?Q?ui82Gd5qYTko9BtKe2twIEip2tmU6txV8A9qt3KvYZNTgPFcdz8HfN+sHOjV?=
 =?us-ascii?Q?fXESeFb8M//4mMg5AzAKqyycp46oMDfBktYM0+oJeaoh/W6qVKXG8YZGUBTo?=
 =?us-ascii?Q?UrdZ0PsfFI+hH6oXq9poRMKBQ2WUOJ9PiA9CFV6hvwm+b0KGfFsINcIX9yE8?=
 =?us-ascii?Q?pXY1p66eHotmd4OTyEm91xjCK8VvkXZ0f8jtzhdfP62gXFjyykdShNk2ttWO?=
 =?us-ascii?Q?f96xDzgHGAg4jbrd5WaIFOGVNjV3+/0LJDYDM1BQ4ash9swA5fy8+DBTVicu?=
 =?us-ascii?Q?jYq3XCwPuOkxYQE3lic84IJIDJO9Q9aRlxhpfjyI4HEtNxqYRKvpMoRV2tPu?=
 =?us-ascii?Q?OzEQDg6rkARBMr6me8lA8JJiVCY8T82miVioL7HfEjUeq2dISb6h9czfVtRQ?=
 =?us-ascii?Q?6XJIsoTJNAtkPCqd6DC15vTfQk+Jyce80y34XRq+y+2SkBYeoMsN+fsTInCB?=
 =?us-ascii?Q?mMO93Nz6M9LNkC1DbaxPXVaxd5LYYCVjUpYgjSyyBWjoC9p1mSLole2V/AFL?=
 =?us-ascii?Q?38mxJ0nMEf3Gsqf6nKUuIyXSwuQok0a1YoslyRbmR2DbvBOb9bOGXaaKTEDo?=
 =?us-ascii?Q?ZQOdehsMvT/hpOmUNFn0+cDzrnGeq5bWpnJFYDL4roygy+FQdbsGdSvJeB+I?=
 =?us-ascii?Q?N6LjIVfAZMh8gd4+ruhqFOmq2r7mdKfTt044VNj6?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1969b2b4-ad20-4e9a-81bb-08db9ecfec53
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Aug 2023 03:13:26.4364 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hGrgarQAMBlNqVPh+Xb4lUnqrxs0M+hiQaalOXDtVxSiDfFCmv3utF246Lyt7Zab
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9074
Received-SPF: pass client-ip=40.107.13.77; envelope-from=GLin@suse.com;
 helo=EUR01-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
eXB0b2Rpc2suYwppbmRleCBjZjM3YTA5MzQuLmY0MjQzN2Y0ZSAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2Rpc2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpA
QCAtMTM0OCw3ICsxMzQ4LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0
cnVjdCBncnViX2NyeXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3Ig
KGkgPSAwOyBjYXJncy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3Mt
PmtleV9jYWNoZVtpXS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ld
LmtleSkKKwlncnViX21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5r
ZXlfY2FjaGVbaV0ua2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVb
aV0ua2V5KTsKKyAgICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0g
CjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
