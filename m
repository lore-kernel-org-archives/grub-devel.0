Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MU-0001uv-L7
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32878)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MQ-0001n4-IG
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:06 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:52896)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MF-0008Lm-SP
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:04 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx8KW041322
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=oOLJWnneoU+K3SUbteMli9co2q7dhV8fyKXW+JLBXcI=;
 b=BjSXqtZYvSFpfSDVBQilNwzKFhKReFbz7DfSmda1+Qq4mIvr17kEAZkSBhfeAey3XFNB
 k5yFHjT89IQt6ErHxcJH+SIpS87unv21ruPAYGEwEyx/C87aeS/DgtUM78RWvuqAVEyU
 yk+gOWNhvAtGuwCAAOgAEbE6CB2+adLDtlp+ndZD/R2unCd9S5aet222M5NWMxgiF3sH
 LN1YPBkgYCpdzT28oK9CVyVBH+UjF8yx0/ixmK4Sxe7AUfD3ILaWMD8BbVo23K5STc/a
 rdF9B5ft98QKvRROqTwcnUqjtfOCB4gRsB2edrrv9iVBSi/8GGv6QMkNzJu6npEBltci fA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2130.oracle.com with ESMTP id 36ybkb8qv1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:53 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I12B1135116
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:53 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2056.outbound.protection.outlook.com [104.47.36.56])
 by aserp3030.oracle.com with ESMTP id 36yynpgmy8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aoU5b6PaTnTQkFl/00I88JsneWGPqyNu691My4Ij/+q5BOFQ8VaeFQkyPYbLBjo40PJiL8uIJhSsWxuPW2M2wUHinzLXc7G9dmfEljPz5srDdYw9AssqLZMUBsL6uaiI7y9rzgZ6IjrGcTMiVfUA8uNt1+XCWAVyU8Asglnv1ypE2t28GEUx0FdeQXbPMpVCTGYojWMzwwqwZsGfz7/G4PFsjK2xuA0d+q7QBSYCqJ8YaoKZq8aLjyf1CtsvHIHX5vrq72tSKKJxvVxSAWnYAolvbbOXATRDSUwQV2J6zF+sDG7HrfDm8aXHjK11L7k4859rdg41rE1hHl4gzwQSBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oOLJWnneoU+K3SUbteMli9co2q7dhV8fyKXW+JLBXcI=;
 b=LPz6thgjR2lnIrLTxZMFPFA1l3HLZ4l288yYTBW2BNNcQOn6PNI8pdEQbJDjS237zqwC5tKoqvpSW2XrLrbQt85Og7i7rV0A4iMPHJeBxeXAoT0/bGOXnn/4iCPDBLesciRSoW71VBRAnLodjKorIBux2HbwKBPFFE6EH5YPePdiI9RKQrQBnBHNefi2enr8HwVjrFEp42+ICEO4IjES63VvYwWyudom13guSEQOxftu+iUry2wW1cKIiX7mJKfTJ6vUS1aBRZYcp0NGixWVwZ1F1/iBnyji9vHz0dTEnEoV7Z+bQclp+Uqhhu9ZORGXyO+BKe/QfJdkHzPd2QGtCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oOLJWnneoU+K3SUbteMli9co2q7dhV8fyKXW+JLBXcI=;
 b=Wv7MnKfg0l4/g092Bd9y35pHEYGUaLeSnikJv+fMp64wYr59gBfq+3dDWUFTcUcSSD/9s1THuXcvMYlib3DyeZfPBlooO2E4YSrEkLB4Plwxlu2GsPdvfKXSWSpcRN8uKc3Nn2hiKelDGwSh6/DVOXyKymMy7KNqy5EbNZKTXZk=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5192.namprd10.prod.outlook.com
 (2603:10b6:408:115::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:52 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:52 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 019/117] net/tftp: Fix dangling memory pointer
