Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cgEUB-000783-VF
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2017 12:44:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43176)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1cgEU9-000768-9a
	for grub-devel@gnu.org; Tue, 21 Feb 2017 12:44:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1cgEU4-0002TJ-EL
	for grub-devel@gnu.org; Tue, 21 Feb 2017 12:44:21 -0500
Received: from mx0b-00272701.pphosted.com ([208.86.201.61]:46458)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <skenton@ou.edu>) id 1cgEU4-0002Sz-5s
	for grub-devel@gnu.org; Tue, 21 Feb 2017 12:44:16 -0500
Received: from pps.filterd (m0107987.ppops.net [127.0.0.1])
	by mx0b-00272701.pphosted.com (8.16.0.20/8.16.0.20) with SMTP id
	v1LHg6Dt021903
	for <grub-devel@gnu.org>; Tue, 21 Feb 2017 11:44:14 -0600
Received: from nam01-bn3-obe.outbound.protection.outlook.com
	(mail-bn3nam01lp0176.outbound.protection.outlook.com
	[216.32.180.176])
	by mx0b-00272701.pphosted.com with ESMTP id 28r9rx2hub-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Tue, 21 Feb 2017 11:44:14 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=ECBaKIPIBd3qjqUJIgwANE8nUeiybqjkM7s8dwfWZ1E=;
	b=X9eEjMpr4YUsnxSGIUohuu/0m+m94BZNeHZ1UqN46kKcqWQIuYz2RPujjtYnBObkVKCUBsk2AaX7iAJTySYy/2Kh29ntdyn3176XDlIhYTPCdhzMexdC+iRofhF36w49cGhcREqBvrl218ArvNdldh5rAUhWgZNXc8zFgkwnuiU=
Received: from localhost.localdomain (68.97.3.132) by
	DM5PR03MB2700.namprd03.prod.outlook.com (10.168.197.138) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.919.13; Tue, 21 Feb 2017 17:44:12 +0000
From: Steve Kenton <skenton@ou.edu>
To: grub-devel@gnu.org
Cc: Steve Kenton <skenton@ou.edu>
Subject: [PATCH 1/1 V3] add --partuuid to probe
Date: Tue, 21 Feb 2017 17:44:07 +0000
Message-Id: <20170221174407.2334-1-skenton@ou.edu>
X-Mailer: git-send-email 2.9.0.137.gcf4c2cf
MIME-Version: 1.0
Content-Type: text/plain
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: BN6PR20CA0026.namprd20.prod.outlook.com (10.171.173.12) To
	DM5PR03MB2700.namprd03.prod.outlook.com (10.168.197.138)
