Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cf6z9-0000Tk-9w
	for mharc-grub-devel@gnu.org; Sat, 18 Feb 2017 10:31:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45474)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1cf6z7-0000OM-AO
	for grub-devel@gnu.org; Sat, 18 Feb 2017 10:31:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1cf6z4-0006pH-7i
	for grub-devel@gnu.org; Sat, 18 Feb 2017 10:31:41 -0500
Received: from mx0a-00272701.pphosted.com ([67.231.145.144]:45558)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <skenton@ou.edu>) id 1cf6z3-0006ov-Kb
	for grub-devel@gnu.org; Sat, 18 Feb 2017 10:31:38 -0500
Received: from pps.filterd (m0107983.ppops.net [127.0.0.1])
	by mx0a-00272701.pphosted.com (8.16.0.20/8.16.0.20) with SMTP id
	v1IFLgC4026397
	for <grub-devel@gnu.org>; Sat, 18 Feb 2017 09:31:35 -0600
Received: from nam03-by2-obe.outbound.protection.outlook.com
	(mail-by2nam03lp0055.outbound.protection.outlook.com [216.32.180.55])
	by mx0a-00272701.pphosted.com with ESMTP id 28ppc88h2a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Sat, 18 Feb 2017 09:31:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=G/jaoSy9gjdTozV93/jLECK/1KV/CmzFUWf5O0GBqKc=;
	b=elxCa2+h1xPvyUHaR+neUE4x84TfdliJxcAGmPkykwMDtD1TIa197uHH8MWYKChd3EpzCuI66K136st2DCyOiwu6iLOQyAI5uyges9/Bn2CMccnkiXDfi60ByW1SXfjrndn2oWgTNOFFKttJgzmk+a6wB8xGo385hemlrsdaLFs=
Received: from localhost.localdomain (68.97.3.132) by
	CY4PR03MB2693.namprd03.prod.outlook.com (10.173.43.136) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.919.13; Sat, 18 Feb 2017 15:31:33 +0000
From: Steve Kenton <skenton@ou.edu>
To: grub-devel@gnu.org
Cc: Steve Kenton <skenton@ou.edu>
Subject: [PATCH 1/1 V2] add --partuuid to probe
Date: Sat, 18 Feb 2017 15:31:29 +0000
Message-Id: <20170218153129.6393-1-skenton@ou.edu>
X-Mailer: git-send-email 2.9.0.137.gcf4c2cf
MIME-Version: 1.0
Content-Type: text/plain
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: DM5PR12CA0060.namprd12.prod.outlook.com (10.175.83.150) To
	CY4PR03MB2693.namprd03.prod.outlook.com (10.173.43.136)
