Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2F4E5CCF9E3
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 14:57:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJCH1-00033H-FF; Wed, 12 Nov 2025 09:56:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vJCGc-0002pB-QP
 for grub-devel@gnu.org; Wed, 12 Nov 2025 09:56:25 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vJCGa-0005Mm-CY
 for grub-devel@gnu.org; Wed, 12 Nov 2025 09:56:14 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5ACEYWFD015741;
 Wed, 12 Nov 2025 14:56:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=AivkbYndAmR+apEVSR8gsMkEQjyfaldljxtHJUJyEAk=; b=
 jo1eW4LbO0ieOSueW6LJ+9ieXoncwqoF33kWxWtTKtZ3JUtxzY/K0y84LxfK7piz
 VczBVbpFgtt+HtrkiCrruP2iZsGvzzgII1EvSFCyBQH0ZI1fsIkysxvP6GPF2FiS
 tggL3dBzWj7QJ0kns38dfu3YFUlKuS++9eY0BmEab+64A9zlTzlGdZhsaTRngn9m
 QLF23OIx/NiX4jxt3iXALczGWNKQzLFN/Uhh89bicO2YIVbGXNYFLC0K9dub3Pkk
 200ePjuYEfxD5ueZIdE9dUzm3iCuEIrG4iCfmVh3xXpHEkU2Lql1RU098umvhVn3
 oJ3w6RK1DXgD12cfXpJp2w==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4actkkr8y0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Nov 2025 14:56:08 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5ACEG49p011513; Wed, 12 Nov 2025 14:56:06 GMT
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11010014.outbound.protection.outlook.com [52.101.61.14])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4a9vaearyb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Nov 2025 14:56:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A7VA149hSxDKBy6UxNEtZcaPDZKwNX45VjvnsCJkg5QfFn8pdySkpT6ZFZm5jWM6B90ZzU/s8+tt5/LqWD1pLygAscQRNOBGZSBUjXzAynhk17rxBNxVn3cLWbevqhT8bHIt6J2XfrJUf+AyoK/zpVyW5eI+tMh6q4LCqPqO1D1fsnQ1Khoe7+K7ZrkP1RpIHYGNKDArnTjPWaMNU8oTTJ2UKdeBYC5AycqpdQx65ClxO2lwwSOGoLnEIirVpntfV3/T7FoDbHFi86+nReAlGEJbm7gw6OhXbd+wSdqQMaXnzLO7OalEt47zQvQvhunnnvXSKpTRr50uHj60CVL08Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AivkbYndAmR+apEVSR8gsMkEQjyfaldljxtHJUJyEAk=;
 b=w0jblkrRJeLd4cv+ghE0l/Qmmk/t6qy8hCs91tIJB8fG8Lps5slKWwyF/38kBQT2MXaLxcHit8/nPZ+rpU1+CqxGKqsQdS5qPjP4dhz7pYpjZLaykt699itrq8NScacvJ/cd4XSCyBkPCaCgOaPPdtOePv0uwEB4k0VJpJe381gUS0+dU4gK69I09+D5Z5r2bZQCEC807/mQPdez0CZLH6VY6Y/AA0UIkPnWAZtb/gs9/NEMuYup+zL1onUov1nbpKj451OmDCnk96hIIBGDFFmJm2+bhrPIX5GinDJZYbPoxlKxbpeMAkUpc03/r77gdJ1q/7gCcFBci1/HHv0MPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AivkbYndAmR+apEVSR8gsMkEQjyfaldljxtHJUJyEAk=;
 b=ilIfnvXDAu/Ca9OIoOW8HgHfwk8UIu8NBzMK/fpjuyVYPE9GdEpVnqneSWhFFccDkce3lN48DqEKb+fvK/yY3tRFQFIDid6pPWqDZtRqriwBROpelNCgRHvUuxRJCevOHDHTmsbm1ejQ1uaOTyrKmRa+LdwhI4k2nqxYKsE5vMM=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by DS7PR10MB7375.namprd10.prod.outlook.com (2603:10b6:8:d9::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9320.15; Wed, 12 Nov
 2025 14:56:01 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672%7]) with mapi id 15.20.9320.013; Wed, 12 Nov 2025
 14:56:01 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Thread-Topic: [PATCH v2] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Thread-Index: AQHcU+R2hS5YVo3GqUqC2695IwgL4A==
