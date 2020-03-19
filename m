Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jEoAr-0004V5-C4
	for mharc-grub-devel@gnu.org; Thu, 19 Mar 2020 01:56:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47375)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <MChang@suse.com>) id 1jEoAl-0004Uy-GE
 for grub-devel@gnu.org; Thu, 19 Mar 2020 01:56:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1jEoAi-0000XG-L3
 for grub-devel@gnu.org; Thu, 19 Mar 2020 01:56:50 -0400
Received: from m9a0013g.houston.softwaregrp.com ([15.124.64.91]:50120)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1jEoAi-0000U5-E4
 for grub-devel@gnu.org; Thu, 19 Mar 2020 01:56:48 -0400
Received: FROM m9a0013g.houston.softwaregrp.com (15.121.0.190) BY
 m9a0013g.houston.softwaregrp.com WITH ESMTP FOR grub-devel@gnu.org;
 Thu, 19 Mar 2020 05:56:05 +0000
Received: from M9W0068.microfocus.com (2002:f79:bf::f79:bf) by
 M9W0067.microfocus.com (2002:f79:be::f79:be) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Thu, 19 Mar 2020 05:56:28 +0000
Received: from NAM11-CO1-obe.outbound.protection.outlook.com (15.124.72.14) by
 M9W0068.microfocus.com (15.121.0.191) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Thu, 19 Mar 2020 05:56:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RlFQ+c3FPKvq15aOg7G01neMTZuz5OQC48GljJtajUd7eyjaXFYEGOeS7yTo6joGkNKlPGe2tutxab+Gv0PqbV14zvhSEedNY0kZs/MN33tIGb2nW76MCYSLy1klWpdD3r1aImwIcR9hrzo/hVvgb7iVR1Z5bZUCfoW88vymmEdEfVyIYVNNecnv78qhtc5HojBhdLvOPljOrZV5BUqf76+uLKLdnwahFsm5jTmYt7lDASKK8kLc2j/5siuHFsVdXmjmAtWTl0P7rpmI4/yFtEzrgJ1fbJxf7IP/TyUghkGe7ew+uwscuAqA0OGQrgv7UjcSTFTOchUR4ov4sN6tvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A20LV8EVpVZsvqTdeOKi5Ct+Y+sst1oUaKEkW8zPD2s=;
 b=T4sMtnA0D2keSl1I/fK1sh7bq2auS41YfdZ2fJjwDI7e0hImB9dpMAXEmpn0gNH+CQOzvj2NUE8eag2wMN9EABe7koqkKCAuQqq6xpb5goJZ6G6masBZTKornzJAP96dstIwzLWecjN1hanqHb9M/MWmY41ieXj/pI8F4IEH4go3jg7/oDtdfRY1p9dkpARcOk1C4Mgl7A3ZPaBIMu33OBjCwEUkDcBk/AF9ijsVMIhoUeXIcVXGxokzqs3t7Y/Xw4MKuzOv7R2G3+TncEM87ZPqWNvP1hF40pDhuS/gJwUbtfEr0HXU6jxVnOQqlS8ThVxKtVfFINHpKm+UUoab4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: spf=none (sender IP is )
 smtp.mailfrom=MChang@suse.com; 
Received: from BY5PR18MB3188.namprd18.prod.outlook.com (2603:10b6:a03:1ac::18)
 by BY5PR18MB3395.namprd18.prod.outlook.com (2603:10b6:a03:194::32)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.2835.19; Thu, 19 Mar
 2020 05:56:26 +0000
Received: from BY5PR18MB3188.namprd18.prod.outlook.com
 ([fe80::450b:5974:aa1b:8a9c]) by BY5PR18MB3188.namprd18.prod.outlook.com
 ([fe80::450b:5974:aa1b:8a9c%7]) with mapi id 15.20.2814.021; Thu, 19 Mar 2020
 05:56:26 +0000