X-MS-Office365-Filtering-Correlation-Id: eb9eb383-18ce-405d-7a54-08d45813386c
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:(22001);SRVR:CY4PR03MB2693;
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2693;
	3:4MRD3X/BGDeKP+OEL4cc/Hy4XDtWTTCfEBOlGW3gv4k0Tjsu9zgs0J0RQVB1sCKLY3v72yzXmftarT2c/Z3WjpEKcpsEfNYHd3b9xg/uUAw0yd1yO1oOFr+qIcReStXg+9quMWgnVxMqH3C+wM+mnN/jsrfR5m523mgx/OMclUKGUyGzAuCsEhI3Qyfare1S3xBmweb+FR5H5y9GWKhP6GhPQPwX/83/IBQhhPGS143C5YDlMBiq66qDQPgyqz2twMVDIR9joqyKHz7ZPaKZlg==;
	25:EJmBFxMPzoG7vom0G5w0jBYvD04Qv6ohdc+kMnZbnV2Pl1Nf9s0ALDCA3btLLk35S3npQVtIWv/ikqxFI8D9A1m68M/G5F2YzQH/oF4biyRzcVw1pTcWEzXrx+3Up7pVKM6g/AK/cOIy2v+L8XvFI4TxBeJkeA68mu0R55ixTviWMUG9Al9vaIqaGvHEp45uZePAQU8hcgmVdTJnSaAWJYMJIuDwJCfGoEi0XssuYebyi6yjl/qSumPV5cW334D2ruXf86ouZoKeTCOlQ5ZCrXQ9MUMSHkBt3PMGuuFkRkBwtDthCY+CURlbttSuVTEz2d1blp1iq3fPoTIAPjfbxBwJ9qH7i//xRU/LJtX/2Z5VTJWlK8Y0T20l0u1G1vzy+nu2sBO9tKu64VV/qKir4p999rqhnIR76uaeVWNJodscWgch2LUsq8k9DELbINbJLaN2IVmPp4BlmK+Skedx7A==
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2693;
	31:4/oOlkKKRfFPvm/xlBdm7RCIACDcY7su2/tAMxsExp526NzzclGuMqSRE2t11TVMo8YVWvIVuV3Z79qDxzF95JPRns2jjQvNbx5bv4u4KOC2ub/sXjATZx1/uCL1CxoIfMbZlFB2+aRLvub49OabMF0ZOesiktDicfKg7e2yupvjmVT+nyoO6q0yrHBzJ7umYBNzKSz/1pJUvVSOb4d9Uf8e7F6L57jlGLxwDs00pUGC7eQ2iJdahBUjoQt8YGgg;
	20:9cIrVVqpKaSbhn9h9mDWU9shk6Mo4DJMH6bSpzYJBJ3jm5haVrLAK7OenV0PTzaMfohyGzjNbqysU5k6CUXQ5JHHrHyAd6UDgwp7VFrKT79HWLKO1ky4DHyNxCBcM34ZgtIcR8BNhQ5XECf7kSRNON7/FuktUzTCj8SpOCu45mxu4vGH4EffArEb2C9BRW2hc3YNyljInQ0g3qEqkM4BWG+/oHDNbsr7aZ8QyWbWwgop/boo2yrenxAHSijaaJoN8aD9LVp+FbMWwmVxVjQ1MsbIPg/KZumGocYcsZU6amnxXyY/gBK1G89ex+JlWr9rcDrNc/Ndlnr1b0UsyQCfbqg9pavMsikbvLiNTcFEGCO0gEfBa7I+lg8aJEu+TYVakqPUw86LBSJTs3JdBM7OBgx4W8Mx9cqo647XJApnIXAvOMYka0v+LAIjGtrUih1vqev4WlyXzvPQOgf108zo3d4QQyNGbUgP9V9yMrkQwROD+V0AzSUOKDv6Beb3B38M
X-Microsoft-Antispam-PRVS: <CY4PR03MB2693A41DD196A025508D1B9ADC5C0@CY4PR03MB2693.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:(250305191791016)(179259710895377)(22074186197030); 
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040375)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046)(6041248)(20161123555025)(20161123564025)(20161123562025)(20161123560025)(20161123558025)(6072148);
	SRVR:CY4PR03MB2693; BCL:0; PCL:0; RULEID:; SRVR:CY4PR03MB2693; 
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2693;
	4:KYmWQrxk1uSN7lcIAGAYprpxe7pKeeAhN/8fKyyAMoHB4tgqv9nxo95ITwjWw/rqVmWF2cB/IrKiEHlCBn2MrPmRa0+DYZ3N8GqxhW1w3P66TEQedSQnqY0N7gxmAVmpo6Mh29jjpV8bfPnluF8YA+XGgIkAcyKV4Z9jg/RhXN8AA3i92e2Bxb3zW8wJBc4YUt7a+MFYw0th6XeUO3/K7N1d+O5T1dMUMzeKPZPXn1WJmBqFeSL+GmSrzgHyEA8X2U/PY3z3C8f+Wnxys0Wzp87OF5ZmOcGi03+sbDS2DZtzTEExTHwe5vk7bInwfLfWWBeU8rqOenARl+nDXCQXreYu4EyzJgjnnL66YoUa7xGeF1XOUOmLZuNzTRmqlDI9tvAEp+mTe9hR/E1X90WikZrNUwn52boROw3fBFVXbX+6HoTnvt15A/aDxf+iuKXsBgOlfLDE6QM/u+3NhCaHv483raMVlqmDwF3upmcKtU+l5Oi9KodLZyYrr1K8kUFgK+htLrJCeNOBy+GeMDmeihwYXUIVlnriyKNFSKA236UiEOmspPuuagA1cB7B1uLkdc8gYNv2aWz8hmOU6GjWqitY+3D6s+KPhOWitoyN+euXthK6ixu4s/KADcdPHpwu5CBw2i0bqWyRPBTjb7HRM7iPBtlJY8lInPW+zxnc7Fd4new4QgZxMAJ5s+jiyPSffIhgdoPW9yE7HxVqvoCVmCatp0LBlus+v1HJcvEZPa8=