Date: Wed, 12 Nov 2025 14:56:01 +0000
Message-ID: <CH3PR10MB6834724CFDFC10C051848FDDBCCCA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <20251111064920.199446-1-mchang@suse.com>
In-Reply-To: <20251111064920.199446-1-mchang@suse.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ActionId=a7d41198-20ae-4439-b531-23fdc2f158f8;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ContentBits=0;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Enabled=true;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Method=Privileged;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Name=Public;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SetDate=2025-11-12T14:43:37Z;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|DS7PR10MB7375:EE_
x-ms-office365-filtering-correlation-id: 4a545f3e-c06e-4e80-e9e7-08de21fb98bd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|38070700021|7053199007; 
x-microsoft-antispam-message-info: =?utf-8?B?RlZKdFNnemordkNUMVRIbjdGWm0rd1pSNlZpeUk1UkxsSDgxODFJMkFFcW9v?=
 =?utf-8?B?K0VHVEg5V3BMTFBnbjJHUHhycm5PZnc5cFZVbzdIMDlOQWxLbk1wU2swbWZJ?=
 =?utf-8?B?WWVlcHcxNWJlMnlFMytMY2VEYkdXZVhzOHF1L2RsV3dGREJpY2hPKzNjYTFv?=
 =?utf-8?B?UFMvVTZxdFBDaHJzbG5HbFlCWjdEd2FXdjM0QWV5amx3UzdBL3V1VitRaVVp?=
 =?utf-8?B?N0Ywa0VYYklRRmZhSnhsZkZaazBpemZXNzBNSmo4T0IrQXpsSDRXenJzQ0Ez?=
 =?utf-8?B?SWQ3TFNiMlNqWkJ0aUEzYXRKMzF2T1lPS3ZZQ1haZGs4SWt1cnJjNjBHems2?=
 =?utf-8?B?NVcxOTJGOHhUQVEvTHV3SDlYUGw4TzJSamtSZ29aRjdFUFRvR1VTSzZRejlk?=
 =?utf-8?B?LzZqdm9paEo4bXorMHd2eE1PUkF4UW16clVkT1BMU2tRVndHWGpUejZibVE3?=
 =?utf-8?B?TkJZV1NTTDVweWhaaEJBWUYyT3R4NnhONWZXZ3c0a2FPUXk4bmt6bENPN0NV?=
 =?utf-8?B?TWErM09naTJqTEdhNms1WDB5KzdzTlRUR2hrckJzL1c3R3pIcG5Tc0hSMlBz?=
 =?utf-8?B?Y1NadFdXM0pJaEt2UG1nYjE4aGMvS05BTlk2MjNQUWt0dDNPOXZvQVBHT0FZ?=
 =?utf-8?B?amliWTVXR0hldmRIY2tMVVhmZkZIT0wwbWx2SnZQTFF2Mm45QXFRVE9EODE1?=
 =?utf-8?B?cnY4ZkxyZm1JUlI5QmlyR1pjaFVmYXU4TGRCYkVqQ0MxOWdQRVVnSTVaekR0?=
 =?utf-8?B?ZnZRay83UEVQb0pKNXQ3WGNKTTVjMFpCWkhJeFVHMkY3bzVsTFlNOUpYOXZP?=
 =?utf-8?B?aVdPUFJyUTJSWmhiMG9iTlVmR0tMNlNIRHRWSkhac1dBZkZOc2swYWtzZ0sz?=
 =?utf-8?B?aE5jN1U3ZEJSdmZhN2dHaitVTUhyc0hBUS8zckJzb0NHbytLS3p3TWprc002?=
 =?utf-8?B?aXhXMW5LWmVYYm9sWG5teU83eUM0U0drWlRrdHc4Z2VRL25hTkJxdUNWVzI4?=
 =?utf-8?B?TkxxMS9oMTc4SkNjcldPY3pOY0xSazRKSHRoUG84aDdPVjAyN293Skx3dWVO?=
 =?utf-8?B?RUZLUXFjMG1BdjIvVzNlSFRjSUVmYW40d2dZNTNmcFEweHpKb3pTUXN2bHNT?=
 =?utf-8?B?MWVzdjNjSWo3N3djMEdZbG9rTlgyRWpDWWJXL3pIN1kxMXRkQ0F2UDhMZnpH?=
 =?utf-8?B?emNtWEQ1SnB1MlNaeVYxTHVUY21HV2dDNEZiYi9jeXJaelFTRS9WckN0eHlV?=
 =?utf-8?B?NW9lMmhaMTZWMzBYUWlvc2pNMHhKbGxXbzA1aWFCTDBjbTl6MWlDa1FhNHRR?=
 =?utf-8?B?MU0xcG93VmVLTWo2UHQrQWpLeWNtWVVkcEhLQnhXRGJKMlV5STBhdHdxRFdM?=
 =?utf-8?B?RXRTSjRxNFJxd29kaEFRaFEzalNnQjcyOFhQUDZJWUZtU094MEVUWmpTb0E2?=
 =?utf-8?B?aFJBaUN2bWRjTE5OU1RYYS8raXhZZnB2VEh4NDJuTFFHTWpta0xZZXNQWDRO?=
 =?utf-8?B?aDYxTXUwa1JRTm9nQVVPbGtvcmQwdVlJZGNnVXVZZUdWU09XeTJNM3ViVThl?=
 =?utf-8?B?N3czMUtCTmNNSHl0d0liYWhQWmk1eURQQ2JoR1o2MTAxaWNoR24vcXYydTZi?=
 =?utf-8?B?TllrQUx1aXRnMUUrWjJHOFJZVTdsZkFoQVp4TXFNaGZvSWppNmp4MUxMMVpu?=
 =?utf-8?B?bnJESWN4NTAyTzAyZEpKR2U5emZhN0lQK0dDSUo4V1hLVTFpc2Urc0lnVmsy?=
 =?utf-8?B?QmJrWEtaS3Z4akZ0WnZnVFF5VEJWNy8yWEJ3NWFnYUlSbm4rV2t6V1FjeG1B?=
 =?utf-8?B?M1NBYW9BQkN3cFVpT01aQWxoM2R2MXhweFFMTFhRM3pxYlJncWU0MjJIK1dS?=
 =?utf-8?B?MVRmYXRNL0FRRjRwcUI2ZFJRWlFWSndvMVlMNkxUYzdtaXBjS2lsTytYUDB5?=
 =?utf-8?B?Y3hSL3BwcmdSTVkyOVpiWmlCLy9zU0djdnFLb1R6QVZZcWFkWUtrNmVPTjNM?=
 =?utf-8?B?WkVrZFozNElnPT0=?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(38070700021)(7053199007); DIR:OUT;
 SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?blNaTlNRaWgxSUsvc0krV2l4SkNJS1dBUEVkZXB6Tlp3NFJTWFgyYUU5bWxj?=
 =?utf-8?B?N1kwWkY3ejNJUCtsR3R4cEF3R3htdG9LbWt1M1hWbG8wd3JpeWV5Z2V1VVBT?=
 =?utf-8?B?T214UlVhL01CalY3V005NVFwRTFOblVJWEFLbXdHcVpJVDRjSUNBL0ZCaUgy?=
 =?utf-8?B?elFhZURBQmNvWVNPTFNPRStWR2VCYTZZcXFXQUFHNHZ6cTFyak1uWUxOMFdK?=
 =?utf-8?B?dTcyZWw5MnNCa2Q4bkZGYnpaVXp4TUpBbnFIUkQxQ0hta0JFbXpzelFvZVFP?=
 =?utf-8?B?eWx4dkdFaHViMkhPaFZGL3QrY3VuVTBMZ1cxR05xZHpRTys1bGZ0U2VxRk82?=
 =?utf-8?B?MDFrZlJxYXA1ZnRPNDZEeURUdW5aSW12V2FMZFNVZVFNd0RNZDZsWXRZTlA5?=
 =?utf-8?B?UVkwS1k1VittanpRbGJVTTc5Wm9SOUpXUmMxMDNxUm4yc2l3RVZWUHc4VlhL?=
 =?utf-8?B?Uzh3eDJVVWpjZjlTRlRGb2paM2FpNFVrbEJjSU04cjdnMkFxblVUZ2hIZHRt?=
 =?utf-8?B?bGYwUWpqY2tnUU0rR3hYcHBIdGJGbnVCODZBTGhqdVlZeTlYdHJqNWJMeHd0?=
 =?utf-8?B?a0lFR2ltaG9ENHdjQy8vcmFlek1UNVpsSnQrWE5iM2MyVzlzcW9peGtZYTY2?=
 =?utf-8?B?WGFpUkY5STlITTJmaVk2NHZCZ0V3R2dTN214eEpzdlRlaktpcm81MHlZZkR1?=
 =?utf-8?B?aFhwMlk4TUJvZW1qQ1pUdXp5RGdCQ2d1dmlrTVE3UktvUW96RFJHeGtPNytW?=
 =?utf-8?B?SzJnekdoQkVXSDkyZUw4VmMvZE5HK2dncjZqaVBGTEpyOC92SkQwZFNibjJh?=
 =?utf-8?B?dEdMR09FWVMyNnUxV2tBYms3eWxtZTVqaEZRd1praHUwaGM3TlpqamFrUnRE?=
 =?utf-8?B?ZmtUUVBBZXN1eEdSWmY0ajVzWnhNcDJ2ZkJlYnZjRGFsSnVTMW10MkRnZng2?=
 =?utf-8?B?WkxjNTlMQktYS05tNnI1YkxsTE5XVTFiLzgvaEt4RHpBUERRUG5uQnFhdXNr?=
 =?utf-8?B?RXZUdkxJaGJFTmhLa0I4aHZ5QTFQTllVSHh3WlFUMnV1L3VmelJvZjVjc3JB?=
 =?utf-8?B?ZjdQZDFZN0FCWEJBUGV0amgyUC9SMXkrZWFWL3owMit6Y1hoUzVzcWljMWoy?=
 =?utf-8?B?ZnplUFRxVlMyOXNpMFpzcmNmOEZEN1VQN2hONWZVUHBZbmtlRkVFbmZGQktr?=
 =?utf-8?B?dE01TmtOM0pmRVRhZmpoSVFnc09nZGxUYnJNaU83SkgxVFJHdmFndUJCcUVa?=
 =?utf-8?B?Q0c5dmxkbGUwR2FCZzVSWU1Fby9TZHRKVkxxdUVFZ0I3MFhia1ZmT0NqL1Vi?=
 =?utf-8?B?N0g4Q3VweUI5OWljRVpxOFJYR1g3KzF0cnZQekRPUUhMblZTWlh2QnNOR2pt?=
 =?utf-8?B?L2xPZXhKU3pBb0xleGt3OG1Obm9QSEpXM01TR2xXek9CNUZRWUxheGRWcXZJ?=
 =?utf-8?B?ZzNZVkEwVitsN3Jremk5aHZsOERHc29QNUpaU0xpL3J5NVNSVG02QmZnOWlB?=
 =?utf-8?B?NUdUMzhVVDNQaXY3aDJQN0F6NHh1djMrbHhjUmxkTUF4YUZ5a1BIQTNZS0xi?=
 =?utf-8?B?aE82TVpHRHZzOHNrSkhWQ3YyK2pEYlpZU05xQmVJbS9sQmVIYnhOSnZlS3do?=
 =?utf-8?B?aE1yMFppSUN2d1oxYlgvRUNOOENUZUJXVkhoZWZla2JtMzlmVTJMZFl4c1Ny?=
 =?utf-8?B?aUFrdFZmNjF6d1NGRVR3azJBZ1ZObzBJU29OcmhWVEI2Q2Y0UDNnOVdjMzlt?=
 =?utf-8?B?ME1MOGJtQWRRZkErTkQwcGZIc2gydkdIYWZrajBHaTFINzJ2Ukc4MzdtdlBR?=
 =?utf-8?B?QWl6U2MwR0R3cGRld2c3WVNJSHpuOG5sZ2JOcEZmMnFlK1RQdFhndlpPazRX?=
 =?utf-8?B?dzRraGdsYm1icW1uRDh3bnRnaUYyRXJKQ3h4dFF5UkZvOXhmYktobzNERE9J?=
 =?utf-8?B?YXNUeU5sWnpMcHE5UXBNTW1vMjh3dDRFTWNwU0hJQU9aT0lIZks3anoxUWxR?=
 =?utf-8?B?Z1d2TWFqc2Fud25DZlJsaVRSaitxZlVud29GY3RXNW9pcWlFdXdnZGVLb1VG?=
 =?utf-8?B?VzUyQlJlOHNEK0xVV0hEMnlRVmdUUkhJaWFhSzVwbXFMU00rNkJhZ0lpTmtN?=
 =?utf-8?Q?XR/rWfUigOq5pWJ2sDzvJxtic?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 6B8CUvemZAOulJlugwhzQ1+i8sg+aigEZ2cOy41P4YKiyX+2FZJ/+sFgaOnyhPNs8anAHGM/e4sEC6SFBJBcv7bDuXKM+q2EAYqLIl38BkUQ8DKl5+pSN5Kfj5RB9+l+IN/UCtCfLEre7+SVDikpdexp1otRGfXGHnLKYyfPX/Clf925moTdIKQsQk8facFG0GaFl6Y75QfEs7cACGzOjEpGEYRwRjbkrNJAKbQQZFziNfuHMe7jVPk5MKeIYEphsPa1bMUNKj5bC5Z616C4FEyviUM97MfOgbvxh1mowAvnbAV0CY4QPvqqE5rs4B75K0XMaL+MksBA7Q18Hs2VN56NjwV3l3vgKLWFcQ+/V/UZjfFQWq1AHq6s6aNcTE2brOLdxlxykPWL6b7wtMiY0cKIJ08cqAm5ZFDybYsq7ol44UI8Out5GHNWlCp7Ts33GohFQkXpev2ellw2Kntl40gfMn7c/rvMj6IlTu2hoO1s6tOaSSsRv40MFiwP4Qls650rooXEyaUktCl8BZnVSSH2XNW/YSd9FkeA8C0gqhL61FirKEWcM39sLmUaR8v1k3uYQ/KTmQhBSB147Djph00TJJbE5okBtMj/cDTXI/Y=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a545f3e-c06e-4e80-e9e7-08de21fb98bd
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Nov 2025 14:56:01.6074 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Twr9ol41t61frgHSehfqafpuIvvP7/VM2tvKgj4TK/sxoJZNjJPhi9LjqJoC4Wh6wPbDlahSkTub/Hs7OetNcw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB7375
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-12_04,2025-11-11_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0 spamscore=0
 phishscore=0 suspectscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511120120