From: Michael Chang <mchang@suse.com>
To: <grub-devel@gnu.org>
Subject: [PATCH v4 1/2] lvm: add lvm cache logical volume handling
Date: Thu, 19 Mar 2020 13:56:13 +0800
Message-ID: <20200319055614.6764-1-mchang@suse.com>
X-Mailer: git-send-email 2.16.4
Content-Type: text/plain
X-ClientProxiedBy: HK2PR04CA0055.apcprd04.prod.outlook.com
 (2603:1096:202:14::23) To BY5PR18MB3188.namprd18.prod.outlook.com
 (2603:10b6:a03:1ac::18)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from linux-9gqx.suse (60.251.47.115) by
 HK2PR04CA0055.apcprd04.prod.outlook.com (2603:1096:202:14::23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2835.19 via Frontend Transport; Thu, 19 Mar 2020 05:56:25 +0000
X-Mailer: git-send-email 2.16.4
X-Originating-IP: [60.251.47.115]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b0d5d9a1-9bcc-49a2-3db1-08d7cbca429f
X-MS-TrafficTypeDiagnostic: BY5PR18MB3395:
X-Microsoft-Antispam-PRVS: <BY5PR18MB3395FDD59692D0103CE78DB2ABF40@BY5PR18MB3395.namprd18.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6430;
X-Forefront-PRVS: 0347410860
X-Forefront-Antispam-Report: SFV:NSPM;
 SFS:(10019020)(4636009)(136003)(366004)(376002)(346002)(396003)(39860400002)(199004)(66946007)(6666004)(316002)(16526019)(26005)(5660300002)(6486002)(2906002)(66476007)(36756003)(66556008)(186003)(2616005)(956004)(478600001)(86362001)(8936002)(8676002)(52116002)(6506007)(81156014)(81166006)(8886007)(55236004)(6512007)(1076003)(6916009)(403724002);
 DIR:OUT; SFP:1102; SCL:1; SRVR:BY5PR18MB3395;
 H:BY5PR18MB3188.namprd18.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; A:1; 
Received-SPF: None (protection.outlook.com: suse.com does not designate
 permitted sender hosts)
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: SYSlwxVBeb20rlhNoF8MPBp/FB7V7StF5OqVhbKKSVppHNi1t6ztJnpaDOO0qLJJABJFsIY3n2WDtj2MIJwcKeEnASl0RYkLNHC/B/OJ/1Dscg59zLOY3yuPnGSM/AOmh/SvsilQ09GtGzCTV/oj/jM/RdqI49IiCWAF4WwmWmOnbJSNF6qu78uNNPMPgwgCYaSRQOeIiKLAUMaUOL2nToHCCxkISEhBYmCFAESM9qzfZFH/7rJu7OnsHocbqJ3b2qx8meXRQl68BndeNfWhnkXWtd3lNBmI20VgOU4J1Izt9f32EYIlQKiZyQX8iF0JtzPAKk5eOMHRwBQdk4kHUAQvpORrxyXSUfvE7YiQhjav7ZJure0vcIyyjgFX1SHbpg3TPWdk5FeE1LMe+G5MczmTOtNjxR/Ov8pmYD/BNqa1immwdUIc/ZgzBY2Kq0Av0rUJu0apwFnEkKWvZLhsAxQLrd2bU/JrqvghlUxbT0OuBoN8CsuFjx0gH9QQxZe+
X-MS-Exchange-AntiSpam-MessageData: 5lOK+M7hu3SlDM76i1KNrUy591gFHmSabklrmv72P3vyh5kp4k2mAZ8/Yohh9HoTE+4CXI9VWBmh5Qfo9SO5g7au9MREuHT++0ftn5UQLgWY6uiMGyI7073FwUKPDnFaCU6mcYPuLFUnWY8LmdMjqg==
X-MS-Exchange-CrossTenant-Network-Message-Id: b0d5d9a1-9bcc-49a2-3db1-08d7cbca429f
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Mar 2020 05:56:26.0777 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x748FFXzL69S+uBIgb6DT8o9JM9zP5MXWGQ8ERhjqYQSu89yLUMXfklTFUvztSrj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR18MB3395
X-OriginatorOrg: suse.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 15.124.64.91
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
X-List-Received-Date: Thu, 19 Mar 2020 05:56:54 -0000

The lvm cache logical volume is the logical volume consisting of the original
and the cache pool logical volume. The original is usually on a larger and
slower storage device while the cache pool is on a smaller and faster one. The
performance of the original volume can be improved by storing the frequently
used data on the cache pool to utilize the greater performance of faster
device.

The default cache mode "writethrough" ensures that any data written will be
stored both in the cache and on the origin LV, therefore grub can be straight
to read the original lv as no data loss is guarenteed.

The second cache mode is "writeback", which delays writing from the cache pool
back to the origin LV to have increased performance. The drawback is potential
data loss if losing the associated cache device.

During the boot time grub reads the LVM offline i.e. LVM volumes are not
activated and mounted, hence it should be fine to read directly from original
lv since all cached data should have been flushed back in the process of taking
it offline.

It is also not much helpful to the situation by adding fsync calls to the
install code. The fsync did not force to write back dirty cache to the original
device and rather it would update associated cache metadata to complete the
write transaction with the cache device. IOW the writes to cached blocks still
go only to the cache device.

To write back dirty cache, as lvm cache did not support dirty cache flush per
block range, there'no way to do it for file. On the other hand the "cleaner"
policy is implemented and can be used to write back "all" dirty blocks in a
cache, which effectively drain all dirty cache gradually to attain and last in
the "clean" state, which can be useful for shrinking or decommissioning a
cache. The result and effect is not what we are looking for here.

In conclusion, as it seems no way to enforce file writes to the original
device, grub may suffer from power failure as it cannot assemble the cache
device and read the dirty data from it. However since the case is only
applicable to writeback mode which is sensitive to data lost in nature, I'd
still like to propose my (relatively simple) patch and treat reading dirty
cache as improvement.

Signed-off-by: Michael Chang <mchang@suse.com>
---

Changes since v4:
 * Use grub_size_t for sz
 * Fix potential null pointer dereference in error path

Changes since v3:
 * Add some issue discussed in review process to commit message
 * Add note on LVM cache booting to grub manual
 * Some coding style change
 * Fix some problem in error handling

Changes since v2:
 * Move struct cache_lv definition to the beginning of file
 * Add handling when grub_(zalloc|malloc|strdup) etc failed

 grub-core/disk/lvm.c | 190 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 190 insertions(+)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index 0cbd0dd16..e47be642a 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -33,6 +33,14 @@
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
+struct cache_lv
+{
+  struct grub_diskfilter_lv *lv;
+  char *cache_pool;
+  char *origin;
+  struct cache_lv *next;
+};
+
 
 /* Go the string STR and return the number after STR.  *P will point
    at the number.  In case STR is not found, *P will be NULL and the
@@ -95,6 +103,34 @@ grub_lvm_check_flag (const char *p, const char *str, const char *flag)
     }
 }
 
+static void
+grub_lvm_free_cache_lvs (struct cache_lv *cache_lvs)
+{
+  struct cache_lv *cache;
+
+  while ((cache = cache_lvs))
+    {
+      cache_lvs = cache_lvs->next;
+
+      if (cache->lv)
+	{
+	  unsigned int i;
+
+	  for (i = 0; i < cache->lv->segment_count; ++i)
+	    if (cache->lv->segments)
+	      grub_free (cache->lv->segments[i].nodes);
+	  grub_free (cache->lv->segments);
+	  grub_free (cache->lv->fullname);
+	  grub_free (cache->lv->idname);
+	  grub_free (cache->lv->name);
+	}
+      grub_free (cache->lv);
+      grub_free (cache->origin);
+      grub_free (cache->cache_pool);
+      grub_free (cache);
+    }
+}
+
 static struct grub_diskfilter_vg * 
 grub_lvm_detect (grub_disk_t disk,
 		 struct grub_diskfilter_pv_id *id,
@@ -243,6 +279,8 @@ grub_lvm_detect (grub_disk_t disk,
 
   if (! vg)
     {
+      struct cache_lv *cache_lvs = NULL;
+
       /* First time we see this volume group. We've to create the
 	 whole volume group structure. */
       vg = grub_malloc (sizeof (*vg));
@@ -672,6 +710,106 @@ grub_lvm_detect (grub_disk_t disk,
 			  seg->nodes[seg->node_count - 1].name = tmp;
 			}
 		    }
