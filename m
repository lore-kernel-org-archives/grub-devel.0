Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BCE42C3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 20:41:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txu1l-0006Iw-Af; Thu, 27 Mar 2025 16:40:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1txu1j-0006Id-Ef
 for grub-devel@gnu.org; Thu, 27 Mar 2025 16:40:35 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1txu1g-0005Mp-JB
 for grub-devel@gnu.org; Thu, 27 Mar 2025 16:40:35 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52RJttmO026153;
 Thu, 27 Mar 2025 20:40:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=jGXf5bXR9Y2pkMDA0BnmVGRgjAsZd1GZJUMeSLyk2Cc=; b=
 FKA7iY658ofczu97SDValnD8RDRnKRQZdG/cX/9NKEgETDMUcLe7QyHU4U9T5sMm
 IgwAtY6Xb0rxJdzBw7xlivz1+ts4zzcYTNy5iGebisaoHdRzCXyQLToFPZSyYM4L
 cFzM3YyRisOecLEUP8pTrVN53GYCv3JvWKftX4YOfYLbVE5lyUPXLdmSXbVRl7m4
 pYOpUj99yFO16jkAAJ3nx12+ivfoo20r5DeTDeMgrS750Xh+/G/gS4uSbxwdAmU8
 YNg4BqpkStAN6Rol/yshktjjoTtqYPoX+Vfnm1K7aOjVIzMk2lR7gEQetkVgARGe
 RACv0QAleCYv7YIw12VbPw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hn5mdnkj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Mar 2025 20:40:19 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52RJ00QO008219; Thu, 27 Mar 2025 20:40:18 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2171.outbound.protection.outlook.com [104.47.57.171])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45jj6xjqvw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Mar 2025 20:40:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vn00fhmgacoHu/JIS3NiGe4ienRxwArKUP90GvWPr3TSbcOd+hU45uAchMV1zbOIb2IlutH+qZyy7tnzyLd+JZy6qdr32oWvZ4E1rPUXCoiDdP59QMIuKmwuhFXb+U9Vk4ctlooDnUXL9WfeE2d79mfOHzHpU73VIhYVb3MBrihkg8XoMfssPPgn8beugwCw6+Csg0wPAPqrSSuqwFUTpxabtT8E9fCCh53kREgzmYRzzOt4hSzJTxFJt0IGOe0mn86FFQCL39U4Ff6GXbLlfPVpaPOrthkzWRIgeeCzx1KJHxYAqgVoiftyZHENILc9im8Gu5qcFq15eln62AmQ6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jGXf5bXR9Y2pkMDA0BnmVGRgjAsZd1GZJUMeSLyk2Cc=;
 b=UNQsbw9Zbb1w/Y2sAJFyU6Sx3xwllejLwYE00jz/qY1ACutoSHZKeTSZL9Mf0v0pmbD6KWllgZG9788qJfm5n3MRMMQlBqrHeduP5BgSvu7WPLyKXM4nI4SGeINSY6OFr5vpchWaBN+/KnKNZAMBA13r362ppxtktULXz/u/uPMjBMHbXaBZvABJjp9mH7MrLf1XQKNiKfNQDo23/Epi+izK98+XjFckuX7eyg0dDu4o4umeU03jGnh9BbXa+l+38ywONdUZIm2biNIPL+Dom4W9hAP7q9U8RBWp7Uik97guSeyaiX+dOJ8dQaVPnLTR6qyyG156FEWJWnJA9o+I/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jGXf5bXR9Y2pkMDA0BnmVGRgjAsZd1GZJUMeSLyk2Cc=;
 b=tgJS/mmVoC1YLOYycVYfmWyNoFIaiX4lzmLfcse3qzPfoAzINEFaRuGLVCTSlNgtQ1CTZVmC9oT85jbbuU05w5GWBX9Y4DVPMLOMneeBC2W3ilvQSHLdqzIpIfG17mKmpsF8wRY9t47A2pUCmXdImSSYdwdgXWREjWtlgQLnsRg=
