Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3324BD2F352
	for <grub-devel@archiver.kernel.org>; Tue, 13 Jan 2026 19:24:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfjzT-0005MQ-SY; Tue, 13 Jan 2026 14:23:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vfjzP-0004E4-79
 for grub-devel@gnu.org; Tue, 13 Jan 2026 14:23:39 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vfjzM-00019x-O9
 for grub-devel@gnu.org; Tue, 13 Jan 2026 14:23:38 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 60DFxeo02419350; Tue, 13 Jan 2026 19:23:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=urpcY8Nmq+qJ/lFuIy39Bgq3u8a5nyR7bfcLlxhKIsU=; b=
 VTx48lLRV5YJiRqJ10msGut3k0j4gtnF0y24pijBh8vcO8+PmgcJONB+XZExrP4f
 cHs1BIvoUD8JGRm0ggAWQYXB9iQgVQtTQdvUfOdqkiLGG2H4oZk0VVMVwwu/pEvI
 JaKaouGxaVKZRasIJQ1GbhBhgoP1Jn6sEs5aiOzWqSmGgnJyOOlp3IAt2VTVt0LG
 XSrsTDDwbGX04yUsB4CShIiVvp+56g+WizuvM0vq85CJ74Cq/MsmdI9OiA8y2jlf
 pyvhWeLMIvV+lBFkgHSAI9G4bY/u+B/8mX3nPvhF2T8Nlw7W/I/q3Pkco4ecAp0m
 /DDHXanxahDzv35lvnpNsg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4bkre3v20e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 13 Jan 2026 19:23:30 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 60DILeaW001838; Tue, 13 Jan 2026 19:23:30 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11011012.outbound.protection.outlook.com
 [40.93.194.12])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4bkd79437d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 13 Jan 2026 19:23:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ILP7eAgzNfY3/jKj4d6A/k5TenW8XkOTZeU36vmv3prsfNVvnGDf3b716JtH8KuLNDH0FoKjMrF6LIJUCa1hfraUiTAAakuQzlaqOqGQ1hX5bkTOv27EDPdMQ22R4Azan9EMC6yhZXN/HXHbVe9s6QW2jjhg0QXsfgL4HHMNWzQREBY+25kEwe8kY/ldFFAyrkQXGOERGs6L37R8ZvzsLx0SF3/quw+FoVmuEJAsYtbgXgAUFOszm4rEmWGqvPByVDUPqi1/DwwC//0IThPVJr+LcJYj74MzSdBgSicwskHgknO3Ozv/87x2ZBn/6gkkdS9ONpykeKXJxCNkV2s34Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=urpcY8Nmq+qJ/lFuIy39Bgq3u8a5nyR7bfcLlxhKIsU=;
 b=KgfjsUvaYcwQlC8bi5z451p39VAu/gIN2XxcXPm0J1zGtisrwo7UatlhsvSwNghVVQnimO5Fy/Y0XSuVUkX0HP2T2RbfpLrU4/nRPhtg+uL7rPKFHJ5RZdr/6if5sQIbQZrz/PbGiv7iQz26AY0jSwlfkOUCYlfAw6frMgp0joXNlvXWgCP6KOhdnH0spyvgB1KWP/3o65qwH7MnXzsFusKu2fRDWK8Cfa+WBaK2pgX6y9wJzZcBDIeHc0ldVbBDo4bjAs9bqJ1Y1KQoZv1Nz04fDKJH3rTQkWrgczCMQeZ+gXMBDxa9SpQcNHvpzl7ryNGPA81meNZfScL+nYyQgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=urpcY8Nmq+qJ/lFuIy39Bgq3u8a5nyR7bfcLlxhKIsU=;
 b=pyONWWtscKOUB/re66XrhU7aH5srGjI6nXwin9bW+lwijeD7rhZ/MZ8uqzRbEEMBEX/UrdGvsKrWPZ3cfvmw/ZrHdcLcUIHgrxf4JPkLPb5NLuLDiuDg7UrJdueP0Vt7xVCAS0Ne/4eMUIG4NF8bbgMPeo+s2/cFqzPmyfcfvrk=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by DM3PPF70DB7B674.namprd10.prod.outlook.com (2603:10b6:f:fc00::c2e)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9499.7; Tue, 13 Jan
 2026 19:23:10 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::3662:1375:aa64:67ef]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::3662:1375:aa64:67ef%6]) with mapi id 15.20.9499.005; Tue, 13 Jan 2026
 19:23:10 +0000