X-MS-Office365-Filtering-Correlation-Id: 10ee878f-c020-4869-5e89-08d45a813f95
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:(22001);SRVR:DM5PR03MB2700;
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2700;
	3:/cpEs/rqGOA/Oc2KbZJ/zQyIUBd03eVX1mWrFAiH0pfYYQKLEYHJ1biLZd9tvkxFkQx4tL9WytvWILy+MNhtxoYZCERP42Ll1B6GI4H/xpVrXowat1O8xPCB+lbY8o93w4H19pr3debNQJrUorRdiURmSzIdRPPVHbANK6XZYzYjwELbtE3iGV/x6upUiE3+r8WGamu0V2VWTJgv0ixRyfCmQSeV8JPhvdSPpJz9EA3mMSbAWmBmFNYxp8tTa+WYw2dQtjIbFN9t90/nzMZ6iA==;
	25:LDBv0AHqdqhqddebVDGB6ymPq4v3rqIVMZp3fmQQ8twDSHw5Dyzslci9hDJ/KS7HJOlRNZMXjFtwN5qlauutqRxDGpmn7W939HJFkfpU3KIRA6JDk5/CyIeBN/E1Ul5g83mx9YDbVZEpUHxFJ6J7DSnrx5BO6fzSV0SK0Dn3qeEQCQPxSLfLyslfG/3XUWz84u+/xYThUG3j1WGhXZ6Y0qjL5DFNoWu4qpeRUCq9VIAkEDHnjMdolnEcQ/0dtdY3+TqsxDusxmzqbF0+s1be3BWYue/laj2Qmxm3lV0YnwYOmxIVfrBjrd7v4j93oJYgAyMUaxYC5fnhDXim9+tyI46AIhXzrt/zsUpgpTMEdwJucuuWhvdtwbfowDkkyUlee2WWhI6Exi5aQHlgz/MoB7RDmgDuBzS/eSz+Yt7yQc9Q0nQ0jRzVQVD6Joi6CWL8zj/ZAIOljHcrPdbzu66lrw==
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2700;
	31:K/pB9aZrv1kGCFf8wZ4C9XRJymgX9WWLRmlWiV90fr1+TQSsfEHl+aN/OPcxIyLumdVY6KdcAA6XyK65JlMEtj+U/9nqrD30yVbHqf4swVKOmiJiZqfZOtnDUrEGrOSp17N5Lv87YJ+VIZ4dXrLA7Xl9HgEwXK9Mh+tkPRfaGgn2Es9FYSuBl+iEdg3VjVPxsmwoSKqNvlH2lZOg3P7zESY919ARepfysbcDCyZdrQhHaR8NvnSnq3ZeEh4gWWwG;
	20:eJQznfiG7YsYDlikzzEcA7Xju1Gm5MQKRz1eiL1lHHeeLMN7KjdeAbd2M14F+1G8dDRqvLujvjeCPfFEPOcMKHlRt249lPX78TApONRN3wgeFuGfQ9pDJdwyx75ZbPZdid1HazL03n7B7AaWNzQA+GwJ/GMr5uAh8pWto3HKM5apen+k9Hud+u+bSL57+tixybpmyhtFvGKO0N5rICxFlSSXfbl6WtzzRB1+IFq6rXRtGeQjsxLFeRPrwBjxs1jyL7TQB9fPCNQtbbDdSuzpAetFsp+5v6UwAqHI4pujNxH4Ve4c7SFupv8Czz/VbOp0TfbxfsZqiRcikXx3+Edb89CePtRucxPaSDbj0Eole2/0nARetQJ7nQNB4L42unGX5iVMZ3L2mY5C9Ml0lJjsfSd1ojjGMg2m39gsQ9qAsERj9mDfdx4JSnvhDuXict1ozarCq9VDuAuFoxVEzolVvQ6Nsh0T1SM5DJyHMA5LxRIMuhOInMewXnnC+wjZk7+I
X-Microsoft-Antispam-PRVS: <DM5PR03MB270004DD46E32CF80348F1D5DC510@DM5PR03MB2700.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:(250305191791016)(179259710895377)(22074186197030); 
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040375)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046)(6041248)(20161123560025)(20161123562025)(20161123555025)(20161123564025)(20161123558025)(6072148);
	SRVR:DM5PR03MB2700; BCL:0; PCL:0; RULEID:; SRVR:DM5PR03MB2700; 
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2700;
	4:ZV7rCynAIy/CwrPCiSk61aanfkpCLrkY39oIA4/ikzfpYQdweR/eoN6g/rHkLX9noMBWv/j3tPlomlXpv5SCeIlGHX4AELG2s/VMC9YE4+qnf5rGX9NWgbMVrrkMmProK5/m9h35kSS8Ux2NgyhMTL196njHWSrOot1MD1wd/RQtrSVMTfLX1JrSdOvmEX+p7O9ALJis6Z9aNWSaf/Q6rhwOrFaYE9dsed9C17YR4sJqff34ewnn8aQV1Idckv6RpH/3MwTOncSk6lJSCdWUj9ttyMbveOBUopaYVTtbNLOkGEWKrj9VrSCP9sGhZU44kZ1s+/eFptso4iaP0SL7sBO5DIzVUxAKkICJOlsy8EFhYnmnEejqEL+FeYCVldsB3A1zK8zNYbHKE3ib5PGacFvmA5uWK0Q+zobkAPuxp8G1Aqr5kFUxVWemMv0+eqH3L2WH4I68H0ZyOtjU42RUM8fuMR6G5asMsxQrNkIAGK/Ulm//ytniSJws9hJfzc8cPBs73WOzpaGcr4LGm5SLsUjnwfKqwuZlJNAxgVuIckuvFtzh+rsQ37K2eCUQjXB0S1PDeKBpkNyyh5FEWBXXtN66FHIwcrhHnyN0Cu/n+SJcEvZdwOWsIMv80j+nCjVOEUEOnnRBsoajCnwKRE5CiGWW0Doi2qZnRdkJ+sOBDyUF/s21Xh3HwbeO/uA4i2vzUzargKbSbtHpAGny9vttgUNowRl7k1WLZC2RbRSv9Kc=
