Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 14487EDA6BC
	for <grub-devel@archiver.kernel.org>; Tue,  3 Mar 2026 17:21:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxTR6-0005z9-V5; Tue, 03 Mar 2026 12:21:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vxTR5-0005yg-AC
 for grub-devel@gnu.org; Tue, 03 Mar 2026 12:21:31 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vxTR0-0001K3-1M
 for grub-devel@gnu.org; Tue, 03 Mar 2026 12:21:29 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 623FxUSO205582; Tue, 3 Mar 2026 17:21:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=OvHoANX5KGcr3U4wbmamz4zFcRwDyl2Hs9LCcBFdCfM=; b=
 naMyOwcsyoFNI0fXjr+2NLOSADbjEyIPlN4muI5Mx7FIAeK2fyNH6VMLKIHL7tU1
 XdJErICKir4MTy+tmj2xW9Z5uhL/KBsROCWqZiDvGcPjAUZCuvGA3AIDZ3JqDprI
 JkCgQtoRC6YdPchQ6/VLHlry5I0YAjP3rPSUqVtw+ajaSWfwtsaSO4J26G4dIDxB
 AMgXxOf+7gzyh1NHeJBQt2qJQcQGT4W99F9K0vlCUzhloPnS1K8/GCsNwmI7nGEU
 gi5d5nMGYYbJUP/H8258BevEZt95DuTGUYMC3gfgpjDqJXP9QY+cABuklDIcmglU
 MifDr9xNKvDToseOGHZUpg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4cp2s6851a-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Mar 2026 17:21:20 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 623FUkCx021507; Tue, 3 Mar 2026 17:02:03 GMT
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11010064.outbound.protection.outlook.com [52.101.201.64])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4ckptabdu9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Mar 2026 17:02:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZEIHiUonUJcZaPHL18fXqdqGLHZUKDMY8ADAcZsy3l8Pyw14cyK/0WoBuamG3lIR0eFLqZnS0iLSwSjo4+1VhwVPVX+oKBFxxiNoB6Wleg3A7ouuItGKCMSda6nDnVE5NBlLI+aAQ6+LfykXl050proes/SD3+phHUleNnEgeL+SBacE1JUM/K0yNiRD2vuR8ZRZqEnxqKyDOdZRJQH7U5T9x508Da62BMp1bRfAI7+wMeNMI0CHhDosFbeNkynW54kfvIFe0ct7UKhV78nMU7VQ2Ne2pSK009otThM8oKZFQfveYF0RzkHK7/UG70Honm281Uy7CCN5xh4CT1VK/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OvHoANX5KGcr3U4wbmamz4zFcRwDyl2Hs9LCcBFdCfM=;
 b=dWmimMFnNOLk0+iJ9nvj01YARN1sXQF+HT8GjKQZ8JGn5eDqNQkm3LhUhJDTNZ7cfV+y5OHXQeHpH6kgzPHcdE/U5Ge0r9Czgsrl18rhWYLWObDjxupwbaOmkLPodtvbI79tY7hLELk74rQnzbT4letpY2doBqEMIJp4HBakNa9i1Wy2q2xKE8Sr8LNW0C9tRcEGMDi3aHDyo+ECWwIHMnbBWFDNDsylM3uY2bHS3U1GtFRXLKGvRb0YjM06ya94Gq4+cjQX0UJc/uVUFFaOQAvso8Ucl0rv3qI8d1KKlmzxE+6cNz+6m/BWiO8ypCx4KzkgE0UUv+UTx3AbHXk2zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OvHoANX5KGcr3U4wbmamz4zFcRwDyl2Hs9LCcBFdCfM=;
 b=ZaZr86ooYP+MsrJgm8+RtU2wRF6N33kPL4av6/9S7f0DKjtg5xbRt5W38aYdmObty1k8jLeJW3r/Mu0Ib/SobeW2pFmngkpn8TZUSw//hFIFyU+gndPq1lCf8qf1Ru+0B9phPNAgdSmWWqm/x65V2LzCT8JF3g1X7AqA3zu8j84=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by MN2PR10MB4318.namprd10.prod.outlook.com (2603:10b6:208:1d8::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9654.22; Tue, 3 Mar
 2026 17:01:59 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::3662:1375:aa64:67ef]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::3662:1375:aa64:67ef%6]) with mapi id 15.20.9654.022; Tue, 3 Mar 2026
 17:01:59 +0000