To: Daniel Kiper <daniel.kiper@oracle.com>, "grub-devel@gnu.org"
 <grub-devel@gnu.org>
Subject: Re: [PATCH] build: Add grub-core/tests/crypto_cipher_mode_vectors.h
 file to EXTRA_DIST
Thread-Topic: [PATCH] build: Add grub-core/tests/crypto_cipher_mode_vectors.h
 file to EXTRA_DIST
Thread-Index: AQHchLaWxgYAJp/jVU+9RVkCcC3I4bVQeh1Q
Date: Tue, 13 Jan 2026 19:23:09 +0000
Message-ID: <CH3PR10MB68342399D690B04432CB42FABC8EA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <20260113180058.15314-1-daniel.kiper@oracle.com>
In-Reply-To: <20260113180058.15314-1-daniel.kiper@oracle.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ActionId=bf9a8b52-1734-418c-8da1-830ee0098692;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ContentBits=0;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Enabled=true;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Method=Privileged;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Name=Public;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SetDate=2026-01-13T19:21:38Z;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|DM3PPF70DB7B674:EE_
x-ms-office365-filtering-correlation-id: 2b36d56d-7c6c-4b25-b87f-08de52d9300b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|376014|1800799024|366016|38070700021;
x-microsoft-antispam-message-info: =?us-ascii?Q?7EJgO5f1zerxr/enNHFN0VWxaUNG+P2bOOpM3DPQ+DA8XyTv4hjWHn7k0WGg?=
 =?us-ascii?Q?OAOpUzrU1HtrFZd3gacO/RT5TM2OCTj074PdMxUKdWOpwv3IO0sW0iih1D/g?=
 =?us-ascii?Q?zqAivYHmaCFrclEqifWF1bNRi9U5CF0RyPQy8J7NV4YzaGYsYPvocTqdQ3dW?=
 =?us-ascii?Q?IE1NmS4nd5XUT5F5Z50F9D4kGBgBShPYfZzt/I7nI1WLo/OP/7i4i1AYMFV9?=
 =?us-ascii?Q?ibEm1ocnk033vE27wp3zsK6tlHRYuTEVYNCm9THB1100rEFCS8ihLY33mQDO?=
 =?us-ascii?Q?8iMIqmSnmCTP1PPJD9f7n/ci3GAQgdLmDJEmi0NC4pgWvcLh1cfinwcMvHTQ?=
 =?us-ascii?Q?/lRp01vJeV/YtVYAJ0gwPhkeoIgc/mCHs+aL2TW83jsTsfrqHo4CTBQB2QVD?=
 =?us-ascii?Q?oNu2IMGwjpozOSyza9jrGwuHOTZz2D8wv+/aVH3og/HaZJQ/szMk3QoGZIbD?=
 =?us-ascii?Q?qzDnLiHBvkfN29kj/qQk7hVXJMLtOzQNcAFqv7G3E9AlH6OL26WCme2uLQXN?=
 =?us-ascii?Q?8QDDge5trHADuCQ9aKcTlAkxukSCHOeUK9GeY5rC9oLNjZ3ebEpsbFzsyCio?=
 =?us-ascii?Q?JoHl3siUga2ta2uuP3WcJem4BjXROxpYWCqxjhBiMHqICktWbjcYC+MYvHNb?=
 =?us-ascii?Q?rnH2j1ufVCl/AN8/Sg1/YBxlhbGqlIIE33+yor12fhKYmL3z4lxVQZEpHJtU?=
 =?us-ascii?Q?9NhjFGzxdIb+tww962M9YlQOEuLII0WCRpeAbRHOTFWl39aGK4HAUH7wcfUp?=
 =?us-ascii?Q?XjkpAFz4x8Kxsll73PaRi39pVyty2Jtyf2TcwAFFCjK2c4Afi8bdEgLj7Jit?=
 =?us-ascii?Q?0zMnA67suNFMQcKQAoZ7LIJo2bmUXJ3ttYQpLoxNPAW8vYvq06+3Qn9wsDxk?=
 =?us-ascii?Q?UAdkODznS6f7Cu1cAbVFiXHuv2p0NGX1rfMgU69cW9rcpkBHqeA5rr09IzT5?=
 =?us-ascii?Q?2yc76wJhiMHbbDB4iJtSnKrgofwcv2fxajA84gHNZFE8wSf52iVGjJtwBCFK?=
 =?us-ascii?Q?wa+IASOL2AgJIDyVzg8X9EZ7B1uM/FTDhpJjE8LdRz5DVQHEGcyBtpr3fvZD?=
 =?us-ascii?Q?j4e7wD7f6i2AqSGRMS2v7tm45XgVz/UoyN9hlTH8nj7ip+xa33r0r2SKut5Q?=
 =?us-ascii?Q?El/3AXkdS5BEFrNMH5LPOw4MAy4e69ovZr/RS2Hfyv578yoUi8SouxfIENSh?=
 =?us-ascii?Q?RR4YzxFStbJ22e/1xpzg3pcpwodFcVhqKu6sGVYY5L8kWppiTErvXHrzVABW?=
 =?us-ascii?Q?7m17gVvtNv1aOqzHXT83bFq2R3f8feXjqhmYRld+StY/b9wtmkeuD2mcz8Nm?=
 =?us-ascii?Q?4K3bLdKfXFZSwX+V6zu8P6RbBGcxm044Jwo/p7cICUFD0aPz85eBbb/0UOSx?=
 =?us-ascii?Q?JqBRW1xNYc9xUWsbzrIAAmrVPvAHUNJCvrrbHYL78xo3oA5WFI95a3Jl64Cz?=
 =?us-ascii?Q?sTM52L2B79iNaSFZHP6FZ47+bPmXZ5GoOshIJ0XryPTGQZaSVijTutC93J/k?=
 =?us-ascii?Q?UnGWC7J3qJ76IkVyNqBEuUvbB5/EPB5JBCEJ?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(38070700021); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?zWExY4uGJ21iVCN4nXl9Ky3vhmKJKNzSYpye5uFnxce8GTpsHscwiXCt15VL?=
 =?us-ascii?Q?OL11n+D0qTBuaN9T+PC2RcjzJvu2eYJXDYHItGpvnMwri+Didcq9enWHlfWr?=
 =?us-ascii?Q?tKMNQJmKMCvw7ZXR+sVY8JNiFOFYLLMaYUzggeYihqhe5c8GEBDmHK7zqWs7?=
 =?us-ascii?Q?bpvMdVnXNIKHZyYIfJ+Jw7gDU5KPSXR8T66m2YM2XM4UF5YOwPRMTIMO8oPm?=
 =?us-ascii?Q?/m14Pb6jfKE6bh2M82RxOTkkkW1xWKR5aU4LnOPwOvtR3zs6b+rRymeAnUuY?=
 =?us-ascii?Q?WeK38WtPeWBkaB5kzV66LTKjGYLeeJGQckomFJMKLOCHMqtb8owaUkEJnvjV?=
 =?us-ascii?Q?OvQuL2taNsSVUNp7adxjSYXP3P+HDVx7FnSH3S59O0rREs0D31JfwYf7f7yW?=
 =?us-ascii?Q?mSnO0Kt+nwBgcfJHDoKrTnCXKaS3TfRO0cnSyOR2rfEFZRsg+A7jlz1kF8Bx?=
 =?us-ascii?Q?M4ncHNw/RbOXCuXryOP7HxK9UYi84TwjaRcy3gh5KH+im89bT9o2JVNL/5yB?=
 =?us-ascii?Q?v+l3+RwtANQ3PWFOfmTY7lvRGs6C5cV1zt0aI114lwg3slhUwPR7qxIHedrt?=
 =?us-ascii?Q?pMkQxXes0I43tg+oLC6pEEBMZ0m+mC1axvs56ZlJZYqdV55Ch+4ExnzizIca?=
 =?us-ascii?Q?mOK6GD5HPHZ1qcWnTpaqVtJyV+nG/rloUsmXDnLLFQok7Jv5ctHWerO1xmuN?=
 =?us-ascii?Q?f9mrJ8ply0qrPQ/pU+ubsNyN+3WGp+g9Ci2fd6n7ignUuCTMkxbWUmDAdoWH?=
 =?us-ascii?Q?D1ZRO4nWouATJm6BmYGcV9zFGZh7mentFblBNM5BpuL1vOZfMKXHp2nitvNz?=
 =?us-ascii?Q?jUPPe9UQvbloiFs8/dVMXK+938hODh0DSXKU/RYs38o28xdu9Swfokaf3jIf?=
 =?us-ascii?Q?qa2G8Uh+JUb0DbPuMddXGfDmYaIfzvJfPagwnxYT3Sy745trAbfRd5SNKQ2v?=
 =?us-ascii?Q?7RBYMinBe6iCHt9nC5VNdlMSbwvPLxw7XG3rkTPGKWDSZgGwHFfejKGCF4Pb?=
 =?us-ascii?Q?Cw1UNDsa65UqP/w8PvCI78OrraBHLfJVIcUgcuIt+mIixfFRQUpk5nee97Hg?=
 =?us-ascii?Q?BJXSgDjB73dyiAc5FdumGpW/6shzeXB3RLdLJCrI3KBAUIsC8T2B0pkHu9pK?=
 =?us-ascii?Q?9d8Hv1G9jfvqSSrDkguYOoOi7ciDK6sSTcm01ZSkekL4g4u3WIwWZcqPfN78?=
 =?us-ascii?Q?gZYVVBBUED2eWPLJRspWssv1U3uyz3OoDCcc9eOWhCmjAkzlHkGzJSscGFHl?=
 =?us-ascii?Q?BKq1omx48ekFbw6IcoDYzf4CsPudITHuymMVHbYmTqDeFeHMlnGP3bHaQEQn?=
 =?us-ascii?Q?LThbUFVZ0rn9+TVVAZFBrgrRVEH7m/e6zxh2faqTa9VL78AVX7VYI6ChVt9B?=
 =?us-ascii?Q?Ml1+1SeOjbsZ9lH1WcdaGlmlYRX2J2WuYbtk7qNTAPGUvShIF8HEQX7oTD8J?=
 =?us-ascii?Q?kDUZ3fehvXByCTKe+sgKTMqrOkKqHKdLuH3JpB0fwc7Zjf326S5quhcovZSQ?=
 =?us-ascii?Q?Gy9tcyzOOom0nCaFhjE1WlUYOKrkaPeDWbPDon/WyjrDBtTLoC0YJrosIXNH?=
 =?us-ascii?Q?Bwv4XXUCIpHUGUOP/BNe7WeDQpesXkISyYCGRc0FtYe7WhX37MK5HfPiZwpz?=
 =?us-ascii?Q?7AMXAcFmAEp9xf9XR4vmt1jtmAXk2jhWL4+MY3NbKsCNemUvj8LJKKtX/DVj?=
 =?us-ascii?Q?MbicYQuBwv9IeeG3xl+TVQvU9DytITXfXGd8kF4vZyCd+E/SHIu3J4R3dkNs?=
 =?us-ascii?Q?o+Wun/go8g=3D=3D?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: KnC+LnNrx/26HBdypsDrFUJyd7NOBWtjkvrS3eqT42ewR8g1hvMwDZqKr/SwZQLEQc0BcuqWPYy+m+oYVe6fABkgknSr2T7QWRaJYQXnxLCHDpdIUuG+2arX6CstdESvtkQ8IN85APHM751hLYtGlJneglSXylqz5gEh75qIShyr31idr2MDWUrkeexGAnW1THvdTD9hvwnexLIcMDWx8wCBkoDrueSwTF7gBAbMFPkl9Kijb/Jr9JndMjP79pw1D0nJzgbZG1CfCBBi4jhWjSTxSnG2IOp8svmHOq7g4XehdCyHxmNSm9po6docdo4CQLKleYXm4XEWgRqYtzxenv8HXi0LQHlfY02EFMe2DL53iUK+Smfx/KrIvEDCrFg+IRTnc1WLSni+uAKHsRxZROj273n2pe6RPHeVzI6zOxLP0YTqn62xbaNhLojHjgP8XdGdaviBsWm9txK5Qux78vfvkDzhhAl8j1/WmJbgOllEWbjhwsfm8HjCqSMOGKU/AkkOb6GzATa6o5+emGbBmUBcxuGvE+4Se4JvFUBtvAlBqNSnak3qAB+xXuwFm8nxYRgTecMORbM2jKdonO8NcvtxTBBpUAfE1m6k1GNzogU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b36d56d-7c6c-4b25-b87f-08de52d9300b
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Jan 2026 19:23:10.0294 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FaAAGviNQkTGhn5R0UBG/lSBWOec1A7M+GNWDukwWXXz9gKoG5d2a9FTz+lO1pK19f/G+rxB5uv5b6lYTtuAQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF70DB7B674
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-13_04,2026-01-09_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 malwarescore=0 phishscore=0
 mlxlogscore=999 adultscore=0 suspectscore=0 spamscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2512120000
 definitions=main-2601130162
