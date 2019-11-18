Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iWdKp-0005bD-Uy
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2019 04:28:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57771)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <MChang@suse.com>) id 1iWdKm-0005aC-9F
 for grub-devel@gnu.org; Mon, 18 Nov 2019 04:28:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1iWdKi-0002AS-40
 for grub-devel@gnu.org; Mon, 18 Nov 2019 04:28:34 -0500
Received: from m4a0040g.houston.softwaregrp.com ([15.124.2.86]:60023)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1iWdKh-0002AB-TV
 for grub-devel@gnu.org; Mon, 18 Nov 2019 04:28:32 -0500
Received: FROM m4a0040g.houston.softwaregrp.com (15.120.17.146) BY
 m4a0040g.houston.softwaregrp.com WITH ESMTP FOR grub-devel@gnu.org;
 Mon, 18 Nov 2019 09:27:26 +0000
Received: from M9W0068.microfocus.com (2002:f79:bf::f79:bf) by
 M4W0334.microfocus.com (2002:f78:1192::f78:1192) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Mon, 18 Nov 2019 09:27:30 +0000
Received: from NAM01-SN1-obe.outbound.protection.outlook.com (15.124.72.12) by
 M9W0068.microfocus.com (15.121.0.191) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Mon, 18 Nov 2019 09:27:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QdlAqsrP3Y8Sft7PBC2fGQ/raBpUWJNyq4vXmduFjShCU0vs2RHlnSJHPua+v00pKIvo/c45L+XEpTc+aTRhSO+KbWHhadJNSojkIAIwX3tUxcicNSA7cdkp1NTMLwqSPO3b1kO9kJG8lnsZlVMwIBC0I5JLlAb35nIp73PTFGegyJ3jdve+jnM0xc/2Z/a5WljFJq4SZJp4k/dmVDWHz+1fdr1ZjIioeHCg+JhtSbl0/WzMLzoJn0aHQ8W8PeF5iF+X7NuFFBFSPUYJScgsNSns/QBJkdD2R2858VNt1JC91yC0WqigcEARocygSFjzxE6WRwHpVUjNAx4UwBU7mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5besAPZmaGEpAgCZTb7B4CLQqbn99VU6iy+h2Q2gbJk=;
 b=mcvlOolMIjt0jNLdGzFGtlIj35l1wyhmNrM0GJ2/ruzmJWKB/yJuHHvrM73RiU396gYOBQkKM5ysKCbmUUiqGmJd/sXuztaqRUkPcKGzsOhJYL/TpVs3qaQyrC28c53jE2Is4p25HFwQ84p7wSx1kcBpVEUOyqZVo5mG8ZcC5KwkyMwSBm3Ju2NHZc5J0gP6EZsES4s6+4v8QPf1AVeicb813t7k2Yu8GqaG66Jn5BT9CLMg/oAmSffQcs+rMBC8BZ2frKHytrDVHoceXbAtboBjWsYfy2p1q9Pvjm+pL/lWWNlfudiHfFGhHMeg+n+ywCOiNhJD1K4lQCZn/k8BYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Received: from BY5PR18MB3122.namprd18.prod.outlook.com (10.255.139.11) by
 BY5PR18MB3329.namprd18.prod.outlook.com (10.255.137.30) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2451.23; Mon, 18 Nov 2019 09:27:29 +0000
Received: from BY5PR18MB3122.namprd18.prod.outlook.com
 ([fe80::297d:fc41:ae2a:13d9]) by BY5PR18MB3122.namprd18.prod.outlook.com
 ([fe80::297d:fc41:ae2a:13d9%5]) with mapi id 15.20.2451.029; Mon, 18 Nov 2019
 09:27:29 +0000
From: Michael Chang <MChang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2] lvm: add lvm cache logical volume handling
Thread-Topic: [PATCH v2] lvm: add lvm cache logical volume handling
Thread-Index: AQHVk7wDMbTUyTUE90KAo75e0VEgM6eJMMuAgAeMfQA=
Date: Mon, 18 Nov 2019 09:27:28 +0000
Message-ID: <20191118092720.GB22406@mazu>
References: <20191105093249.29959-1-mchang@suse.com>
 <20191113141041.ti7rybl7ot5vbigy@tomti.i.net-space.pl>
In-Reply-To: <20191113141041.ti7rybl7ot5vbigy@tomti.i.net-space.pl>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-clientproxiedby: HK0PR01CA0036.apcprd01.prod.exchangelabs.com
 (2603:1096:203:3e::24) To BY5PR18MB3122.namprd18.prod.outlook.com
 (2603:10b6:a03:1af::11)