To: Neal Gompa <ngompa13@gmail.com>, Leo Sandoval <lsandova@redhat.com>
Subject: RE: [External] : Re: "efi" command support in blscfg?
Thread-Topic: [External] : Re: "efi" command support in blscfg?
Thread-Index: AQHcqCGVIn8CoY9vvki70KgtZ79HsbWXUjKAgAW69SA=
Date: Tue, 3 Mar 2026 17:01:59 +0000
Message-ID: <CH3PR10MB68345366B3D9FBAABD0644CFBC7FA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <CAEg-Je-f=LSXBnVJjBUKBHp+Zph5D0U9o-QYdROGG=EkTu_akw@mail.gmail.com>
 <CACF7NTjTo=MJSe0hCGSHE65EL96VKQ99dq-4--o8UTop8i7OXA@mail.gmail.com>
 <CAEg-Je8ww9Nf3FhQg6SkXPK+nMaCrOYW0Lk6seYRBxgz3UFyuA@mail.gmail.com>
In-Reply-To: <CAEg-Je8ww9Nf3FhQg6SkXPK+nMaCrOYW0Lk6seYRBxgz3UFyuA@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ActionId=924ec628-2856-49c5-a8f7-f43701033dc8;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ContentBits=0;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Enabled=true;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Method=Privileged;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Name=Public;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SetDate=2026-03-03T16:56:51Z;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|MN2PR10MB4318:EE_
x-ms-office365-filtering-correlation-id: 5ce59ca4-716e-4e7e-4a24-08de79469578
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|1800799024|376014|366016|38070700021;
x-microsoft-antispam-message-info: Qw4gJ/gOpbMJ6d2J2IUXx8Rup9vbPVAp40zxfp60UKVhZjP10GXSgEAVQMgjJxbD3HamvD5SCWSNZrpY2eMlUhyMHg79JFPlSvwYQXwV9ESFcsylhNmTXWBa7SxFNedMF+9i9gNWjYTC90ZiQCUYpBSmKhIRbH5NMzueSeseU3og05Aw/2pSVNu4P5AYcX0JpeS1kjRzwLfKCTeRlS5tsxM/8caCmRO2O3TKfIundOg/f3VLHWS2+FjoVCyKQYtkzFeiBB4kMVZw2tCeduYHQyZUaRlsDZmiFYbCd68WDWzDPyvMz4nfgxBDMgVcmBsBcZW96ab4t8m/JyuDqCHQMEUBjOtvbKZnlbu+nSxwkDV/73ToOIna7BljIN8fqJTX3GuIiaFxgATCfzxaqpe7aFE2s5RR2556JH3RmYo8MZJZJYg2GsiayDmh71tgBEhi9Z4WGp2mQKEvPDEXqqrwHrfawTZsZthRbT2dc52/uItwaBQA792fVkcloK3j97WoXhXm4CZ5ZhhuBdUsQFzebQ/8ObA6hcohn66XNx7gGqbbTa3g3e20ASU+hxvhhPOQThxSQkXJLmjztwEyWx3678b8hB6JePEDFjBabTVvLJQMEwxWbKmIO0edeCpHJJg1L/UYewDimBF5t8HIS6o7A/hcSsHQDTaxvGmNr+gDwSxbGFmzUkoy2v5uA7PNajBLw6GSxsF0APt7Dt5pVbuPSMyYpSp/pQ5rRrplWVaFAI0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(38070700021); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Um9SVlcxc3kvbzhHVDkzTjJhbDcvNUgzQTM2V3I1bnltdFk1cXpReVNROHdI?=
 =?utf-8?B?dnB3TEFuMVZ4RkxQNVdXdXVsZVdtSUtBaUE4empQRE1Cb0RjZjh0QlZDN21y?=
 =?utf-8?B?eC96U0tJRm81SEE1YWtIUzJPZlh1eEJmRGhkclUrTjNOT2tnWkdqMHcyRno4?=
 =?utf-8?B?ckxGMnhzTEwyLzZYR2JZN2dRaFU1TE04V0Z3ZzRpRnI1VlFUcWNTVGFTcmVR?=
 =?utf-8?B?SWxTY2h1NHRleFVncnk0ZEh6K2laeTZRUHQ1aUFMTHduREkxR0Y0ZjhTZzdZ?=
 =?utf-8?B?Q2lJN3dScU02L0ZpYmFNaFBkaElsYVNEZjBsYkswYlpFaFh0M25BRG1teVdk?=
 =?utf-8?B?c2RMK2tEQjhrOGRrVm96Tjl6YmxseXRYWkR5aDhBeTFoN0haaWk3MVprekQ0?=
 =?utf-8?B?MDlscUIvcFBTYjNpU0QwMVZQd2gyY0RYWVRmbFBhOXRjOTErT2ZOZmhZZnYx?=
 =?utf-8?B?T3VubVdEbXdzcFBKeitSQ3ZnRVF3dFc0clU5SjIyM2FsVDdNZ3hlQzY1SjBJ?=
 =?utf-8?B?L0pRT3ZGSzJ3Y0NVQ01JZEpTTHZrK0M4dkRYL1BmdG5LWHFPWEg2MmRFRUtn?=
 =?utf-8?B?VHlyVjA3MUcwVDl2V0dHVWxmS0J4SHVVS2FzdmZiNUFOWkxVU284Si9UaUI1?=
 =?utf-8?B?aTI5UUowak56RjdxZE9uTlc3bTZuMDgzb09EVzNyaTV6S0V6bnJIanFVRElO?=
 =?utf-8?B?K25aMTJRbGJVaWI3aEFBVVJwL3U0UXRuY3dXR1U1cllOaHBKTGlMVU9kRzlY?=
 =?utf-8?B?MzhXYTdBcXJEaHZQYXgveWtwR3lzWGN3LzR0VCt3TUR5dlBRR0Q4RDZoSlha?=
 =?utf-8?B?YnM4U3crcjJRc1pUbVYwM280MlBFM3psYVphdmg2YkgxL2hmVkpOQzJxbWEy?=
 =?utf-8?B?dTdNZk9salJQdXBHK0dJYXFLZUpLSzB1Z0gyOS9RdmNYWVhNTlV0Tnhnb3kv?=
 =?utf-8?B?UVEyS292ZXhXQkFWb1Btd2RJNm1jZnVSMmU0ZjNlTmJTS0E5bm1Zd0ZoVGwr?=
 =?utf-8?B?TklRL3ZkcjFrUWw1VXEzaWxHWExId04vU2RkMmorQXhvUGw5ckRHajF4RnNy?=
 =?utf-8?B?TFN3UHJ3NUxibWY0M0JjZ25zVi9md3Q0U2swaE56WDFZd1ZyOU1LazgxRisy?=
 =?utf-8?B?bEVaZmg2VVcrb3RGWXpudkhlMW5jSTM2S0dJaW5YMVpsVXFTTCtBOXhBTSs3?=
 =?utf-8?B?UVpmUVBEOFl2UTdHREZueWcyK0oyaGkvazlYczNYM0F1Qy9OQ0ZrWHA5MXRP?=
 =?utf-8?B?WW5EN2VHRFdVZjdvMVViZFA2N0g2R2ZUaHYxMVJhT2M5WXpDcy9oM0REWGlJ?=
 =?utf-8?B?SU04eGMrUitRd3ZMaSt0Yk1VRDVaZEtiMUFSaTFEODhyL1J6ZFNwSnFnbk92?=
 =?utf-8?B?dFFEa1RRZ2w0ZUptMHVNbzNLNXdBcWErbEhlcGg3bnlwbU5takp4bTJFMEFz?=
 =?utf-8?B?Y0xraDViSUk1cmZVMEk2TDhhVFVwU2JpbG5xUG5ZSmJMSnZnREtMVEVQWXpk?=
 =?utf-8?B?WlNJaDNnbitMdVBvVFluRnBDSCtGZzM5c3JaZm52TWVxWlk2MWZxYVhDcG4w?=
 =?utf-8?B?eTR6dzZweVFNL29yZWVhYWs0cjVEZ21hRStNay9JQ0tVSThrN0ZmSkcwNDk0?=
 =?utf-8?B?amFNZ29SM0tQWXU4YmdlenRrUFlMVXI2UTRKdG8zMW5VYUFDSTExSlpXeHRK?=
 =?utf-8?B?WHhLL1FGcTdKYzJhUlRDTG1NblBsZCsxMEVnVzJLaHJTanJpV1dSL0FqTEtS?=
 =?utf-8?B?Mml3SjVpTXlDd0dpSUhCcVkyaHk0R2trWnV6S2hEQTZvVzkrc3ZmSHFWRUhk?=
 =?utf-8?B?dnAwZHBDYzhCVVMxUFhmaE1uY09CUTBNVm8xYlZhZGwzbmpkL1paNWlMUUV2?=
 =?utf-8?B?TGlTMFZ5aHhDRThOcmZ6OGF5bFRhNFgyNENLR29Pb2RJODlQZ0Uwc1VyRHZG?=
 =?utf-8?B?TWY3dkhSRnJEb3lMejVJZkM2cWpBbjZhU0k1MGtTMXQrdDNSRWVndkRYYXg5?=
 =?utf-8?B?M0JrY2ZkaENQOFNXdHJaenp1RHNFV1NjQ2E0ckwzMi9HcTUyRUhtTlo0SXIz?=
 =?utf-8?B?SHdHTzFRRXphMkppYUlWeUxuVHhoN2p5N3Q3VW5pM0RINDFUdXMvUHdwcnVm?=
 =?utf-8?B?Y0ZqN3VsaFlrdUJOSisrWnhjeCswQmJNbVBRSGpvMU9udlRxcHBLZmpaSkZo?=
 =?utf-8?B?UHFpeEFQa2FyNjE5eTJtUjRNdUJVdFB6MnIyTGNhTGNLU281TGhlWW16ZUk4?=
 =?utf-8?B?SUFlWXpQc0dESEZBNjgwRVMrT0ZwQS9oUUdzYU5EZW5nUEEyemxmYU9SeGln?=
 =?utf-8?B?MnBYRWVJVmRmSWE1KzhCcm5Qb29wZWZDR2NFY0JTOEtTUjk1TGo1QT09?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: a0t3IEhjwvouowGSoqHnhqO+cxREZAWyQemTTRla64fjZm7rg4X488jiwgjB4v3Gk2hFjxKV0r4We3obzS7ANVbIZ2BQIFUJ+aIijtGrnMiGNkgNDuXnthXPkVi7b0aGPxUq9+EvzEimwb7Sn35/v4QBaWY+wOtUozetzTJufLtM9+MMj0C9i+iEHMPAnz40d+YutNR78Mc2qvGK0WjIoyarglVUeVT75vTb/bJqIp82M+Ck2LLrw9HgOemCT7HQ9nBEXGZ9Cx+VhnHZBuHriKabHWBPWiumaJ3lACWrVPIAyUlgEj0sb+EPWEcXxWu26LQcOA0A0SZxMtNB97pwLWiB2xoPbKNUtO0PviCtCuDIeiCmoN0Hogu2Cgo0BsqUHoAUHNrw4P1cAvRHqjGMqcjCJcQZdHjnK0J0WNLhffDNgaYf2WApSlcw5Fyb71+xahQcDjevxboOMgNb9k/OyLfwBw7CDrIXBloZatFrgozC8vB29tf4a936PTfpQBcFMDzxdD2GSWrepeGx7dATCL/WkoPz2Z7AYNVrk1GmxgIYG5xjLcIemMBdM0T9p7/HQAipL13GWF4HT4lDA3Qz1MUACZBjCcgdkQxv3j5EOio=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ce59ca4-716e-4e7e-4a24-08de79469578
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Mar 2026 17:01:59.5380 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qNMUjIOQ2ZXj7+mVlRv1IqbloDaECPfW9wpgpO3VMWMe4KiZK+HfsGl02mB++d2kIyahqD0bbYvuvXJH1aVvZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4318
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-03-03_02,2026-03-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0 mlxscore=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2602130000
 definitions=main-2603030136
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMzAzMDEzOSBTYWx0ZWRfX29Epldzw0d+s
 CNKDy0zufLISYjHt6gbXuym8BQ3lZzc4cYdUbQm13t1bFEw82BkJZJ+JQR8OmZVochSGJnmVg+8
 YQtv5vCJ4fKRK8tt1Kq5yqcN93dlQPLRsrNHRO5p7HTIKcIIpYqOhpJx9tqjfI5dG3zKo2Qzq87
 SCi11EQYLi4YJJnkEWgEHEhA97oWk4l2tgV21XgOjj/FBJsZLDlZzs6wb9O9nWLhX8XAFQFI9NV
 OaCui7S42ovHxM2pzC/892fFI9+5Lrv+NVk8dDURssFwlfUnMpDBWUGU0VFTMv1abSnsPlp3MMh
 ufPub/6n57Mpmy6h8hYF6HWimeLps91R9axeYmLWTcMwdh0jb5orghRRX2fNmGtTGM17vYkFXz0
 0KzDBhYhvB92dbIUqnI64Jn44uYDi5Karv0yXfOJKmBKEqiO2C/DgJDilCiJdvF6M3GubrdzrTt
 9bqRBqqI8jslrVwuPaw==