X-Forefront-PRVS: 02229A4115
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6069001)(6009001)(7916002)(39450400003)(199003)(189002)(92566002)(6306002)(6512007)(66066001)(189998001)(88552002)(47776003)(6486002)(50226002)(450100001)(6506006)(81156014)(81166006)(8676002)(25786008)(3846002)(6116002)(97736004)(50986999)(1076002)(101416001)(4326007)(36756003)(2906002)(48376002)(68736007)(50466002)(6916009)(105586002)(106356001)(110136004)(38730400002)(33646002)(53936002)(7736002)(2351001)(305945005)(575784001)(6666003)(42186005)(86362001)(75432002)(5003940100001)(2361001)(5660300001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:CY4PR03MB2693;
	H:localhost.localdomain; FPR:; SPF:None; PTR:InfoNoRecords; A:1;
	MX:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?us-ascii?Q?1; CY4PR03MB2693;
	23:zFsSX8vPwTs0AyWVWcmzOvm9BOBAWLzsqkT215jI1?=
	=?us-ascii?Q?rPq91lHmwMZnSpCYeEB27LCXXxkrS5YjYXkshMSPobBV7tfYFYeBtMcLISUd?=
	=?us-ascii?Q?x4W1KUWoOBVCkWZGKuqUGGDtAPEP6QyOmFH1s7sKyb2iNe7tHSxi8kQoWtLZ?=
	=?us-ascii?Q?jVb7s5X27NFKB0IdGpom+gj1a+e+zYh0J6cCO7iL3+rSHD4fgob9XJHkvYYb?=
	=?us-ascii?Q?p5INn+ruxj8HEdgajDkbpRqIWdaVkSt1igU166t+igL9j2YDVSOHCQHN27WQ?=
	=?us-ascii?Q?5ej7Y4fp9a7ek9YQQ+T9CrR+t4YeOvD7mg3eyQH6rblnIRuRr5oPvJeW8cS2?=
	=?us-ascii?Q?UYa0eOXALmkKsXHNu4IFYX0EyLxfUquk96zPuGKcmXn8WoHM+tqHLcVgHASt?=
	=?us-ascii?Q?wweFFm3q4pKeuFySo1K67k30k2km2asVOfbQoMQUlT7A3JEdeFKWcEo3NDao?=
	=?us-ascii?Q?uLcYPFQIjfLVbCwulfCAcLIxS+jDhtLelf4q4LeMZUVq01n5m380Ro1KLq0p?=
	=?us-ascii?Q?s3J0bUDFRCm0w7fxepGnhLRPhpEnJ++lTheNXUnRFqzPIAjeGf5vPX385lrq?=
	=?us-ascii?Q?MW/2/LlbmralhOeq8itKL6svC2u9dh0INBwFnlNnDbSgg9fnrNIc+Wc67MKx?=
	=?us-ascii?Q?W+tJ4OLxtksClBWuTH48/TuhWQ6vZ/2Fu1sN79uw+hPK6lc41LjfNw7msavk?=
	=?us-ascii?Q?TeIwtuJmxtAUPo59SH0gYEeUVrg3uKIzBP31Sbiul+7K9QzCKiyuOu3j2fjg?=
	=?us-ascii?Q?6ajR/VGx3BtGMp8nKB4qP11e7FDxNqyJGPMnfcXFSi3R19qBEbxWHmoQoJZN?=
	=?us-ascii?Q?j2twVsG6DZhdXa9oriT3yRQBvbECKnvqbhIKL7mHSHOg7VqAq6zQ4ESxBPi0?=
	=?us-ascii?Q?QR1S3nlZabJMrQUJ67W/SqByYEtRzoOWqQrLw5yNkxJfkbl7hJhFq4Pez1/O?=
	=?us-ascii?Q?m9bW+p65XVm4SS8fR+t1xX4TpJzud10BmwcVJQcSt2ZLQJ+1kVNNt6/pw+uU?=
	=?us-ascii?Q?E5y635ZnouuIvcb+QIOuq8drwRhxvaj20gS8bHt7d/XR8hWx7iUKlSHocFdH?=
	=?us-ascii?Q?1rKdeaU2v9GoY0v1qSVxwojf/+uXzpwqXmRzefRQjrHAPXq8QmjWtgRNisjS?=
	=?us-ascii?Q?ggvxS6RgRVl2ENd8zUDAsf7toGvOo4P+zxGwuPJv78NA7b2H4jalfc+0saIC?=
	=?us-ascii?Q?jbe+Ie0QGqgWwtXMXnjmFeMbFNugSPyD842SQ2P3SeyAAIi7jkHclXd0w=3D?=
	=?us-ascii?Q?=3D?=
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2693;
	6:LIexqO0XAb3th8FFX7Dn5iFfsDThRgmWBgHV1fnndZOUBnLeRtDEv7B6OcjnspAq4qprHZdi6U3nMmLvyFJ1SNsl2qYFQrqM49qngklpZOQQbClc0XMIxniNS2GcmIoKH90C8qbJJNIGv+hlTzzy1yaaGtCckGP0hhJZ00lLFE6yhqsyIf1N+LniFTAwDWQiR3uqwbXAQQZB3orjmfkWKN/QzHrG/ZBl1aazXbwbdIuAsSvCLitf6rTJ1LHNeyPk8FXPwLMhQFNFGKLYX/Yx+CoFJRPCZcxggifzXAbQw4v5gVMB5IvHKUZFKsgDiYgDh457xBXvVvXiZ+ZYFSmYSfhvBxr9EXz+i89BopBnVoHiMyOHRhxyEdEwARPamS7YjAESvuT4J/m1XyacYZWfSg==;
	5:QoLYIGfKJVwWHwzDRTrcq2Eu0nKP4Xj9ITDjCCyABO3iQYLweeM/YGi3Kc4EGYGSJ/7ICPLRjYvX9QCYg5jd82SNtrBFIlPGSl3KNIlRNzg0IqXSSz96hxqpIN5xaLolUmuuuQp6zslt5Mf0a62vIQ1RKjlT4dZOPAd/8c90D6Y=;
	24:AQHU3UrJoTRqPKMY/Kd0A+EBMu7m0qVdE+k5Rkv41SEMttBAaOBsojTbQr6PqxaU2RrCHl7u8zPfnYag9Rh1P9Ub56M3GCpY5SaDUMcS+BY=
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2693;
	7:ImlAL53sJKdZFO5euq1H9UIxefTBXKzpXWkpfaiwCIfUEX4L0VjqOMXj2gZBXJMh2r/hyuVRfUaC0s4XMoUuC5OFdKy19RlMBb7zfJ4ffb9oPN7qp3kLUOnivOAPsG0TXJyV8t5olH+nRwo0ch6SZaTWM7AKcfsYtX52ZodWNf0rfY9qUcgPq4Je5FzRGH90egsrsKb2CMXRqljcfex2meCntffxKVk2HWIeb5Uh7C8SKFkHQQ+0nquwUJ0j5dt6/Issqj4ulw5wPFg0nQ4+ixtEZDgRJVb89+0lpVaYZRxPpOrsuCbDyxlTZwMxXQZLBWq2oM5Z0+wFhBvNacNkJA==;
	20:6y2OiBm1WD0ubNOOUdg/881KyQ0jio3iToOLVkPe6fsHFKU6ixIo6kSVlk992HrkDmWCNI+xOJOhnAVcPOyUDwcbtQIgpxAe9fOiDsP81bfxnQX85fSxYlnrVEoYh76mRo7ZqchIVQ4N89FuFyIoymTQ2SHTssE5mhwFg5N9XYM=
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2017 15:31:33.8517 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY4PR03MB2693
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2017-02-18_10:, , signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
	priorityscore=1501
	malwarescore=0 suspectscore=4 phishscore=0 bulkscore=0 spamscore=0
	clxscore=1011 lowpriorityscore=0 impostorscore=0 adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1612050000
	definitions=main-1702180155
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 67.231.145.144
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
X-List-Received-Date: Sat, 18 Feb 2017 15:31:42 -0000

Signed-off-by: Steve Kenton <skenton@ou.edu>
---
V2 coding style changes as suggested in feedback
In V1 I was treating p->index as an offset into the partition table instead
of an index from 0-15 of the partition table slot needing to be multipled
by the size of a gtp partition table entry. Is this correct? There are two
temporary comments about the include files used to remove the magic numbers,
If you would prefer others just let me know.

 grub-core/commands/probe.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
index cf2793e..662c0a3 100644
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
 
@@ -154,6 +158,61 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
       grub_device_close (dev);
       return GRUB_ERR_NONE;
     }
