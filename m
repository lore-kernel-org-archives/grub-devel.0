Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PC-0006l9-R2
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34566)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ox-0006X2-1G
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:44 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54190)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ob-0000Fr-Rm
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:36 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxwR8041853
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=8p6oyWTMTze2sf5xUwFgLKx9fdo53KMvNjMC9scndXw=;
 b=QXlu1x4Umv+sLnw408xgnqP3KWXKXkpXwpjTb0Dov0/uH7BJ2gAlK2UhqXajnRPu8LCc
 TMH2uPc0W+1M2k5jrZclclw571E/PTM/ERMsaGjD7qFEysuazVWSr+n7LJ9TTJgEVdCG
 YabbS2SmLoAnugQoyGgdjxDc/MYQTNd67olDFiqMTHGlpZjTWZl8EQV9XymyiaSMniXr
 VepCt2NzbHvnQTwdmdFw/x1p24s8PDB09ur7ijGFsAEdAoyqHlBSZitOyf+mvovxepjY
 oKFwCi1wfJazVq8c92wPkkmzxpKPbUxoL72YOojvpsHWRPIhY6JCVWSCyIVCFlonPyVe jA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r3r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:10 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRq067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:09 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-11
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=W2EuYY1r3iqDb/iyKCW/qTF8GQ3y30uC6aLnsI4ctqbLaU3qBCvrylOHt9+UWvvaii7YT86rk7SQE1qN4cFGOOwg1H0hdL58smNCgMsf7IYkskFAC/j38rVzGfh3L7k4C9ixhd8IAjBFSEEmXZaNqQfinHAGcbuX7V5PvJnziAdg9Y43St53O5hZlaaIiRVbJPoiFRb+eGHrBLcxyrSdjg7tTP0PYtV/wcbmxctHU0zWlNEVg6Ou7IJMr1rBK0l5HhdtAEMlJuKxBiZLFNEPbGAOQ69HLae+sltwGXInGm6sVufUDNvBGKLjJe1yHrCjuBXJxtXHMR9pBzLy9CAxNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8p6oyWTMTze2sf5xUwFgLKx9fdo53KMvNjMC9scndXw=;
 b=CQSRjKOq+PUW3dwj/kFWtMyBRakn00e27b1iIJ1+jgqudBVBifm3t7XgTPWlOLiHoezMHsZnp8KzdbI0mH3VwV+EEIbSoT7mqOSNC656KBiReAGaN5C+Cyz7UGdEJAzhcNK9qRIQZqqM5uWJHxcTQxD9luFgDwuprXnSZ0NqlreFl8gg/F5i+arPduzKwB6Td9xFznSdlItpbY5woUrbcp0VGD5r7JVIEmGSt9NhBlv1TAlkMvxQUthAdbDpnlXb/jTxZPaK9n5pd1jQn1gKsNkDmZ3dwlSA2/wEeSK1xGchUKhoVFPJAQ7b97+Yb++HYna+nSKG9lihKmpttWXQkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8p6oyWTMTze2sf5xUwFgLKx9fdo53KMvNjMC9scndXw=;
 b=jutSBnjBZTjmUZAQHVhIE9EW2QvoBxbJOZ47ftkNoeXHkAzuZ0vn+43wgSIZKEIvkLEXqbJ/cO4mOrB0qnxKurUZqUdUwtJeobpZXDRHSSyzHFTy398+05g4mRC4Q0TK8u+QCu4HMb7danGvap9GcB1wkrwWpGscq4pkGpFEERo=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:03 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:03 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 092/117] disk/lvm: Do not allow a LV to be it's own
 segment's node's LV