X-Proofpoint-ORIG-GUID: US93DuYUK6JIhCVoEpVQN3v6QvXJs-2X
X-Authority-Analysis: v=2.4 cv=YKOSCBGx c=1 sm=1 tr=0 ts=69669bb2 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=vUbySO9Y5rIA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8 a=PV8zLg7gk6V4K6nQ4psA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTEzMDE2MiBTYWx0ZWRfX6eKC3rv6zQvw
 pl2ycSnF7RrsEIZKJPnldLViEUZcWQhkP/AVyPgI+Lh78sZ2v1fx/sVFB0FhYrjYCtJWqVdGBzE
 EFPdCeq8x7CNhsbXoyvOH/uv1ThWQa8yjIGV3JqQ/THOtR/iSrGRX4Uq42jG4PCn98xdZiDqmm+
 DbvY3xg1lmZPpwsxr8PUjeyoYM1yv3lxxF4J+ZYN1hY9XvaungrD+0pJ20hz5TcoXOpjSfizOpN
 GFBAE3qIqbqcyQKwxDVTJNfqlIGVahgAxJ1dNhzeLh4B1yQjRzWdmgLxzzoWTkbfF7xtPF4Uibo
 9BbXiiSkNPBN1hwnE5DYq5RxK4A85MvK1GKl7nALmJ3n7PYh555233qjANTZarQHRtv6ss1jdlL
 EdXFdIxzg9vXR5lIvQHoGyq5Na+rdqJEgc6NaRoSCEkOAIcz7W47tMc946PT6Mzaps/DoFdGDtT
 pbjnxO/cygIeOGxKjyA==