+  if (state[6].set)
+    {
+      char *partuuid = NULL; /* NULL to silence a spurious GCC warning */
+      grub_uint8_t diskbuf[16];
+      if (dev->disk && dev->disk->partition)
+	{
+	  grub_partition_t p = dev->disk->partition;
+	  if (grub_strcmp (p->partmap->name, "msdos") == 0)
+	    {
+	      /* 440 location of NT Volume Label in MBR ./include/grub/i386/pc/boot.h */
+	      const int diskid_offset = GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC;
+	      dev->disk->partition = p->parent;
+	      /* little-endian 4-byte NT disk id */
+	      err = grub_disk_read (dev->disk, 0, diskid_offset, 4, diskbuf);
+	      dev->disk->partition = p;
+	      if (err)
+	        return grub_errno;
+	      partuuid = grub_xasprintf ("%02x%02x%02x%02x-%02x",
+					 diskbuf[3], diskbuf[2], diskbuf[1], diskbuf[0],
+					 p->number + 1); /* one based partition number */
+	    }
+	  else if (grub_strcmp (p->partmap->name, "gpt") == 0)
+	    {
+	      const int guid_offset = p->index * sizeof(struct grub_gpt_partentry) + 
+	      /* 16 location of GUID in entry ./include/grub/gpt_partition.h */
+				      offsetof(struct grub_gpt_partentry, guid);
+	      dev->disk->partition = p->parent;
+	      /* little-endian 16-byte EFI partition GUID */
+	      err = grub_disk_read (dev->disk, p->offset, guid_offset, 16, diskbuf);
+	      dev->disk->partition = p;
+	      if (err)
+	        return grub_errno;
+	      partuuid = grub_xasprintf ("%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x",
+					 diskbuf[3], diskbuf[2], diskbuf[1], diskbuf[0],
+					 diskbuf[5], diskbuf[4],
+					 diskbuf[7], diskbuf[6],
+					 diskbuf[8], diskbuf[9],
+					 diskbuf[10], diskbuf[11], diskbuf[12], diskbuf[13], diskbuf[14], diskbuf[15]);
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


