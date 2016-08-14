Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bZ0C8-0006GR-Qk
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2016 14:31:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34602)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bZ0C5-0006Fu-Fr
	for grub-devel@gnu.org; Sun, 14 Aug 2016 14:31:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bZ0Bz-0000l8-Fk
	for grub-devel@gnu.org; Sun, 14 Aug 2016 14:31:32 -0400
Received: from mail-by2nam03on0111.outbound.protection.outlook.com
	([104.47.42.111]:40512
	helo=NAM03-BY2-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bZ0By-0000kF-UC
	for grub-devel@gnu.org; Sun, 14 Aug 2016 14:31:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=FX3DdqsUBjIBrC7pIDb6EwUhgvJBJ7eTLpYRaj4tSY4=;
	b=brzTLrnF32qlkRiNeOQcMWR5sBXmg3g4ExicMyBCtkcI2KK3+aA8lgTvQSayQKi4TIWmupcRCrhmTaQVrZih5DAI8AsjdHXkIvyJqrSZNV/5Bh7lyBrAgzSKN3T0OP7eNwWjjDYACQ2MLPMGg5FmdqV589+wsLjqKdieGiENqEc=
Authentication-Results: spf=none (sender IP is ) smtp.mailfrom=skenton@ou.edu; 
Received: from [192.168.1.18] (68.97.3.132) by
	CY4PR03MB2694.namprd03.prod.outlook.com (10.173.43.137) with Microsoft
	SMTP Server (version=TLS1_0,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA_P384) id
	15.1.549.15; Sun, 14 Aug 2016 18:31:23 +0000
Subject: Adding partition guid/uuid to the probe command for use with Linux
	kernel command line root=PARTUUID=$guid
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
References: <cfd1e050-0f8d-839b-c8ba-41da915d2cb6@ou.edu>
	<57AF593D.4090608@gmail.com>
	<d638a911-0114-2155-dbf0-2b94ff1d581b@gmail.com>
	<2dcb99b3-2755-66f3-9140-962454d33bb7@ou.edu>
	<d129b1b3-599f-44d6-42de-00ef93974e4a@gmail.com>
	<8a631144-4854-98ff-8536-b73fdf3482db@ou.edu>
From: Steve Kenton <skenton@ou.edu>
Message-ID: <d9fcbf37-011a-058b-18ee-1acac4c176b8@ou.edu>
Date: Sun, 14 Aug 2016 18:31:18 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <8a631144-4854-98ff-8536-b73fdf3482db@ou.edu>
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: CO2PR04CA017.namprd04.prod.outlook.com (10.141.240.145) To
	CY4PR03MB2694.namprd03.prod.outlook.com (10.173.43.137)
X-MS-Office365-Filtering-Correlation-Id: de697e92-1871-4d1d-5be9-08d3c471320a
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2694;
	2:REa4wJpl9v0IlMkF4WpFLs+uthwEzpwfSHdSKQkotJ46f31bbYk9dQujRAMvZzYJUcT2ztK3AMvqibe8IcmOcUzo4Noo9sTgV3QVDCebBtvrvFyAOBFYHFyp3iq+wD/Ie8EQXMYUQgvjiNbiwRn2/XbhPDN+u2QI1RbhLwSHB5Ah1UoB853XCpWfbVn7/giK;
	3:RsA5Frufxdz1fmAxw59KId8P7zRqeg4dlcoxG3HWWUwQ2L6q5VY8yoEHHKKCdRt3FsreSlaLYq2wabfJwypeeAEkj7wAR96RkR2LF00HJLNK+2Wqo4h/NhLFMzEuSX0M
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:CY4PR03MB2694;
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2694;
	25:fiUD1Ib6WkwAmIRA/qaAKcBoT/IlJLLRRUMoJZyGGGTaa1KPlQiF/+hAD7OOhpE+wPf0wuqVFCn2GuUngT1n1VCJRQJ6NQhzz4hJFCptE+oSpDkLaRX+G81MCKCQQywDN+buGPk5nFsIO5phhSKLB/uFqTu1C4lf79PfJmq3EyMipbGu3Cs/8GetlfxC6UgzvucY0inkZ6NM0Foz24fzfYW+TuEyS3+GyW4NV0ptRp9UNZ9FZNX0oDp9Im98JqIFvWyWjeAPxIxUzBrq+BxdBEpVF8O0v7TsifpRr0Uxj4LBBsYtMMwT5KNrXc0TZnydm/waEV/pqrOYHmgvY4yGsm+i/U4/5tF5qgc3DhtFKmUE9yTcXPAudZT1dK+wwCBjR/6vjB3zbkrHYabAfBWxV8c6RML8kNHJBUh7QlFE9lBkVNLQBuUk0NKXJt5w7MKRM2yys8flc9NExlVMzXF8y/rqhj3wc6ZNnVKlFXfT4g/uaYTPHNYMia80bZBjidfjjaA35Yxr4IMuBKYPhP2kV7/wvu1bqnVt0NdNQ8L6IoeMsVCM2TiM+4+Ikl5Q2pOSVjGyVWJAgwS7XhlPdR7okm5uBf9L9oHqfWgGf9U7Z4BPqXXztUMwrymHhO0yl0+iexqYV0RXGKJ1RH3CVeYTrb/3YXffWrO2D84S1IWGGqwqE4nq3x1zEsGNSz3GKwAQ;
	31:3Qy5dBVIdkJQic9otE10hGv3uhDyzh1QUlePL850v8r6SFMGKvDdtV6eTdtx9LPze1RLTtl9AqaLFivMLhUlO6pS2REnc2Ac7QdXhtp6yrGxBDjHilWq7VhKv7cbKX/HJpRJ5QdxXcSt2xgb2EMeZEI2VLt38pIzhIbyGxocvCQ5fCmDjTpb73MTfHENexwJV3k7R8oK+n+2pKhLKjBC/tv54cwjMI82u5oz+54jlho=
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2694;
	20:GiVtsh7S1s+EW2lazWAwWavEMrLtHquekPkb7ZweoSsJXcsDI7ugYRpld3V6xyhqhpq90To+XiWe4YT2f9LUbrkZWh3/Nz1H3gCALq9h34bcHPk9WXTBN9vqZoYlgPrSv2+e+xGMGbOawRptJ/PR/wy6gXbxpYCw9HU6PE4SYUbcsNlGxaMaKBhM1sI/kfhg09JkNwk7WFNQ3FOPD7jFhvpoxoHPnqN4QevmvL2tte1T8BXWBghq9/uENdeW4h0PUfsQZgzAudSGoyKevKebUXaN+UKGsY5UE6TWFxn2i/dJHMg9uITbGhKBaJTszU4RDimtItk1QzhW63kXdhTN3wtZbjYFKrv4ownxUO8ciRvjM+NgsZ3O48Z8IZ+LVuhOYWSqIRa/cj1v6R+e3402kyKTSIKNFuZLjC0usJ8on7DSY4m90+ULJoBqzyR6chm0JLMF5Xp3sxeUpz08ExvqYUrtOtlq/SbieiSWdqydyXwBDFFLa0mqilAEGrGWAxy7;
	4:ukJCKwea1OxVEyb0Fj+fTD3A893yHv/SoLeg58m3fbSnENZS7thUouRRTdPVTv63KCLbh0sKXmChS5Zk+CWaK2eBnzz01pAV8sy7UDN23/DNVLS96a6SQHS/gbWqDnHurSyET4l6F8I/gZZBM+mNOduvAyonbTkud3dc8bVXxAM8dlGy7cae2aiVsWvnA46+L6RdxbXPS4dda7ZJt3KguT20L73kHBQ5zGJBoHeVaV5aQnDfFRo8olvfRI9tP8oO3x9sXKgD87jTcKfoecyjLEC4oUlbEWqK3X5gwpJ//VzunIVWHGchzQqVDZALJPcXOcdXMLfxANxD/O2i4Xn3rnUDRqxknW5x/YVLzGnL4uI3fMAKfD0dFUfZFJlcFxbVAQZDUwuxyYMh8Txfwi4BzQ==
X-Microsoft-Antispam-PRVS: <CY4PR03MB269438ED353D91E63DE385F6DC110@CY4PR03MB2694.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:;
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040176)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046);
	SRVR:CY4PR03MB2694; BCL:0; PCL:0; RULEID:; SRVR:CY4PR03MB2694; 