Date: Tue,  2 Mar 2021 19:01:39 +0100
Message-Id: <20210302180204.23887-92-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:59 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 746b9c48-77c1-4ce3-eb4c-08d8dda58e14
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB50945321F7EE25AF8C978AE8E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2399;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: d427Gl3ZOJVAoTtcNcwcH20LJDnojAdRAw920QR75vNy7U/o5JrOMDNM057ZSu0FfHMRqQFEWdktkfaoL9vhVGSgYnkgRca8kLMaUQCOFflTJzCoorFUtSYucCjXd9uMMSePVwzBZONsjLsYiaaj+XrERBcplTrGLg0rPYz2Lns7kfXMSpsklTVkeVFYFuyJSy/UWWF+HO9cilPsUEmlCxDOeFvhQpDI7vTV5K21xLw13XP+JCGhRttrpG4e6bVkLyPM0WGwh4fphpELR3iGirZQTLLnhwcxuYFAOyTDFfVB6eVgcpS6ZHsJXBflC6kkzSzDUcdrlMpVyzdLKG9xcWdtZJXhK2xB1jawA0xBnCETd7diiqdGIv30ApmQlW900mE9xFjpM0l2IG0eMi/n+ihr4qOShbj5PMfmC1HQTj8DyoxaFYtsdMxRkYmYLEl6Fp1x9sywoNiudoxeNAT6Z6LvKbn5XD+sxIjYumHoYAT3q3ADpwLL1zeYdaHr1ObLNRpO2WdsCKbYQZmdG6d0uw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(15650500001)(66946007)(26005)(6506007)(66556008)(86362001)(4744005)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?rgux4gGEL1cCT4qyrEBrOFf+TjjmoVx584G/ReKcV+JF0texTBCVUGOClECm?=
 =?us-ascii?Q?wHvItgnsyVHyAJQIFMlEIxOfysIIurYvfZZ6FCXbsZuxHCCIuwKKTsx8fK+X?=
 =?us-ascii?Q?1C2BW5MFEQRET9hzXfAGiRh601rcR+ZyHMKNvH0TZpg9whd3TGgFGTWwaDQL?=
 =?us-ascii?Q?I3qZJDUAsLHAIsG2wkGu3+rB0iaVJSEWy+ZlahXYaLpDpQ3xv2nIpMVqQMyb?=
 =?us-ascii?Q?DkHN+6m5sMHX39U5g+1vVVkYm/6BDmE8rTRnGjAFZMP3FTP159ykeVzHu5UA?=
 =?us-ascii?Q?8PiR+MVgleh3/iPRfJ3uD7rtFKIT1zWzF5m1PORFYgIfaZTP5r2NC+g9VWv/?=
 =?us-ascii?Q?xfGhxid96FHeB7nNACsu21ci95KGA4SknAMLCDUWUsDKeQTBEJcBq6ZjosoN?=
 =?us-ascii?Q?q0hMn4eUjTp2Hmqs49Y2RcgnLATI+mv2UhXbOk1JCEfGsZ52zckc+yMIaWSn?=
 =?us-ascii?Q?ZfpOdikHEJEJIgSYbOG0/bYyGcaTRBexVE0aRKvktrkZWI2BT32Edz+p/jP5?=
 =?us-ascii?Q?x40ZkyHkJey4YjaAYH08bkZGhuRgutXjcjIPx/IZTUMuRhDw5fEmaZWUAIZL?=
 =?us-ascii?Q?bvNOrtHPmVzH1r6uB3EsbTCh3zwX2USTRYMhjXc7qcbEiNwOSPqFGgc6fzi+?=
 =?us-ascii?Q?qc/79XXGFFLhpFbVpPrI+OxCblCoDaXEqIaJOXxkdNp4ESUFBkHTutEw460W?=
 =?us-ascii?Q?JplqJBQjX85tp5Cp7DoQnb1h5910GBxP/V5SOZpQ1YsTb0FKsa3rHoxxy9tp?=
 =?us-ascii?Q?i2wpnbG3PpQD2iuIALdwf4kGakHS31WmkaXODhvwIOk9IAx/UgQZTjhM+HQu?=
 =?us-ascii?Q?yV79SrH9n7CLn5iu1uB72OroqrMh2n0VbObO4q0wd3NIvg4T/CFkgW/Dlw4B?=
 =?us-ascii?Q?pLrpxK65w9fJ5MCm8ND88r33HK7ih9YDJh7ThVqBVHtLbRYjVMPjEsF/bdvJ?=
 =?us-ascii?Q?jyShJ5lA3mc4ahhTtmARL6pfteKPNHVfPjZ1a9l4qAJf1yMHR8b7+2cgDRSp?=
 =?us-ascii?Q?ebWzpdMz0RMW+Qashzm7hOhUmTMpILi5JhNoPUuhTuY8EZI4DgnGqGa8/Oqe?=
 =?us-ascii?Q?5Bo/6qheKSHTSCFSRe1JDYpzkP5fvn2Zzd6otsQNOywMhzfF8EBLMMQe+MOB?=
 =?us-ascii?Q?3pqnQd3jwfIVi8Qs5bEvQcF1/vcajMjturLWQ37zkRteVUTmgBs+0vV9o8jM?=
 =?us-ascii?Q?2a3Pi+jPnFryLkREuGYXDtaBZ5IH7m0swudubbIWMg6x4oPy3851RS+mbkjo?=
 =?us-ascii?Q?E7wQDNGnOD86RxdSU1n9dyn+mdPeCxIA8bsjRRiMvqaeLF8u2c9WBhM55kDJ?=
 =?us-ascii?Q?lM26Eimixg7f0MVQ2FtZoZN5?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 746b9c48-77c1-4ce3-eb4c-08d8dda58e14
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:59.8271 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V51U/q1lNvSG23raQummltj4NmdfXQFuenE7m/43rNhrfOkNXFQVYfrm2j+46D/MyQggW215CtLu7us83jg3AA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5094
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:45 -0000

From: Daniel Axtens <dja@axtens.net>

This prevents infinite recursion in the diskfilter verification code.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/lvm.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 4e17b8897..8257159b3 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -981,9 +981,13 @@ grub_lvm_detect (grub_disk_t disk,
 		    }
 		if (lv1->segments[i].nodes[j].pv == NULL)
 		  for (lv2 = vg->lvs; lv2; lv2 = lv2->next)
-		    if (grub_strcmp (lv2->name,
-				     lv1->segments[i].nodes[j].name) == 0)
-		      lv1->segments[i].nodes[j].lv = lv2;
+		    {
+		      if (lv1 == lv2)
+		        continue;
+		      if (grub_strcmp (lv2->name,
+				       lv1->segments[i].nodes[j].name) == 0)
+			lv1->segments[i].nodes[j].lv = lv2;
+		    }
 	      }
 	
       }
-- 
2.11.0


