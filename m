Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04B05CCF9EB
	for <grub-devel@archiver.kernel.org>; Mon, 27 Oct 2025 20:00:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDTN9-0007Er-2z; Mon, 27 Oct 2025 15:59:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1vDR0H-0001Wa-4V
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:27:33 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1vDR09-0005kG-NQ
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:27:31 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59RDYAnH013880;
 Mon, 27 Oct 2025 17:27:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=p9B26H04WzrwyADx4R
 EJFelf/bg7Lb7baNfneWJxt5I=; b=B7sZALXLHFUhc9PUGS+66u4OyOkc1PKrjv
 vLwR4qQjKfpvKbmhFNgvvsWapfie8buRb/WiQtpefikEBOHRweZTW4cPHfpVJ542
 KCzkLXtf81oXOQhfPZHJC9bJIm9RgaAn++MqEkmJesnTfc5c49hjWbXvc0kmF2Pa
 r33i9nKKp1uPBoojfnxvxc1k4kmvLZDkZrLDEALgZp5F1be58KZfHBqBVBB2PwYy
 AgxJsE32qd1CEf8vcBtZGpfKLm0LssFrmKwAh//Hf/qO4wU3H/gnJ2gnqtzLbPXW
 C7VUqPmeSasAXwKSafnNEG1DPvNlhiXl2p/cgqbbbBQ2GbZmVtmA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4a0q3s40wa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:27:15 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59RGktFU037502; Mon, 27 Oct 2025 17:27:14 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012054.outbound.protection.outlook.com
 [40.93.195.54])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4a0n073gta-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:27:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oVJ05J39n1hkqqg3zXIxbH8RDewWpqNl3iv53n+eOmFiOFFreiwXlvlpkzd0U0oC39OnJKMe4HI8cybxnHzmJzQdt0Wy/5lvHLg0cnwxvfrty6axoKh+S5CSp6sx7ewseeF9zETZSHPt0URJn/wId643FH3xetOPXzLm2HcprTNRXKfwuMKvg9+rizAlFUa4/kY99WuLxRVlkny37gI2KPWk5R1bU794DCr+NSsBWHwGEp/uWD0i60FhwK7OCcsd6nmOSdLI4MjzfGhnxV1DElDL3Gf3Nqcmuy4p6Wi1HMJnWkbhdVXG8W6D5zY/Y9ZrW3NARWCyH8LPCOUzWssFew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p9B26H04WzrwyADx4REJFelf/bg7Lb7baNfneWJxt5I=;
 b=nu03i3pwI0y7Ffr7oE1bfrmch4Lp+hqmi+kMspz37oY6sHWv87tzvDtdB/XM14LEZrQVd8ISoiEaknMsfWJdDRKHDNpgj9GU3WCJA1nqlhrv2SErWfjNhRhVfGV/8RqwXmK40QrTb7Q4Kly9Y04aFS2Z0kJeaxzwBBn7/7X6OeO1FIx/dy7Z7nFno3pI6NdmH9HfSPsVqp/OkRuXFYl8PwfXsCZXdeG5xrDmQplvdsra8Mqzbv33w4yTqS08vPUpWimWNV9rqjOWnWNxDKSxj4l2meusB/JBAwcTyctBx/+p19SSbTJ53wExWe7D5pGwNQAEr7WTt7ii4OaQRYlmLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p9B26H04WzrwyADx4REJFelf/bg7Lb7baNfneWJxt5I=;
 b=tpK0gY7hX59NVCZAzoJVzW2EUTtCqSE+EsJgMiu3dAelQ60n+7xGEeWte0nJwm+q8SGY7RzRoDWatWG+uJDIRbWdkFJvGoOIcwCgFFafy9vjEOPyupW+86lEHkmjLp4C8gCjU5SU3SudIqtXWRNQdz1M4ljusTEzgwiotjjx/B8=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 DS4PPF415C917DC.namprd10.prod.outlook.com (2603:10b6:f:fc00::d19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.17; Mon, 27 Oct
 2025 17:27:11 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%4]) with mapi id 15.20.9253.017; Mon, 27 Oct 2025
 17:27:11 +0000