X-Forefront-PRVS: 0225B0D5BC
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6009001)(6069001)(7916002)(39450400003)(189002)(199003)(6666003)(3846002)(38730400002)(110136004)(88552002)(6916009)(6512007)(106356001)(105586002)(68736007)(6116002)(7736002)(6306002)(2906002)(97736004)(36756003)(42186005)(6506006)(2361001)(2351001)(189998001)(50466002)(6486002)(47776003)(5003940100001)(81166006)(5660300001)(81156014)(8676002)(86362001)(50226002)(48376002)(1076002)(101416001)(450100001)(25786008)(305945005)(33646002)(75432002)(53936002)(92566002)(66066001)(50986999)(4326007);
	DIR:OUT; SFP:1102; SCL:1; SRVR:DM5PR03MB2700;
	H:localhost.localdomain; FPR:; SPF:None; PTR:InfoNoRecords; MX:1;
	A:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?us-ascii?Q?1; DM5PR03MB2700;
	23:6/VjtfpMzD10RjgZ8qeRx68zoZ6VlXbTu6H62DjnA?=
	=?us-ascii?Q?vBJcPhb6oa9fKnxoS8ghsKijeYxCb8yCixsqb/BaIRZ0k4LC1oDWjCObDi7W?=
	=?us-ascii?Q?89UgpS1+8skeG4LfoF9Ee6DqyJkpDiLM+jcVDX3dF6P20wBR0tVDsdUE8QIW?=
	=?us-ascii?Q?/HOFCHFduHaYJ5PqXoMKcKArwmpzmBx3sKPZJG088MKNGSuQxra0pzHRWW0m?=
	=?us-ascii?Q?5fVUaAv0P2gmIsOjB4ZR50heKwRmT2VkSnp5Ztc8957mIzX1rd3cpCvXwBFl?=
	=?us-ascii?Q?fzGWfC5W387S525WoByTbf9CpLtIvCgbVQXJFrfazyhGXsrvAVLR+fQYP2/g?=
	=?us-ascii?Q?6yvfHC7zLqU+6XlijQeENlJy6Lu2Y4ZhKf9R0brGXtHcSpueBtS5AtNQBNv7?=
	=?us-ascii?Q?cSmFG2DDZVA4Ps2mew8rgodtJuK+VnoxpcK3f4UpI5eOajRMfdlSYnhcJcww?=
	=?us-ascii?Q?SbTyHWA8deCebhRdoVMUX95VrtJJoGGBkqsOAgeDjB/AIRWQR/HmS8oaRPAp?=
	=?us-ascii?Q?qDcCFMoVd/LMaTNc9kjtnwg5ePLCBf3C68JZQlV2HZcOaOa0SXz48VAuy+vc?=
	=?us-ascii?Q?8r+wKyfMbtI48L57716jkZIGQgZL1WdKp3eG/1lmrHM8Dg1xKOC06B2tICGy?=
	=?us-ascii?Q?YgbLjW5v8bAhcMxBq8R+mHmigro99kfT5Z3PuCZUZ2JPgDLOKn4KHKHMtlY2?=
	=?us-ascii?Q?p6KpPNIKek4ccHcAmEY9Xs+q/sC1Aur9ncks9wuTNCe3c3uuFPIBoGTnU5Yy?=
	=?us-ascii?Q?+RvyWstDWtDLx8Q3lx36yNK7u4C+EH/zdrebnt8qQPz9N5uz/wQir97noWlX?=
	=?us-ascii?Q?FGWyDz0Z9X8t8uFw5aVv+QyhzMqzYFw9CpbjujNMQebClCAKFKYchfssOegW?=
	=?us-ascii?Q?WukEBCFwUB5OfYADE0KRvi1srQ5ZPwOBuKYuaIX20p+yN2SF/1jLeZRBUnPh?=
	=?us-ascii?Q?nlYn3+wbsyUCNAos8LwdQi3x2v6ggRKQpcqDtrxUAsDUs9qfeyooN+qk9OLU?=
	=?us-ascii?Q?TRcXThQNE3ibUniUDzBauD9vk9peMVFbYTW/EAhjxdQEQVzp7SQJBBApRsHe?=
	=?us-ascii?Q?dnI22hpMoPrmxsCGEXSMfsHGmRDfWlUVQ/cb6uQzcP82nkaExz4YPazIInNs?=
	=?us-ascii?Q?CJPWKlOcK3ONuE01DUltxUzddIhUXOeB6c+XJxc5d6/OM3WHho348/oJhckY?=
	=?us-ascii?Q?oD9oq0ywW1V+RWmx1Vdh0yNybnHo2Tl93M2?=
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2700;
	6:NCMVpDIluVFfcGUtl+ab6ymEAq/xCesjoI3BXEMTeoPCspmLbB84qgetqqKPJkny+G+Iy/RNN2PGNa6J3x++zNfwUjFHQz2wACf0f7jpNC9BqHQJf7E9Hmco+HGzD1SEYGMfUuSQr54c6F5f7+WoPcUhDn7L/z8tahQe9+5K9dPgDx0RNuBQrCoOyZ3u2dJs6Dh/XHIkcj+h0PHANOwNjwfJTvI6niC3nlStSR+IhieK5R0ombq56rMX+a7PCRTA5BMAaRzyl+MPyGq/Wd6Kq4QdjNQ2/wsguFPmOICfgmwRQ4ha1EMFmT4Ird5uCUgf0+uNbpsh2qZ7zQkP4gWipJA1zKj39EgKFb+8aVSaxBgJ2A10c20ACktn6hjME99Pi3H4J/1E7jJw9dv0lgUWNQ==;
	5:3NEjtxaKMkK81H7MSmnLoS5baJf6M+w5Blt5Wtv+6DwxfId+5ZHgTt64lOiMaHANqqGJvtDebS9xkJ3MUJ7syAE0IB/TS3YC++1gRi90YydvQ4Svs0/F7qOJ6ZzzTnFJsurP0T/7OX1DX11SUpy/Gg==;
	24:fbdOgEYIaOux8nNWSUtuXsbNJj64k/pdQOMtV46qtOXHxbhjHFxhSvREWreoZ2inIUDRFwRvoDNOLrD7TxrdlGn8Tmc6gCBy/5dujtjsumE=
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2700;
	7:klsbrO3cC2oeBRi28Q2p6HKwNdOqCQ++VtGM3lrThJY7BoZsGiRbhgWaTPbwAd4TojxsLgSxRuNpMlmg+OM7P3ymoGlCkIdqS6n/7DqrT1CdCHtWc9uAkRt/IiRY6ErmZg99CccIoHWnL9Ggm3E6QZJesVIiRexVCnzI3hAPYiSpzgMECHTH1NrkZBX+LH3aHR6bufgLiqeX2Ku0SWmy2QWslClJk9uuuDpUbk3O0lt5TIoJsdpyNdISGh/XSxWxGCLwmoxydLxomzX/sI87goimjdKaApoJtl+hisX0dF9A1GsAWrfjCmnwwZaNp7qqA27j5HafkIKM0hOKO9EobQ==;
	20:DYvV0bpx8U9gjzTVltRTECiXPaP0ZSVXW80rSk79cGtZcv4G1Dqs8JabPJhoVHtz9wjbCOoLp+/iEeOo4u+fBFOTQxRGDKZ5twwnTZiPUpBoBOIWLrT8ogYInBTBPMR+jXLCUmKtPoEH/KMa1zSpzyJqwyYyml68cD2aR50gMi0=
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Feb 2017 17:44:12.6724 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM5PR03MB2700
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2017-02-21_15:, , signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
	priorityscore=1501
	malwarescore=0 suspectscore=4 phishscore=0 bulkscore=0 spamscore=0
	clxscore=1015 lowpriorityscore=0 impostorscore=0 adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1612050000
	definitions=main-1702210166
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 208.86.201.61
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Feb 2017 17:44:22 -0000

