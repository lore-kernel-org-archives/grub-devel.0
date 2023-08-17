Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ABA0CC2FC14
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 03:14:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWTSH-0007o9-GL; Wed, 16 Aug 2023 23:13:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTSF-0007gB-83
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:13:47 -0400
Received: from mail-he1eur01on2077.outbound.protection.outlook.com
 ([40.107.13.77] helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1qWTSD-0006tP-1e
 for grub-devel@gnu.org; Wed, 16 Aug 2023 23:13:46 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=SlXZJ4KjU7yUWbshkDxgOCfXcarAIFNbrPZLJWjpGSxKmQI9mbiVPm9pUoTsx5ds4DRCxcn0qcqhK7h/CPVV1b0k8CBrUejAjOwcuTLmjJuRyhdy2RyhZYOmA82rRCFcNcD57IbZ3VgIP+a1PJuuOYhZzwZs4r/u1ufkDTm9irxfxzvuuToJJCUVzOw2yzR0pXr4iVUSYjDP8WJvikA4El0dExKyhsi1Qtv0c3TrClfuUs/XCWIi9auwkmXGReMCdspPjUV21CBCwzt/c4m7rwVd05uD7I4Fn7Vnq14dttCxPNGQ53DCTuXKntQLE2AUeZ/9KEQfJDnVTV/j0bMVsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AkaLMPX3YdPGuiD+oee31rwH3+keh0sWSgPM5d8DcO4=;
 b=Qvyv8mq3klqrpTI7lGW5i4M0SCABjUXC1Y3elOHbFl/9xvj7MJHneKJx2C++ca5WvPQDeV5T3lbZjv//4ZhvZniA1ZHrIGsS2sLkiGIQAkPI0itN9njqFmcii6UNhRRDc71/OoGepb/E1qnA0kgUI341nPDFtP6TWU2apkprif4onHyDIDnsfOLr56omuazZ4KZbBOzuleNULwK3eXRFJ5Iqpm8EMlD6uWPO+bseI2W2TTgXxMiEzM1otkSryA9CuokgYmEbDgKRyLNYGFLDU8wEpCvJ3eLYq7kXB6BocAjVi0GjZbO9USg4gufRnRzaHScb6mmmXCGk79lhyvw5tQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AkaLMPX3YdPGuiD+oee31rwH3+keh0sWSgPM5d8DcO4=;
 b=iKmx0/PH+tJfNpnVIJZoPtXmzrfKaZICnM4e32FrGj5X/xBDyb24f8V6ZRgEYgEt9198D8zZL5k8/v4yaJpym1pr1xGkEoNmGPri5jfwbLz6PvQJV8iqYNbfdN2O60+odezpsUaL6o3vkoInJvYXSG/x6kBeh5SP0MTpCyBXA/jgJN5+ueF960cuJ4JirgNZ5fL6BpJrrJ33dFUMLLGiUu75lY7F1XFIraIApM6kwb834QVbeGQLL0ATGAWgAdP+Dg5TeBqf5iS3MuhW/9UAXkcq7JQrL16Xry3ulfIfAy88izk4RCRegdfLO9Ac4VFSX0GNdR6REY++Tp8TJ7HkMA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PAXPR04MB9074.eurprd04.prod.outlook.com (2603:10a6:102:227::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6678.31; Thu, 17 Aug
 2023 03:13:17 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cad9:6d8a:e919:e8e5%5]) with mapi id 15.20.6678.031; Thu, 17 Aug 2023
 03:13:17 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 18/20] cryptodisk: Fallback to passphrase
Date: Thu, 17 Aug 2023 11:10:08 +0800
Message-Id: <20230817031010.5299-19-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230817031010.5299-1-glin@suse.com>
References: <20230817031010.5299-1-glin@suse.com>
X-ClientProxiedBy: TYAPR01CA0133.jpnprd01.prod.outlook.com
 (2603:1096:404:2d::25) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PAXPR04MB9074:EE_