Received: from IA1PR10MB6830.namprd10.prod.outlook.com (2603:10b6:208:426::13)
 by CH0PR10MB5164.namprd10.prod.outlook.com (2603:10b6:610:da::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8534.44; Thu, 27 Mar
 2025 20:40:16 +0000
Received: from IA1PR10MB6830.namprd10.prod.outlook.com
 ([fe80::434d:c2c8:9c63:41f9]) by IA1PR10MB6830.namprd10.prod.outlook.com
 ([fe80::434d:c2c8:9c63:41f9%4]) with mapi id 15.20.8534.043; Thu, 27 Mar 2025
 20:40:16 +0000
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: RE: [PATCH v2 2/3] blsuki: Check for mounted /boot in emu
Thread-Topic: [PATCH v2 2/3] blsuki: Check for mounted /boot in emu
Thread-Index: AQHbnVWyu3rnU3eZQE65jRW7Ul72RrODx2SAgAOruqA=
Date: Thu, 27 Mar 2025 20:40:16 +0000
Message-ID: <IA1PR10MB683067428F73897A12EEA8C5BCA12@IA1PR10MB6830.namprd10.prod.outlook.com>
References: <20250325071516.1239583-1-alec.r.brown@oracle.com>
 <20250325071516.1239583-3-alec.r.brown@oracle.com>
 <CAEaD8JMLzHfL-7Q1y5QrRD=rGR7JLbdfQ6+vy+sZ12eX+aL9-A@mail.gmail.com>
In-Reply-To: <CAEaD8JMLzHfL-7Q1y5QrRD=rGR7JLbdfQ6+vy+sZ12eX+aL9-A@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR10MB6830:EE_|CH0PR10MB5164:EE_
x-ms-office365-filtering-correlation-id: 9bc5149c-5ef1-4318-596c-08dd6d6f94cc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|1800799024|376014|366016|38070700018;
x-microsoft-antispam-message-info: =?utf-8?B?bVdTL1JKMVprQVFRMlFlaGNJM2J1SVNCamRUNEVReUNJWHpycDh6SytGT29k?=
 =?utf-8?B?N0RzT294eFdXUStYc1gyNklzMkJUTWZBMlBRaGZzU1RFWGNVUDFUaFBQK2tG?=
 =?utf-8?B?QkxpSjNCVU0xVUtZaEl6TEszdlkxQWQwa09FOHl6NE1ubU45QWpoYUNrTlZl?=
 =?utf-8?B?S0krdkpleHlkN0xxMGpqN2NZQm1Tb1NodzI2WkRRYWM2dE1BeXNhZzAwMjkv?=
 =?utf-8?B?RkhLVTVuV2VWa1lsWWJqU2FPQUJrRnZ0N1EyRHI1cEdkZVdqckxJaUxJTHZC?=
 =?utf-8?B?NjBUbUZMRG9KMUk4aHY3L1ZsQTFsNC9RT1VSVmFMc0RMK0dTMWVUbkxMdXNr?=
 =?utf-8?B?WkovSkhIdlJ2SUttZUdzNjZCcCs2ZEJWOS9EWkxIQVZNWGlNTm02UVZtVEMy?=
 =?utf-8?B?YnFmYTk1eEsyTXREVm11R3I5dngzc24rN3ZVSmx3YWtoV0k4RFk0V2pnSFA2?=
 =?utf-8?B?OTV3S3BFUlk0Tnc1WVc0b1JJd2xPNWU1OFM1cWhwcU9XVGZNYTVZanQ3NDln?=
 =?utf-8?B?TmFTbVVXRUo1TGh6K1dFNS9qWGw1YzdNTHdlZlZXUlBPdUNGV1oySW1uckFt?=
 =?utf-8?B?Nnlvb0NBd1lkV0NHNW1YUHN2cC9mWEJGZ2NkSE9xZTEzMnE3czhMZTJDRnJQ?=
 =?utf-8?B?WHVUNDNZVzlnbEFvQzdXdlBYdm41Y3B3WVhZeURjWjBMWktNbkRNU0dPTHRF?=
 =?utf-8?B?ZlliQjRVZS9MZ3d4WWJQTU4vSWN6MkhNL01tSlIyT2FnVC9CVU5iUFJoZkFG?=
 =?utf-8?B?dWNUc0RFTmhWUUFlaWROdURDVzYvS3FYTldBMVQ5QVBCdzZIYkcwd0VBWCtq?=
 =?utf-8?B?b21qTk9tQzM5SVNJZnRhMWxQT2YvTi9oZ2VHNllOTXNPQ2wxaGx6YVhBcjJ6?=
 =?utf-8?B?cTlaOVJKYkh5dnBNQWNsR0VRY1RrUzRIeUJRbWRySGVoQWZqOFVCakJXSGhM?=
 =?utf-8?B?MStiM2NKNUN6eXZqME1RMjlkbldsTGdzTTVuT2Q4Y05WdjN6WUc0UXMvc1BI?=
 =?utf-8?B?WUtvUVBQN1doRGV4WXBoOWd1NXQxS0twWkZxL25XZ1FxMCsybzg1azBlTkVP?=
 =?utf-8?B?RTJreG50VldiaEgyYmlDcW9vL2lWOW5weVRTYVFEejVIZ3lxNzdOaWdSVXQv?=
 =?utf-8?B?a0xKSFVlN0NPRVZsZjFzZE9aVklWM2tJeThvUTR6ZHVvdzdGajBwVVVWOG5C?=
 =?utf-8?B?TC9adFNFbEVpUkR1Wm82VFRndTRHTlE3NEJRSklEVC9UbUxYVitodUgvdTdW?=
 =?utf-8?B?UnlIdW8xZjlweGJGZXMyZG9YcnRrRkRaMEQxZ2kwTkpvcjkwTitPYzBpRnRm?=
 =?utf-8?B?NEdCZFJnYWIvM3lEbEkyS3NHZHNBN1YyOWhBR29YUWMyamZJT0IydU04dmMw?=
 =?utf-8?B?NjRtcFA2Rkw2Tkxwa0tFeW43RnJWOXFwaU5aaGVDZTRlaXN1c04ycUxmOWd5?=
 =?utf-8?B?d2s5Q3B5OEkxSjRtQ1ZSNW0wbllUR0xTYUZ5TUsyUTUweTdvSEZLaktSTUIr?=
 =?utf-8?B?TXRQUnZBdHhLWGdlMHcyQ2gyWTExbGRuakNoeDBBT3ovQzBsQ1VDNndiQjE4?=
 =?utf-8?B?MExuNEVDaEhBR0svdXM2YVc5TkVnU1U4TUhsaUM1d2FIeVBEQXQ1MXVuUUpq?=
 =?utf-8?B?V3dacDVndGZzRlN6dE51MlhYYmtUcm5XcmtqekRTNEswRmRteCtocTA2UzdU?=
 =?utf-8?B?RzBlNnJHVnpOK3UwbkNpK09PSEkwQVFQcjRVb1pjNEhLMktZWkV1ZkxpVlgv?=
 =?utf-8?B?OVBXYTJXQ3NUNTIwaW92SUJTTTYrSzNEV0NnTExpTk9oeFZMc3hsTVh6aUow?=
 =?utf-8?B?SEFBMlI4WUkvWGZ4ZHorbm93c2tjMDRzUzJLaWk3aHVFUUE4dGc5S1YvRWF6?=
 =?utf-8?B?Q3JMWEl0WllDOHFKM3VRbzdQK2JleUVIM3hBWTVlc3RIemxqbTFmaW5PSkpi?=
 =?utf-8?Q?55ilEKgF/zqV3/Y1rNiQ7qI3aDcyTWwx?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR10MB6830.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(38070700018); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SUxHVVlqL1NZSXVqTXl2bFh2ZVFITDFnVjVndlhOVko1clZCMVZUN1kzRVBs?=
 =?utf-8?B?ZWJJdXRGUVQ5NzE1TEJQWkZJRzZEUDdqL0hlMnl6ZFBCdnlhcmFVcUpGRHZF?=
 =?utf-8?B?S0FPdERjQWFycHI0UWM0cWRPU1h5eDFhRklKOG54WVBDMDhlZjFubGlFNnh1?=
 =?utf-8?B?bS9TZDBlejhBVUVON24zbjZuK1IzQ09VSGdSUkZXSDVXMlBvdWtoME4yVkVy?=
 =?utf-8?B?VG80T1JrUjF0eE1TdmJWVnBsTXJ3UjdPR1NEaFRTc2hpdGJFQTBHTFFiOG45?=
 =?utf-8?B?NGFwU3hoWXVmWE9mZG96Wk5qakJJVnhkNTF1RlNqZW9hcXczeUgyV3RXOGlU?=
 =?utf-8?B?T1dmckQ1NFRidXRLSmh1RGRJZ3dGejJ5azY5SVFXb0lBK3NWbGN3cDBiWGpL?=
 =?utf-8?B?RGhiZVNPRVQ2NmUyWDNrVjlzK3hFaXJXcjR1b2p0QUVoc3hIYlB4M0x3d0pW?=
 =?utf-8?B?VmtVd1BaVW03VmUwTitSNjNaRDAxejVZcXNMTVQ1NW9RdC9jZWxqWmUwSS9X?=
 =?utf-8?B?dVc3WGhzZTZqUVA3a0tPeTNGNXFuZ3g1dlV2Z0p1YlBXeWZ1RmRUQm8zalBL?=
 =?utf-8?B?TDJQSU9QM05TK25UcnlpVWxmYVFRa1pyUm1RdUQyRFozNkViYW5nZWMxMmlv?=
 =?utf-8?B?a0FxbXVFUWpQK2tSdUV3WlhoVFhTbG5aNnZiZ3lPcUNKZVdvUEpraFQ3ZHlV?=
 =?utf-8?B?Qk9xZTlLWXhVWU5RenhHMXBBY2x6OS8zS3dTOThLajBXQ2ZKNi9kTE9HdG5w?=
 =?utf-8?B?MWhOVU53L0grTHlFTmQyWXk4NXhFVXlSaSs3T0F6OXJmbm5vSnpRdmJlRDAw?=
 =?utf-8?B?R3FSUGJKeFduZlNKMVFNanljaEhodzdzUHpZTjVRSHE2K1JSOVlLY2tGUG9H?=
 =?utf-8?B?OWhyeWphaWNuZWZRNndhRlRLcXZLdjNrK2xkRzFFN3VnT0h6U05pNjIycDdk?=
 =?utf-8?B?K01jS0FURVgyMTR1ZFRYUDJzaVh1ZHVIdlJiZ1pnNk5IcFdaN2luaU9qVzZJ?=
 =?utf-8?B?ajhyd25laSt0RDhRTkcrRlJrUDY1YmZ3TWxaWFhmK1ovL0dWRTFxL0tzT3A0?=
 =?utf-8?B?TC9oaHJaREN1TGJRdURtY0JtNVRkNGVJUE03Yk1wU0p5R3ZTMDhGSmR4MFk4?=
 =?utf-8?B?aWtFSFM5NUxMT05FOHpCUlJxTUNXQTJsMVpITW9QZy81VWx1dHZaejl0RkhM?=
 =?utf-8?B?U2VRS245UHA1RVk5S256QVNUenF1WGc3SEZRQkEwdlZXbmdaMklxY1ZsdEZM?=
 =?utf-8?B?Q0crU29pQWdjL0FtbWU4Y2hybmhzbVdZTkl1SmpIajRVRCtzSVRMVTJDQ0pp?=
 =?utf-8?B?a0FwY01meUcvNExSS1g4Z2txdWhRZFYvcUVLOUpmN2pJZHIwQ2l6dE9JMnlT?=
 =?utf-8?B?VHc0TzhOQStWMy9oMVpwS2FsSmY2QmFVYXByMG1OWEFRR0U3S3hLV243Ry9z?=
 =?utf-8?B?K20rcS9UUE0zV3dUNWkzZDE0T2dXZ0NIWHlVeHZoK3ZFMTl1RGNoTE14dmp5?=
 =?utf-8?B?RmQ2ajR1SlVBandIdm5JRVJWNmRKZkEvZ3BkdlBCTFZFWE82R054VGkzRDNi?=
 =?utf-8?B?NXIxWVl4U0dmM2dMN0NHKzZkTkZIYnN0aVhqemRMWDJtaDJjSC81cnBYN05S?=
 =?utf-8?B?MHUwVnh1b1hPaDZkcVhMVExXNWo0NWJWT3ZodnBuYkd0NlVRQWNhT1FsQXNl?=
 =?utf-8?B?dkxVektxeXJ2cU5tYmtDd0Nhc0Q2SFRtUlk2UFFwY0xlakxINklxVDBBc0RL?=
 =?utf-8?B?dDl1WnVsdFk1NnlQTUxZeEVuNTNHVVU5b0FOMG5CL3l3WjFKL1hwaWpyakdT?=
 =?utf-8?B?QXlFcndMYW0wOU1DcTdoeFNERGhQNnBlRVhZU1hUNGZQREpCdWxVeHArSmUx?=
 =?utf-8?B?ZURtWk1tc1dSTS9PS0dybFUyNlN4UGhaUE1pcmplbnVVOUNhWVBDVTRlL0Vp?=
 =?utf-8?B?djdZc2xjQkZwODZBd2tsK28xYVZLS3gyeVVEREJTQVhhcENoMGszYjV4MHZJ?=
 =?utf-8?B?RlJYMTE3eWQrUWg5TDM5d1A5ampsNlhQeEhxR3J6Zk9UZ096Z3cyUzVBWXUy?=
 =?utf-8?B?OGc0WlYxMDFySG5IclJ5d3BFL01Fb1JSMHVoaTlYNVNxcnVMdEVWTzkvZkds?=
 =?utf-8?Q?nd8aeBYm7drM01e4Q2GbaSxju?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ffQqBqJhBOtza1t45o8ljdU8rPHbPTQ6Bamf7f2jYjY/47RYlI5BGvIDdru7mI9ga5WNHnzIGIroloIaA3EqwECJToquQ7IGRuLp9rQAj1vDeuwHgzNdacZ2FDIo1UGo+rn8jSaQOkfh15HfkKfNVvKzdIQOXVxMwMKH5CYK73Ck1oYxiUbt6LFSTBwKixmgyEPjy1t+ypsEKY6+hhg8R9KiqQZ4umvgNWLk2AJdRsETaaDvxCMkXVWxqgabt8RbUooA3KFh+6grokI0WMPh9UE6A3IAjhDUcIX5iZbsKRbZdom3mBmXGoaCaWVR9kDhXBwp6ZQaTyU8Z+vCupxrs3xi1W8vuzIFWELNHWUQoizVWFAIVy4X2i7/sWWcZeXEz88moVEgeAuaG+KB5i1MylGIFvcMYewCpEQVFm+DWE43eTa4DL6q6l7nlXdj4XkJCIJagN2gx6IAsF/nA5BbSd8BTYcIzktVsvfDX6N2DPUEoknlz2CLbwj+gDIONT7uqCF0Ki98KyTgT7iDx5C2Jpf2JJxnfKtI7OWL9qtxWW9Gsig3lhPu23QQkdEFT0xKWZbNz8Imz/XHUNkM5b6379Kx9JK17iDrSJIE7c+wZ/4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR10MB6830.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bc5149c-5ef1-4318-596c-08dd6d6f94cc
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Mar 2025 20:40:16.1510 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DqqS5ZucaxeCR6/S2Pzg1TWOP0vfT1+8ytZSRoWF1NdDWY2ITTxjUN7XHgMffBLbJj0RZZUdcibWOGiRx+rXTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5164
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-27_04,2025-03-27_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 adultscore=0
 phishscore=0 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503270139
X-Proofpoint-GUID: exaz1ZVTZbSJ8MGRtSfQaJ6phhSS4EbL
X-Proofpoint-ORIG-GUID: exaz1ZVTZbSJ8MGRtSfQaJ6phhSS4EbL
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 The development of GRUB 2 <grub-devel@gnu.org>,
 "christopher.obbard@linaro.org" <christopher.obbard@linaro.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Ross Philipson <ross.philipson@oracle.com>,
 "93sam@debian.org" <93sam@debian.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBNYXIgMjUsIDIwMjUgYXQgODoyNiBBTSwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJp
bmVua28gPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToNCj4gTGUgbWFyLiAyNSBtYXJzIDIwMjUs
IDEwOjE1LCBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4gYSDDqWNyaXQgOg0K
Pg0KPj4gSXJyaXRhdGluZ2x5LCBCTFMgZGVmaW5lcyBwYXRocyByZWxhdGl2ZXMgdG8gdGhlIG1v
dW50cG9pbnQgb2YgdGhlDQo+PiBmaWxlc3lzdGVtIHdoaWNoIGNvbnRhaW5zIGl0cyBzbmlwcGV0
cywgbm90IC8gb3IgYW55IG90aGVyIGZpeGVkDQo+PiBsb2NhdGlvbi4gU28gZ3J1YjItZW11IG5l
ZWRzIHRvIGtub3cgd2hldGhlciAvYm9vdCBpcyBhIHNlcGFyYXRlDQo+PiBmaWxlc3lzdGVtIGZy
b20gLyBhbmQgY29uZGl0aW9uYWxseSBwcmVwZW5kIGEgcGF0aC4NCj4+DQo+PiBTaWduZWQtb2Zm
LWJ5OiBSb2JiaWUgSGFyd29vZCA8cmhhcndvb2RAcmVkaGF0LmNvbT4NCj4+IFNpZ25lZC1vZmYt
Ynk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPg0KPj4gLS0tDQo+PiAgZ3J1
Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgICB8ICA0ICsrKw0KPj4gIGdydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyAgICAgfCA1NCArKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0N
Cj4+ICBncnViLWNvcmUvb3NkZXAvbGludXgvZ2V0cm9vdC5jIHwgIDggKysrKysNCj4+ICBncnVi
LWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMgIHwgMTAgKysrKysrDQo+PiAgaW5jbHVkZS9ncnVi
L2VtdS9taXNjLmggICAgICAgICB8ICAyICstDQo+PiAgNSBmaWxlcyBjaGFuZ2VkLCA3MCBpbnNl
cnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQ0KPj4NCj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
TWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYNCj4+IGluZGV4
IGYzYjc3NmMwYS4uOWEwZTdiYzU1IDEwMDY0NA0KPj4gLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxl
LmNvcmUuZGVmDQo+PiArKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYNCj4+IEBAIC0z
NjcsNiArMzY3LDEwIEBAIGtlcm5lbCA9IHsNCj4+ICAgIGVtdSA9IGtlcm4vZW11L2NhY2hlX3Mu
UzsNCj4+ICAgIGVtdSA9IGtlcm4vZW11L2hvc3RkaXNrLmM7DQo+PiAgICBlbXUgPSBvc2RlcC91
bml4L2hvc3RkaXNrLmM7DQo+PiArICBlbXUgPSBvc2RlcC9yZWxwYXRoLmM7DQo+PiArICBlbXUg
PSBvc2RlcC9nZXRyb290LmM7DQo+PiArICBlbXUgPSBvc2RlcC91bml4L2dldHJvb3QuYzsNCj4+
ICsgIGVtdSA9IG9zZGVwL2Rldm1hcHBlci9nZXRyb290LmM7DQo+PiAgICBlbXUgPSBvc2RlcC9l
eGVjLmM7DQo+PiAgICBleHRyYV9kaXN0ID0gb3NkZXAvdW5peC9leGVjLmM7DQo+PiAgICBlbXUg
PSBvc2RlcC9kZXZtYXBwZXIvaG9zdGRpc2suYzsNCj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
Y29tbWFuZHMvYmxzdWtpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMNCj4+IGluZGV4
IDBmNzdmYjU2OC4uMTJhOWExZWQxIDEwMDY0NA0KPj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2Jsc3VraS5jDQo+PiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMNCj4+IEBAIC0z
Miw2ICszMiwxMyBAQA0KPj4gICNpbmNsdWRlIDxncnViL2xpYi9lbnZibGsuaD4NCj4+ICAjaW5j
bHVkZSA8Z3J1Yi9saWIvdmVyY21wLmg+DQo+Pg0KPj4gKyNpZmRlZiBHUlVCX01BQ0hJTkVfRU1V
DQo+PiArI2luY2x1ZGUgPGdydWIvZW11L21pc2MuaD4NCj4+ICsjZGVmaW5lIEdSVUJfQk9PVF9E
RVZJQ0UgIi9ib290Ig0KPj4gKyNlbHNlDQo+PiArI2RlZmluZSBHUlVCX0JPT1RfREVWSUNFICIi
DQo+PiArI2VuZGlmDQo+PiArDQo+PiAgR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOw0KPj4N
Cj4+ICAjZGVmaW5lIEdSVUJfQkxTX0NPTkZJR19QQVRIICIvbG9hZGVyL2VudHJpZXMvIg0KPj4g
QEAgLTUzLDggKzYwLDQwIEBAIHN0cnVjdCBrZXl2YWwNCj4+DQo+PiAgc3RhdGljIGdydWJfYmxz
dWtpX2VudHJ5X3QgKmVudHJpZXMgPSBOVUxMOw0KPj4NCj4+ICsvKg0KPj4gKyAqIENhY2hlIHBy
b2JpbmcgaW4gYmxzdWtpX3VwZGF0ZV9ib290X2RldmljZSgpLiBVc2VkIGZvciBsaW51eCBlbnRy
eQ0KPj4gYWxzby4NCj4+ICsgKi8NCj4+ICtzdGF0aWMgaW50IHNlcGFyYXRlX2Jvb3QgPSAtMTsN
Cj4+DQo+DQo+IE9uIG5vbi1lbXUgaXQncyBhbiB1bnVzZWQgc3RhdGljLiBJdCBtaWdodCB0cmln
Z2VyIGEgd2FybmluZy4gSSdkIHByZWZlcg0KPiB0aGlzIHRvIGJlIGluc2lkZSBpZmRlZi4NCg0K
VGhlcmUncyBvbmUgaW5zdGFuY2Ugd2hlcmUgdGhpcyB2YWx1ZSBnZXRzIHVzZWQgdG8gY2hlY2sg
aWYgd2UgYWRkIHRoZQ0KR1JVQl9CT09UX0RFVklDRSB0byB0aGUgc3RhcnQgb2YgdGhlIExpbnV4
IGtlcm5lbCBwYXRoLCBidXQgdGhpcyBjb3VsZCBiZQ0KY2hhbmdlZCB0byB1c2UgdGhlIGJsc3Vr
aV91cGRhdGVfYm9vdF9kZXZpY2UoKSBpbnN0ZWFkLg0KDQo+DQo+PiArDQo+PiAgI2RlZmluZSBG
T1JfQkxTVUtJX0VOVFJJRVModmFyKSBGT1JfTElTVF9FTEVNRU5UUyAodmFyLCBlbnRyaWVzKQ0K
Pj4NCj4+ICsvKg0KPj4gKyAqIEJMUyBhcHBlYXJzIHRvIG1ha2UgcGF0aHMgcmVsYXRpdmUgdG8g
dGhlIGZpbGVzeXN0ZW0gdGhhdCBzbmlwcGV0cyBhcmUNCj4+ICsgKiBvbiwgbm90IC8uICBBdHRl
bXB0IHRvIGNvcGUuDQo+PiArICovDQo+PiArc3RhdGljIGNoYXIgKmJsc3VraV91cGRhdGVfYm9v
dF9kZXZpY2UgKGNoYXIgKnRtcCkNCj4+ICt7DQo+PiArI2lmZGVmIEdSVUJfTUFDSElORV9FTVUN
Cj4+ICsgIGNoYXIgKnJldDsNCj4+ICsNCj4+ICsgIGlmIChzZXBhcmF0ZV9ib290ICE9IC0xKQ0K
Pj4gKyAgICBnb3RvIHByb2JlZDsNCj4+ICsNCj4+ICsgIHNlcGFyYXRlX2Jvb3QgPSAwOw0KPj4g
Kw0KPj4gKyAgcmV0ID0gZ3J1Yl9tYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3RvX2l0c19yb290
IChHUlVCX0JPT1RfREVWSUNFKTsNCj4+ICsNCj4+ICsgIGlmIChyZXQgIT0gTlVMTCkNCj4+ICsg
ICAgc2VwYXJhdGVfYm9vdCA9IDE7DQo+Pg0KPiBBcmUgeW91IHN1cmUgdGhhdCAhPSBOVUxMIGlz
IHRoZSByaWdodCBjaGVjaz8gSXQgbG9va3MgbGlrZSBpdCBzaG91bGQgYmUNCj4gc3RyY21wIHdp
dGggIi8iLiBIb3cgZG8geW91IGdldCBhIE5VTEwgaGVyZT8gU2hvdWxkbid0IGhhcHBlbiBpZiB0
aGUgcGF0aA0KPiBleGlzdHMuDQoNCkFoIHlvdSBhcmUgY29ycmVjdC4gSSB0aGluayBJIGNvbmZ1
c2VkIHRoaXMgd2l0aCB0aGUgb3V0cHV0IG9mDQpncnViX21ha2Vfc3lzdGVtX3BhdGhfcmVsYXRp
dmVfdG9faXRzX3Jvb3Rfb3MoKS4gVXBvbiByZXZpZXcgb2YgdGhlIGZ1bmN0aW9uLA0KaWYgdGhl
IHBhdGggZ2l2ZW4gaXMgdGhlIG1vdW50IHBvaW50LCBpdCB3aWxsIHJldHVybiBhbiBlbXB0eSBz
dHJpbmcgc2luY2UgaXQNCndvbid0IHJldHVybiBhIHRyYWlsaW5nICIvIi4gSSdsbCBmaXggbXkg
Y29kZSB0byByZWZsZWN0IHRoaXMuDQoNCj4NCj4+ICsNCj4+ICsgcHJvYmVkOg0KPj4gKyAgaWYg
KCFzZXBhcmF0ZV9ib290KQ0KPj4gKyAgICByZXR1cm4gZ3J1Yl9zdHBjcHkgKHRtcCwgIiAiKTsN
Cj4+ICsjZW5kaWYNCj4+ICsNCj4+ICsgIHJldHVybiBncnViX3N0cGNweSAodG1wLCAiICIgR1JV
Ql9CT09UX0RFVklDRSk7DQo+PiArfQ0KPj4gKw0KDQpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
