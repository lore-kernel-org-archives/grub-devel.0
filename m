Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5EEE1EE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:40:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6C-0006Hc-2z; Tue, 22 Aug 2023 17:39:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6A-0006HG-CR
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:38 -0400
Received: from mail-db5eur02on2126.outbound.protection.outlook.com
 ([40.107.249.126] helo=EUR02-DB5-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ67-0001Gq-7H
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:38 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=N7SzfVQoVQB9g54UcepzD6YurnS+QtCxAr04OJcTTT/mm7Y3HIxv8OvUPtXarO8H1OCx0lPQ9eSQTJ5b6wn2DW5TvVGFs0Y0t3wvsZsIxxmVHtma+BowBNW0B6O5eXHXR65k/BcpWLK81P7ho2jbB67lZ8H1L0vUQjN+k0M5hz9EtwxmJHjhGj9zbG0Kmb6EVMVj2sqHCafrI8IKnGGic7SGaFHwQ0mfjVKTH3Edxu4rScGkVzk7INgdDsdZ+0QGh/rtzjl9Ap1tSOup8t+Ep1rYn13eeyDv0PTnNB1xLmwph5y12f3Ny2q3eFKoeKrjLj/Qwp5cZ+vYmU/aHjogbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ADLNOghUdfzzUlhArJmyOLYJ+fQHu6/WgDe+BF5POOo=;
 b=kMZpSeZelBcbkNbHvScxwX75U3C1XsoQze6tUGw9XnKThGVfBwTfTZxUbyoY7M+AiiXbVSMouZnpvASr2LLLRxh5d6heaswiLcYlYBH9OYfdvIHd17X7xrppJMWMG5yExZxTt9NeCMBqf2YoGTSiydsC7rH4i3ikgQSZjH5a8K9kt2Q6KEi6FR0yaMF9SGE2MsuBtvnPw/s/VtcQsotksBeWGCcA7dMbbzNuegiluKUKIEsqvsZO+CU8+FuLENO2VcrZ6hBbglgUqs8KcrEtSuiza9ghx6CJoe/kDMMgLureUGoCWCFwyVSPAekmU9uzooU7PjUkIpZBlGcxcCEvpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ADLNOghUdfzzUlhArJmyOLYJ+fQHu6/WgDe+BF5POOo=;
 b=v0QR3nmKTH03shx8N14SXv/zNZLkTGxBn9V1GSWNFwrQSczn6W0D3dPIJx6euuY6WWNbOuNTIByNCFEMRXOt3xvyvi/GvJcnUiELtsH+TdvYVTXopj9fZjnl2tnhp6TwCcdbXQX1nb1J8DR53jOcPjlFHXkdTvXYvU5hSotlmyQ=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DB9PR10MB5526.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:309::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.24; Tue, 22 Aug
 2023 21:39:32 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:32 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 02/16] partmap/msdos: Add grub_mbr_partition_get_uuid()