Date: Tue,  2 Mar 2021 19:00:26 +0100
Message-Id: <20210302180204.23887-19-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:02:51 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 13b75902-8d3d-4773-203d-08d8dda56583
X-MS-TrafficTypeDiagnostic: BN0PR10MB5192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB51923AA99E689D5E1D7FE00DE3999@BN0PR10MB5192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2803;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 17lvqzV8alUwv1DI6vGp9ScJh7gxcRrfrkza5xIMlZeZjYkpOCZBIEOi3PZCTzCQeUlNErmYZ4tOFOQ76V47Y+55YUF1XtFRvgl2xIakj747bQs4EilG/z0IibgG9etEwZDapub7nQSYsp820XFv5GX2A9UY8ua9nLx+bkavQm4jMbdVw0BoLdHaMQZVBgBfwtgVKA+Uz8HcAy38U9iQDQzvmsKfsn2eoK7xJKq9WxrEYmok25M/4anHgxMkuxNBBSyThoUu0SMmWztf6ox2KEh8uvuM/Kivfu33URMGlcLdAFi3CWJQZtUpOdOo+ZDsYW9xiNgCd/eEPZA3dKCYhPUh7uhFl0OCCHBk6BD8seFcUrOp9KseJhWT3CYvcCO4XJ5L669gG42wj1ZjZiQuP+0Gn3fIk6uyJc1/3wMdJtai1SOrsjtedi5BWMyAWmSkXPx9/jK/bP+aWoNMBH9N/NpCttRIhEUWDnEfHEl91ouZkmxkYYLbCoUofjFaX0D6CkgkKWXagktHGFd39JAa4Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(346002)(396003)(39860400002)(6486002)(478600001)(2616005)(44832011)(956004)(186003)(1076003)(16526019)(5660300002)(6666004)(26005)(4744005)(36756003)(86362001)(8936002)(66556008)(2906002)(52116002)(6512007)(66946007)(83380400001)(6506007)(316002)(6916009)(8676002)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?18UlN3th73fRbFlHdecg+Pa2bigSTUq2/AvXEaUel0HowRfCKgAMDB/IW5ul?=
 =?us-ascii?Q?N02s0RH3ZWNQ0w9YDOZ3Pqqxr+6OBR0OFoLE/ruxaa+MH6DVi5frmdQhIEaV?=
 =?us-ascii?Q?4mC+whvRQ/4pqwt2m15L4lFLMP9BoXKUqpOMiWcRSmPYmb1zSMmuMN3u8Gy2?=
 =?us-ascii?Q?MNZK0CrCrxHpA8VHQqC6n0SGUaKO0h5tKuHLYQLGuqINci2JaN7p8lpSjmyu?=
 =?us-ascii?Q?zT7vPOOAooqyO2B+ocLKgTafqIrRUIrQ9OuH/od3ktKoV94mjDjkaLY3wr1b?=
 =?us-ascii?Q?3r+4cEgSLq7rdQS0VepB2CnuRDncBTCEyI+NDLk4pjlQu83MCulejXdiWw59?=
 =?us-ascii?Q?zeM0XNXAaS/4GzFyU77VSIgOxxDdZ2FlSdePky0h0ifYMhYqFU26teFVj3LI?=
 =?us-ascii?Q?Pe1+U8Nm7iTmqJfGsYUX18e0TKl/vPAUeWGMQi/J9Ftw26hAUFUPM7BawEVq?=
 =?us-ascii?Q?S1d0w2V63ZRxFFHpIaNpAqQasSPvAwJgX4ZEpFGGnpHSAVD6ZeoHrNdckhfa?=
 =?us-ascii?Q?kuv/jAEiB4cntWqDHf+gd8+424zCUQpWOEsdkPrv7hRYlSH5JILN/H47eE1j?=
 =?us-ascii?Q?m+is8JJ5+XhFL6FcEb9LtXF7oLq99HKW4fpUIcip824o+kj3zzl7hEBxK+Ih?=
 =?us-ascii?Q?6LQ3BRnyCTLH9qiM2nBT0DHwGyfkNAjliyMt6aJkHH43nKJTIZWX1DU9HomS?=
 =?us-ascii?Q?rBMiaY57R6HNoYta6mxhKJ2nTyIo8h1mLTfwSUpbA90QzGHxK72IF9O774MN?=
 =?us-ascii?Q?DHCo+TnOymhpB3pjaQB1FneAinQcAKUgPGCboLcxj2fGL8coytvcMlrXttge?=
 =?us-ascii?Q?ugmOMsgGEEewhIZ1cOhSM3JKuvPHtxT5EvjjPT8R8Mz/qUVjgOlv4UTA9iYY?=
 =?us-ascii?Q?gXlktLVfIKAJtYkHGg5z5vdlNLNTASYnuuBhSz1zCpjvhd5oYcfuJ+eelOzS?=
 =?us-ascii?Q?1ez6O21kN1/pgombnyeksgdHQkKd07RVWsrTKChTMpwZzfIshZcTxfQLTeR1?=
 =?us-ascii?Q?Ss4APojbNJ+N48X/jhQzZ9EE5Gt5+p2z6IqEGurAP95lsp5OAMhqDoaSLy1K?=
 =?us-ascii?Q?A6FnS6kh8+hKufIgyKxykNoe95CyS5NercvEVOAdRJrsiFWw3mvs17PqnIIC?=
 =?us-ascii?Q?wibeKabIH0D6CWFCReC9hWTOlAQ+g+Pww5LTNx7Za5KGwx+sRZYQ9S9lGrI/?=
 =?us-ascii?Q?aAk9hSvV7mb5ifcM1A2j5qAJp8neaTmyiqyDm+QmhsT51Fk1MZXH93Mh4I8/?=
 =?us-ascii?Q?iacFxvyCOCx6j6BSSMw+O5xM6rD4ll7B1/gpxOWPrV6ItF3NlbRmzmykjsHN?=
 =?us-ascii?Q?oxrR3tJkPQ1NFwwv8AsmtqMK?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13b75902-8d3d-4773-203d-08d8dda56583
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:52.3485 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l6UyT0fP/wvShkLgdn+nlSPq3am49917gACsg48aAhwD0s3ki6L70A5CjDYDWyfJtojCTKiCTfL5IAPje0DLwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5192
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxscore=0 lowpriorityscore=0
 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Mar 2021 18:03:06 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The static code analysis tool, Parfait, reported that the valid of
file->data was left referencing memory that was freed by the call to
grub_free(data) where data was initialized from file->data.

To ensure that there is no unintentional access to this memory
referenced by file->data we should set the pointer to NULL.

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/net/tftp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/net/tftp.c b/grub-core/net/tftp.c
index 7e659a78b..1f3793ed8 100644
--- a/grub-core/net/tftp.c
+++ b/grub-core/net/tftp.c
@@ -442,6 +442,7 @@ tftp_close (struct grub_file *file)
       grub_net_udp_close (data->sock);
     }
   grub_free (data);
+  file->data = NULL;
   return GRUB_ERR_NONE;
 }
 
-- 
2.11.0


