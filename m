Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0Gr-0001gO-1T
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0Fq-0001Af-St
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:57 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0Fo-0007O9-Qu
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:50 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFFvpHb023847
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=Fswt6cCwWOKugXuBrwSG4CMW7z0NAkVReSokfteCWgE=;
 b=uCgMpBBPzgljq0GFJ+CKKg6pv2DGsuYYTqBCi/8m+zgrEdcsZoP1+eWvN+WLBBWD23mH
 Y5SmmoAlpe++lXtMEBVTs/foVcYyjNkeeadNosp4wK1yKzcIC6+lNm5bCBZDDFz6cXFK
 Kgs81kyzKfXR6sZ4QLsGTk7e8hHDlawO2ZJCAd16WOCTxRSI+7SDMSJBmZTlzavhHcFB
 /AaVABjoSJwEHYRPzTaqLCzE8ixp2bSao1LnLomMZUvXIcUd/HFfVztzbXXJAOvlHaub
 Mg3Uqbpo74+uhvH1fGAL03Q+HLdC8+soYUFGIsc/PeJFf/2PhE3yCBmQ6vzz/2r9uJQ6 lg== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3hdt5c1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:47 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFGxC1h019257
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:46 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2170.outbound.protection.outlook.com [104.47.55.170])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1x643gy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=cu+WtEjG05X+cdR1X7N9Nv22B/GKmk7qdy3PQ6Pg12KTu3TCkrAOXW5NX4bQRKiuem/mTifkT+x2Oylcgwqlk6ef+CRBtwrvEoX2YCFEsSwO5Hxnvpjiyv/hbBb1LCWJu8bA9KfDMH74E4ja5tmkXATF2KS87gc7pwCzsSQYjqyIGYdHd043ZpQ8EVAMBtQJ5IbrUZa3dwgX64K8LR1hDAWeiBJEUMNwRCl5Znwrlr7m1iSoykgAY+z2sthiGfOuQX0GAf782FR1hlKXDUWafrKWMbuGyQVDaJHW9uWiFI615gc6a86bW2GFp1B1lx14eJ5QRa+mJxhtFCofmHErLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fswt6cCwWOKugXuBrwSG4CMW7z0NAkVReSokfteCWgE=;
 b=IGWDhC593k4WZOvcKbckaVNy7zrIphH3Rt0/B5BAYrr6LZzA2uL6KPM/UcpuvgJ8QSZLUXDvYeFgK4Xm6tLH0hAKEmx0mUdiT0dQIZhciX1rpqlnfMrQ2eor8m5zgM0K1vD8uqHnws+UX3oqvsD1XGMnrQToOt+ngbp44iGpGNpqhXfmwqGKbryhQKzb2RcrNea8dUWw99Mlvmg1UJ5A8mtTIpP3sTqaRxXyT/AJrPCqzrn4Tck0YqhiWvsfnXjNnnRkwzAUs2i1SoaPUYv217y6PAu9CeIoTLWgQQevhBxx1TVFDpS1JzRhUVxeN8Jywo/Mhy7aCHtHPw7JbM+UtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fswt6cCwWOKugXuBrwSG4CMW7z0NAkVReSokfteCWgE=;
 b=bYNx/dfmz5ZnWPD1Gr3wwyEErSvgGPJDQZLaI6/ysK06vYZwsJCz/2SlUpAtA9JtoPreMhMYsa8V8Nb3Vjq2/xBR4dztFBEF7SP0z2/2Nq+q5mf6FMRa0RU5dfwyaXncCvmGQ0SvfMuDqWcVqf0RZcBkrB6Jj7cGsjWjfYm7pyQ=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by PH0PR10MB4711.namprd10.prod.outlook.com (2603:10b6:510:3c::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:44 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:44 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 08/13] kern/efi/sb: Enforce verification of font files