X-Authority-Analysis: v=2.4 cv=F8dat6hN c=1 sm=1 tr=0 ts=6914a008 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=uherdBYGAAAA:8 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=tlv8oRpvbl1J_QXNg5kA:9 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22 cc=ntf awl=host:12099
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTEyMDEwMiBTYWx0ZWRfX2IqGIYY8Wj5U
 4PcgjZ32R1hvCCLUibouZ9PHvuR9D1vLgdNoquACX5gZBzbustxSo7vNf7EJbBf+gooyQSdS81p
 h3JcEmkQ/dUEGPRPTSUn+ozWV6h4WGJf2K1GJhn+60aWOK3Bf0jONOCFXOnnatVVKgWSSbjZ+ZR
 4WVpMp4iTOq0VyiytGh6YoKo/xOWb2nJmplHuCOZW1RqeI6d0rAprLxl1ow556Jbzbez+hm1Smc
 iwVoPiy6fjZLMv5c9n/t4peSvqszTrQEGa3jYxI4buuITHQ9py6GPUemmmWb3j/tLN3vasHtibF
 3RXLggirP2BeXnLnGpAtsZtpqUee77jTk7MevbNKYz8b8Rc6pygiRRNpKU+UJmN/GznijQXjThq
 Jmx7mV+rW81jc54i9PoOl0jxVIdKxOS6f8CFtdtvDK9uLjUWbtI=