authentication-results: spf=none (sender IP is )
 smtp.mailfrom=MChang@suse.com; 
x-ms-exchange-messagesentrepresentingtype: 1
x-originating-ip: [60.251.47.116]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: 13daaea7-7a14-457d-14c1-08d76c0986f6
x-ms-traffictypediagnostic: BY5PR18MB3329:
x-ms-exchange-transport-forked: True
x-microsoft-antispam-prvs: <BY5PR18MB3329F1722FE27321F04BEB22AB4D0@BY5PR18MB3329.namprd18.prod.outlook.com>
x-ms-oob-tlc-oobclassifiers: OLM:7691;
x-forefront-prvs: 0225B0D5BC
x-forefront-antispam-report: SFV:NSPM;
 SFS:(10019020)(4636009)(7916004)(136003)(39860400002)(366004)(346002)(396003)(376002)(199004)(189003)(51444003)(478600001)(6116002)(476003)(25786009)(446003)(80792005)(11346002)(3846002)(71200400001)(55236004)(6306002)(102836004)(6506007)(71190400001)(386003)(6512007)(9686003)(8676002)(6436002)(316002)(486006)(33656002)(76176011)(6486002)(99286004)(1076003)(2906002)(66066001)(5660300002)(86362001)(229853002)(256004)(14444005)(8936002)(52116002)(33716001)(186003)(66946007)(66476007)(66446008)(64756008)(81156014)(81166006)(66556008)(14454004)(7736002)(6916009)(966005)(305945005)(26005)(6246003)(403724002);
 DIR:OUT; SFP:1102; SCL:1; SRVR:BY5PR18MB3329;
 H:BY5PR18MB3122.namprd18.prod.outlook.com; FPR:; SPF:None; LANG:en;
 PTR:InfoNoRecords; A:1; MX:1; 
received-spf: None (protection.outlook.com: suse.com does not designate
 permitted sender hosts)
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: 6vF/qDeMsWEyC1InwHUGUl6MdYr2EhOypoLiRXHlC4ThhZiRuRs2a4+hzQam7vkiSo3x3IZ6+MQKOmGTLFG7bPmD/IoSbPvAU7dTcOlMQPz7rfI+F7s9PnvZ1TjmusQ3DywtcsFsoLNiMj/1NKX5ekkMB/7c6n2wmLzYILknNy9kmj4kCLXKy576k9/NSeTB9W9UvLehEotY7jSBh1/M4cvJ009GXWp1cfaj/XGvXDrbKWjwG3OZAvTEgSMhppCqDL45Ji/JaMdX8d8ZdoxxinPgB3PNrQZ/x6h3GL+SpfT7UD+5cRKA8uUHXGugIMUyDrqNA1vpDmlvPvKt/lphZTUffL9B6MTxWpVe2Ami5lxXErvhsRdbWz2mKXwKqSUSeHiQeOTbCUGu708ujjvl6B+hatUire0mvZaHIodytHAfKZvEP9AzKapMR/PiaCfd
Content-Type: text/plain; charset="us-ascii"
Content-ID: <A546DE2630DCC44285EF808BE1640693@namprd18.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-Network-Message-Id: 13daaea7-7a14-457d-14c1-08d76c0986f6
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Nov 2019 09:27:29.0822 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /1kh+WZlW27WiB6g26fA6cqj4ZqVw8bP26Kj+1bGD4P1aSfoaXqiRb1sRbzaJOvs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR18MB3329
X-OriginatorOrg: suse.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 15.124.2.86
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
X-List-Received-Date: Mon, 18 Nov 2019 09:28:38 -0000

On Wed, Nov 13, 2019 at 03:10:41PM +0100, Daniel Kiper wrote:
> On Tue, Nov 05, 2019 at 09:33:00AM +0000, Michael Chang wrote:
> > The lvm cache logical volume is the logical volume consisting of the
> > original and the cache pool logical volume. The original is usually on =
a
> > larger and slower storage device while the cache pool is on a smaller
> > and faster one. The performance of the original volume can be improved
> > by storing the frequently used data on the cache pool to utilize the
> > greater performance of faster device.
> >
> > The default cache mode "writethrough" ensures that any data written wil=
l
> > be stored both in the cache and on the origin LV, therefore grub can go
> > straight to read the original lv as no data loss is guarenteed.
> >
> > The second cache mode is "writeback", which delays writing from the
> > cache pool back to the origin LV to have increased performance. The
> > drawback is potential data loss if losing the associated cache device.
> >
> > During the boot time grub reads the LVM offline i.e. LVM volumes are no=
t
> > activated and mounted, IMHO it should be fine to read directly from
> > original lv since all cached data should have been flushed back in the
> > process of taking it offline.
>=20
> s/, IMHO/. Hence,/?