X-Proofpoint-ORIG-GUID: pLTL2zFfcoDKPDe9aDxddYcayoJQKU1C
X-Proofpoint-GUID: pLTL2zFfcoDKPDe9aDxddYcayoJQKU1C
X-Authority-Analysis: v=2.4 cv=RuPI7SmK c=1 sm=1 tr=0 ts=69a71890 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=Yq5XynenixoA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22
 a=uherdBYGAAAA:8 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=GF8k1AW8AAAA:8
 a=gmhvPxZzskiCDss-HeIA:9 a=QEXdDO2ut3YA:10 a=Rs4LNVbmLgG4k4GMFVFf:22
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.322, RCVD_IN_VALIDITY_SAFE_BLOCKED=1.141,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
 Marta Lewandoska <mlewando@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBGZWIgMjcsIDIwMjYgYXQgODoyNiBQTSBOZWFsIEdvbXBhIDxuZ29tcGExM0BnbWFp
bC5jb20+IHdyb3RlOg0KPiBPbiBGcmksIEZlYiAyNywgMjAyNiBhdCAyOjQ14oCvUE0gTGVvIFNh
bmRvdmFsIDxsc2FuZG92YUByZWRoYXQuY29tPiB3cm90ZToNCj4gPg0KPiA+IEhpIE5lYWwsDQo+
ID4NCj4gPg0KPiA+IE9uIEZyaSwgRmViIDI3LCAyMDI2IGF0IDY6MDDigK9BTSBOZWFsIEdvbXBh
IDxuZ29tcGExM0BnbWFpbC5jb20+IHdyb3RlOg0KPiA+Pg0KPiA+PiBIZXkgZm9sa3MsDQo+ID4+
DQo+ID4+IEkgd2FzIHdvbmRlcmluZyBpZiB0aGVyZSB3ZXJlIHBsYW5zIHRvIGltcGxlbWVudCBz
dXBwb3J0IGZvciB0aGUgImVmaSINCj4gPj4gY29tbWFuZCBpbiB0aGUgYmxzY2ZnL2Jsc3VraSBt
b2R1bGU/IEZvciBzb21lIHJlYXNvbiBJIGhhZCB0aG91Z2h0DQo+ID4+IHRoaXMgd2FzIGltcGxl
bWVudGVkIHdoZW4gdGhlIGJsc2NmZyBtb2R1bGUgd2FzIGV4dGVuZGVkIHRvIHN1cHBvcnQNCj4g
Pj4gVUtJcywgYnV0IHVwb24gcmUtcmV2aWV3LCBpdCBpc24ndCBhY3R1YWxseSB0aGVyZS4NCj4g
Pg0KPiA+DQo+ID4gVGhlIG5hbWUgb2YgdGhlIGNvbW1hbmQgaXMgJ3VraScsIGNhbiB5b3UgZ2l2
ZSBpdCBhIHRyeT8NCj4gPg0KPiA+DQo+ID4gSnVzdCBtYWtlIHN1cmUgdGhhdCB0aGUgVUtJIGZp
bGUocykgaXMgcHJlc2VudCAvYm9vdC9lZmkvRUZJL0xpbnV4LCB3aGljaCBpcyB3aGF0IHVraSBj
bWQgbG9va3MNCj4gYnkgZGVmYXVsdCBidXQgeW91IGNhbiBzZXQgb3RoZXIgcGF0aHMgd2l0aCB0
aGUgLS1wYXRoIGFyZy4NCj4gPg0KPiANCj4gInVraSIgaXMgbm90IHRoZSBzYW1lIGFzICJlZmki
Og0KPiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly91YXBpLQ0KPiBncm91cC5v
cmcvc3BlY2lmaWNhdGlvbnMvc3BlY3MvYm9vdF9sb2FkZXJfc3BlY2lmaWNhdGlvbi8qdHlwZS0x
LWJvb3QtbG9hZGVyLWVudHJ5LQ0KPiBrZXlzX187SXchIUFDV1Y1TjlNMlJWOTloUSFKNjhwS1pp
U0tjUEc5YWJOajVhMmlEa1hvUWR2SDEwbm01ZlBFOEloVXo1LTZ6UHBZVTU2NXpOWi0NCj4gR2lk
SzBUUWJSYlE4V2ZxWUhfeXdjUllTQ28kDQo+IA0KPiBUaGUgInVraSIgY29tbWFuZCBpbXBsaWVz
ICJlZmkiIGZ1bmN0aW9uYWxpdHkgc3BlY2lmaWNhbGx5IGZvciBMaW51eCBrZXJuZWwgaW1hZ2Vz
LiAiZWZpIiBpcyB0aGUNCj4gZ2VuZXJhbGl6ZWQgdmVyc2lvbiBvZiB0aGlzIGZvciBhbnkgRUZJ
IGV4ZWN1dGFibGUuDQo+IA0KDQpIZXksDQoNClNvIHRoZSAidWtpIiBjb21tYW5kIGlzIGltcGxl
bWVudGVkIHRvIHdvcmsgc2ltaWxhciB0byBibHNjZmcgd2hlcmUgaXQgZmluZHMNClRoZSBVS0kg
ZmlsZXMgYW5kIGFkZHMgdGhlbSB0byB0aGUgR1JVQiBtZW51LiBBZGRpbmcgc3VwcG9ydCBmb3Ig
dGhlICJlZmkiDQpjb21tYW5kIHRvIGNoYWlubG9hZCBhbiBFRkkgZXhlY3V0YWJsZSBzaG91bGQg
YmUgcmVsYXRpdmVseSBlYXN5IHRvIGFkZCBidXQNCkknbSBjdXJyZW50bHkgY2F1Z2h0IHVwIGlu
IHNvbWUgb3RoZXIgcHJvamVjdHMgYXQgdGhlIG1vbWVudC4gT25jZSBJIGdldA0Kc29tZSBmcmVl
IHRpbWUgSSBjYW4gcHV0IHRvZ2V0aGVyIGEgcGF0Y2ggZm9yIHRoaXMuDQoNCkFsZWMgQnJvd24N
Cg0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