Date: Tue, 22 Aug 2023 23:39:10 +0200
Message-Id: <20230822213924.183321-3-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|DB9PR10MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ebb1105-1aa8-4f1f-efcc-08dba3584555
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ypmqOb3isHZdegvmsgAzUgZOUesfE9ntlaTcy1wRcXQ8sgXO30b5QOasrUK6RhHGK8LGt2hPw5TAWz/dfdM1TscH8oM4y70ptHNNknFjxKk7BSL8oR0JBvPHokefH9uxdZgq6akjxxSMCDZYLwmH/peIEdgktkv1vC2jmMN6Gz/t/lULwc3+hNgLBmjPxFurgNLq6enyDz++Y5thXu2NBS9NAtdgsSXx+eGevspPBqsbtY/M4LoKJDp0MWRblZyVqXhD1Tx/ZbbIE14WhlaXsfXadDthAN0yQIquqjG5IC4WYpflnrpPUcT3l7wsOavj0wRSwdlWm2agt59QyftYpB2m8XyNBFqUmSZefIpQrRTiIGhpmH+mH30O4KSMX4tH51qoJZXWKlvyR3JevqdVnViZrkX35mkaIhF0VKKsRMduGwz69lk97gkjVTyy0beZE+4PwOAA0v1RLpOk+tMdl42tfnOgKQoplkenHf2lcFTJDB/pEQQo7dadTOLEGbgUvZ1TBAqs6jEDreCS6AW1xoKDOBTyynIUf/+uXUDc6DTz02weHU1HyeqlwDBE1n7m9CidUE0VyPOt1n3CXj3vD3Uww26OvA2oZ+HeoUiWYBLWPX6X6CGEYWvMGKfdVCKQ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(39830400003)(366004)(346002)(376002)(136003)(396003)(451199024)(186009)(1800799009)(2906002)(52116002)(38350700002)(38100700002)(6506007)(6486002)(83380400001)(5660300002)(44832011)(26005)(86362001)(8676002)(2616005)(8936002)(4326008)(316002)(66946007)(6512007)(6916009)(66556008)(66476007)(478600001)(6666004)(36756003)(1076003)(41300700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XEboBcgs5ba7ORf68om2tTOTATJ857wJ413P3rx38YRYCmWIMa72cc78fYHr?=
 =?us-ascii?Q?PZWpayVX30nnbXJ4Ej5Nc/Jak2tM/bauwZxmBzckTQE0TkkAv3TTfqhuXD9f?=
 =?us-ascii?Q?ZytH7R/mCA6CnZTW/cznd9zUeV1T3OVwo83dm/uruqs4hAP7EWq8t7h3KeYI?=
 =?us-ascii?Q?OMKAlTPZk1yBoWMB8sKhqOGIzol+qjXbF+x1ck8uJc1wP4JkFbZlr9pbr97z?=
 =?us-ascii?Q?h7eFSrH4Rm6oNQ6Aq8NVaxmAkUVh7YCfwuV986toqLn4wzn39PRT+cXqVRIv?=
 =?us-ascii?Q?7k8y5dvIajrg+XiwAkDYUqksOYwXDSqHd3Bf+pF+gx8l3L8vR2N6L/awwwJf?=
 =?us-ascii?Q?sTwcnqYgqQ3fSOGK09qDj9HRqZITfgB+a+hB1pkHZzHTj9F5fn9/RtKGxLsP?=
 =?us-ascii?Q?d54+hNPwOmXEn9As8z/kV7+yj3LZDAwGR8oPu2O4zAbYIQQ1DejzvwwDL55K?=
 =?us-ascii?Q?FbwBPukU7JFfmO7DFf5RFy3uA4oowiKsyPFDQFIIBAGyVnjE3R5UgEa6GnRv?=
 =?us-ascii?Q?1VZZkdC/LgIapbqfxMy9tHi8EQcYe0hnCHLKluC3TZ1e06n03O6n8Ne88udv?=
 =?us-ascii?Q?YJ0iTqPW1jaBEEavIxI57Na5CXj0wx+tNEcalwt6NDCJ1qJ+jT6YDDVWdb/X?=
 =?us-ascii?Q?ftQXA6/eY3Z34XQhPqJKyTWnJjEnaL6RTUSFcllZMQg1LBSrW+BiS6G7tV6y?=
 =?us-ascii?Q?zGWaCC0EYmuWsOCzlOpX7a1sBLKiHm1pAOpp4wGx6Tln6LOisdoqnJwvEzn3?=
 =?us-ascii?Q?9994x5ukky0JAtEu2Rn0PEO2/ek10h27TfWhsZIEDIeB4UXgvpZFrfssi36j?=
 =?us-ascii?Q?2OrcW4vVUfyFU1cqxakmPi86rK+Q8GyCDZg9pWq9rlMwSL5pBmnezRBVZCrV?=
 =?us-ascii?Q?KcX8n2UN2p4qoGk8yml/Bs2QbNnOoJq8WtZM9dtQI1gG2rXMyT0gQfU7ksyB?=
 =?us-ascii?Q?Nn4PitiEsNc/hmVc6CLn7nzcLwzTcQebsmI+vz0vPBxW6sldPkYHX0XvidH9?=
 =?us-ascii?Q?4yR7OKGMrr1KIPpuWLZtNk+CcW/ltRvdPCUUjeMP/90E8ixEPovrP/XpX5Xx?=
 =?us-ascii?Q?N1rPUqNxGE2c2XeYdh1Azqk2vVYaVISPyyeNRMgFUenV356tnyv6dfak8hMe?=
 =?us-ascii?Q?TIf26KK8Dz7D9u5gK7XclpXtccA/fn3XsbMjMyInw6CCpyqRQC9sBJaW+d7R?=
 =?us-ascii?Q?mgRZq54iHTRnfq+u4cbwFh+lY6a8t2RsqrOuEi6Q4Pv2V/mkPZKxCoiAz2RN?=
 =?us-ascii?Q?e1lxWLQuz8eHNzV63gv8CJbwSTLS9qVYaYU/48RnKaeyAYxfyl1kgC0vaH2y?=
 =?us-ascii?Q?6BJot8cME1AVRlt1lk27khakBLYVPxaIZYVZ5DAKbKTc11huE6jAJxenq7Tl?=
 =?us-ascii?Q?uNhJvtpPNWzF4JIl7Hfzkc5CYY3Fzp1aBCLbIP3UH0Mv/jHDYH7pFBBkodKK?=
 =?us-ascii?Q?CvLYSdk1hbs900Ff7FfsAGAhOyxg+QTxCaV3PWVZkAqYcoXECo9UgWymMa7p?=
 =?us-ascii?Q?cn4wEHZwgmoLW5uFLiUHPyena8iSZx3b/6hQoGFxXDvoPl0OzhqzO/khvDSE?=
 =?us-ascii?Q?ibBTK/l1/XGIC5w2EIbGgjKC/Q08H17AbjDUSuM3iIL37oYCEHqXt0GNxl5M?=
 =?us-ascii?Q?4w=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ebb1105-1aa8-4f1f-efcc-08dba3584555
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:31.9544 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lZmzTRhfiPLV45sDC83MGEwVn+VXu4cGRkskBH/+0TWiqIVRmGXrYS+ZB7JdSaBAA6IonUk5cTNXkBkvDCfCb9sIign0WFHYe72laSIBjCk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5526
Received-SPF: pass client-ip=40.107.249.126;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR02-DB5-obe.outbound.protection.outlook.com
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

VGhpcyBwYXRjaCBhZGRzIGEgZnVuY3Rpb24gdG8gcHJvdmlkZSBwYXJ0aXRpb24gUEFSVFVVSUQg
b24gTUJSCmZvcm1hdHRlZCBkaXNrcyBieSBleHRyYWN0aW5nIDMyLWJpdCBkaXNrIHNpZ25hdHVy
ZSBjb2RlIGZyb20gTUJSCmF0IG9mZnNldCAweDAxQjggYW5kIGFkZGluZyBwYXJ0aXRpb24gbnVt
YmVyIHRvIGl0LCBzaW1pbGFybHkgdG8KJ2Jsa2lkJyBvdXRwdXQuCgpTaWduZWQtb2ZmLWJ5OiBW
aXRhbHkgS3V6bWljaGV2IDx2aXRhbHkua3V6bWljaGV2QHJ0c29mdC5kZT4KLS0tCiBncnViLWNv
cmUvcGFydG1hcC9tc2Rvcy5jICAgICAgfCAzMiArKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKwogaW5jbHVkZS9ncnViL21zZG9zX3BhcnRpdGlvbi5oIHwgIDMgKysrCiAyIGZpbGVzIGNo
YW5nZWQsIDM1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvcGFydG1hcC9t
c2Rvcy5jIGIvZ3J1Yi1jb3JlL3BhcnRtYXAvbXNkb3MuYwppbmRleCBjODViYjc0YmUuLjRhZDll
YTc0ZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3BhcnRtYXAvbXNkb3MuYworKysgYi9ncnViLWNv
cmUvcGFydG1hcC9tc2Rvcy5jCkBAIC0yNCwxMiArMjQsNDQgQEAKICNpbmNsdWRlIDxncnViL21p
c2MuaD4KICNpbmNsdWRlIDxncnViL2RsLmg+CiAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+CisjaW5j
bHVkZSA8Z3J1Yi9pMzg2L3BjL2Jvb3QuaD4KIAogR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIp
OwogCiBzdGF0aWMgc3RydWN0IGdydWJfcGFydGl0aW9uX21hcCBncnViX21zZG9zX3BhcnRpdGlv
bl9tYXA7CiAMCiAKK2NoYXIgKgorZ3J1Yl9tYnJfcGFydGl0aW9uX2dldF91dWlkIChncnViX2Rl
dmljZV90IGRldikKK3sKKyAgZ3J1Yl9kaXNrX3QgZGlzazsKKyAgZ3J1Yl9wYXJ0aXRpb25fdCBw
dDsKKyAgZ3J1Yl91aW50MzJfdCBkaXNrX3V1aWQ7CisgIGNoYXIgKnBhcnRfdXVpZCA9IE5VTEw7
CisKKyAgaWYgKGRldiAmJiBkZXYtPmRpc2sgJiYgZGV2LT5kaXNrLT5wYXJ0aXRpb24gJiYgZGV2
LT5kaXNrLT5wYXJ0aXRpb24tPnBhcnRtYXApCisgICAgeworICAgICAgcHQgPSBkZXYtPmRpc2st
PnBhcnRpdGlvbjsKKyAgICAgIGlmIChncnViX3N0cmNtcCAocHQtPnBhcnRtYXAtPm5hbWUsICJt
c2RvcyIpID09IDApCisJeworCSAgZGlzayA9IGdydWJfZGlza19vcGVuIChkZXYtPmRpc2stPm5h
bWUpOworCSAgaWYgKGRpc2sgJiYgZ3J1Yl9kaXNrX3JlYWQgKGRpc2ssIDAsCisJCQkJICAgICAg
R1JVQl9CT09UX01BQ0hJTkVfV0lORE9XU19OVF9NQUdJQywKKwkJCQkgICAgICBzaXplb2YgKGRp
c2tfdXVpZCksICZkaXNrX3V1aWQpID09IDApCisJICAgIHBhcnRfdXVpZCA9IGdydWJfeGFzcHJp
bnRmICgiJTA4eC0lMDJ4IiwKKwkJCQkJZ3J1Yl9sZV90b19jcHUzMiAoZGlza191dWlkKSwKKwkJ
CQkJcHQtPm51bWJlciArIDEpOworCSAgaWYgKCFwYXJ0X3V1aWQpCisJICAgIGdydWJfZXJyb3Jf
cHVzaCAoKTsKKwkgIGdydWJfZGlza19jbG9zZSAoZGlzayk7CisJICBpZiAoIXBhcnRfdXVpZCkK
KwkgICAgZ3J1Yl9lcnJvcl9wb3AgKCk7CisJfQorICAgIH0KKworICByZXR1cm4gcGFydF91dWlk
OworfQorCiAjaWZkZWYgR1JVQl9VVElMCiAjaW5jbHVkZSA8Z3J1Yi9lbXUvbWlzYy5oPgogCmRp
ZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvbXNkb3NfcGFydGl0aW9uLmggYi9pbmNsdWRlL2dydWIv
bXNkb3NfcGFydGl0aW9uLmgKaW5kZXggZmRjMjkwNGQzLi5mZjc2MDA5MTUgMTAwNjQ0Ci0tLSBh
L2luY2x1ZGUvZ3J1Yi9tc2Rvc19wYXJ0aXRpb24uaAorKysgYi9pbmNsdWRlL2dydWIvbXNkb3Nf
cGFydGl0aW9uLmgKQEAgLTEyNCw0ICsxMjQsNyBAQCBncnViX3BhcnRpdGlvbl9tc2Rvc19pdGVy
YXRlIChncnViX2Rpc2tfdCBkaXNrLAogCQkJICAgICAgZ3J1Yl9wYXJ0aXRpb25faXRlcmF0ZV9o
b29rX3QgaG9vaywKIAkJCSAgICAgIHZvaWQgKmhvb2tfZGF0YSk7CiAKK2NoYXIgKgorZ3J1Yl9t
YnJfcGFydGl0aW9uX2dldF91dWlkIChncnViX2RldmljZV90IGRldik7CisKICNlbmRpZiAvKiAh
IEdSVUJfUENfUEFSVElUSU9OX0hFQURFUiAqLwotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
