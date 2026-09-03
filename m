Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B43D0C61DD3
	for <grub-devel@archiver.kernel.org>; Thu,  3 Sep 2026 07:50:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1x22Ck-0007e7-40; Thu, 03 Sep 2026 03:49:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oobitots@cisco.com>)
 id 1x22Ci-0007dz-TZ
 for grub-devel@gnu.org; Thu, 03 Sep 2026 03:49:48 -0400
Received: from alln-iport-6.cisco.com ([173.37.142.93])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oobitots@cisco.com>)
 id 1x22Cg-0004fo-OZ
 for grub-devel@gnu.org; Thu, 03 Sep 2026 03:49:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cisco.com; i=@cisco.com; l=13647; q=dns/txt;
 s=iport01; t=1788421786; x=1789631386;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:mime-version;
 bh=hEaxbaSkrCx4g+DyL2kq/LyS8fID1VSHouPLGk+U/9Q=;
 b=LxOn+dfHjdIaD82WWNIa42bJsW0bp/o1PhMn+vBZd4lwVLTT2qzRE6Av
 tv3kqDRY9oM+ewV3FK/glWLo6SSL2aMHAK//bAeOlHKi0KW6V7lDat66C
 NUTBmS85Oy1ROBkZWzL/UsW0HokbhcOK4EP9iH7WK0/bX5LhX+eSLHKVV
 DxRYYQR+nVyv3iEpnWujfNc47irpyT9Ei6auDmbAJ/ywefvZBXOO58xyF
 qAUIH/CgK5OLksUbS5fIScRTkQ0ZHzMkaX9ZkM2xtgCPeKTRspJeZUMh2
 05VGd5T++l808Lqy6zDkVKwsD4VOVlMH5X+4/TnW5eRQmEZdtr5okWOOj A==;
X-CSE-ConnectionGUID: gCLcM6HZS3aEh7h4fU4foQ==
X-CSE-MsgGUID: wTjiIYTcSRu0kGds2L0DNw==
X-IPAS-Result: =?us-ascii?q?A0CHAwCTJZlq/5AQJK1agS6BK4E9MVOBCAKBERJJiCMDh?=
 =?us-ascii?q?SuIfJ4bgX4PAQEBDQIxIAQBAYUFAo13AiY0CQ4BAgQDAgMBAQEBAQEBAQEBA?=
 =?us-ascii?q?QsBAQUBAQECAQcFgQ4Thk8NkBkBAQEBA3kQAgEIDgMEAQEBLjEdCAIEDgUIg?=
 =?us-ascii?q?nuCHRZBAwECtUgCihx4gTSBAeA6FIE5hT+DHgEBKoE1gl2BI4UVJxuCDYEVQ?=
 =?us-ascii?q?oJpPoFagms8g1eCMASCInoSgXgyIoFBj1hSciIDJjMsAVUTFwsHBYEjQwOBB?=
 =?us-ascii?q?iNLBS0dgSMhHRcXHlgbBgUSICpBRCMDPoERAoFvPyMZNnqBCV6BKylgAQIQF?=
 =?us-ascii?q?0YuFYIIAoJUgSdeAgFJQw4HR1MJJxgLbT03FRkDBIE1BY11B1ofgk6BAl+BJ?=
 =?us-ascii?q?ZQVj2CBfIIhikOVFwoog3aMIpVwF4VbpRKZCKkYAgQCBAUCEAEBBjaBMjwrg?=
 =?us-ascii?q?S5wFYMiCUoZD5cBxzx5PwcCBw8Ck3EBAQ?=
IronPort-PHdr: A9a23:Z6nMzB0vVM3Z/Za1smDPmlBlVkEcU/3cNwoR7N8gk71RN//l9JX5N
 0uZ7vJo3xfFXoTevupNkPGe87vhVmoJ/YubvTgcfYZNWR4IhYRenwEpDMOfT0yuBPXrdCc9W
 s9FUTdY