To: Daniel Kiper <daniel.kiper@oracle.com>, "grub-devel@gnu.org"
 <grub-devel@gnu.org>
Subject: Re: [PATCH 0/2] Fix GRUB image generation on Windows platforms
Thread-Topic: [PATCH 0/2] Fix GRUB image generation on Windows platforms
Thread-Index: AQHcR2Pjsfy7r6014Ue/qWiyd9gwj7TWPuG3
Date: Mon, 27 Oct 2025 17:27:11 +0000
Message-ID: <DS0PR10MB72247BD2470913F45D72B89EE6FCA@DS0PR10MB7224.namprd10.prod.outlook.com>
References: <20251027170502.18214-1-daniel.kiper@oracle.com>
In-Reply-To: <20251027170502.18214-1-daniel.kiper@oracle.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_Enabled=True;
 MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
 MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_SetDate=2025-10-27T17:26:29.5755137Z;
 MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_Name=Confidential
 ; MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_ContentBits=3;
 MSIP_Label_a4de43ec-192a-49eb-8e54-baeb8c71bbbe_Method=Standard
x-ms-reactions: allow
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR10MB7224:EE_|DS4PPF415C917DC:EE_
x-ms-office365-filtering-correlation-id: 3b892b14-9aa8-4071-de78-08de157e0ffb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|10070799003|366016|376014|1800799024|38070700021|8096899003|7053199007;
x-microsoft-antispam-message-info: =?utf-8?B?WHF6VnIwYWRteEhEU3IxVmppSTNlRWNQUzhhVnUwTTV3clplRThtQ1hYdTRX?=
 =?utf-8?B?c21CTXI4djBFMVQ1a0dQSmtNVGp0ckFSV01sUUwxcGtBbnlaNDB0L3RESFl0?=
 =?utf-8?B?dkdvWDBzS3RMbWlEVkhpMEtzcEFMOTNZVGlYT3BMYXppZjNKak5hK1hLcFlj?=
 =?utf-8?B?ejQ5MUlEUFFXam1mb0tFY1BmT3hDZE5OZlVwTEtUK2ZRSXhmK3RwR1Rtb0ww?=
 =?utf-8?B?amlOOGhueXJWRktSUGtyZ2ZlOHM0NnFaSTVVeHBGS0xCTE0zYTl6SXpMTTVN?=
 =?utf-8?B?N3VrWGFYeDlYWnhkeTFVdnU1MUhTbDIzMFkxb3VncE5QMG9JdFl4SUFIcm1l?=
 =?utf-8?B?MmdLNmtONFllaDMrbi9IWmR2ZXRiRFE0a2NDQWVJOW1kdGFCbTJsSFRYN3Jr?=
 =?utf-8?B?djFaMXNSUUVVTWkxVWFDZE5EMmdLRFBOek9QVUFJK0dXV1RMV2xWZktzVndG?=
 =?utf-8?B?R1N3aWVOVkJHYXM5SEZPcnJYZlo3WlkvbEZReXRYbEgzRmpxakNHQW9VSUsv?=
 =?utf-8?B?WUlNVFE4WCs4ektZUHpqeHY0RS9rb0J0YTc3U0hycWhySWxaWGZkVTBJZEp6?=
 =?utf-8?B?RWNtSVE3UHEvSG9rbjBjNlBYdmRFL2Y0SzltQ2NGVmN3MnVSci9oRENWZHNP?=
 =?utf-8?B?dElGaWhxWWU3ejdnVmtwblpReDlCbzBUTTJmaEx2M205ZHdmTXVoTHI2Nit2?=
 =?utf-8?B?dWxFcWZUVnZPOHc3RHZZeTkydkZubHVZcVlqOEg4OFhQc2hjOUI0alF2WTY1?=
 =?utf-8?B?eFc1Q3kxZ1ZwK0NoU3R5d0UxNS9lemRsTi9UY3NUSkVLU2dBa2o0aVZhUmh3?=
 =?utf-8?B?MjRHQ0hDU3pyUlY5NHIxb3NNTmVlbGpRUkppazl3ZTVDb2VRd2lDeHlvT0tY?=
 =?utf-8?B?dmdBZVRNdWVFcDJHREo3OS8vL3k2WS9pdmxFTWlHc0hlSVRTY2tGQno4M1Ex?=
 =?utf-8?B?R2RuaVZkckdodDBFRWNSV3JjWHR3L250bVFDVStrenY3WHlEdDZKbmpuTkt6?=
 =?utf-8?B?ckUrc2JZNGtzYUxESlRtbnVrK2ZrbUFJWm5iVmtvMG9qSFp6SFAreHlYSW85?=
 =?utf-8?B?NEhOTXJCWWNmakNjc2dHQ2o5TlJzdWtiaUU5anFUQ0JoYTJuUE0zNHhCcXJP?=
 =?utf-8?B?TU9LTU5qNGNHL0NuUnVhL3ZQU3VleHFLckdrN1M5L0Uxc2lMNW43T3pFMEhy?=
 =?utf-8?B?aVZFdmdRWDNhR0p3dnJZeDIwUWlaUkNwUERwKzJtbzNBT04yZzBaSUE0MmJq?=
 =?utf-8?B?a3BsR0kvU1VXZ0p0VmgyNGhHMy9GUG9DSU9QRWlEbENVZ2YwM2xmVmg2ZnYr?=
 =?utf-8?B?WUl6THhtRm1XeGh1aitvdzQvU3JlUWJrakRYWXE4ZnNhYy9HZ0ZleUdVcUZi?=
 =?utf-8?B?YUM5eXJHeGZVd3hzU2hwalE0Q2NvaE1rZGVnYWJRMXRvbnRDSmovL2Nlb3FD?=
 =?utf-8?B?UTZaMXFmaXRpQWNYeWFTK1pKMzV4ZlAzaHdKcWNOVHpXSkk2Q2JzbXlYSGlG?=
 =?utf-8?B?S0NUREVxVXV6eWdENm02MzhZcnFmaWRGa2s0ZGF4TCt3OVdoY3hwQjJBVnJT?=
 =?utf-8?B?WWYxSkkrYWYvQTUxU2tMWlNyRHFYc0w0dEU1V05KeU1jRkIrRjFXcFM2UWwz?=
 =?utf-8?B?bDhicFZKSENSQ0lNM3JYa1hvRnQrVmZqUkZDci9JR0t6aDl1ZEZva1lTNW1H?=
 =?utf-8?B?MnUrSTJxRU5PMVpIOVRHakpSZWdJdmRJdzlZL0ZFanB3VXhtcVJjWnRqSFhq?=
 =?utf-8?B?SkpxNzJqQWowVEozR2YxdVZHZG5mbXlPVHBkcXRnWjNXVVp3NFJQbzNnWnRz?=
 =?utf-8?B?ZExOTWlJRGNFQ1JYOURObm5LeThka0h4WEVMcDRqQ2Fubk5aWUJDOVdxai9B?=
 =?utf-8?B?bkdXUzNVcWZ4MzhubEJYc1d0a1VudzV0MmxhRU1BamJ4Rmw5Zy9kZUQwQmJL?=
 =?utf-8?B?T0RsM3Zob0wyWFVLK0dEVkJMbVRHRGtzMXBVM3Qwa05ZSkJnUlVFM052TWNU?=
 =?utf-8?B?L2o5Zll0emx6K21pYVBDa3BqS2FzRGtsNDhBWHRTR1BCRFNnbzBBaWJJTmNu?=
 =?utf-8?Q?HB9YN2?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(366016)(376014)(1800799024)(38070700021)(8096899003)(7053199007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SDZsYjZvZHZiMy9yVkZINndoY3Vzb0dxdXhUOEYxL1BQWktyc2N0QzR0L2pS?=
 =?utf-8?B?SXB6Z3E4eVVHZjlKY1dDNC9jMjIrbjJBeVdhdTgyUTkxa01BWjd5d2kyOHdq?=
 =?utf-8?B?cFlvbmZlaDZHa292SkFLSFM4MmNHZTIramZuaVBiZG9HYXZPcWZNenBjSEYr?=
 =?utf-8?B?MFhUVnNGYkpzSTE1RlFHMnJBUzJZeEo3SU9SemZyZi9IZDdsOWpYNEdkU1lR?=
 =?utf-8?B?RWdlK2dTc0hUQU1ydGNjaTI4YU9vZXo1NG9aQVYwTitnSlRzYzRYdW82UzhX?=
 =?utf-8?B?TGNDUUM2VE13WWIvNU1HMldqQkI1SkVlVks3YmUyUitzazRjWE9HOHVtNCsy?=
 =?utf-8?B?WWRXZURZU3JCbVlINjZoMWFNM2xBdElYSUVlVDBRdGxJbGlRdFdzQjBUSS9O?=
 =?utf-8?B?ejBqcU5jUHlwTGROSDlpYzVwN3F3bDllaUlCSm5tVkFJWHRrMm1XVVZ1YUpL?=
 =?utf-8?B?dHlpRmxMUU0yOU9kdHdvMTRTRCtNRWlycFp5eW9jS2o1TGdlUzVvbWU1bWoz?=
 =?utf-8?B?M3JwY0wyMTBWbkRRdTFsRnVaSnFEUjNhTmNKWUt2VGhUWVBEMlRiT2RIT0c5?=
 =?utf-8?B?dElPUGVhNm9NbEl2bEI3VGhlazcyTmNKU3RqMzZxZk5sMmxnay8yZktJb2FC?=
 =?utf-8?B?ZmtSQ0xrZEN4NzJadjRjTDBvdG9HZWsrRzgyY0ZlYW1leDRYQ3BrbHRFdklS?=
 =?utf-8?B?SkV5eEJBRGV3M1d2MGhyUDhIOVBUU1NEZnZuSU1XTmVNUnl2dC9YeVh4Rzdz?=
 =?utf-8?B?UE41ZnlONzZnVThOdU55bWN2N21YaHI5RzJrRlhFM2Y4ckFSaGVXQVBIdzlH?=
 =?utf-8?B?SlBLbnFlMFNPeTczVFVIMEYzZ1F3eXFEckdwTzhqdGNKZWZ4SGRMMFBsYUNR?=
 =?utf-8?B?VHFsSGltTm9YWHlaYzEvZ3NFUC9IVEwweVVZdEl5MjgrMWNEZXBvVDJNNmJy?=
 =?utf-8?B?YTkzd2xNd3RyODFhWlUrQkMvUkRWSjVCdlpzSEdSbEhiaTB2Mkw3eHNEYlk2?=
 =?utf-8?B?dW9sK1R3VUNNM2pzVjg0c1oyb2Zlbm5XYkYwSW0wOGxqc1Q4cjVuNVI3NStB?=
 =?utf-8?B?MEdxazlPQXh2UnZIMnF5WVJPYjFVRHA0SG91TFFoaWU1d3V3YUZUQzdJZDdN?=
 =?utf-8?B?cTFFWFNnR1dHS2ZPV1lJclRMUlI2WGxuZnJ3elJ4RWx6Tm8wSGMvV2hvM29N?=
 =?utf-8?B?U3o2aS9xSFlnVnEreklBblpmdkdhWnBYVzF0OVJwMFBNZjA2NGNlL0dUVCtP?=
 =?utf-8?B?Ny9kMmtoaVNTUTF4V3NuNWpKSkVIRGJtQS84VWNZU2JYUG5jdU44QnVQYTNy?=
 =?utf-8?B?dGR6bW5zaGpqNU5CTzBHK3hyWG82OU9ETUVVRTEwMys1SWo3M2lzYjVjaTJZ?=
 =?utf-8?B?VEY3aDY2M3RPb2N5RU8wWHpJVjUxT2lndGR2U1Y2a0tyaDBJSk5GUDUrMzVS?=
 =?utf-8?B?T2o5YzBZanJPcTFEM1FVMUlXNHRrUWdLTnZxQ3FkdGdrdVFnWWZpazZxZnA1?=
 =?utf-8?B?eUdQV0d5aEw2b2xyaERvRllEajluN1RtMkNrUlk4MUM2Sk1lTWc0SGhha3pO?=
 =?utf-8?B?QkFsZnRlZnFCRVVmSS82bHRuYTdyLzk2SDRiV1NxUUlEd0x4aVhuUnBlTGp1?=
 =?utf-8?B?K29XaXQyb2dvclhOcEo4clJQQUc1aGFyR3JtL3hFUFhxeUZ3d1RLNHVWS1g2?=
 =?utf-8?B?Mk5aVlNWcEZleWJRT0I3UGl2Q0lCMnVsZ3p0RDkvcjBNWjN0M0dTdnVJWkZL?=
 =?utf-8?B?OUp4Zmtpbng5Uy9JVDJsdWN4N0xmS2tBRDFubzZ3emJWZUhZOGVKemM4UFhL?=
 =?utf-8?B?VG53UHp2LzdRZW1iK3N3dUozZU9tMjFzSEpFdWg0N0xVL2JXUnpHR2twdCsr?=
 =?utf-8?B?ZDFwdE1zWFpQcGJVUm9QZzdRVXdvUU1kTnNLY1p6U3V6MzVCRzdIb05iU2c4?=
 =?utf-8?B?bnVVNmJHMy9iUmJmWGtZa0hMS3U4V3Z2ZGpYRkduY01RUGJiOGh0S0pqV3Ji?=
 =?utf-8?B?Vmt4MkQ1eTRzRDdvQnpZS3crczZzdEdXTnJNYU53VVorK2Q3QVQ4REVySis0?=
 =?utf-8?B?Sk5Sc2xvcjcweTAvZjBvSGxSMXVVWDJWU0VBZHpiRTZrdnM4VmN6MXJZWWtn?=
 =?utf-8?B?YS9BQktjdGlSRDl6RmdUZmhMNitCYm1ndzNuVWlrd3dEWjQ5QmJQWHhJVUZS?=
 =?utf-8?B?ampVK2VCOGJRV0cwQjNRR1NCMG1MM29zYjN2UlRKUmpnSVJQeUJLU3FjT2Jo?=
 =?utf-8?Q?Ums6CJNDFhc6wlYu2QFDTWW2al47jtlFU/0gWfRcdI=3D?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Wtx01I0rsdmSOsYFJV4I2mwpmr8GT5mOy+rYPBwQww2CW3UrOwp/l555xInBn/4jxNhVVssICbm4WdkTVKPWKPBpV7PQzEY5J6L7QvwpnVDOnmZAbsG34phqp5FZqGxHwENQJMN2N1eqzmKasIFNi6JRoaizakN00AodEd82fie80uvmOkCPLUthQOu12HtrlN9MvPc1Rj7I/XyBRllTW5v7vhDxW9Lh9uGs3CMACdtzeFuI6Z7epP7udupVGnrng3dgn8Ni6bmN0spnYnUQ+NQAvgxAD5edr7qmXK7u/U/g1H80HQjONqo/SYjJQ9++4xnLhH/D8KCyqQ6UJjU3Fj5+ygu0DwfjZQURCFCLLk9HX5PxKLKVzg8zoJA4ANQtLf4LF4DVF3/KR167oKLFPswB17besRHGCNeOLOFMHULsjeHd9Ma5DWRjH3SoY87ufzDUIiv2vrrrqaqd8OJ82FeXmhjDVdrFaM7PRD5zZ+VnYrWPlPtTlD9zOp8A3USInBLyiHDTsZdhw35uK2bGF8jhM2bsOKzO5tiMXqu+gz9VkdU/a+FgNoJWjs90fN0Lhh0UKW/S/bvzEZHoNXXL0EL3l/qvWX3lgjqWRCdQ6rs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b892b14-9aa8-4071-de78-08de157e0ffb
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Oct 2025 17:27:11.1032 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TXIIgUmcprpZyMz7muLDQrE640twTrUEvapEOitxHa6tfIMJZZL60m/f+0Jnwz/uuKA/tFwfEpyIWVnhyP+dCn8rxhrrfxXg8VMerZOItnI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF415C917DC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-27_07,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 malwarescore=0 adultscore=0 mlxscore=0 mlxlogscore=999 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510270161
X-Proofpoint-ORIG-GUID: rZw6uKVbNWKOipW1jw-LNqJ6BMy4TN-R
X-Proofpoint-GUID: rZw6uKVbNWKOipW1jw-LNqJ6BMy4TN-R
X-Authority-Analysis: v=2.4 cv=Q57fIo2a c=1 sm=1 tr=0 ts=68ffab73 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8
 a=hVKBISTdynifyzR6bz8A:9 a=QEXdDO2ut3YA:10 a=DvvppbbmwJisxQ2SAG0A:9
 a=tB77HSFCvnSCKjCz:21 a=_W_S_7VecoQA:10 a=HhbK4dLum7pmb74im6QT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI1MDAzMSBTYWx0ZWRfX6W6U+CijnC5t
 mMxRWBAErILd5wHlRU2DqknRHwnk+ZKB3LIJCnd83H3VbCpK4gBrikuC0lPohcb0x4Sj8VjdyHO
 WN/pacS7XADYQpBZdPUKmJyWTz2Uc1ol5VtHJTnoKy2zRqMA5m6MBb9gzYE0YshZZDItS+UTPS0
 8Kh839AB1/MGUuYoIsJa2Aw/bgm2DlQ7JDUYmGbit9Q59HIoOSoOgODgSXQcPha9GU9OLu7w6u3
 3ZejAZIfkuSxM276HMJ65ChZDbX8sGtqMnW464PERUEGn+RRNGNgQT6vHSi1JBgrv2KGD4Wt0Tn
 2NFZfkfpk/BzqOQoRbHqut/8DhdGr9DjNWDY14J+1Il4GT5Y4yQmp0kvBSFkaIS0J2g43bIoA0W
 f8Z9w7trKSYwP6yOhNXEgQfbK3wh+Q==
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 27 Oct 2025 15:59:01 -0400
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Philipson <ross.philipson@oracle.com>,
 Alec Brown <alec.r.brown@oracle.com>, "phcoder@gmail.com" <phcoder@gmail.com>
Content-Type: multipart/mixed; boundary="===============7515251409631223951=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7515251409631223951==
Content-Language: en-US
Content-Type: multipart/alternative;
	boundary="_000_DS0PR10MB72247BD2470913F45D72B89EE6FCADS0PR10MB7224namp_"

--_000_DS0PR10MB72247BD2470913F45D72B89EE6FCADS0PR10MB7224namp_
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64

TEdUTSwgZm9yIHRoZSBzZXQ6DQpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhp
bGlwc29uQG9yYWNsZS5jb20+DQoNCg0KDQpDb25maWRlbnRpYWwg4oCTIE9yYWNsZSBJbnRlcm5h
bA0KDQpGcm9tOiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPg0KRGF0ZTog
TW9uZGF5LCBPY3RvYmVyIDI3LCAyMDI1IGF0IDEwOjA14oCvQU0NClRvOiBncnViLWRldmVsQGdu
dS5vcmcgPGdydWItZGV2ZWxAZ251Lm9yZz4NCkNjOiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25A
b3JhY2xlLmNvbT4sIHBoY29kZXJAZ21haWwuY29tIDxwaGNvZGVyQGdtYWlsLmNvbT4sIFJvc3Mg
UGhpbGlwc29uIDxyb3NzLnBoaWxpcHNvbkBvcmFjbGUuY29tPg0KU3ViamVjdDogW1BBVENIIDAv
Ml0gRml4IEdSVUIgaW1hZ2UgZ2VuZXJhdGlvbiBvbiBXaW5kb3dzIHBsYXRmb3Jtcw0KDQpIZXks
DQoNCkFzIGluIHN1YmplY3QuLi4NCg0KRGFuaWVsDQoNCkRhbmllbCBLaXBlciAoMik6DQogICAg
ICB3aW5kb3dzOiBGaXggcmVsb2NhdGlvbiBzZWN0aW9ucyBnZW5lcmF0aW9uIGR1cmluZyBtb2R1
bGUgY29udmVyc2lvbiBmcm9tIFBFIHRvIEVMRg0KICAgICAgd2luZG93czogRml4IHN5bWJvbCB0
YWJsZSBnZW5lcmF0aW9uIGR1cmluZyBtb2R1bGUgY29udmVyc2lvbiBmcm9tIFBFIHRvIEVMRg0K
DQogdXRpbC9ncnViLXBlMmVsZi5jIHwgOSArKysrKysrLS0NCiAxIGZpbGUgY2hhbmdlZCwgNyBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KDQo=

--_000_DS0PR10MB72247BD2470913F45D72B89EE6FCADS0PR10MB7224namp_
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: base64

PGh0bWw+DQo8aGVhZD4NCjxtZXRhIGh0dHAtZXF1aXY9IkNvbnRlbnQtVHlwZSIgY29udGVudD0i
dGV4dC9odG1sOyBjaGFyc2V0PXV0Zi04Ij4NCjwvaGVhZD4NCjxib2R5Pg0KPGRpdiBkaXI9Imx0
ciIgc3R5bGU9ImZvbnQtZmFtaWx5OiBBcHRvcywgQXJpYWwsIEhlbHZldGljYSwgc2Fucy1zZXJp
ZjsgZm9udC1zaXplOiAxMnB0OyBjb2xvcjogcmdiKDAsIDAsIDApOyI+DQpMR1RNLCBmb3IgdGhl
IHNldDo8L2Rpdj4NCjxkaXYgZGlyPSJsdHIiIHN0eWxlPSJmb250LWZhbWlseTogQXB0b3MsIEFy
aWFsLCBIZWx2ZXRpY2EsIHNhbnMtc2VyaWY7IGZvbnQtc2l6ZTogMTJwdDsgY29sb3I6IHJnYigw
LCAwLCAwKTsiPg0KUmV2aWV3ZWQtYnk6IFJvc3MgUGhpbGlwc29uICZsdDtyb3NzLnBoaWxpcHNv
bkBvcmFjbGUuY29tJmd0OzwvZGl2Pg0KPGRpdiBkaXI9Imx0ciIgc3R5bGU9ImZvbnQtZmFtaWx5
OiBBcHRvcywgQXJpYWwsIEhlbHZldGljYSwgc2Fucy1zZXJpZjsgZm9udC1zaXplOiAxMnB0OyBj
b2xvcjogcmdiKDAsIDAsIDApOyI+DQo8YnI+DQo8L2Rpdj4NCjxkaXYgaWQ9Im1haWwtZWRpdG9y
LXJlZmVyZW5jZS1tZXNzYWdlLWNvbnRhaW5lciI+DQo8ZGl2IGNsYXNzPSJtcy1vdXRsb29rLW1v
YmlsZS1yZWZlcmVuY2UtbWVzc2FnZSBza2lwUHJvb2ZpbmciPg0KPG1ldGEgbmFtZT0iR2VuZXJh
dG9yIiBjb250ZW50PSJNaWNyb3NvZnQgRXhjaGFuZ2UgU2VydmVyIj4NCjwvZGl2Pg0KPGRpdiBj
bGFzcz0ibXMtb3V0bG9vay1tb2JpbGUtcmVmZXJlbmNlLW1lc3NhZ2Ugc2tpcFByb29maW5nIiBz
dHlsZT0idGV4dC1hbGlnbjogbGVmdDsgcGFkZGluZzogM3B0IDBpbiAwaW47IGJvcmRlci13aWR0
aDogMXB0IG1lZGl1bSBtZWRpdW07IGJvcmRlci1zdHlsZTogc29saWQgbm9uZSBub25lOyBib3Jk
ZXItY29sb3I6IHJnYigxODEsIDE5NiwgMjIzKSBjdXJyZW50Y29sb3IgY3VycmVudGNvbG9yOyBm
b250LWZhbWlseTogQXB0b3M7IGZvbnQtc2l6ZTogMTJwdDsgY29sb3I6IGJsYWNrOyI+DQo8Yj48
YnI+DQo8cCBzdHlsZT0iZm9udC1mYW1pbHk6Q2FsaWJyaTtmb250LXNpemU6MTBwdDtjb2xvcjoj
MDAwMDAwO21hcmdpbjo1cHQ7Zm9udC1zdHlsZTpub3JtYWw7Zm9udC13ZWlnaHQ6bm9ybWFsO3Rl
eHQtZGVjb3JhdGlvbjpub25lOyIgYWxpZ249IkxlZnQiPg0KQ29uZmlkZW50aWFsIOKAkyBPcmFj
bGUgSW50ZXJuYWw8YnI+DQo8L3A+DQpGcm9tOiA8L2I+RGFuaWVsIEtpcGVyICZsdDtkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbSZndDs8YnI+DQo8Yj5EYXRlOiA8L2I+TW9uZGF5LCBPY3RvYmVyIDI3
LCAyMDI1IGF0IDEwOjA14oCvQU08YnI+DQo8Yj5UbzogPC9iPmdydWItZGV2ZWxAZ251Lm9yZyAm
bHQ7Z3J1Yi1kZXZlbEBnbnUub3JnJmd0Ozxicj4NCjxiPkNjOiA8L2I+QWxlYyBCcm93biAmbHQ7
YWxlYy5yLmJyb3duQG9yYWNsZS5jb20mZ3Q7LCBwaGNvZGVyQGdtYWlsLmNvbSAmbHQ7cGhjb2Rl
ckBnbWFpbC5jb20mZ3Q7LCBSb3NzIFBoaWxpcHNvbiAmbHQ7cm9zcy5waGlsaXBzb25Ab3JhY2xl
LmNvbSZndDs8YnI+DQo8Yj5TdWJqZWN0OiA8L2I+W1BBVENIIDAvMl0gRml4IEdSVUIgaW1hZ2Ug
Z2VuZXJhdGlvbiBvbiBXaW5kb3dzIHBsYXRmb3Jtczxicj4NCjxicj4NCjwvZGl2Pg0KPGRpdiBj
bGFzcz0iUGxhaW5UZXh0IiBzdHlsZT0iZm9udC1zaXplOiAxMXB0OyI+SGV5LDxicj4NCjxicj4N
CkFzIGluIHN1YmplY3QuLi48YnI+DQo8YnI+DQpEYW5pZWw8YnI+DQo8YnI+DQpEYW5pZWwgS2lw
ZXIgKDIpOjxicj4NCiZuYnNwOyZuYnNwOyZuYnNwOyZuYnNwOyZuYnNwOyB3aW5kb3dzOiBGaXgg
cmVsb2NhdGlvbiBzZWN0aW9ucyBnZW5lcmF0aW9uIGR1cmluZyBtb2R1bGUgY29udmVyc2lvbiBm
cm9tIFBFIHRvIEVMRjxicj4NCiZuYnNwOyZuYnNwOyZuYnNwOyZuYnNwOyZuYnNwOyB3aW5kb3dz
OiBGaXggc3ltYm9sIHRhYmxlIGdlbmVyYXRpb24gZHVyaW5nIG1vZHVsZSBjb252ZXJzaW9uIGZy
b20gUEUgdG8gRUxGPGJyPg0KPGJyPg0KJm5ic3A7dXRpbC9ncnViLXBlMmVsZi5jIHwgOSArKysr
KysrLS08YnI+DQombmJzcDsxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCAyIGRlbGV0
aW9ucygtKTxicj4NCjxicj4NCjwvZGl2Pg0KPC9kaXY+DQo8L2JvZHk+DQo8L2h0bWw+DQo=

--_000_DS0PR10MB72247BD2470913F45D72B89EE6FCADS0PR10MB7224namp_--


--===============7515251409631223951==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7515251409631223951==--