Yes, to be more straight forward here. :)

>=20
> > Signed-off-by: Michael Chang <mchang@suse.com>
> > ---
> >
> > Changes since v2:
> >  * Move struct cache_lv definition to the beginning of file
> >  * Add handling when grub_(zalloc|malloc|strdup) etc failed
> >
> >  grub-core/disk/lvm.c | 149 +++++++++++++++++++++++++++++++++++++++++++=
++++++++
> >  1 file changed, 149 insertions(+)
> >
> > diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
> > index 7b265c780..e296b49e3 100644
> > --- a/grub-core/disk/lvm.c
> > +++ b/grub-core/disk/lvm.c
> > @@ -33,6 +33,14 @@
> >
> >  GRUB_MOD_LICENSE ("GPLv3+");
> >
> > +struct cache_lv
> > +{
> > +  struct grub_diskfilter_lv *lv;
> > +  char *cache_pool;
> > +  char *origin;
> > +  struct cache_lv *next;
> > +};
> > +
> >  =0C
> >  /* Go the string STR and return the number after STR.  *P will point
> >     at the number.  In case STR is not found, *P will be NULL and the
> > @@ -242,6 +250,8 @@ grub_lvm_detect (grub_disk_t disk,
> >
> >    if (! vg)
> >      {
> > +      struct cache_lv *cache_lvs =3D NULL;
> > +
> >        /* First time we see this volume group. We've to create the
> >  	 whole volume group structure. */
> >        vg =3D grub_malloc (sizeof (*vg));
> > @@ -671,6 +681,79 @@ grub_lvm_detect (grub_disk_t disk,
> >  			  seg->nodes[seg->node_count - 1].name =3D tmp;
> >  			}
> >  		    }
> > +		  else if (grub_memcmp (p, "cache\"",
> > +				   sizeof ("cache\"") - 1) =3D=3D 0)
> > +		    {
> > +		      struct cache_lv *cache;
> > +
> > +		      char *p2, *p3;
> > +		      grub_ssize_t sz;
> > +
> > +		      if (!(cache =3D grub_zalloc (sizeof (*cache))))
> > +			goto cache_lv_fail;
>=20
> cache =3D grub_zalloc (sizeof (*cache));
> if (!cache)
>   goto cache_lv_fail;
>=20
> ...and below please...

No problem.

>=20
> > +		      if (!(cache->lv =3D grub_zalloc (sizeof (*cache->lv))))
> > +			goto cache_lv_fail;
> > +		      grub_memcpy (cache->lv, lv, sizeof (*cache->lv));
> > +
> > +		      if (lv->fullname)
> > +			if (!(cache->lv->fullname =3D grub_strdup (lv->fullname)))
> > +			  goto cache_lv_fail;
> > +		      if (lv->idname)
> > +			if (!(cache->lv->idname =3D grub_strdup (lv->idname)))
> > +			  goto cache_lv_fail;
> > +		      if (lv->name)
> > +			if (!(cache->lv->name =3D grub_strdup (lv->name)))
> > +			  goto cache_lv_fail;
> > +
> > +		      skip_lv =3D 1;
> > +
> > +		      if (!(p2 =3D grub_strstr (p, "cache_pool =3D \"")))
> > +			goto cache_lv_fail;
> > +
> > +		      if (!(p2 =3D grub_strchr (p2, '"')))
> > +			goto cache_lv_fail;
> > +
> > +		      p3 =3D ++p2;
> > +		      if (!(p3 =3D grub_strchr (p3, '"')))
> > +			goto cache_lv_fail;
> > +
> > +		      sz =3D p3 - p2;
> > +
> > +		      if (!(cache->cache_pool =3D grub_malloc (sz + 1)))
> > +			goto cache_lv_fail;
> > +		      grub_memcpy (cache->cache_pool, p2, sz);
> > +		      cache->cache_pool[sz] =3D '\0';
> > +
> > +		      if (!(p2 =3D grub_strstr (p, "origin =3D \"")))
> > +			goto cache_lv_fail;
> > +
> > +		      if (!(p2 =3D grub_strchr (p2, '"')))
> > +			goto cache_lv_fail;
> > +
> > +		      p3 =3D ++p2;
> > +		      if (!(p3 =3D grub_strchr (p3, '"')))
> > +			goto cache_lv_fail;
> > +
> > +		      sz =3D p3 - p2;
> > +
> > +		      if (!(cache->origin =3D grub_malloc (sz + 1)))
> > +			goto cache_lv_fail;
> > +		      grub_memcpy (cache->origin, p2, sz);
> > +		      cache->origin[sz] =3D '\0';
> > +
> > +		      cache->next =3D cache_lvs;
> > +		      cache_lvs =3D cache;
> > +		      break;
> > +
> > +		    cache_lv_fail:
> > +		      grub_free (cache->origin);
>=20
> This will crash the GRUB if first grub_zalloc() fails...

You are right, and sorry for the mistake. I'll fix in next version.

>=20
> > +		      grub_free (cache->cache_pool);
> > +		      grub_free (cache->lv->fullname);
> > +		      grub_free (cache->lv->idname);
> > +		      grub_free (cache->lv->name);
> > +		      grub_free (cache);
> > +		      break;
> > +		    }
> >  		  else
> >  		    {
> >  #ifdef GRUB_UTIL
> > @@ -747,6 +830,72 @@ grub_lvm_detect (grub_disk_t disk,
> >  	      }
> >
> >        }
> > +
> > +      {
> > +	struct cache_lv *cache;
> > +
> > +	for (cache =3D cache_lvs; cache; cache =3D cache->next)
> > +	  {
> > +	    struct grub_diskfilter_lv *lv;
> > +
> > +	    for (lv =3D vg->lvs; lv; lv =3D lv->next)
> > +	      {
> > +		if (grub_strcmp (lv->name, cache->origin) =3D=3D 0)
> > +		  break;
> > +	      }
>=20
> You can drop these curly brackets.

OK.

>=20
> > +	    if (lv)
> > +	      {
> > +		if (!(cache->lv->segments =3D grub_malloc (lv->segment_count * sizeo=
f (*lv->segments))))
> > +		  continue;
>=20
> Why do you silently ignore grub_malloc() failure?

I think the boot process may be able to carry on as the cached lv could
be optional. But after thinking it twice turns out to be pretty lame
excuse as grub_malloc failure is fatal and no point to continue. I'll
fix this in next version.

>=20
> > +		grub_memcpy (cache->lv->segments, lv->segments, lv->segment_count * =
sizeof (*lv->segments));
> > +
> > +		for (i =3D 0; i < lv->segment_count; ++i)
> > +		  {
> > +		    struct grub_diskfilter_node *nodes =3D lv->segments[i].nodes;
> > +		    grub_size_t node_count =3D lv->segments[i].node_count;
>=20
> Please add an empty line here.

OK.

>=20
> > +		    if (!(cache->lv->segments[i].nodes =3D grub_malloc (node_count *=
 sizeof (*nodes))))
> > +		      {
>=20
> I think that you should print an error here too.

OK. I'll do in next version.

>=20
> > +			for (j =3D 0; j < i; ++j)
> > +			  grub_free (cache->lv->segments[j].nodes);
> > +			grub_free (cache->lv->segments);
> > +			cache->lv->segments =3D NULL;
> > +			break;
> > +		      }
> > +		    grub_memcpy (cache->lv->segments[i].nodes, nodes, node_count * s=
izeof (*nodes));
> > +		  }
> > +
> > +		if (cache->lv->segments)
> > +		  {
> > +		    cache->lv->segment_count =3D lv->segment_count;
> > +		    cache->lv->vg =3D vg;
> > +		    cache->lv->next =3D vg->lvs;
> > +		    vg->lvs =3D cache->lv;
> > +		    cache->lv =3D NULL;
>=20
> Why do you need to set cache->lv to NULL?

The cache->lv is prepended to vg->lvs list so removing its reference by
the cache->lv to avoid being cleaned up later made to the cache lv list.

>=20
> > +		  }
> > +	      }
> > +	  }
> > +
> > +	  while ((cache =3D cache_lvs))
> > +	    {
> > +	      cache_lvs =3D cache_lvs->next;
> > +
> > +	      if (cache->lv)
> > +		{
> > +		  for (i =3D 0; i < cache->lv->segment_count; ++i)
> > +		    if (cache->lv->segments)
> > +		      grub_free (cache->lv->segments[i].nodes);
> > +		  grub_free (cache->lv->segments);
> > +		  grub_free (cache->lv->fullname);
> > +		  grub_free (cache->lv->idname);
> > +		  grub_free (cache->lv->name);
> > +		}
> > +	      grub_free (cache->lv);
> > +	      grub_free (cache->origin);
> > +	      grub_free (cache->cache_pool);
> > +	      grub_free (cache);
> > +	    }
> > +      }
> > +
> >        if (grub_diskfilter_vg_register (vg))
> >  	goto fail4;
>=20
> Daniel

Thanks for review and feedback.

Regards,
Michael

>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

