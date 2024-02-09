Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04134C4828F
	for <grub-devel@archiver.kernel.org>; Fri,  9 Feb 2024 13:58:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rYRNz-0003Cs-Et; Fri, 09 Feb 2024 08:57:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oobitots@cisco.com>)
 id 1rYOQp-0006Aa-NY
 for grub-devel@gnu.org; Fri, 09 Feb 2024 05:48:31 -0500
Received: from rcdn-iport-3.cisco.com ([173.37.86.74])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oobitots@cisco.com>)
 id 1rYOQn-0006aP-Nu
 for grub-devel@gnu.org; Fri, 09 Feb 2024 05:48:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cisco.com; i=@cisco.com; l=6539; q=dns/txt; s=iport;
 t=1707475709; x=1708685309;
 h=from:to:subject:date:message-id:mime-version;
 bh=amtvK8u6SVkOi51tqPR3MPZOME52UFLGwWsmRrBNeqo=;
 b=de0m5FY1eLh/olCi/jOKZIA2CmJcFGFzLaf+OmmS9TdoJmvNV/FmpkbJ
 2zoG+zeZ6kdZwPw6ZFQPUhPzPZmwhUAAHhyH78QKPfp2/L/TGKM9VRasP
 AlAklbQMFisq5kg2iXvou5SwIE2FQYsD2Jy7ADWrmNwwAcaG7NRvONmE2 s=;
X-CSE-ConnectionGUID: o6n6bw/nSFy5RoRzcsHWUQ==
X-CSE-MsgGUID: RI/AzFwNSCqyQFQIkMUnMQ==
X-IPAS-Result: =?us-ascii?q?A0A1AQAUAsZlmJxdJa1agQklgSqBNjFSeoEZSIgeA4Uth?=
 =?us-ascii?q?kmZWoZRgSUDVg8BAQENAQFEBAEBhQYCh1YCJjQJDgECAgIBAQEBAwIDAQEBA?=
 =?us-ascii?q?QEBAQEGAQEFAQEBAgEHBRQBAQEBAQEBAR4ZBQ4QJ4VsAQyGaC4BATgRAX8nB?=
 =?us-ascii?q?Bsagl6CGA07AwGoWgGBQAKKKHiBNIEBggoBAQYEBbJ1CYFIiCYBgVGEG4Q9J?=
 =?us-ascii?q?xuCDYFXeYUOAoFihBKCL4IYgzyYBoFNIwN9CGsbEB43ERATDQMIbh0CMToDB?=
 =?us-ascii?q?QMEMgoSDAsfBRNCA0MGSQsDAhoFAwMEgTAFDRoCECwmAwMSSQIQFAM4AwMGA?=
 =?us-ascii?q?woxMFVBDFADZB8yCTwPDBoCGxsNJyMCLEADERACFgMdFgQyEQkLJgMqBjYCE?=
 =?us-ascii?q?gwGBgZdIxYJBCUDCAQDVAMhdBEDBAoDFAcLB3iDRwQTRxCBNIlMA0QdQAMLb?=
 =?us-ascii?q?T01FBsFBIE2BZtihEKVfo8RgXuCHJ8xCiiDaQWhUReqIJhXIKguAgQCBAUCD?=
 =?us-ascii?q?gEBBoFjOi2BLnAVgyJSGQ+OOYNhj3l4OwIHCwEBAwmKZwEB?=
IronPort-PHdr: A9a23:wTGf4BZ9pndUdkcDug2id3D/LTDlhN3EVzX9orIuj7ZIN6O78IunZ
 wrU5O5mixnCWoCIo/5Hiu+Dq6n7QiRA+peOtnkebYZBHwEIk8QYngEsQYaFBET3IeSsbnkSF
 8VZX1gj9Ha+YgBOAMirX1TJuTWp6CIKXBD2NA57POPwT4nVhcWr0Pyp05bSeA5PwjG6ZOA6I
 BC/tw6ErsANmsMiMvMrxxnEqWcAd+VNkGVvI1/S1xqp7car95kl+CNV088=