+		  else if (grub_memcmp (p, "cache\"",
+				   sizeof ("cache\"") - 1) == 0)
+		    {
+		      struct cache_lv *cache = NULL;
+
+		      char *p2, *p3;
+		      grub_size_t sz;
+
+		      cache = grub_zalloc (sizeof (*cache));
+		      if (!cache)
+			goto cache_lv_fail;
+		      cache->lv = grub_zalloc (sizeof (*cache->lv));
+		      if (!cache->lv)
+			goto cache_lv_fail;
+		      grub_memcpy (cache->lv, lv, sizeof (*cache->lv));
+
+		      if (lv->fullname)
+			{
+			  cache->lv->fullname = grub_strdup (lv->fullname);
+			  if (!cache->lv->fullname)
+			    goto cache_lv_fail;
+			}
+		      if (lv->idname)
+			{
+			  cache->lv->idname = grub_strdup (lv->idname);
+			  if (!cache->lv->idname)
+			    goto cache_lv_fail;
+			}
+		      if (lv->name)
+			{
+			  cache->lv->name = grub_strdup (lv->name);
+			  if (!cache->lv->name)
+			    goto cache_lv_fail;
+			}
+
+		      skip_lv = 1;
+
+		      p2 = grub_strstr (p, "cache_pool = \"");
+		      if (!p2)
+			goto cache_lv_fail;
+
+		      p2 = grub_strchr (p2, '"');
+		      if (!p2)
+			goto cache_lv_fail;
+
+		      p3 = ++p2;
+		      p3 = grub_strchr (p3, '"');
+		      if (!p3)
+			goto cache_lv_fail;
+
+		      sz = p3 - p2;
+
+		      cache->cache_pool = grub_malloc (sz + 1);
+		      if (!cache->cache_pool)
+			goto cache_lv_fail;
+		      grub_memcpy (cache->cache_pool, p2, sz);
+		      cache->cache_pool[sz] = '\0';
+
+		      p2 = grub_strstr (p, "origin = \"");
+		      if (!p2)
+			goto cache_lv_fail;
+
+		      p2 = grub_strchr (p2, '"');
+		      if (!p2)
+			goto cache_lv_fail;
+
+		      p3 = ++p2;
+		      p3 = grub_strchr (p3, '"');
+		      if (!p3)
+			goto cache_lv_fail;
+
+		      sz = p3 - p2;
+
+		      cache->origin = grub_malloc (sz + 1);
+		      if (!cache->origin)
+			goto cache_lv_fail;
+		      grub_memcpy (cache->origin, p2, sz);
+		      cache->origin[sz] = '\0';
+
+		      cache->next = cache_lvs;
+		      cache_lvs = cache;
+		      break;
+
+		    cache_lv_fail:
+		      if (cache)
+			{
+			  grub_free (cache->origin);
+			  grub_free (cache->cache_pool);
+			  if (cache->lv)
+			    {
+			      grub_free (cache->lv->fullname);
+			      grub_free (cache->lv->idname);
+			      grub_free (cache->lv->name);
+			    }
+			  grub_free (cache->lv);
+			  grub_free (cache);
+			}
+		      grub_lvm_free_cache_lvs (cache_lvs);
+		      goto fail4;
+		    }
 		  else
 		    {
 #ifdef GRUB_UTIL
@@ -748,6 +886,58 @@ grub_lvm_detect (grub_disk_t disk,
 	      }
 	
       }