IronPort-Data: A9a23:OzqMtq8NzAAIDI/cmwp4DrUDwn+TJUtcMsCJ2f8bNWPcYEJGY0x3n
 GAYUGmDPf+KNmL3LttzPY3l80xUuJWHx4BlG1A4+HtEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmE4EzrauS9xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mvyyHjEAX9gWAsYzpPs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2k5FqkT37hXM1oV/
 NEYdzBRYC3fieWPlefTpulE3qzPLeHiOIcZ/3UlxjbDALN+HtbIQr7B4plT2zJYasJmRKmFI
 ZFHL2MxKk2cP3WjOX9PYH46tOCvjHjjdCFDgFmUvqEwpWPUyWSd1ZC9aoWLJ4bbG5o9ckCwu
 V7E/kXIPhohDsHHyhWJ6SiI3sPpgnauMG4VPPjinhJwu3Wc3HEZTREbS1a/ifa/lwi5Qd03F
 qAP0iMqqa538AmgScPwGkXn5nWFpRUbHdFXFoXW9T2w90Yd2C7AbkAsRT9aY9tgv8gzLQHGH
 HfQ9z81LVSDaIGodE8=
IronPort-HdrOrdr: A9a23:ugXwTKDzU09VnBvlHeissseALOsnbusQ8zAXPh9KOH9om52j9/
 xGws576fatskduZJhBo7y90KnpewK7yXcH2/hhAV7CZniohILGFvAZ0WKP+UyFJ8S6zJ8j6U
 4CSdkxNDSTNykGsS+S2mDReLhQoqjjzEnrv5aj854Hd3ASV0gU1XYDNu/tKDwPeOApP+tfKL
 OsouB8i36Lf3MRYs6nBn8DcdTiirTw/q7OUFotPTJizBOBow+JxdfBfiSw71MzQjlPybAt/S
 z/lRDl5qKsive/yhXN/W7e5ZZblbLau5p+7cq35fQ9G3HJsEKFdY5hU7qNsHQeu+e08msnl9
 HKvlMJI9lzw2m5RBD3nTLdny3blBo+4X7rzlGVxVH5p9bieT48A81dwapEbxri7VY6tt0U6t
 MI44vZjesTMfrzplW72zH6bWAtqqNymwt6rQcntQ0abWLZUs4IkWVQxjIPLH5KJlOL1GluKp
 gcMCib3ocXTXqqK1bEo2Jo3NugGl43HhuAXww+n/b96UkNoJi8pHFomPD2WRw7hc8Ao5Uo3Z
 W3Do140L5JVcMYdqR7GaMIRta2EHXERVbWPHuVOkmPLtBMB5vhke++3FwO3pDgRLUYiJ8p3J
 jRWlJRsmA/P0roFM2VxZVOthTAWn+0UzjhwtxXo8ERgMyxeJP7dSmYDFw+mcqppPsSRsXdRv
 aoIZpTR/vuN3HnF4pF1xD3H5NSNX4dWssIvctTYSPCnuvbbonx8uDLevfaI7TgVT4iR2PkG3
 MGGCP+Ic1Rh3rbE0MQQCKhLU8FVnaPiq6YSpKqitT74LJ9QrFxjg==
X-Talos-CUID: 9a23:KF6ZVmy8brGxf2iYrC1JBgUbMeQuVyP9/kyLKmK4VmY1RoDJR1iprfY=
X-Talos-MUID: 9a23:0RWY9QnFFSune+0WQD4xdnp9CMVpwpWSA3s3jM0FlMWfbwgoFxGC2WE=
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-07.cisco.com ([173.36.16.144])
 by alln-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 03 Sep 2026 07:49:42 +0000
Received: from alln-opgw-3.cisco.com (alln-opgw-3.cisco.com [173.37.147.251])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by alln-l-core-07.cisco.com (Postfix) with ESMTPS id 830DE180001F6
 for <grub-devel@gnu.org>; Thu,  3 Sep 2026 07:49:42 +0000 (GMT)
X-CSE-ConnectionGUID: ZSs6RohbQ7G4gx/49T/kXg==
X-CSE-MsgGUID: kJzxNBJURrGi27Vh2Uji2A==
Authentication-Results: alln-opgw-3.cisco.com;
 dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.25,258,1779148800"; d="scan'208,217";a="63392822"