IronPort-Data: A9a23:Pnwv2q4XAzX6YHtaWF+IvgxRtEDHchMFZxGqfqrLsTDasY5as4F+v
 mUeDW6HPvmDa2Twfdl3Pd60oEpS7cKAytZnHgc4qi1nZn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyKa/lH1dOG58RGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wq/qUzBHf/g2QoajhMuvrawP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoZWk
 M6akdlVVkuAl/scIovNfoTTKyXmcZaOVeS6sUe6boD56vR0SoPe5Y5gXBYUQR8/ZzxkBLmdw
 v0V3XC7YV9B0qEhBI3xXjEAexySM5Gq95fAf37hu9PUyXboYibWxM98B1oWArAhr7Mf7WFmr
 ZT0KRgXZRyFwumx2r/+F69nh98oK4/gO4Z3VnNIlG6CS615B8GYBfyXu7e03x9o7ixKNfHZb
 csFbiZ0RB/BeBZIfFwQDfrSmc/x1ialImUJ+Ar9Sawf2UmU5R5fz57WG8PEQ/KzZMZwo0C9n
 zeTl4j+KkpHbIPEk2XtHmiXruDVgCm+VI8MGbmQ+fh3xlqJyQQu5AY+T1C3p7yyjVSzHo8ZI
 E0P8S1opq83nKC2cjXjdxrmpiCOoVkaYPRBTtc90hOG0Yrr3j/MUwDoUQV9QNAhscY3Qxkj2
 VmIg87lCFRTXFu9FC31GlC88GPaBMQFEVLucxPoWufs3jUOiJs4ghSKRdF5HevoyNb0Ajr3h
 TuNqUDSZon/b+ZVi81XHnie31pAQ6QlqCZuuG07uUr+vmtEiHaNPdDA1LQixa8owHylZleAp
 mMYvMOV8foDC5qA/ATUH71SR+H1t6vcYW2C6bKKI3XH32n8k5JEVd0BiAyS2G83Wir5UWawP
 x+N4185CGF7YiXzBUOIX25BI593lfe7T4uNugH8ZdtVaZ85bx6c4CxrfgaR2Wur+HXAYolhU
 ap3hf2EVC5AYYw+lWLeb75EjdcDmHtkrUuNHs+T8vhS+efEDJJjYe1bYALmgyFQxP7snTg5B
 P4Fb5DTkkQECLSgCsQVmKZKRW03wbEALcmeg+Rcd/WIJUxtH2RJNhMb6elJl1BN90iNqtr1w
 w==
IronPort-HdrOrdr: A9a23:TvYKQaskbY/MHLbuAmvhXJK67skCJYAji2hC6mlwRA09TyXGrb
 HMoB1L73/JYWgqOU3IwerwRJVoIUmxyXcH2/hvAV7CZniqhILMFvAB0WKM+UybJ8STzJ876U
 4CSdkzNDSTNykGsS+S2mDReLhQpajizEnCv5am854Zd3AQV0gW1XYANu/0KDwReCB2QbACON
 634M1BqzC8eXIRQPiaKxA+NdTrlpngrr6jRQQJKSIGxWC14A9A7oSULzGomjMlFx9fy7Yr9m
 bI1ybj4L+4jv29whjAk0fO8pV/grLau5V+Lf3JrvJQBiTniw6uaogkcaaFpioJrOam70tvuM
 XQoi0nI9945xrqDyCISFrWqkndOQQVmj3fIGyj8D7eSAvCNXYH4v969MFkm93img0dVZ9Hoe
 R2NimixuRq5Fv77VXADp7zJl5Xfo7emwt7rQbV5EYvCLf3ZNJq3Pwi1VIQH5EaEC3g7oc7VO
 FoEcHH/f5TNUiXdnbDowBUsZSRt1kIb2G7q3I5y4Wo+ikTmGo8w1oTxcQZkHtF/JUhS4Nc7+
 CBNqhzjrlBQsIfcKo4XY46MIGKI32IRQiJPHOZIFzhGq1CM3XRq4Tv6LFw4O2xYpQHwJY7hZ
 yEWlJFsmw5fV7oFKS1rdZ22wGIRH/4USXmy8lY6ZQ8srrgRKDzOSnGU1wqm9vImYRpPiQaYY
 fGBHt7OY6XEYK1I/c74+TXYeghFUUj
X-Talos-CUID: 9a23:YsP2tWzlwVXhEmc/xX8DBgUTRMZ7eGKaykz+MhKCDlx7Q6a1dmKprfY=
X-Talos-MUID: 9a23:qB4NygjxDKVBt4RwvslxpsMpDuYvyraAF2Y2uowXgue9FC9VBjG4tWHi
X-IronPort-Anti-Spam-Filtered: true
Received: from rcdn-core-5.cisco.com ([173.37.93.156])
 by rcdn-iport-3.cisco.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Feb 2024 10:48:26 +0000