Support both EFI and NT Disk Signature for passing to kernel as root=PARTUUID=$val

Signed-off-by: Steve Kenton <skenton@ou.edu>
---
V3 revert bogus index change it V2, more style cleanups, skip nested partitions

This boots Ubuntu 16.04 properly, verified my checking /proc/cmdline

However, on an embedded system using Buildroot the system boots but shows this
message and sysfs does not get mounted, udev does not run etc. I thinks it's a
problem with Buildroot/Busybox but wanted to mention it. The system is usable
once sysfs is manually mounted on /sys.

mount: libmount/src/tab_parse.c:706: mnt_table_parse_stream: Assertion `fs->refcount == 1' failed.

 grub-core/commands/probe.c | 57 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
index cf2793e..fe23ad4 100644
--- a/grub-core/commands/probe.c
+++ b/grub-core/commands/probe.c
@@ -16,6 +16,7 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <stddef.h>
 #include <grub/types.h>
 #include <grub/misc.h>
 #include <grub/mm.h>
@@ -24,6 +25,8 @@
 #include <grub/device.h>
 #include <grub/disk.h>
 #include <grub/partition.h>
+#include <grub/gpt_partition.h>
+#include <grub/i386/pc/boot.h>
 #include <grub/net.h>
 #include <grub/fs.h>
 #include <grub/file.h>
@@ -45,6 +48,7 @@ static const struct grub_arg_option options[] =
     {"fs",		'f', 0, N_("Determine filesystem type."), 0, 0},
     {"fs-uuid",		'u', 0, N_("Determine filesystem UUID."), 0, 0},
     {"label",		'l', 0, N_("Determine filesystem label."), 0, 0},
+    {"partuuid",	'g', 0, N_("Determine partition GUID/UUID."), 0, 0}, /* GUID but Linux kernel calls it "PARTUUID" */
     {0, 0, 0, 0, 0, 0}
   };
 
@@ -154,6 +158,59 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
       grub_device_close (dev);
       return GRUB_ERR_NONE;
     }
+  if (state[6].set)
+    {
+      char *partuuid = NULL; /* NULL to silence a spurious GCC warning */
+      /* Nested partitions are not supported for now */
+      /* Non-nested partitions must have dev->disk->partition->parent == NULL" */
+      if (dev->disk && dev->disk->partition && (dev->disk->partition->parent == NULL))
+	{
+	  grub_partition_t p = dev->disk->partition;
+	  if (grub_strcmp (p->partmap->name, "msdos") == 0)
+	    {
+	      /* little-endian 4-byte NT disk id "GUID" in the MBR */
+	      grub_uint8_t diskid[4];
+	      dev->disk->partition = p->parent;
+	      err = grub_disk_read (dev->disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC, sizeof diskid, diskid);
+	      dev->disk->partition = p;
+	      if (err)
+	        return grub_errno;
+	      partuuid = grub_xasprintf ("%02x%02x%02x%02x-%02x",
+					 diskid[3], diskid[2], diskid[1], diskid[0],
+					 p->number + 1); /* one based partition number */
+	    }
+	  else if (grub_strcmp (p->partmap->name, "gpt") == 0)
+	    {
+	      /* little-endian 16-byte GPT partition GUID in partition entry */
+	      struct grub_gpt_partentry e;
+	      dev->disk->partition = p->parent;
+	      err = grub_disk_read (dev->disk, p->offset, p->index, sizeof e, &e);
+	      dev->disk->partition = p;
+	      if (err)
+	        return grub_errno;
+	      partuuid = grub_xasprintf ("%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x",
+					 e.guid[3], e.guid[2], e.guid[1], e.guid[0],
+					 e.guid[5], e.guid[4],
+					 e.guid[7], e.guid[6],
+					 e.guid[8], e.guid[9],
+					 e.guid[10], e.guid[11], e.guid[12], e.guid[13], e.guid[14], e.guid[15]);
+	    }
+	  else
+	    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
+			       N_("partition map %s does not support partition UUIDs"),
+			       dev->disk->partition->partmap->name);
+	}
+      else
+	partuuid = grub_strdup (""); /* a freeable empty string */
+
+      if (state[0].set)
+	grub_env_set (state[0].arg, partuuid);
+      else
+	grub_printf ("%s", partuuid);
+      grub_free (partuuid);
+      grub_device_close (dev);
+      return GRUB_ERR_NONE;
+    }
   grub_device_close (dev);
   return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
 }
-- 
2.9.0.137.gcf4c2cf