X-Forefront-PRVS: 00342DD5BC
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6049001)(6009001)(7916002)(189002)(199003)(89122001)(50986999)(76176999)(54356999)(93886004)(117156001)(33646002)(90282001)(106356001)(229853001)(105586002)(101416001)(36756003)(230700001)(86362001)(31686004)(4001350100001)(77096005)(586003)(6116002)(42186005)(97736004)(107886002)(3846002)(189998001)(2950100001)(8676002)(81156014)(81166006)(5001770100001)(66066001)(65956001)(65806001)(92566002)(23676002)(88552002)(47776003)(2906002)(75432002)(68736007)(31696002)(64126003)(7846002)(19580395003)(7736002)(305945005)(50466002)(83506001)(65826006);
	DIR:OUT; SFP:1102; SCL:1; SRVR:CY4PR03MB2694; H:[192.168.1.18];
	FPR:; SPF:None; PTR:InfoNoRecords; MX:1; A:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?utf-8?B?MTtDWTRQUjAzTUIyNjk0OzIzOlNWS1BXb0JhQVRINjF6aE9ZUjExQkxyMmhz?=
	=?utf-8?B?NGNCd1YzVzRtanhzY1kxcU1kRFFVV1ZteXdvUnZMbVd6MFQ5NXdDRkJzTGNL?=
	=?utf-8?B?Zy9oWk9jOGhFbnd2Yy9yZmZyVGxaRDBtMld4T0dLRHk1cnU3UHU3UFFUSlRX?=
	=?utf-8?B?OG5MejhtVmNUcjVNTUZDSk1lS2JQcHZOM0YycVVHcVZoT2sxeWFsVnd5Nlln?=
	=?utf-8?B?VjRCanFSdzRVMmx5TGNGd25RMVdYcmhsNThpb1V1dGVXSEJGQ2pQdW50aDcv?=
	=?utf-8?B?RG1WUVc3dFhzTG5LRWJ0RWpnNUVOUGZTd25saW9ZSENha3JYTmMwSXJVbGwv?=
	=?utf-8?B?UFNvMXdNbzBFZ2VuUnluVTFTQkFoUTcwcVNtZ2dWYTZMRlVmcFZ2ZlN3Z0J5?=
	=?utf-8?B?ajQ2NUFsR2Zrb3hVSTRsZ2tKTm1RcGgvSnhmUkkyNTNSUlFma1gvUVBLQmpi?=
	=?utf-8?B?K09CRXFvNWVEZDYzU3Nnd0tTeldVb3RtRE9Ea1Bmei91L3pRMUZRbG9yM2d4?=
	=?utf-8?B?UlhvVDRkMk9oMnIvSXpSaEtwdEJtWkVXWE1uVjJQMnJKQXlsWjNUclpDNzNU?=
	=?utf-8?B?ZDBXYTZSazJPcGVmZWc5T2Q4L1RXK2MySHpyMHY5WlVSRE5CSzEvTFBROThE?=
	=?utf-8?B?dnJ2VzFMeVR6bW1EdDZlZUZEVExtMTNLQWk0aEp1QWF1bWlTN1BuZS82c3VW?=
	=?utf-8?B?ZW4wdUw1R3NZdFBjZENUejJCYVJlUFovQnUyL3NKWlM4NDBoY2grUEVndVE2?=
	=?utf-8?B?YmtCYXJCcmJ1V2c3a1hrc2gwcHBvM0RtWEJRdzRDTlpVQnpLN2ZWYVV5WlUw?=
	=?utf-8?B?VVo5ZHkybUdMMGQ2YW0zOVExc2IrdnZKS0IrcEdnRS9rUzhzWHlkSEF2TFB5?=
	=?utf-8?B?dHlhaEt6elBjYVE4RE1yU0VYNkFnMUVVYkVTZ3Z0WWJpaTMzVkcwSVFpL3kr?=
	=?utf-8?B?ZklPOGZaWmdWVWVDOEpxTnlORVhwQ2pieXpBZW5xelVROVJZNzl4aHhHdFQ2?=
	=?utf-8?B?WEdLOVdHK2FSUWpNcEl1S0tQUGFBSk9sREI5a0NlN0Z1bkgreXVMdWVHT0ZE?=
	=?utf-8?B?cHUyQmt1THVWSG5pNUxzdEpyY3lVVjJ3TitzOWRQc3Jwd2IySkZlY0hIQkN1?=
	=?utf-8?B?QTlwKzdzU25DZUVRQzBkaWsxaDJIOXBTajBBd3p5VjllQnZHdlRKY0pTWXdD?=
	=?utf-8?B?UG9zVE5ZQ1lGQ0FaUGg2MFJLNmE4Nmx5d1ltRXFlVzJ5OWZjU1BOVVZwKytm?=
	=?utf-8?B?MURMNnBQMmZaM0w3eHNXOFBNVUxxUy9qcnlaTVNxQzZxS2J2OGVhOUJNUHcr?=
	=?utf-8?B?bmxxMnhlWXplMWVJbEpCdDVzL1JuOTBibG9oM3JtOEtqRDZveElLYU16cFpK?=
	=?utf-8?B?WmZNRTZOcUo3azlmZlN6YmpvTTJ5ci82a2NFelVQWStMOFphSGhvRjlaL0Fu?=
	=?utf-8?B?UXI2bi9QZG1QVllUZ290VkRBTHhBWkpYaHNTMjhlSTlXOFBHelBGWFRqcDU1?=
	=?utf-8?B?V1JlWkRST0ZhK0V0MnRUWVR3ZVBJMFRQaFAwQ3pFbnVTNjBLSzJyZTVYS21E?=
	=?utf-8?B?eW5pT3lTU2tzYVJWYXUxeWN0UlV6aldBSkloUURJMVljbkhsRXBXN2VYNmpv?=
	=?utf-8?B?c2xRZ2gybzFERC84ODE3a05oSHZNRmtaME1CZ3cxT2czSzZmWkphR3lxc1Ir?=
	=?utf-8?B?a0xYaS8ySnRHZDViQ3gxRy9ybVk2dHRGNE91ZEVjaDlvbkJlcEZ1UVNKM3d2?=
	=?utf-8?Q?JnPoEZ3nsvhn+l3rR/2knv5XLqnrx3ZvONPj0=3D?=
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2694;
	6:CnVYuj9huzNkG5OnSShVMh+T7XrKTveVo5h0aNEO3m7UXQEJeVuLwDkwux0/pcE1t1e47PDkXWfcpZq9QkCdDy3iKznsCEGBfKqR7aOCKo4fekogTzHpgcV4nhb44A48b+8BKh1Qxpco+0SGRp24UKEnwGSE+bI2ct467OFawvuFwdKHY5eykmFisZl00EETZsaxHS/2JiMcPcLHqmk/lF0UtuEPs5WsPC5IY9vjBtZSSYF7QKQZn6r0UEXtoJdI3aLOQm6JenUloSfL/rniUvWA0f9+0jAUkUvdl6ZugtU=;
	5:wIFltrq258Sge1iDupPRujoi18HCxDcwGlKRbogr5fdvmRVs/cOpMVTJ7OM89IocbmF9MptVh4LdBFWmK77CTwASoAlEx582iub/OZd3zNgFGBffeEdKzd3X4XrKD6rdWCV40ERBxYA83eEWOkVgFA==;
	24:vjPsBz4BbfD5b208jd6oDrpwcBs2+Allga008bGaFFS9DRQ/1IK9dmTLSst83daQid+STFsWyTuQO1JvoAq6XFHpEMdRmYweQRlMqMUyhHE=;
	7:mB60DnEX4c85dLVO2PHDXIHvdKUSuX1uufyUyChK8EHtZkQ/foWbcjkb1Q/oa61ec7AU/2CW+QgEs6QoMSz4bs3WDvlA5E7jRRvspbReOQZoOMyeq8bQQVHNUEGnzpCPNO1TEW6fGuoFUzgQYJODKKvdHF8GNuj9drrAwQ0sIB+w3XbJyPZ55MOHa+ZqzHspidiAMuJU17rX4Q0L0ssGJVQf8PcT0s8AnA9gazWjsCK5dNflz1gea6+qsTGeyjgO
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Aug 2016 18:31:23.4185 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY4PR03MB2694
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.42.111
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
X-List-Received-Date: Sun, 14 Aug 2016 18:31:34 -0000