X-Proofpoint-GUID: US93DuYUK6JIhCVoEpVQN3v6QvXJs-2X
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 "development@efficientek.com" <development@efficientek.com>,
 "phcoder@gmail.com" <phcoder@gmail.com>,
 Ross Philipson <ross.philipson@oracle.com>,
 "ssrish@linux.ibm.com" <ssrish@linux.ibm.com>,
 "sudhakar@linux.ibm.com" <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKYW4gMTMsIDIwMjYgYXQgMTowMSBQTSwgRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4gd3JvdGU6Cj4gVGhpcyBmaWxlIHdhcyBub3QgYWRkZWQgdG8gRVhUUkFf
RElTVCBkdXJpbmcgdGVzdCBjcmVhdGlvbi4KPiAKPiBGaXhlczogNTFlYmM2ZjY3ICh0ZXN0czog
QWRkIGZ1bmN0aW9uYWwgdGVzdHMgZm9yIGVjYi9jYmMgaGVscGVycykKPiAKPiBTaWduZWQtb2Zm
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IC0tLQo+ICBjb25m
L01ha2VmaWxlLmV4dHJhLWRpc3QgfCAxICsKPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspCj4gCj4gZGlmZiAtLWdpdCBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCBiL2NvbmYvTWFr
ZWZpbGUuZXh0cmEtZGlzdAo+IGluZGV4IDI4OGJhMWY4Ny4uZDIyYjZjODYyIDEwMDY0NAo+IC0t
LSBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAo+ICsrKyBiL2NvbmYvTWFrZWZpbGUuZXh0cmEt
ZGlzdAo+IEBAIC03Miw2ICs3Miw3IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0
YXNuMQo+ICBFWFRSQV9ESVNUICs9ICQoc2hlbGwgZmluZCAkKHRvcF9zcmNkaXIpL2luY2x1ZGUg
LW5hbWUgJyouaCcpCj4gIEVYVFJBX0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2Rpcikv
Z3J1Yi1jb3JlL2xpYiAtbmFtZSAnKi5oJykKPiAgRVhUUkFfRElTVCArPSBncnViLWNvcmUvZWZp
ZW11L3J1bnRpbWUvY29uZmlnLmgKPiArRVhUUkFfRElTVCArPSBncnViLWNvcmUvdGVzdHMvY3J5
cHRvX2NpcGhlcl9tb2RlX3ZlY3RvcnMuaAo+ICBFWFRSQV9ESVNUICs9IGdydWItY29yZS90ZXN0
cy9hc24xL2FzbjFfdGVzdC5oCj4gIEVYVFJBX0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3Ny
Y2RpcikvZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMgLW5hbWUgJyouaCcpCj4gIEVYVFJBX0RJ
U1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJf
a2V5X3Byb3RlY3RvciAtbmFtZSAnKi5oJykKPiAtLQo+IDIuMTEuMAoKVGhpcyBwYXRjaCBMR1RN
IQoKUmV2aWV3ZWQtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPgoKQWxl
YyBCcm93bgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