Received: from mail-northcentralusazon11012006.outbound.protection.outlook.com
 (HELO CH5PR02CU005.outbound.protection.outlook.com) ([40.107.200.6])
 by alln-opgw-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 03 Sep 2026 07:49:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ifoQfUGwkLHr3vlHgxc5BYcP6vgBmOO11g7zvbUqOS9AEWRyFAHZfgkFONyJOb/b/m2CsswaouNtYZ2SfmwEpH7V/piuEUn2zBhLIvDg9x1J3aGpHvED01Y7YB5TdyukATu69asSYsE8FPxD7jLgulScnaVkMtBeN1s2c4JmodhKHKEaJuBlgK6dnz7z9IldjCtHGDtkkxaM2+CR10GOfEwEeD7Tnv502/t1Ku3bMwUNR3g2lxBvfEeHKia7iQBJc3hZCCn34Mxs/cDop973adDdryShluAS1cqIg85vyShwW0b9fj3F+JMlPBx960dYZnYmq7lSuQtge21yaRBVLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hEaxbaSkrCx4g+DyL2kq/LyS8fID1VSHouPLGk+U/9Q=;
 b=tmVke0strls8tVLyGi+ifUiXtfgHn2Yr4feoAwC3ctTmQEWONH262AAU2bkAk/buAGWEAI+IGtXw1ry0UyMv88SXHTDQxJaCijICqwh6p0IS1RGLHqeVFswJeXOPU5Bn2/yihS2mxMG2urtsGd9zaRCUgdy750YZbT7/i1SuouG1yaOs6mVS/1jneoHjFmXQNn9/a8qudpsXyk5IfuEuDhgcdW2OXH+cKuKGU7gcrVb9mVV/MP59NHfksc1+n0x56i6KjuM8Qsf5G7LkJgv0eSp9J45YRs7sOQAJuqO0r3KAhtHtK/jR6FbACaCQe/12VMwfotjWu3Y9oOlzuNkuaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH7PR11MB6401.namprd11.prod.outlook.com (2603:10b6:510:1fb::12)
 by IA3PR11MB9227.namprd11.prod.outlook.com (2603:10b6:208:575::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.360.13; Thu, 3 Sep
 2026 07:49:20 +0000
Received: from PH7PR11MB6401.namprd11.prod.outlook.com
 ([fe80::7dc9:3de8:7206:e18e]) by PH7PR11MB6401.namprd11.prod.outlook.com
 ([fe80::7dc9:3de8:7206:e18e%6]) with mapi id 15.21.0360.008; Thu, 3 Sep 2026
 07:49:19 +0000
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: Failed to build with "-mretpoline"
Thread-Topic: Failed to build with "-mretpoline"
Thread-Index: AQHaW0TRYNNtJZIB3kKcfuRsa0ULd7EWjvoAhaqFWxs=
Date: Thu, 3 Sep 2026 07:49:19 +0000
Message-ID: <PH7PR11MB6401E20C3F7682AEF5682E22D7B72@PH7PR11MB6401.namprd11.prod.outlook.com>
References: <PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2@PH0PR11MB4902.namprd11.prod.outlook.com>
 <20240222152108.2ssco2qqlirv6xuq@tomti.i.net-space.pl>
In-Reply-To: <20240222152108.2ssco2qqlirv6xuq@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH7PR11MB6401:EE_|IA3PR11MB9227:EE_
x-ms-office365-filtering-correlation-id: a12e5d65-d3ba-423a-3cba-08df098fdc81
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|8096899003|10067099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: Y+WcztOQXsK4jIuYuMV7ow1ST5UJWSEEOVSmtA3ascGHDRWiaK2T8y9geSfPhhLkAopuojJ+x4itPY41IJmmBkcio5y46lsbSyMgJ90f3D0LD7eljGnY/IGiDNF0I9FhmeEQ6p8cdtrI8vBse1XIvazj6VMwq5ih/n0Bf4yPVWQvatue5GSM8TurMUBJlzSkfu5XQrDiJyBErQ5ra+yYmHIuegEgOVFpFDbeBjEDFEEukQMnIgTrvmoxgqFIQw4fL9WmZ2Xqo1B48LHM6zWtknvf1qjBzFEOkw4/Kw5S5ThyEIr2jMgQPqoU2jL/lJdAwBT4LgJtNwhe7AV9hor8EO2pHVaAL3Veyj8Ljp4d+h8TDqrIRa+oyzO9kdR3KdjJpIeXuUIv3hBvzsqQ9T3QMMMypE433qTbGBxBR6t6wIJ8L49FuO+mr4WHfGqqLBVVbAVQlWfd+PnPpmp7cO9pl8AjO7U6NRPHr1Drsaheo0MJowH2fxMiM+9PX/hP1xWSUjGC7KY8BU50WEP19HzSlnnCPV6PnUjVyn985OkS81nUtyNI4W7J9iS2HcuP4V38G94X2hRZzkcIF7AQJm2RGTe54njW5y+VdiEE9lm6hwrXw+4D3lwGixxfHCqMg4wLsBeE226E3OQG9BVBuMbpJlKggCZF/MiJFJv5EmM8TACGL5oD468DUxWRFvTu0MK7+MkvvLSUaD7IYf9RZN8iPiJh5l+h1PB0bJO37wy5lU4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6401.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(8096899003)(10067099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?ckSAUnemwpLPMZ9AS7t2yTIjIav3dIV131mvFo4FY2yaT8xgSeMuH+iPcx?=
 =?iso-8859-1?Q?AooQVAHbtzD0c/F4vKwhFi65+eqWH7fgtq+nmdAJKlDhmnaUWqROygE8tB?=
 =?iso-8859-1?Q?pR7e4RnEygXWc61eWTtWpyTR5JJLJWcP+B5CPNf8YyX8a3aGgQgSo1SGzt?=
 =?iso-8859-1?Q?4KAJefgfM5VvrSC+JKxAPTxrBV1AlkTPop/fr4AgLT/kVKzrQfSH6d+vyv?=
 =?iso-8859-1?Q?ks2j4Nzeu/z1V/U0h8nrZrv/P8d91bhsAcuhes/lKzqX9Ynv5knz2TzhQU?=
 =?iso-8859-1?Q?/+8vecM8nCpSGStT+Mi7prnEKq5Tk1hrwX3H0+1fj6wJ+rjLRpohRErxdg?=
 =?iso-8859-1?Q?/rPbvc9+j264Vnp9gRN0ceTUe/dmrYTveJIIss5DPDPZR+yvQ65kmOjsL1?=
 =?iso-8859-1?Q?rrQuqASAr3yJakz7iZYiMxJW71I2hpsXkuzEHg/H4VZWD0olcDLShnG/9w?=
 =?iso-8859-1?Q?gHqyFOfaFq7/9VlUjnfaFiO78xkKB3dArvDGG+Mctw53jiv86OFYHufjFT?=
 =?iso-8859-1?Q?THzXYkpRPk/ID1oWoVPN0Vs9Q1tZxpc5+xQS2+9RgLua+qUOq+aoiBnlVi?=
 =?iso-8859-1?Q?Usd34R99nWtHDBy6pIjJ5Rnn4C62s6FTqFj5OmgwTSmbDT/8bdjMNgmNWw?=
 =?iso-8859-1?Q?v+PosZTA9obT60eLcVs4NOlz7NqVOcnbuxpMExqFQ995Wk8YU60TiGTi8/?=
 =?iso-8859-1?Q?XSfRxCJtjr+mKpo0NLhgQG8CO4keanWHdqukniEoTq2ZHS5WuMWO9RRy+r?=
 =?iso-8859-1?Q?SkeFNjGAfi9BnLnUkXR1WPqyOly4WjqOGwplueYMsrSyvkOpkLjDTVLBEp?=
 =?iso-8859-1?Q?6QBBlbU2CYovErmxlg7SRKmtamq+PCpl2B1vOynv5IA8vkr03mML1Xvyrq?=
 =?iso-8859-1?Q?zjObF5Fbb/cgTumbux2yU6q9buzPTOF3DMEnFvJEBLyNirm2i8Nc/2brg3?=
 =?iso-8859-1?Q?/N9Lgz+/ONaxdqzWtl+AKaoAGmtqUJZmvcydDBD+JDvb+FrIYDvP6PT9Kl?=
 =?iso-8859-1?Q?dNbvKlj4X53HQ78jkX01hgMOD0ffpHFqU7oNM5hKoEW2a39by60yVSVwvW?=
 =?iso-8859-1?Q?HhmBGM7D3i3J6KgNBFADtE59p4UgdGr1VZZYmenAAfBSa2PwxxVKkzu34k?=
 =?iso-8859-1?Q?Wz7DvSOxlkk2wzKXsW+1fNsX+9H36JMDVuwoQceseYVlzVfgfzBfzsYSKc?=
 =?iso-8859-1?Q?tEPCKg8Zrvq2gS2jCEyaj5oByYuAxUbTqnUIxbtUUEnro5P5iYHL1Xt4yL?=
 =?iso-8859-1?Q?Vd67NhZCh3vcQWk5/ttttozYMbXYxkEG5uR9so2cEkjeIkei15YEOcyxQ7?=
 =?iso-8859-1?Q?4LaYTbBKSxxrMsilCTszydgJR9dnyqagP1awKjL8ljQmod7yWHzSlDtoKu?=
 =?iso-8859-1?Q?DxKyWLdqr8yOFS5U+0ne+cnaP8T/D5JVUVWRIsZpXJgvvRxe7mEKM28m4X?=
 =?iso-8859-1?Q?8vn6Dhr9164lC+ki5sCQcHwECfB5YyUCyEP1a2mFCVPx852V0FzA2NiIkp?=
 =?iso-8859-1?Q?dvOtEyIo9s0KgldOuVlg9fwfbs+jObC2wza4QhREXJ7RjO/QGbBGnbKnpC?=
 =?iso-8859-1?Q?KpaiT2j49nqES2JHUQ0bxtma8Vfs2kab1QBG0sCMdQoIT3m/P+OHwVA9ui?=
 =?iso-8859-1?Q?u2Sza6R7VuiyOhCKHlEKOx+PZOBtC4UMCvvrezV343iOQaeY59Tc9RVhkD?=
 =?iso-8859-1?Q?xx9Kmp2ttubBggRSC8bTIsDJSJbqVJRkP9aOpRq3CryMuYCTkKOJdU8+59?=
 =?iso-8859-1?Q?NnSLIOebMrRDLT0zcCss0OmlxqnFGurLgLiTq9POJrRdaZ?=
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: 0HsmRibpMuzAqsSqB33gneZSMClHKjQrw8YHl8NF54VJ3tRiciEoYmScTWa6ah0PtlWGmsudQ0aB1eJiiK1K7SKpFDl9Ql2vf48Ducx0aHCv/fkdEcN5E3m1o3DLKNoQO1OIGeE/UZ26eXcIs1JvUSz+6rUFzrY3tMb/JtJAbl/GARyxG/kHWCF8KV8NQS0AVfps04boZE2U04aStaVsU2B79DbaOTuFHGesa+qoSECRWdJnXdF8aY2vakScysq57imazFqlMgeOIRMGbhO/1jb4ORMSD8QoQHZsqPVB7ezAe76jDp+6Fs/8/uYIFNClUhuhlY1Kb3hiXS13oARPhQ==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6401.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a12e5d65-d3ba-423a-3cba-08df098fdc81
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Sep 2026 07:49:19.4287 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: weXP3AgKCdj7JCEIlQE5tWLuoCtTiUOPiedmz6M4cYnYEo4eIm6FR69Qyh8h6jqO2hRjVnKa30NnuxC4rH6NPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9227
X-Outbound-Client-TLS: ANONYMOUS; alln-opgw-3.cisco.com [173.37.147.251];
 TLSv1.3; TLS_AES_256_GCM_SHA384; 256
X-Outbound-SMTP-Client: 173.37.147.251, alln-opgw-3.cisco.com
X-Outbound-Node: alln-l-core-07.cisco.com
Received-SPF: pass client-ip=173.37.142.93; envelope-from=oobitots@cisco.com;
 helo=alln-iport-6.cisco.com
X-Spam_score_int: -118
X-Spam_score: -11.9
X-Spam_bar: -----------
X-Spam_report: (-11.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_NONE=0.001, T_SPF_HELO_PERMERROR=0.01,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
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
From: "Oleksiy Obitotskyy -X \(oobitots - GLOBALLOGIC INC at Cisco\) via
 Grub-devel" <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "Oleksiy Obitotskyy -X \(oobitots - GLOBALLOGIC INC at Cisco\)"
 <oobitots@cisco.com>, "grub-devel@gnu.org" <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1823664910677676974=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1823664910677676974==
Content-Language: en-US
Content-Type: multipart/alternative;
	boundary="_000_PH7PR11MB6401E20C3F7682AEF5682E22D7B72PH7PR11MB6401namp_"

--_000_PH7PR11MB6401E20C3F7682AEF5682E22D7B72PH7PR11MB6401namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Sorry for the delay.
I'm return back to this issue.

Here is the problem:

  *
clang with -mretpoline generates weak __llvm_retpoline_* symbols in every G=
RUB unit/module
  *
dependency generator (genmoddep.awk) incorrectly treats these common symbol=
s as duplicate module-owned symbols

```
...
| mv syminfo.lst.new syminfo.lst
| cat syminfo.lst | sort | gawk -f ../../grub-2.12/grub-core/genmoddep.awk =
> moddep.lst || (rm -f moddep.lst; exit 1)
| __llvm_retpoline_eax in adler32 is duplicated in acpi
| __llvm_retpoline_ecx in adler32 is duplicated in acpi
| __llvm_retpoline_edi in adler32 is duplicated in acpi
| __llvm_retpoline_edx in adler32 is duplicated in acpi
| __llvm_retpoline_eax in affs is duplicated in adler32
| __llvm_retpoline_ecx in affs is duplicated in adler32
| __llvm_retpoline_edi in affs is duplicated in adler32
| __llvm_retpoline_edx in affs is duplicated in adler32
| __llvm_retpoline_eax in afs is duplicated in affs
| __llvm_retpoline_ecx in afs is duplicated in affs
| __llvm_retpoline_edi in afs is duplicated in affs
| __llvm_retpoline_edx in afs is duplicated in affs
...
| __llvm_retpoline_eax in zstd is duplicated in zfsinfo
| __llvm_retpoline_ecx in zstd is duplicated in zfsinfo
| __llvm_retpoline_edi in zstd is duplicated in zfsinfo
| __llvm_retpoline_edx in zstd is duplicated in zfsinfo
| make[3]: *** [Makefile:51201: moddep.lst] Error 1
```

Regards,
Oleksiy


________________________________
From: Daniel Kiper <dkiper@net-space.pl>
Sent: Thursday, February 22, 2024 16:21
To: Oleksiy Obitotskyi -X (oobitots - GLOBALLOGIC INC at Cisco) <oobitots@c=
isco.com>
Cc: grub-devel@gnu.org <grub-devel@gnu.org>
Subject: Re: Failed to build with "-mretpoline"

Hi,

On Fri, Feb 09, 2024 at 10:48:24AM +0000, Oleksiy Obitotskyi -X (oobitots -=
 GLOBALLOGIC INC at Cisco) via Grub-devel wrote:
> Hi,
>
> We are bulding grub with clang that use -mretpoline option. This leads to
> symbols __llvm_retpoline_[eax/ecx/edx, etc.] generated into binaries. And
> caused  duplicates error during moddep.lst creation.
> I'm not sure if this fix will be a bit project specific?
>
> diff --git a/grub-core/genmoddep.awk b/grub-core/genmoddep.awk
> index 2474363..f859854 100644
> --- a/grub-core/genmoddep.awk
> +++ b/grub-core/genmoddep.awk
> @@ -18,7 +18,7 @@ BEGIN {
> {
> if ($1 =3D=3D "defined") {
> - if ($3 !~ /^\.refptr\./ && $3 in symtab) {
> + if ($3 !~ /__llvm_retpoline_.*/ && $3 !~ /^\.refptr\./ && $3 in symtab)=
 {
> printf "%s in %s is duplicated in %s\n", $3, $2, symtab[$3] >"/dev/stderr=
";
> error++;
> }

Could you explain why do you use -mretpoline to compile GRUB?
What is your use case?

Daniel

--_000_PH7PR11MB6401E20C3F7682AEF5682E22D7B72PH7PR11MB6401namp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Sorry for the delay.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
I'm return back to this issue.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Here is the problem:</div>
<ul data-editing-info=3D"{&quot;applyListStyleFromLevel&quot;:false,&quot;u=
norderedStyleType&quot;:2}" style=3D"margin-top: 0px; margin-bottom: 0px;">
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0); margin=
-top: 0px; margin-bottom: 0px; list-style-type: &quot;- &quot;;">
<div class=3D"elementToProof" role=3D"presentation">clang with -mretpoline =
generates weak __llvm_retpoline_* symbols in every GRUB unit/module</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0); m=
argin-top: 0px; margin-bottom: 0px; list-style-type: &quot;- &quot;;">
<div class=3D"elementToProof" role=3D"presentation">dependency generator (g=
enmoddep.awk) incorrectly treats these common symbols as duplicate module-o=
wned symbols</div>
</li></ul>
<div style=3D"margin-top: 0px; margin-bottom: 0px; font-family: Aptos, Apto=
s_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-s=
ize: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"margin-top: 0px; margin-bottom: 0px;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"margin-top: 0px; margin-bottom: 0px;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
...</div>
<div class=3D"elementToProof" style=3D"margin-top: 0px; margin-bottom: 0px;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
| mv syminfo.lst.new syminfo.lst</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| cat syminfo.lst | sort | gawk -f ../../grub-2.12/grub-core/genmoddep.awk =
&gt; moddep.lst || (rm -f moddep.lst; exit 1)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_eax in adler32 is duplicated in acpi</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_ecx in adler32 is duplicated in acpi</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_edi in adler32 is duplicated in acpi</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_edx in adler32 is duplicated in acpi</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_eax in affs is duplicated in adler32</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_ecx in affs is duplicated in adler32</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_edi in affs is duplicated in adler32</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_edx in affs is duplicated in adler32</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_eax in afs is duplicated in affs</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_ecx in afs is duplicated in affs</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_edi in afs is duplicated in affs</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
| __llvm_retpoline_edx in afs is duplicated in affs</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
...</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_eax in zstd is duplicated in zfsinfo</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_ecx in zstd is duplicated in zfsinfo</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_edi in zstd is duplicated in zfsinfo</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
| __llvm_retpoline_edx in zstd is duplicated in zfsinfo</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
| make[3]: *** [Makefile:51201: moddep.lst] Error 1</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div style=3D"margin-top: 0px; margin-bottom: 0px; font-family: Aptos, Apto=
s_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-s=
ize: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"margin-top: 0px; margin-bottom: 0px;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Regards,</div>
<div class=3D"elementToProof" style=3D"margin-top: 0px; margin-bottom: 0px;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Oleksiy</div>
<div class=3D"elementToProof"><br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Arial, Helveti=
ca, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div class=3D"elementToProof" style=3D"font-family: Calibri, Arial, Helveti=
ca, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<b>From:</b> Daniel Kiper &lt;dkiper@net-space.pl&gt;<br>
<b>Sent:</b> Thursday, February 22, 2024 16:21<br>
<b>To:</b> Oleksiy Obitotskyi -X (oobitots - GLOBALLOGIC INC at Cisco) &lt;=
oobitots@cisco.com&gt;<br>
<b>Cc:</b> grub-devel@gnu.org &lt;grub-devel@gnu.org&gt;<br>
<b>Subject:</b> Re: Failed to build with &quot;-mretpoline&quot;</div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Arial, Helveti=
ca, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-size: 11pt;">Hi,<br>
<br>
On Fri, Feb 09, 2024 at 10:48:24AM +0000, Oleksiy Obitotskyi -X (oobitots -=
 GLOBALLOGIC INC at Cisco) via Grub-devel wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; We are bulding grub with clang that use -mretpoline option. This leads=
 to<br>
&gt; symbols __llvm_retpoline_[eax/ecx/edx,&nbsp;etc.] generated into&nbsp;=
binaries. And<br>
&gt; caused&nbsp; duplicates error during moddep.lst creation.<br>
&gt; I'm not sure if this fix will be a bit project specific?<br>
&gt;<br>
&gt; diff --git a/grub-core/genmoddep.awk b/grub-core/genmoddep.awk<br>
&gt; index 2474363..f859854 100644<br>
&gt; ---&nbsp;a/grub-core/genmoddep.awk<br>
&gt; +++&nbsp;b/grub-core/genmoddep.awk<br>
&gt; @@ -18,7 +18,7 @@ BEGIN {<br>
&gt; {<br>
&gt; if ($1 =3D=3D &quot;defined&quot;) {<br>
&gt; - if ($3 !~ /^\.refptr\./ &amp;&amp;&nbsp;$3 in&nbsp;symtab) {<br>
&gt; + if ($3 !~ /__llvm_retpoline_.*/ &amp;&amp;&nbsp;$3 !~ /^\.refptr\./ =
&amp;&amp;&nbsp;$3 in&nbsp;symtab) {<br>
&gt; printf &quot;%s in %s is duplicated in %s\n&quot;,&nbsp;$3,&nbsp;$2,&n=
bsp;symtab[$3] &gt;&quot;/dev/stderr&quot;;<br>
&gt; error++;<br>
&gt; }<br>
<br>
Could you explain why do you use -mretpoline to compile GRUB?<br>
What is your use case?<br>
<br>
Daniel</div>
</body>
</html>

--_000_PH7PR11MB6401E20C3F7682AEF5682E22D7B72PH7PR11MB6401namp_--


--===============1823664910677676974==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1823664910677676974==--