Date: Tue, 15 Nov 2022 19:01:05 +0100
Message-Id: <20221115180110.26303-8-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE1P281CA0029.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:15::19) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|PH0PR10MB4711:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f7aaf45-24b2-4023-0ca8-08dac73374cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: /d1IXCeR5OjycXXwo3RZR5eER8zdJY+H/Bhd87n4N6eS0rGLk9zWdFyCKKBcdEDf3XOwPlPwxVVDtVB7uRV68FopbKXM5zEy4zxBGxG9cp5P+5d0SrNs+dTZbgkajiLLJz1L7FKDSmpOQqu2EVeMKCK1/3RbN1PympWXHWNXfDZA6S4QCJZ6SlJFzTqsa6+k5zcrwOuk81IlqVHxFAwTM5/YT7NyzAy4Uphp4cAuBNR7NvuoswqHTkWa1pkYHgtek/crAfme7NWNYKfDU6vyCCtfc6L01Cf61CeRmD0anujcVeNEC4NnaeRK/OHxnWpiL2myWuIqDE5nycNAJfkWgIfef/Hd8u5Ma/UTT2BHJcSeZPQRX84hMzc1f3aDcojlE8Nhb8XtfZDyPeisHZOk69ikqPP0KNk5VcleN/5os8/2HQvWV8/OpF5Hs7ZcRGXTRvQeALwbIgAwIzKcWCtft0daD+FiV40nwiqXIHHt1ZLiTDVzjPQcKWRdTS5DuSjYcy+0XgzkHGgGCrmMNSVuu87leL5IlVnFtPBMJJjruYSdSsq0d2aOXLdSFlMivgQPnwW7bFxlNWGdQe5Of3iv2q7EODAuBAFVS6wTeOBCdP374CsGsT7MpzdwbyQuUjkOq9VbIDIg2O67jftx21KxqlzaYy4G7NBcBpMrGYQqZIdW+TV522ptUess+9WRPDAgxadoLaxeJx7lrB/eMEEaEQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(366004)(376002)(39860400002)(396003)(136003)(346002)(451199015)(36756003)(66556008)(5660300002)(38100700002)(86362001)(2906002)(44832011)(186003)(15650500001)(1076003)(66476007)(41300700001)(6506007)(8676002)(66946007)(6916009)(316002)(8936002)(2616005)(6486002)(26005)(83380400001)(6666004)(478600001)(6512007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kWKq1EAeeL14DNGM++PIjtmMklyoDgIGtSPdCqWLbEq7hHQLdzr73u5qyNUI?=
 =?us-ascii?Q?DEByIJcBUAziM/JAX2MD08EEW3bYh8KcNLhs+6aCNZmMTRxKjstIhqyWJZGF?=
 =?us-ascii?Q?GazNqMY8kJrsftQEQoUn2vVKQ/r3Vgk5v4dxirSOx0MaKpv5DKYBtG4ow27u?=
 =?us-ascii?Q?oO1tLXlMfaSqx+K5WocWYs/HBh7pOhDXyo6kJbe24Svmjq4pINpgi8orLt4Y?=
 =?us-ascii?Q?ukhZLjDs1bMb/+sPvkYjhv4EzwZ4KLZMyvykMrmzGNelhqv8+mbqdTzY2P4q?=
 =?us-ascii?Q?KA4vyklCvBkvnjRBoCmnujYcul3XJx0kXVxsAeAdhBJipGR0wfxey4Z6AGZs?=
 =?us-ascii?Q?Axva0LtwJEB2FrwXuPUsV3nNvde5vxxhG1x6YXHUyHA7swRQkwui4EQ45Dr2?=
 =?us-ascii?Q?HVLk1ojJarRyn5Bc+3Jwf6YOz3HKrWv+XJV8nsNDnaKMhEHg/QJQrF2CyUa5?=
 =?us-ascii?Q?7jZXIbRIB/zYY0laLAEhH7rY0oTvE+QVIOGvbaA9QvNhYfAqHw1t08rjcdbh?=
 =?us-ascii?Q?29a9M5Ioh7+Ygm0CaeK13d2MKUzNU1xKblIztT7Q4fpxwtzsQQRdWeu+mlrc?=
 =?us-ascii?Q?+ttEDGPKjZT8f386c4+R3H3vqzCqh3voi76twlH5CfaKJggoRwDY5pQMkssK?=
 =?us-ascii?Q?BVSaFqhJsugqCgeFB8lZqDKovVbFwvkwa7uiohTV9QCcpXAuQjd/+fsNAa8t?=
 =?us-ascii?Q?89JtJO2zsxCdJ4rjNNGAbQmhcw4yzDP1P1k4PfwlLdjHiRGG/lwG2GEQJ4Ve?=
 =?us-ascii?Q?Na6d9aATUlH7SENM+aViJ25dmFpUHoi7M051PAWZVi9rOUOuT6ZqPcMMeoOe?=
 =?us-ascii?Q?82F4iY7iZaeInck/IWczqFoi9UUNJWCOGt4OG0//R1MzNGBQUmYVvrKDxrX4?=
 =?us-ascii?Q?4Grp41MOnd9IgckmLnK7i//uSv9wbeLnUJe7k1jSvA2QVrguB1XQhmQbpVzL?=
 =?us-ascii?Q?KScnRfDjqzpbXxXB/tBFcf9Yb0vXsxJoynNj0NdIL1R7zZ37QlDebkCEEOTJ?=
 =?us-ascii?Q?0hiAoCBjG/lVIeYCt/hNgrTI1Sdj95vZVbLq13DUeGZi4D7hvGmXiwXR7FRL?=
 =?us-ascii?Q?R0S5/KJ5NqKNFzKum5dWBxc83XqRW9dwdfoaQXSZx0R5bVGE7cfkpVhJXlme?=
 =?us-ascii?Q?gFuZuaq8uXxRV+RQt3CeSwVfCd5h4Lm0GFKuOdntYjPz42xtzGiUxKtEx7GV?=
 =?us-ascii?Q?x48/NOoz+KZcXxfXdgwmToDZm6H8kcG2tChyZ3rrSIfKsxQvLRHf/IWqmLfg?=
 =?us-ascii?Q?87p1X9kCFMrd36AJv7/awNKqSfSYrWr9aOvI+FyPlyGsEQsfefZdjFRcJx+r?=
 =?us-ascii?Q?69MLeN5TzZn42UTbK4mhgR6EEy9phXJXV2G+AGbt6G10VOZbyOCaxZLfxZkL?=
 =?us-ascii?Q?SXis5XwslERSbKfAXyIWOL7qgaq7jmVSG2rmJBrR99wV9jolGjcgICBCrse6?=
 =?us-ascii?Q?aRSQvyMBoDcBHXMjNUKVZlkXUwfG8n5i3o/E1cyHByNGWODQElYZtW1K/zgh?=
 =?us-ascii?Q?bXHJw5PVF1kRm05LITvibduG6lhOqVIncrdQGQPwTily/ql8S5rA2YA0816v?=
 =?us-ascii?Q?urRmAV6Qa5Lb1VSD18LZSfYpVfnlTJpyA9Nf5UcM?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ocs7NcyhOagsARUs5Ryuc0qSD+avoUblJCK5xqh5agP3EoEMT2hBRHBM82Hx476DBkW5VtKr4H3Kfu8MZGYzSdycVs/r7y4XIF1vqt8DfNw306Aw98bsqsv+Kz4ONmvCyjQ9Ip4155hEr99MfynBDpJS4eesUcJSmEirlpnjxMWyPW5mqbCeEjn5nLq0G72SpzBi3E16Sloqp2ddr/+qPjnGX1aG7+tUjKBi+ewHYa44qxMNMtoispBZS5YzSwc0YcljyQM+ABm0y7tU1BUeIN/iPSk7bjJplIks7mFGxjlC3xbNepRQugec61hCm5UXMCu5TkHVRwZdtH8bw0IBaAxUHZlRzBiftYByyvVnBnrJLRf3kCQPtnQPb6+c4zZWKicpbwK6uR0kTd3UM2+DpZX2/zRFqydzy2etkEuZQobfzs0UdyFChFwXv1hMZ78xbeUFW4P2sukQApoNgpMyYdyoUxnNdBrarWVuCJPqcLK71O7ZgRqlNID5z1An1BulvbYSdc0rf4G00bbLts/NnyyNr+nJmOLfKvqm+zmFsyAMyjq2pnQa5JfkODJmqQO+Jxswx8dg3WZLJQpSXt4sk5nWb06FwVXR0rHHFMn+dwsPixB4fTnqzSRhiz89ga5U3SUk6R6L36GzU9phcgpVftWhS+0/pozKOjkPZZQeYriE1xtuyG4rtb/0v4rUNvoZXx4MXPhWba/ByrIej1687asd8QSelxpKY+eooxZsTrsK/QBXj8Wz11OcyVdCL81h
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f7aaf45-24b2-4023-0ca8-08dac73374cc
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:44.4072 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dKMQqkMCn6iHcImp+Ni3tKJ8LKgLZFaxh9rII1599Oz1nr5S+KMjdJN0/ON4HjVKPUkgE1aW33k98+x/qrmY/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4711
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 bulkscore=0
 mlxlogscore=999 spamscore=0 adultscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-ORIG-GUID: Fn2Y1kRyDLUQP33qsTSzECwt0tBEiR_A
X-Proofpoint-GUID: Fn2Y1kRyDLUQP33qsTSzECwt0tBEiR_A
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 15 Nov 2022 18:01:59 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

As a mitigation and hardening measure enforce verification of font
files. Then only trusted font files can be load. This will reduce the
attack surface at cost of losing the ability of end-users to customize
fonts if e.g. UEFI Secure Boot is enabled. Vendors can always customize
fonts because they have ability to pack fonts into their GRUB bundles.

This goal is achieved by:

  * Removing GRUB_FILE_TYPE_FONT from shim lock verifier's
    skip-verification list.

  * Adding GRUB_FILE_TYPE_FONT to lockdown verifier's defer-auth list,
    so font files must be verified by a verifier before they can be loaded.

Suggested-by: Daniel Kiper <daniel.kiper@oracle.com>
Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/efi/sb.c   | 1 -
 grub-core/kern/lockdown.c | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
index 89c4bb3fd..db42c2539 100644
--- a/grub-core/kern/efi/sb.c
+++ b/grub-core/kern/efi/sb.c
@@ -145,7 +145,6 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
     case GRUB_FILE_TYPE_PRINT_BLOCKLIST:
     case GRUB_FILE_TYPE_TESTLOAD:
     case GRUB_FILE_TYPE_GET_SIZE:
-    case GRUB_FILE_TYPE_FONT:
     case GRUB_FILE_TYPE_ZFS_ENCRYPTION_KEY:
     case GRUB_FILE_TYPE_CAT:
     case GRUB_FILE_TYPE_HEXCAT:
diff --git a/grub-core/kern/lockdown.c b/grub-core/kern/lockdown.c
index 0bc70fd42..af6d493cd 100644
--- a/grub-core/kern/lockdown.c
+++ b/grub-core/kern/lockdown.c
@@ -51,6 +51,7 @@ lockdown_verifier_init (grub_file_t io __attribute__ ((unused)),
     case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
     case GRUB_FILE_TYPE_ACPI_TABLE:
     case GRUB_FILE_TYPE_DEVICE_TREE_IMAGE:
+    case GRUB_FILE_TYPE_FONT:
       *flags = GRUB_VERIFY_FLAGS_DEFER_AUTH;
 
       /* Fall through. */
-- 
2.11.0


