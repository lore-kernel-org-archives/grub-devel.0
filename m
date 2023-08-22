Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 08582EE49AE
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:40:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZ6I-0006K8-Ub; Tue, 22 Aug 2023 17:39:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6H-0006Jb-Sl
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:45 -0400
Received: from mail-db3eur04on2121.outbound.protection.outlook.com
 ([40.107.6.121] helo=EUR04-DB3-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qYZ6E-0001HU-0C
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:39:45 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=eLhjfAZoDfUQj9a3vg+WahHiKwbaP7E3i22WYH5hp9C30C/O1cUETdDPtlqhsjWhbNDQrSM+uWIPFN3MegSqdBLBEQ95XMYTzQdEEJ/xQAfgGGmkjGqp9l+CglCklL68U7iV8Z9HeAgbuhounZJMz5YUKT+1EDq2+4nUWPxwesj8vdvm2tLl8juLLM6W3/tXMqgbH9AdIUVjheDmosYxJHN8h+QSKW60pyeMlIG4N9LUHL9FlqxNTTl8vMaxQSo0xPpGYa/xWXgvH966OShDWg8+b7LR/CPe1taD43iS20G2DNE3fzWuGHZIdJbhG0d+JwT0ECcrdhg+GraoL6ryMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5uYvy5SCLqEhDslXpHnkHGG5V8xzETDZSqMD2AT0wZ4=;
 b=HYq27PIsEUPGIwycsC/1pDp3qeZl56+aSLXOoScIFu2wxbNr36F7/Yo2a6OkjhLECWhHKf/yE9dnDRVRUO8XLJZRismalYJx9iF5Al04xHXb2zOB+R6MWXblv0/H1Ob6tHQowRSNfJzCFbUWrLZC8q0q3gyBXVJhYr46GHNKiqR5dFmkJrGDLOVr39EFQY2cNTLA72q0v7WvCiMfN/D+u5vCWX1xNdPQ0xMqOnL0fNAvvBPVw2RyISOzciqcGWqCv8VRrRPFDk/32RhLwx3VdMZOerbmgR3uoExfZQ3jCXeo68dadey+bgepowkK77pF8QTTfGnGFCp1pAlF9HdKLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5uYvy5SCLqEhDslXpHnkHGG5V8xzETDZSqMD2AT0wZ4=;
 b=S4V0gMGrrwu2WSimIydeEaxg1Vun8Uih//SV9BCWERX8mahoSKLTqH0qXdwhOrR+B6q3RbCSiEFEMKCCSSWz1Q6hXOL9gVQJocGbqNDPYa2LeE5oYCx79vMXNvW0FOMMKUxb80E1K5klK64hxyD+/c55e4OwVbJE5MxQedsmbPk=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by PAXPR10MB5184.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:287::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.20; Tue, 22 Aug
 2023 21:39:36 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.022; Tue, 22 Aug 2023
 21:39:36 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	development@efficientek.com
Subject: [PATCH v5 12/16] docs/grub.texi: Update documentation for 'probe' and
 'search' commands
Date: Tue, 22 Aug 2023 23:39:20 +0200
Message-Id: <20230822213924.183321-13-vitaly.kuzmichev@rtsoft.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
X-ClientProxiedBy: VI1PR0202CA0022.eurprd02.prod.outlook.com
 (2603:10a6:803:14::35) To DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB8PR10MB3308:EE_|PAXPR10MB5184:EE_
X-MS-Office365-Filtering-Correlation-Id: 889d3854-307c-489d-cb05-08dba35847d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 5c3t8rX/u7ojQvNuqfdi3G5mkEPVrvsQWmOPBCnVwn1poWp9EsAgxudl1jRB41MZ0ht4OZf+TZkAtm3vAgNZTnWj1Jj6bFfeiqDU0MV9rMJBzGUX60bPYj27k3ScAcfac81CrKYq1lrFsbkb99J4RZAKy8znp3xw25D7CMPNNEoYSrv6J9SKBuPpZoknM6JDjO6/Fm9YqcEdLoQIJHqdSXaGJXqic4/RchRUy/zISdy/FpvR6IVbDEtlXY/q0ewSSSYx/txmitCqWplsSNkLR78OWyYhyaqZMNhDo+GkxDjDXTDB4Xzni/WjIl8sWZHfDrLc62CKhAeDJlxMj86t96EG81kzHAJs+t7ZgcdgO0SGe4ArqtRA9C4phLCGPJdgchNDcAbCJTzp2474UXpR9eBaMZY9c5qOu4gZRQZxIs1pYEne8eZYIQ0+xUg3Abyz578a9ErXhaQcm3IwpzUxI3rWcyw0GOrjOziPdZLAnFS2WkeAs5yWFHCTLMOxRWacwIMoNcMFVnWtmrAAlJXttAAGFY+oQ42gmtCzk2j3ByiV4nLeCPbiA7CcUtmB7IuO20qYSADbhnwt55zymy9F41ZF4iSnFw08h0OzU2TEbYDwszFQmizZzgV7JFfA8gXi
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(346002)(39830400003)(366004)(376002)(396003)(1800799009)(186009)(451199024)(6666004)(38350700002)(6486002)(6506007)(38100700002)(6512007)(52116002)(83380400001)(1076003)(36756003)(26005)(2616005)(15650500001)(66556008)(66946007)(2906002)(6916009)(316002)(66476007)(5660300002)(41300700001)(86362001)(44832011)(478600001)(8676002)(4326008)(8936002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kBeFSsjM5m3+toyyiJV5+qdQlQl6Q63PmSHjlr4zsbHPpe8PYYgsJUkPoJzk?=
 =?us-ascii?Q?JkqpC0Osj/oDOUOOQ08SXWCdIvVZQly+ym/eUcXp7TMg6gDBN7gxRJ4XstS0?=
 =?us-ascii?Q?+2lE2wy3ULPdLdYYW4L1L1sGx7AahVteH49fJAJ4R426huieYPV19AS71NcY?=
 =?us-ascii?Q?2nvQR4byDhunRCdR5loI95Q6V5zMkX6/CxLwwqO/Eqoe8dLaaoq1dub2CJi6?=
 =?us-ascii?Q?LLLzrZmGV2RlsyV0gGHWClia5TdT9vDIu/b4xbTeSyQQFJjmgQVtUkJPH5gR?=
 =?us-ascii?Q?ihifbLpC9FZy+I5xWA6cpsQVQxA9Avo5TrYYwqvUEWi6gDFdpQ0lSOq/N1Mi?=
 =?us-ascii?Q?xmhN6tiy4eNf7dSzMCTEfvT1Qkx+oeapRN9Wq36oUCg+5W/ggryJUrcauB2V?=
 =?us-ascii?Q?RpjBB5Fte0u7J/gsL/tj6zL0u5nwGgL/i2Pof+KdfawxiZjABDz3VcMHIoSZ?=
 =?us-ascii?Q?fcrlBykY1LJzfrCUyBJt3+8DeOjaNGEDRhUDH34ndoZgxwM0JlMRY/R0WTsm?=
 =?us-ascii?Q?pOi2p3vqctovgIKcoO5r9x2X49eWoJztgniCp8jmk3eiXnzAdWjBybW8srAe?=
 =?us-ascii?Q?krbP0+SMPbpe5LBDL5b3GtLYBXPnFzxrEbbAekg3CcqrDVsL4LUPZFo9OWCK?=
 =?us-ascii?Q?SaJEurx7Hi81YUNCk5m1DkmFdd6hGi2uHdIWocE54i/4jpcXSZaT6tRtTtiC?=
 =?us-ascii?Q?GDoJ1nlBoKh1FBx6IluC6dSd1TLqEh7aDK7nkOe1cexoMu8CEUgz0+88UbaQ?=
 =?us-ascii?Q?uViYUUEaYWpsaFaSQvZY/DqycvQ5tYJP6bwZ8HOLmihe1/T4K/adYhn9BaSx?=
 =?us-ascii?Q?aPAt+CHzhN/3G0jwpFlNtkh+RhCM+4o5sKHCXX0jW/IsppeSfpPqa93SsWDU?=
 =?us-ascii?Q?bHYJ3jD5u8767R7JxZgrKnhxTk3WPxqGpvBosabxH/EcDMYf4TyGBVzxp1DG?=
 =?us-ascii?Q?aMrRUUXEPHMQ/sIazU6ZwFSiLi08QizwNAW86dctMOk2OlPT6pkwCKml2AZU?=
 =?us-ascii?Q?FRR1qaQOE70vNEDTuFN8xhPT05wtxwPIl+fTVVX+vJ2+I4uKK99vbZKmBfK3?=
 =?us-ascii?Q?n//fXG7qJTX1RSaCgs+20enr4PfXgUhuII+Y3a0n56/oz1rasgIqXGsRJnFV?=
 =?us-ascii?Q?jrsIYKb4OmmKjxDUx+pXMQ82tDDIc8VR9hfZs4dL+l1IlU14sT++kYTPxjVG?=
 =?us-ascii?Q?S7SWkvdfQDSxC7CEjkwLm0ERTE3XSuOLCpxiybGPVdJI7g6200pefFhnuIac?=
 =?us-ascii?Q?f6ETQcMMc8wI6QjxvQhwbgvfEXgOHD2zAWS2P4BaQJ+mHrTkX7QTMB9Ti4FH?=
 =?us-ascii?Q?BkUoZw1VZKmxP66qzVfIedlVFEdx8+/3psg50EtF/KoKy3SvskjOMhbXeZlo?=
 =?us-ascii?Q?D421tLkpPEQQcASt2ToazPZEqxO1Wgl+lHYHs6P9mTOmRHCsx6OjIr40Hnp0?=
 =?us-ascii?Q?pcUiRehFmB7GJdlU1XDijTMEootWGhw9NtFlAVm6M41EeGSpISkMnnhEDjoK?=
 =?us-ascii?Q?MvMZ7RqtQQZ6J4EySrTJLQi2Qo9aHx9fXmVYSVKpcsbA3gVaxdM+qIQ+Et2D?=
 =?us-ascii?Q?PJtaj+2p2J6OgeejEUVubaJq/hRRBzA1TQ9snT3nY7t/bL6Uo4xO+GBuTjDV?=
 =?us-ascii?Q?UQ=3D=3D?=
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 889d3854-307c-489d-cb05-08dba35847d4
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Aug 2023 21:39:36.1329 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2BWZh19/9j8oX8QIERZ1MvRvVHIEhAPM0UQTFY8XEjpaz07IW+5B2Oq1/FhMnUpHLaFG69BDuJNodg6UQ7nhY0vivoXISvWTt53wsLsiBmo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5184
Received-SPF: pass client-ip=40.107.6.121;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR04-DB3-obe.outbound.protection.outlook.com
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

VXBkYXRlIGRvY3VtZW50YXRpb24gd2l0aCBuZXcgb3B0aW9ucyAnLS1wYXJ0LXV1aWQnIGFuZCAn
LS1wYXJ0LWxhYmVsJwphZGRlZCB0byAncHJvYmUnIGFuZCAnc2VhcmNoJyBncnViLXNoZWxsIGNv
bW1hbmRzLgoKU2lnbmVkLW9mZi1ieTogVml0YWx5IEt1em1pY2hldiA8dml0YWx5Lmt1em1pY2hl
dkBydHNvZnQuZGU+Ci0tLQogZG9jcy9ncnViLnRleGkgfCA0NyArKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDM1IGluc2VydGlv
bnMoKyksIDEyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9j
cy9ncnViLnRleGkKaW5kZXggYmUyMjYxNjcwLi40NjVmZGJkMGMgMTAwNjQ0Ci0tLSBhL2RvY3Mv
Z3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhpCkBAIC0xOTc2LDcgKzE5NzYsMTEgQEAgbWVu
dWVudHJ5ICJEZWJpYW4gc2lkIGluc3RhbGxlciIgQHsKIAogTm90ZXM6CiBAaXRlbWl6ZQotQGl0
ZW0gQXJndW1lbnQgdG8gc2VhcmNoIGFmdGVyIC0tbGFiZWwgaXMgRlMgTEFCRUwuIFlvdSBjYW4g
YWxzbyB1c2UgVVVJRHMgd2l0aCAtLWZzLXV1aWQgVVVJRCBpbnN0ZWFkIG9mIC0tbGFiZWwgTEFC
RUwuIFlvdSBjb3VsZCBhbHNvIHVzZSBkaXJlY3QgQGNvZGV7cm9vdD1oZDAsbXNkb3NYfSBidXQg
dGhpcyBpcyBub3QgcmVjb21tZW5kZWQgZHVlIHRvIGRldmljZSBuYW1lIGluc3RhYmlsaXR5Lgor
QGl0ZW0gQXJndW1lbnQgdG8gc2VhcmNoIGFmdGVyIEBvcHRpb257LS1sYWJlbH0gaXMgRlMgTEFC
RUwuIFlvdSBjYW4gYWxzbworc2VhcmNoIGJ5IHBhcnRpdGlvbiBsYWJlbCB3aXRoIEBvcHRpb257
LS1wYXJ0LWxhYmVsIExBQkVMfSBvciB1c2UgVVVJRHMKK3dpdGggQG9wdGlvbnstLWZzLXV1aWQg
VVVJRH0gb3IgQG9wdGlvbnstLXBhcnQtdXVpZCBVVUlEfSBpbnN0ZWFkIG9mCitAb3B0aW9uey0t
bGFiZWwgTEFCRUx9LiBZb3UgY291bGQgYWxzbyB1c2UgZGlyZWN0IEBjb2Rle3Jvb3Q9aGQwLG1z
ZG9zWH0KK2J1dCB0aGlzIGlzIG5vdCByZWNvbW1lbmRlZCBkdWUgdG8gZGV2aWNlIG5hbWUgaW5z
dGFiaWxpdHkuCiBAZW5kIGl0ZW1pemUKIAogQG5vZGUgRW1iZWRkZWQgY29uZmlndXJhdGlvbgpA
QCAtNTM2NSwxMSArNTM2OSwyMCBAQCBhIHJlc3QuCiBAbm9kZSBwcm9iZQogQHN1YnNlY3Rpb24g
cHJvYmUKIAotQGRlZmZuIENvbW1hbmQgcHJvYmUgW0BvcHRpb257LS1zZXR9IHZhcl0gQG9wdGlv
bnstLWRyaXZlcn18QG9wdGlvbnstLXBhcnRtYXB9fEBvcHRpb257LS1mc318QG9wdGlvbnstLWZz
LXV1aWR9fEBvcHRpb257LS1sYWJlbH18QG9wdGlvbnstLXBhcnQtdXVpZH0gZGV2aWNlCi1SZXRy
aWV2ZSBkZXZpY2UgaW5mb3JtYXRpb24uIElmIG9wdGlvbiBAb3B0aW9uey0tc2V0fSBpcyBnaXZl
biwgYXNzaWduIHJlc3VsdAotdG8gdmFyaWFibGUgQHZhcnt2YXJ9LCBvdGhlcndpc2UgcHJpbnQg
aW5mb3JtYXRpb24gb24gdGhlIHNjcmVlbi4KK0BkZWZmbiBDb21tYW5kIHByb2JlIEAKKyBbQG9w
dGlvbnstLXNldH0gdmFyXSBACisgQG9wdGlvbnstLWRyaXZlcn18QG9wdGlvbnstLXBhcnRtYXB9
fEBvcHRpb257LS1mc318QG9wdGlvbnstLWxhYmVsfXxACitAb3B0aW9uey0tcGFydC1sYWJlbH18
QG9wdGlvbnstLWZzLXV1aWR9fEBvcHRpb257LS1wYXJ0LXV1aWR9IEAKKyBkZXZpY2UKK1JldHJp
ZXZlIGRldmljZSBpbmZvcm1hdGlvbi4gSWYgdGhlIChAb3B0aW9uey1zfSwgQG9wdGlvbnstLXNl
dH0pIG9wdGlvbgoraXMgZ2l2ZW4sIGFzc2lnbiByZXN1bHQgdG8gdmFyaWFibGUgQHZhcnt2YXJ9
LCBvdGhlcndpc2UgcHJpbnQgaW5mb3JtYXRpb24KK29uIHRoZSBzY3JlZW4uCiAKLVRoZSBvcHRp
b24gQG9wdGlvbnstLXBhcnQtdXVpZH0gaXMgY3VycmVudGx5IG9ubHkgaW1wbGVtZW50ZWQgZm9y
IE1TRE9TIGFuZCBHUFQgZm9ybWF0dGVkIGRpc2tzLgorVGhlIChAb3B0aW9uey0tcGFydC11dWlk
fSkgb3B0aW9uIGlzIGN1cnJlbnRseSBvbmx5IGltcGxlbWVudGVkIGZvciBNU0RPUworYW5kIEdQ
VCBmb3JtYXR0ZWQgZGlza3MuCisKK1RoZSAoQG9wdGlvbnstLXBhcnQtbGFiZWx9KSBvcHRpb24g
aXMgY3VycmVudGx5IG9ubHkgaW1wbGVtZW50ZWQgZm9yIEdQVAorZm9ybWF0dGVkIGRpc2tzLCBh
bmQgY29tcGFyZXMgb25seSBmaXJzdCAzNiBjaGFyYWN0ZXJzIG9mIHBhcnRpdGlvbiBuYW1lLgog
QGVuZCBkZWZmbgogCiAKQEAgLTU0NTYsMTEgKzU0NjksMTQgQEAgdW5ib290YWJsZS4gQHhyZWZ7
VXNpbmcgZGlnaXRhbCBzaWduYXR1cmVzfSwgZm9yIG1vcmUgaW5mb3JtYXRpb24uCiBAc3Vic2Vj
dGlvbiBzZWFyY2gKIAogQGRlZmZuIENvbW1hbmQgc2VhcmNoIEAKLSBbQG9wdGlvbnstLWZpbGV9
fEBvcHRpb257LS1sYWJlbH18QG9wdGlvbnstLWZzLXV1aWR9XSBACi0gW0BvcHRpb257LS1zZXR9
IFt2YXJdXSBbQG9wdGlvbnstLW5vLWZsb3BweX18QG9wdGlvbnstLWVmaWRpc2stb25seX1dIG5h
bWUKKyBbQG9wdGlvbnstLWZpbGV9fEBvcHRpb257LS1sYWJlbH18QG9wdGlvbnstLXBhcnQtbGFi
ZWx9fEBvcHRpb257LS1mcy11dWlkfXxACitAb3B0aW9uey0tcGFydC11dWlkfV0gW0BvcHRpb257
LS1zZXR9IFt2YXJdXSBACisgW0BvcHRpb257LS1uby1mbG9wcHl9fEBvcHRpb257LS1lZmlkaXNr
LW9ubHl9XSBACisgbmFtZQogU2VhcmNoIGRldmljZXMgYnkgZmlsZSAoQG9wdGlvbnstZn0sIEBv
cHRpb257LS1maWxlfSksIGZpbGVzeXN0ZW0gbGFiZWwKLShAb3B0aW9uey1sfSwgQG9wdGlvbnst
LWxhYmVsfSksIG9yIGZpbGVzeXN0ZW0gVVVJRCAoQG9wdGlvbnstdX0sCi1Ab3B0aW9uey0tZnMt
dXVpZH0pLgorKEBvcHRpb257LWx9LCBAb3B0aW9uey0tbGFiZWx9KSwgZmlsZXN5c3RlbSBVVUlE
IChAb3B0aW9uey11fSwKK0BvcHRpb257LS1mcy11dWlkfSksIHBhcnRpdGlvbiBsYWJlbCAoQG9w
dGlvbnstLXBhcnQtbGFiZWx9KSwKK29yIHBhcnRpdGlvbiBVVUlEIChAb3B0aW9uey1wfSwgQG9w
dGlvbnstLXBhcnQtdXVpZH0pLgogCiBJZiB0aGUgKEBvcHRpb257LXN9LCBAb3B0aW9uey0tc2V0
fSkgb3B0aW9uIGlzIHVzZWQsIHRoZSBmaXJzdCBkZXZpY2UgZm91bmQgaXMKIHNldCBhcyB0aGUg
dmFsdWUgb2YgZW52aXJvbm1lbnQgdmFyaWFibGUgQHZhcnt2YXJ9LiBUaGUgZGVmYXVsdCB2YXJp
YWJsZSBpcwpAQCAtNTQ3Miw5ICs1NDg4LDE2IEBAIGRldmljZXMsIHdoaWNoIGNhbiBiZSBzbG93
LgogVGhlIChAb3B0aW9uey0tZWZpZGlzay1vbmx5fSkgb3B0aW9uIHByZXZlbnRzIHNlYXJjaGlu
ZyBhbnkgb3RoZXIgZGV2aWNlcyB0aGVuCiBFRkkgZGlza3MuIFRoaXMgaXMgdHlwaWNhbGx5IHVz
ZWQgd2hlbiBjaGFpbmxvYWRpbmcgdG8gbG9jYWwgRUZJIHBhcnRpdGlvbi4KIAotVGhlIEBzYW1w
e3NlYXJjaC5maWxlfSwgQHNhbXB7c2VhcmNoLmZzX2xhYmVsfSwgYW5kIEBzYW1we3NlYXJjaC5m
c191dWlkfQotY29tbWFuZHMgYXJlIGFsaWFzZXMgZm9yIEBzYW1we3NlYXJjaCAtLWZpbGV9LCBA
c2FtcHtzZWFyY2ggLS1sYWJlbH0sIGFuZAotQHNhbXB7c2VhcmNoIC0tZnMtdXVpZH0gcmVzcGVj
dGl2ZWx5LgorVGhlIChAb3B0aW9uey1wfSwgQG9wdGlvbnstLXBhcnQtdXVpZH0pIG9wdGlvbiBp
cyBjdXJyZW50bHkgb25seSBpbXBsZW1lbnRlZAorZm9yIE1TRE9TIGFuZCBHUFQgZm9ybWF0dGVk
IGRpc2tzLgorCitUaGUgKEBvcHRpb257LS1wYXJ0LWxhYmVsfSkgb3B0aW9uIGlzIGN1cnJlbnRs
eSBvbmx5IGltcGxlbWVudGVkIGZvciBHUFQKK2Zvcm1hdHRlZCBkaXNrcywgYW5kIGNvbXBhcmVz
IG9ubHkgZmlyc3QgMzYgY2hhcmFjdGVycyBvZiBwYXJ0aXRpb24gbmFtZS4KKworVGhlIEBzYW1w
e3NlYXJjaC5maWxlfSwgQHNhbXB7c2VhcmNoLmZzX2xhYmVsfSwgQHNhbXB7c2VhcmNoLnBhcnRf
bGFiZWx9LAorQHNhbXB7c2VhcmNoLmZzX3V1aWR9LCBhbmQgQHNhbXB7c2VhcmNoLnBhcnRfdXVp
ZH0gY29tbWFuZHMgYXJlIGFsaWFzZXMKK2ZvciBAc2FtcHtzZWFyY2ggLS1maWxlfSwgQHNhbXB7
c2VhcmNoIC0tbGFiZWx9LCBAc2FtcHtzZWFyY2ggLS1wYXJ0LWxhYmVsfSwKK0BzYW1we3NlYXJj
aCAtLWZzLXV1aWR9LCBhbmQgQHNhbXB7c2VhcmNoIC0tcGFydC11dWlkfSByZXNwZWN0aXZlbHku
CiAKIEFsc28gaGludHMgYXMgdG8gd2hpY2ggZGV2aWNlIG1heSBiZSB0aGUgbW9zdCBsaWtlbHkg
dG8gY29udGFpbiB0aGUgaXRlbQogc2VhcmNoZWQgZm9yIG1heSBiZSBnaXZlbiB2aWEgdGhlIChA
b3B0aW9uey1ofSwgQG9wdGlvbnstLWhpbnR9KSBvcHRpb24gd2l0aAotLSAKMi4zNC4xCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