X-MS-Office365-Filtering-Correlation-Id: da558b4c-7557-49eb-cfa9-08db9ecfe651
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: v4ng72Q4ordafFnt33v9mzKy9PjT14ulcrsztX8+QpyaR8xVTVHQrRKYqZJ13hgUwXAqs7zcqq8MdYM89pl0TYAU0HwxTrsNFZ0BeeEa3rve23Fi5EhuOwWNQTdXLJ4JdBDYBlMKI6S82YtFfzaAOYuDJsTs40Il1Gb73lVlDgzlAGkGHs5ra5KTJuYstPae+WLoBaPOhjfH2Ech+QUEaCR8Go2a6RfDk/ZuNZ04PoJV8qCstqjHhfwqqnBWX0vm0N1lazeE4irBCBJE2jNImyhqm6hz6FhSqRwPHw6QhCIXzKVFRXrR47gNX9WJTsjaeolNBYCX3nr+r6vZsQotJ6/IS6vZCQ6yO3PNrLVbDAzl/msPAjZzuSeU8lwcecieyLhVzrm5OtdEubmtRdLY/eX4h8D6zuLLcvvToJneMl+1Ah0HI+ePMPEx31PdulbdJy6cUcqQ86DQjK6sfVOfoTTNPvQ4MfJ17ABp0EEs7qzEiZjidZKcTgvgt+VHq1QodrHGoKF2oCZq/N/7dnNr2hH1upXMIY0VsuMg4vdJf1/n3fuUIOvV08ICezQjnI6S
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39860400002)(136003)(366004)(346002)(396003)(376002)(186009)(451199024)(1800799009)(54906003)(66476007)(66946007)(66556008)(5660300002)(2616005)(1076003)(41300700001)(478600001)(6916009)(2906002)(316002)(7416002)(8936002)(8676002)(4326008)(6512007)(6666004)(6486002)(6506007)(36756003)(83380400001)(38100700002)(86362001)(26005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bSHXs9ezU/mIzHurRL+7E5bv0UFWHoHyc3L393e71sqNHKlfrtP65u9YR+2r?=
 =?us-ascii?Q?wCwLsJXmUmB/LU2SDZec1ii7hdUjfTbp2USz+sBXGqYtgVG+gnBx/ttliifs?=
 =?us-ascii?Q?WIHYiNOth8yk0EFUzdUCrIJauyWGhrvELwlQTcULyVjHRZmX6HExFsNOKuzK?=
 =?us-ascii?Q?S7Pww6s2F13a4aKZaYvNuP3itEoaisUiMKPanBHlvY/ScH8DZ71jyPdiGImB?=
 =?us-ascii?Q?OXH1mUZFmXKvm1RGwJMqg26Dtb4WgO6jbTb93mIxJwOYqZK80ZoxakA3+fvY?=
 =?us-ascii?Q?/cdoJYQBBMTrNNbYiucsrKs6AITyqHf3+MCcd+/ZeIzYZ3IfOZbtROl6fgUc?=
 =?us-ascii?Q?ZGznG6/CpCkqlgcqn3Ex9PuzvzgeRM2CjXs35qa3xCCDPrtvIXY5oestVp+w?=
 =?us-ascii?Q?Be8cGwtP5lyJA9Rbm0tAK+dhDn+7MJgYLQ0uwogro+EyPbcT94FpRBN3ZAN+?=
 =?us-ascii?Q?Wi2OCGcKpc6mqKKKATDQFfPUg2OpNJtT0G3JhyhX+Lj9R2rinBLUvdlU83hw?=
 =?us-ascii?Q?qE/HwYmLYENEcC57mdxWocnBNFD5IMDQu+NXe3JF1uM7w29oVG/qk8VH80UL?=
 =?us-ascii?Q?tKpPCLRt4Lpslc4t3uavF1orQLBQB4FUvY6t7BqFRMXw/2ERTPQog+f88RVz?=
 =?us-ascii?Q?ZiiowyvXRu5ZeaaTG8ZufdBp7E8XxKJpS4+VpSjDxDGPptp/whsiov1XTqSA?=
 =?us-ascii?Q?S9nZFFxxINNHBV4gvJ3HXUSAlnE/RxubpZpF4pA8HTm5Fd2acHvTl++NpJwI?=
 =?us-ascii?Q?XVjXXiHkxzL4yMyvB2tRO8swwp6d8qr3tIr5F+fVy9gOXGnHMxgk4+wOWowL?=
 =?us-ascii?Q?+zVnrJkpl1dCgxLlS15DNcfzy4x6D9iZ0XkHnuE9x3kK2VJ8fiv63mi6iNt0?=
 =?us-ascii?Q?5JynAybz6+CPAIHfdtgGaCp4DFqxeRcLTKGSzbYaGD7s4NapDMuHa3m59zFW?=
 =?us-ascii?Q?J7h/9clF/fviFWRSc/+rQ5SvbjtGHdE9b0oLDTbv1URsfCcFhwhMpp6ESdTC?=
 =?us-ascii?Q?0FvKoYssUVFC0TGMEj5H3lzCBML6/QWz0rEZ6UrysercSwTM03Y6L5YaGJ3G?=
 =?us-ascii?Q?G3CWeZGD0duw/XGcrNWXN1wOtyV47mq2vs0i1glPD5nlezXkcam1kudUBsUI?=
 =?us-ascii?Q?EJQgv0QZCxDXG8idAk7yye86lKs986pET3WgXyF2xqMfV+vbAHX2ndHmiC5h?=
 =?us-ascii?Q?MS0Jp2+KzPSMCAk+1yuggedR/MX0GmooFGbHzny26AICZT6rweKwRZKP/E/H?=
 =?us-ascii?Q?R2i51bJGNk1aYbvfZ+om0ukSRPzOp4akaFto5KqLASt4saBeGK3yqLySnxiT?=
 =?us-ascii?Q?LtsnWsYzxdALwvaRoi4G+koebKnnUYRvB6kgU4m/ZeKfwGlcSeS0YDjjEVHA?=
 =?us-ascii?Q?ZwplPoI0amLtP2hz31sypu/ogial08OtkV1+M80tf9RYS1hElmzl9pJ3lz5i?=
 =?us-ascii?Q?iiw7KNVYmPEj1X0y6MzzTCIAM9KaLxOGycxAFSLTKZqaqeUAa8j29ql48dAn?=
 =?us-ascii?Q?qE5O+Aam4Ad2jGUJlzYY8/DyZGaTHOCjLrgxduJZ9nJgFkz79ePS2LWbaDbj?=
 =?us-ascii?Q?VFs8DYzk0qyP/s8M1KuULs6Ta9cJ1Xpfyfzh6W+Z?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da558b4c-7557-49eb-cfa9-08db9ecfe651
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Aug 2023 03:13:17.2076 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xRqm/4NmmZNKMta4k+vGoX09OPwcAzH5a/6qIXyJJ1d73YGoXAVe/SYWNjMM6F5T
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
 mchang@suse.com, Patrick Colp <patrick.colp@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCklmIGEgcHJvdGVj
dG9yIGlzIHNwZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVubG9jayB0aGUgZGlzaywgZmFsbCBi
YWNrCnRvIGFza2luZyBmb3IgdGhlIHBhc3NwaHJhc2UuIEhvd2V2ZXIsIGFuIGVycm9yIHdhcyBz
ZXQgaW5kaWNhdGluZyB0aGF0CnRoZSBwcm90ZWN0b3IocykgZmFpbGVkLiBMYXRlciBjb2RlIChl
LmcuLCBMVUtTIGNvZGUpIGZhaWxzIGFzCmBncnViX2Vycm5vYCBpcyBub3cgc2V0LiBQcmludCB0
aGUgZXhpc3RpbmcgZXJyb3JzIG91dCBmaXJzdCwgYmVmb3JlCnByb2NlZWRpbmcgd2l0aCB0aGUg
cGFzc3BocmFzZS4KClNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmljay5jb2xwQG9y
YWNsZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdy
dWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDcgKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDYg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNr
L2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwppbmRleCA2NjIwZmNh
MDAuLmNmMzdhMDkzNCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCisr
KyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTE5MSwxMSArMTE5MSwxNiBAQCBn
cnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKIAkJICBz
b3VyY2UtPm5hbWUsIHNvdXJjZS0+cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKIAkJICBw
YXJ0ICE9IE5VTEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsKICAgICAgIGdy
dWJfZnJlZSAocGFydCk7Ci0gICAgICBnb3RvIGVycm9yOwogICAgIH0KIAogICBpZiAoIWNhcmdz
LT5rZXlfbGVuKQogICAgIHsKKyAgICAgIGlmIChncnViX2Vycm5vKQorCXsKKwkgIGdydWJfcHJp
bnRfZXJyb3IgKCk7CisJICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwl9CisKICAgICAg
IC8qIEdldCB0aGUgcGFzc3BocmFzZSBmcm9tIHRoZSB1c2VyLCBpZiBubyBrZXkgZGF0YS4gKi8K
ICAgICAgIGFza3Bhc3MgPSAxOwogICAgICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1l
IChzb3VyY2UtPnBhcnRpdGlvbik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