X-Proofpoint-GUID: xqUyZtyoRqaI8il0jf-AMhKmW6AW_XDm
X-Proofpoint-ORIG-GUID: xqUyZtyoRqaI8il0jf-AMhKmW6AW_XDm
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Cc: Alec Brown <alec.r.brown@oracle.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBOb3YgMTEsIDIwMjUgYXQgMTo0OSBBTSwgTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1
c2UuY29tPiB3cm90ZToNCj4gVGhlIGdydWJfc3RydG9sKCkgY2FsbCBpbiBibHN1a2lfaXNfZGVm
YXVsdF9lbnRyeSgpIGNhbiBzZXQgZ3J1Yl9lcnJubw0KPiB0byBlaXRoZXIgR1JVQl9FUlJfQkFE
X05VTUJFUiBvciBHUlVCX0VSUl9PVVRfT0ZfUkFOR0UgaWYgdGhlIGlucHV0DQo+IHN0cmluZyBp
cyBpbnZhbGlkIG9yIG91dCBvZiByYW5nZS4NCj4gDQo+IFRoaXMgZXJybm8gdmFsdWUgaXMgY3Vy
cmVudGx5IGxlZnQgdW5jbGVhcmVkLCB3aGljaCBjYW4gbGVhZCB0bw0KPiB1bmV4cGVjdGVkIGJl
aGF2aW9yIGluIHN1YnNlcXVlbnQgZnVuY3Rpb25zIHRoYXQgcmVseSBvbiBjaGVja2luZw0KPiBj
dXJyZW50IHN0YXRlIG9mIGdydWJfZXJybm8uDQo+IA0KPiBDbGVhciBncnViX2Vycm5vIGFuZCBy
ZXR1cm4gZmFsc2Ugd2hlbiBHUlVCX0VSUl9CQURfTlVNQkVSIG9yDQo+IEdSVUJfRVJSX09VVF9P
Rl9SQU5HRSBpcyBlbmNvdW50ZXJlZC4gVGhpcyBlbnN1cmVzIHRoYXQgdGhlIGVycm9yIGlzDQo+
IGhhbmRsZWQgYXMgZmFsc2UgcmV0dXJuIGFuZCBubyBncnViX2Vycm5vIGxlYWthZ2UuDQo+IA0K
PiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+DQo+IFJldmll
d2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+DQo+IFJl
dmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+DQoNClRoaXMg
cGF0Y2ggTEdUTSEgVGhhbmtzIQ0KDQpSZXZpZXdlZC1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJy
b3duQG9yYWNsZS5jb20+DQoNCkFsZWMgQnJvd24NCg0KPiAtLS0NCj4gIGdydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyB8IDYgKysrKysrDQo+ICAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25z
KCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jIGIvZ3J1
Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jDQo+IGluZGV4IDIxZDc2N2YwNS4uOGEzNDQ2MzM2IDEw
MDY0NA0KPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMNCj4gKysrIGIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2Jsc3VraS5jDQo+IEBAIC0xNTEwLDYgKzE1MTAsMTIgQEAgYmxzdWtpX2lz
X2RlZmF1bHRfZW50cnkgKGNvbnN0IGNoYXIgKmRlZl9lbnRyeSwgZ3J1Yl9ibHN1a2lfZW50cnlf
dCAqZW50cnksDQo+IGludA0KPiAgICAgIHJldHVybiB0cnVlOw0KPiANCj4gICAgZGVmX2lkeCA9
IGdydWJfc3RydG9sIChkZWZfZW50cnksICZkZWZfZW50cnlfZW5kLCAwKTsNCj4gKyAgaWYgKGdy
dWJfZXJybm8gPT0gR1JVQl9FUlJfQkFEX05VTUJFUiB8fCBncnViX2Vycm5vID09IEdSVUJfRVJS
X09VVF9PRl9SQU5HRSkNCj4gKyAgICB7DQo+ICsgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJf
Tk9ORTsNCj4gKyAgICAgIHJldHVybiBmYWxzZTsNCj4gKyAgICB9DQo+ICsNCj4gICAgaWYgKCpk
ZWZfZW50cnlfZW5kICE9ICdcMCcgfHwgZGVmX2lkeCA8IDAgfHwgZGVmX2lkeCA+IEdSVUJfSU5U
X01BWCkNCj4gICAgICByZXR1cm4gZmFsc2U7DQo+IA0KPiAtLQ0KPiAyLjUxLjENCj4gDQo+IA0K
PiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0KPiBHcnVi
LWRldmVsIG1haWxpbmcgbGlzdA0KPiBHcnViLWRldmVsQGdudS5vcmcNCj4gaHR0cHM6Ly91cmxk
ZWZlbnNlLmNvbS92My9fX2h0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItDQo+IGRldmVsX187ISFBQ1dWNU45TTJSVjk5aFEhSklHNTNaRFNLbllneWRFNWJDYlVXdk16
aWhwOE92Q09jWHdmSTNBbXRnWDdTMXpsQWFOQWw4WC0NCj4gUnp4Wk1wVVNVbW5LOG5acXF5REVl
bWhxYkdCaCQNCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