+
+      {
+	struct cache_lv *cache;
+
+	for (cache = cache_lvs; cache; cache = cache->next)
+	  {
+	    struct grub_diskfilter_lv *lv;
+
+	    for (lv = vg->lvs; lv; lv = lv->next)
+	      if (grub_strcmp (lv->name, cache->origin) == 0)
+		break;
+	    if (lv)
+	      {
+		cache->lv->segments = grub_malloc (lv->segment_count * sizeof (*lv->segments));
+		if (!cache->lv->segments)
+		  {
+		    grub_lvm_free_cache_lvs (cache_lvs);
+		    goto fail4;
+		  }
+		grub_memcpy (cache->lv->segments, lv->segments, lv->segment_count * sizeof (*lv->segments));
+
+		for (i = 0; i < lv->segment_count; ++i)
+		  {
+		    struct grub_diskfilter_node *nodes = lv->segments[i].nodes;
+		    grub_size_t node_count = lv->segments[i].node_count;
+
+		    cache->lv->segments[i].nodes = grub_malloc (node_count * sizeof (*nodes));
+		    if (!cache->lv->segments[i].nodes)
+		      {
+			for (j = 0; j < i; ++j)
+			  grub_free (cache->lv->segments[j].nodes);
+			grub_free (cache->lv->segments);
+			cache->lv->segments = NULL;
+			grub_lvm_free_cache_lvs (cache_lvs);
+			goto fail4;
+		      }
+		    grub_memcpy (cache->lv->segments[i].nodes, nodes, node_count * sizeof (*nodes));
+		  }
+
+		if (cache->lv->segments)
+		  {
+		    cache->lv->segment_count = lv->segment_count;
+		    cache->lv->vg = vg;
+		    cache->lv->next = vg->lvs;
+		    vg->lvs = cache->lv;
+		    cache->lv = NULL;
+		  }
+	      }
+	  }
+      }
+
+      grub_lvm_free_cache_lvs (cache_lvs);
       if (grub_diskfilter_vg_register (vg))
 	goto fail4;
     }
-- 
2.16.4