I have not look at NTFS yet, but is this more what you were wanting? I'm 
not sure about the printing, should grub_gpt_partentry.guid[16] change 
to a UUID struct?

Steve Kenton

diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
index cf2793e..8ff4ff9 100644
--- a/grub-core/commands/probe.c
+++ b/grub-core/commands/probe.c
@@ -24,6 +24,7 @@
  #include <grub/device.h>
  #include <grub/disk.h>
  #include <grub/partition.h>
+#include <grub/gpt_partition.h>
  #include <grub/net.h>
  #include <grub/fs.h>
  #include <grub/file.h>
@@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
      {"fs",        'f', 0, N_("Determine filesystem type."), 0, 0},
      {"fs-uuid",        'u', 0, N_("Determine filesystem UUID."), 0, 0},
      {"label",        'l', 0, N_("Determine filesystem label."), 0, 0},
+    {"partguid",    'g', 0, N_("Determine partition guid."), 0, 0},
      {0, 0, 0, 0, 0, 0}
    };

@@ -154,6 +156,43 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int 
argc, char **args)
        grub_device_close (dev);
        return GRUB_ERR_NONE;
      }
+  if (state[6].set)
+    {
+      char *val;
+      struct grub_gpt_partentry entry;
+      if (dev->disk && dev->disk->partition)
+    {
+      if (grub_strcmp (dev->disk->partition->partmap->name, "gpt"))
+        return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
+               N_("partition map %s does not support partition GUIDs"), 
dev->disk->partition->partmap->name);
+      if (grub_disk_read (dev->disk, dev->disk->partition->offset, 
dev->disk->partition->index, sizeof(entry), &entry))
+        return grub_errno;
+#if 0
+      val = grub_xasprintf 
("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x", /* should 
grub_gpt_partentry.guid[16] change to a UUID struct? */
+      grub_be_to_cpu32 (*(grub_uint32_t *) &entry.guid[0]),
+      grub_be_to_cpu16 (*(grub_uint16_t *) &entry.guid[4]),
+      grub_be_to_cpu16 (*(grub_uint16_t *) &entry.guid[6]),
+      entry.guid[8], entry.guid[9],
+      entry.guid[10], entry.guid[11], entry.guid[12], entry.guid[13], 
entry.guid[14], entry.guid[15]);
+#else
+      val = grub_xasprintf 
("%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x", 
/* guid is big-endian */
+      entry.guid[0], entry.guid[1], entry.guid[2], entry.guid[3],
+      entry.guid[4], entry.guid[5],
+      entry.guid[6], entry.guid[7],
+      entry.guid[8], entry.guid[9],
+      entry.guid[10], entry.guid[11], entry.guid[12], entry.guid[13], 
entry.guid[14], entry.guid[15]);
+#endif
+    }
+    else
+      val = grub_strdup(""); /* set guid to the empty string */
+      if (state[0].set)
+    grub_env_set (state[0].arg, val);
+      else
+    grub_printf ("%s", val);
+      grub_free (val);
+      grub_device_close (dev);
+      return GRUB_ERR_NONE;
+    }
    grub_device_close (dev);
    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
  }