Received: from alln-opgw-3.cisco.com (alln-opgw-3.cisco.com [173.37.147.251])
 by rcdn-core-5.cisco.com (8.15.2/8.15.2) with ESMTPS id
 419AmQl4020732
 (version=TLSv1.2 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 9 Feb 2024 10:48:26 GMT
X-CSE-ConnectionGUID: t4XA134BSpGN85liYNGv1g==
X-CSE-MsgGUID: F83M2oiAQEudGOcvmy5fsw==
Authentication-Results: alln-opgw-3.cisco.com;
 dkim=pass (signature verified) header.i=@cisco.com;
 spf=Pass smtp.mailfrom=oobitots@cisco.com;
 dmarc=pass (p=reject dis=none) d=cisco.com
X-IronPort-AV: E=Sophos;i="6.05,256,1701129600"; d="scan'208,217";a="1446585"
Received: from mail-bn1nam02lp2040.outbound.protection.outlook.com (HELO
 NAM02-BN1-obe.outbound.protection.outlook.com) ([104.47.51.40])
 by alln-opgw-3.cisco.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Feb 2024 10:48:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Gz6aQX1dh7YQ0NccoJcUeIazxHB0I18Or5h7nTBP/aoff/kfP5n7XQdTV4vG+5uj381qKvGiixiq+A5WPs6341p71QZKOVnb5VQP9nPqu2z6IxOVUvK6DuhQ4lTqzSiMIjX0E9a1zgUzS2bci7lj+PI7Nk3aMJAxUCvggANNW+OsoWvPcHU9RhyE4aeEMs/1nFFg8b1bYFwzNRd6nLk8CCSX3ByNvYrRpHrssCikN0Jd2VYzEcDFDp4RHzqo87Ona6cXx1LPHL3kVsmsOqGKrrr8YI9a3mo3YhrrYN7BA64os8gNTLtRQTGEsnP9wsIlOobWtpxSwqsJEC2V8v8o4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=amtvK8u6SVkOi51tqPR3MPZOME52UFLGwWsmRrBNeqo=;
 b=jPyo+bo0/44NJ+hLE6Um/BV1H6xbOsNxyHc4n8FS9vEDedYIedd5F+mpz9T7R14qEfbaWv99pvXrkaBOIWg9pd1MCuR6bfsHaSVmi8xTMnwmrOcnWbjx9a8YCkVwfYuqbj80ETO3PqY1CfodLinHsPTS6YJKqP1a5MEbBHCEwQ7KeyhswB6YCKsZtJ1RkLt12xVTqgEDi0bF8wxFlAbi2XbzbxI4EJKT5MhN9EN7TWKlGV3jRIDVCzC8K6Ly3MtIoIjL1H48mK1ynY0CEtg1qWdq+3GeBkjlBgJqzVczHgLQsvZi5PIOaUVOBgkEU1dPS/gbRzxnhcl8pSUZYR0mzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cisco.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=amtvK8u6SVkOi51tqPR3MPZOME52UFLGwWsmRrBNeqo=;
 b=DIeHHcm5/jpm7iH1AAsRM4uSBkOdZHqGXK1BSFvBsDQYO0ctmbMG2lFShcYNvn9z4y8k+CklNcmd31X9eKAeM0AYsvVzJ3VuT4Mo6OX6Bky0/2W/+XDeiXz/ZbVWQ42q5JTsS3vjB93/0EFSvSXfCgASjE+Z4MwQ0LPWW1N5Dms=
Received: from PH0PR11MB4902.namprd11.prod.outlook.com (2603:10b6:510:37::5)
 by MN2PR11MB4728.namprd11.prod.outlook.com (2603:10b6:208:261::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7270.24; Fri, 9 Feb
 2024 10:48:24 +0000
Received: from PH0PR11MB4902.namprd11.prod.outlook.com
 ([fe80::3135:af00:eec6:da6f]) by PH0PR11MB4902.namprd11.prod.outlook.com
 ([fe80::3135:af00:eec6:da6f%4]) with mapi id 15.20.7270.024; Fri, 9 Feb 2024
 10:48:24 +0000
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Failed to build with "-mretpoline"
Thread-Topic: Failed to build with "-mretpoline"
Thread-Index: AQHaW0TRYNNtJZIB3kKcfuRsa0ULdw==
Date: Fri, 9 Feb 2024 10:48:24 +0000
Message-ID: <PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2@PH0PR11MB4902.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB4902:EE_|MN2PR11MB4728:EE_
x-ms-office365-filtering-correlation-id: 99c69f87-dc65-44d2-caf9-08dc295ca3fe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: nyKDNIiNOk77UUDcmbZVqkH9kmv9oh0rJLp6Nfow7NF4fx4GaG1lBHjr/NnxBz/sp1XtfRhFpwGF/G2zkBPD9uCosn/fr/SoZc8TdSDaDj5Y/gHHQDmS2bABCVnMg3+UQKC4DtGc+2K+yagl1KbiTPbducuvqAlhRgDFY1nKvuzEj82Suwf76N13DPe/hMT78KwzBkPSsg4GnXIJ8la6fCTX9sVYT9sneibNhT/TFiA/ywHnNfQ4KmzbW+JNcHfz9vMlkhrZiySeUCV1qGyOVEzNA+hv/vDiV1Ih7jjazv17wdZR/dSuet64uo9V6eXQyY/ZqzwbxCRCrzSG6DPMHxXcWwvLCvchMAy8JzuN0R07hgyqAw0Q35vgkKTLVay6Mn3wH2W62DlgdQSVrh2Z3jda0Z+GPOiNGOrLHso0WlWbKy7SLPvB5NcieuDSPO2POLzHwmR6rGwwdOvzmWbLUEW9xCoDafb26um+/65n78Lf4zyiPUPiujkQZ5itJazX0POwpve4kWizmxE4LZC3yRoQgPfoFInuPF3xqGcjEdw463gmKuTHJYB0fiQwuN5q7iNDyQkWV1H8ZdkbCq2rsWwNmpAZY7qHMwe7kyOhYEC4YkH9G6fiChx5ga0nkgtU
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB4902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(376002)(366004)(136003)(396003)(39860400002)(230922051799003)(1800799012)(451199024)(186009)(64100799003)(33656002)(4744005)(122000001)(5660300002)(26005)(2906002)(38100700002)(66446008)(86362001)(9686003)(71200400001)(66556008)(7696005)(6506007)(38070700009)(66946007)(91956017)(66476007)(64756008)(316002)(52536014)(76116006)(8676002)(8936002)(6916009)(478600001)(55016003)(19627405001)(41300700001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?aQ/Z+7JBo1OT05xy5AYo48EptWNYz/JANIh0/isDvepJAZwondlA87bubG?=
 =?iso-8859-1?Q?vetixNTfWYyRXizXiJobDt1fPIKNOrBrfCo+B42j6tDisdLYYU58MgWixw?=
 =?iso-8859-1?Q?/FcuatHOdhmlYZIbxvvmdVyLpYYhf9B3IxTXX7sXt0+xgSFzmEi08AFUc5?=
 =?iso-8859-1?Q?n2WIl4EjGUVRV6/UlIfenKW/3S9Jg1SPtfLZ3v4yOKU28s0fviTnDv4BkC?=
 =?iso-8859-1?Q?yblKD7rB88J9/40Zj4N+tJ9QBpfrd60MK2gA5U3dEVYcgom5ej7hiDLxvA?=
 =?iso-8859-1?Q?7iOY88p9TfJgnj3BTjYlzci+HSPVeJSQqSMyXnbfVc14jOTgcDjr1afa7Y?=
 =?iso-8859-1?Q?hRnKxzv8DH407/j48LXM0jOsxuUQjtrKK1M6mDf4Q0oh8+edaSdhjSI9M2?=
 =?iso-8859-1?Q?h7TQa7kbRGvwGx+90huxjoYcgnf5gdD4tPtQ9a7gjZvqX0rcYAtQD0Adms?=
 =?iso-8859-1?Q?CBptGfG96AHhfNxj0i7HE/tuvoQ4ga0v98NXu8YwK1OgE4n3ecAi3O0Ovf?=
 =?iso-8859-1?Q?X6dH/4bzBjwSz/T2r5oRTp8ZqoQ3XC0/1G3NncneJOZCvFnDvc3L9xeFud?=
 =?iso-8859-1?Q?ipD0yB+sfA7k9IOQWD7DJg2EdeP8qxTHOzMjTQ7Kw9FpV2+XaAPDnil5QL?=
 =?iso-8859-1?Q?NnAmDIgKl+RDjAGeAZ8Ipa5+OHp7K0NWoYBiAtwLeYt5U6pVSjKnpczNow?=
 =?iso-8859-1?Q?ctttTCbFshJzlu4cVNZmncePW9H0zj1i2/8ntSYixgfeK0ejmLZILIjFYT?=
 =?iso-8859-1?Q?VT4d6uziM+8VYrKkX9Eu/NysNgxTgZel7hUued2W2X0hIF3kZ0ij+iybn/?=
 =?iso-8859-1?Q?lm/lhu+c8I68v7K6uODQnE2nlZosoY1qkotnYCBLHwPVRwLwYNlYyu6ECo?=
 =?iso-8859-1?Q?FP2p9U/R719j2DYPg5IsZ422/UBiQSqV+vJWY2puEPYNa5qR8jqKlEHBEU?=
 =?iso-8859-1?Q?vzuaHGwRFvxOrtayEOG+6rEQETybch8oOePDcltXfeh2NnmUSQU0Rim4RZ?=
 =?iso-8859-1?Q?eaclNvxdMGW4QOHx3sLYBwUuBfPv6jRNGrIxsEvUgC9a4ugyoMjyfBVoR8?=
 =?iso-8859-1?Q?PPE9rtNzK6AsuCe+g3rCUr6jxUYshlcIcXMV2FGfzaXBmwcy3fGsV6rwIm?=
 =?iso-8859-1?Q?a/ULre2x+6C+LU4is24C302OEOjcm5XSZLg+VTOHYQAglg7N9qY2WbfE7Q?=
 =?iso-8859-1?Q?oHp3mtu3vsvctOiFtvnFc62sP9S0RFYKfNIrB2cB/pfi1FlrrSuDx2uX3n?=
 =?iso-8859-1?Q?vlD+ZQMQ0HqMkcXwwDPz2sRpMcfvqpl7inIpSC4HGLD3pMfecUzfhKW2Jl?=
 =?iso-8859-1?Q?imaEeQNWGepzrCBnWLgGdaZ6cIzgDy9TOBioYmEjGqQFG46t0ZipYYcqwa?=
 =?iso-8859-1?Q?nTKvULt87G5O+rpAXEcCEHRu0i4mcqGXMV3qT1+uYlW8zwW9SolNZs1jOV?=
 =?iso-8859-1?Q?si0VM532XsD8/tljKnW3a5cMyKJSqrAxjadPrI3zgmLPlzH2z3JuGb5/Xw?=
 =?iso-8859-1?Q?sdowlnmasqxkqDC8y4/SURl0VpbXNTlTWANBr/6FvisYmJxpgHRSh5uqlM?=
 =?iso-8859-1?Q?vEoJ5UarVKmkkMGCzHa7HHwEs/BWG0/NMVvn5AwfAX8kSw++rQqb9pWJL9?=
 =?iso-8859-1?Q?BFg6aMUw94qxk=3D?=
MIME-Version: 1.0
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99c69f87-dc65-44d2-caf9-08dc295ca3fe
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Feb 2024 10:48:24.4623 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YvDs5iUYbKWl3I6Td4xGUBl1g7guiCOJs1DkLgSqgJon1sTh4GVR6BfilE1/pEu/v37aPJIZxYdqVDONOY48mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4728
X-Outbound-SMTP-Client: 173.37.147.251, alln-opgw-3.cisco.com
X-Outbound-Node: rcdn-core-5.cisco.com
Received-SPF: pass client-ip=173.37.86.74; envelope-from=oobitots@cisco.com;
 helo=rcdn-iport-3.cisco.com
X-Spam_score_int: -118
X-Spam_score: -11.9
X-Spam_bar: -----------
X-Spam_report: (-11.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001, SPF_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 09 Feb 2024 08:57:45 -0500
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
From: "Oleksiy Obitotskyi -X \(oobitots - GLOBALLOGIC INC at Cisco\) via
 Grub-devel" <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "Oleksiy Obitotskyi -X \(oobitots - GLOBALLOGIC INC at Cisco\)"
 <oobitots@cisco.com>
Content-Type: multipart/mixed; boundary="===============3321552431442458349=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3321552431442458349==
Content-Language: en-US
Content-Type: multipart/alternative;
	boundary="_000_PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2PH0PR11MB4902namp_"

--_000_PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2PH0PR11MB4902namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi,

We are bulding grub with clang that use -mretpoline option. This leads to s=
ymbols __llvm_retpoline_[eax/ecx/edx, etc.] generated into binaries. And ca=
used  duplicates error during moddep.lst creation.
I'm not sure if this fix will be a bit project specific?

diff --git a/grub-core/genmoddep.awk b/grub-core/genmoddep.awk
index 2474363..f859854 100644
--- a/grub-core/genmoddep.awk
+++ b/grub-core/genmoddep.awk
@@ -18,7 +18,7 @@ BEGIN {
{
if ($1 =3D=3D "defined") {
- if ($3 !~ /^\.refptr\./ && $3 in symtab) {
+ if ($3 !~ /__llvm_retpoline_.*/ && $3 !~ /^\.refptr\./ && $3 in symtab) {
printf "%s in %s is duplicated in %s\n", $3, $2, symtab[$3] >"/dev/stderr";
error++;
}

Regards,
Oleksiy

--_000_PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2PH0PR11MB4902namp_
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
Hi,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof"><span style=3D"font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
1pt; color: rgb(0, 0, 0);">We are bulding grub with clang that use -mretpol=
ine option. This leads to symbols __llvm_retpoline_[eax/ecx/edx,&nbsp;etc.]
 generated into&nbsp;binaries. And caused&nbsp; duplicates error during mod=
dep.lst creation.</span></div>
<div class=3D"elementToProof"><span style=3D"font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
1pt; color: rgb(0, 0, 0);">I'm not sure if this fix will be a bit project s=
pecific?</span></div>
<div class=3D"elementToProof"><span style=3D"font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
1pt; color: rgb(0, 0, 0);"><br>
</span></div>
<table>
<tbody>
<tr>
<td class=3D"elementToProof"><span style=3D"font-family: Aptos, Aptos_Embed=
dedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11=
pt; color: rgb(0, 0, 0);">diff --git a/grub-core/genmoddep.awk b/grub-core/=
genmoddep.awk</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td class=3D"elementToProof"><span style=3D"font-family: Aptos, Aptos_Embed=
dedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11=
pt; color: rgb(0, 0, 0);">index 2474363..f859854 100644</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServ=
ice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);"=
>---&nbsp;a/grub-core/genmoddep.awk</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td class=3D"elementToProof"><span style=3D"font-family: Aptos, Aptos_Embed=
dedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11=
pt; color: rgb(0, 0, 0);">+++&nbsp;b/grub-core/genmoddep.awk</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServ=
ice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);"=
>@@ -18,7 +18,7 @@ BEGIN {</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServ=
ice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);"=
>{</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServ=
ice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);"=
>if ($1 =3D=3D &quot;defined&quot;) {</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServ=
ice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);"=
>- if ($3 !~ /^\.refptr\./ &amp;&amp;&nbsp;$3 in&nbsp;symtab) {</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServ=
ice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);"=
>+ if ($3 !~ /__llvm_retpoline_.*/ &amp;&amp;&nbsp;$3 !~ /^\.refptr\./ &amp=
;&amp;&nbsp;$3 in&nbsp;symtab) {</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServ=
ice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);"=
>printf &quot;%s in %s is duplicated in %s\n&quot;,&nbsp;$3,&nbsp;$2,&nbsp;=
symtab[$3] &gt;&quot;/dev/stderr&quot;;</span></td>
</tr>
</tbody>
</table>
<table>
<tbody>
<tr>
<td><span style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServ=
ice, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);"=
>error++;</span></td>
</tr>
</tbody>
</table>
<div class=3D"elementToProof"><span style=3D"font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
1pt; color: rgb(0, 0, 0);">}</span></div>
<div class=3D"elementToProof"><span style=3D"font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
1pt; color: rgb(0, 0, 0);"><br>
</span></div>
<div class=3D"elementToProof"><span style=3D"font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
1pt; color: rgb(0, 0, 0);">Regards,</span></div>
<div class=3D"elementToProof"><span style=3D"font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
1pt; color: rgb(0, 0, 0);">Oleksiy<br>
</span></div>
</body>
</html>

--_000_PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2PH0PR11MB4902namp_--


--===============3321552431442458349==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3321552431442458349==--

