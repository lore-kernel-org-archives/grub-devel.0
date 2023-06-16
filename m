Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qA728-0004ci-Fi
	for mharc-grub-devel@gnu.org; Fri, 16 Jun 2023 06:50:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fred.baksik@mrcy.com>)
 id 1qA726-0004b3-NP
 for grub-devel@gnu.org; Fri, 16 Jun 2023 06:50:22 -0400
Received: from us-smtp-delivery-150.mimecast.com ([170.10.133.150])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fred.baksik@mrcy.com>)
 id 1qA724-0004aE-Ox
 for grub-devel@gnu.org; Fri, 16 Jun 2023 06:50:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mrcy.com;
 s=mimecast20201118; t=1686912618;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=C3E809QlypWZxe1EqWifY7ep+7/gtU13q1BOFIKbii0=;
 b=DSERfF3W3bvxGt94fks2nU/yjWU+M75sWQ56nynpMfTOk42tQLf0aaiGXpOLuCgwzDK1lz
 wklRLCNmFtCllIiw1SyR/yKe1SQOtVKgWus0vuhQeD7Q4bYhfayYXfwQfMPpjZSAtxHFtK
 cXUfIqa/16ymj9gIQ4AjrE3hVmoaiSA=
Received: from USG02-BN3-obe.outbound.protection.office365.us
 (mail-bn3usg02lp0149.outbound.protection.office365.us [23.103.199.149]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-402-rV87no7BNUigBiPpEp1DzQ-2; Fri, 16 Jun 2023 06:50:17 -0400
X-MC-Unique: rV87no7BNUigBiPpEp1DzQ-2
Received: from BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:17f::20)
 by BN2P110MB1090.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:16a::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6455.46; Fri, 16 Jun
 2023 10:50:14 +0000
Received: from BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM
 ([fe80::7193:dd3a:7c5b:aab3]) by BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM
 ([fe80::7193:dd3a:7c5b:aab3%4]) with mapi id 15.20.6500.026; Fri, 16 Jun 2023
 10:50:14 +0000
From: "Baksik, Fred [USA]" <fred.baksik@mrcy.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: grub-2.06 fails to load 64bit Multiboot2 ELF with regions above 4GiB
Thread-Topic: grub-2.06 fails to load 64bit Multiboot2 ELF with regions above
 4GiB
Thread-Index: AdmOQW1fc+RY43CeSEmHyCjCnmedsQR/l8Sw
Date: Fri, 16 Jun 2023 10:50:14 +0000
Message-ID: <BN2P110MB1190647526DB7DF820B182F19258A@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
References: <1d91e73944c94ae6b8f307127ee3b826@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
In-Reply-To: <1d91e73944c94ae6b8f307127ee3b826@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-dg-ref: =?us-ascii?Q?PG1ldGE+PGF0IG5tPSJib2R5Lmh0bWwiIHA9ImM6XHVzZXJzXGZiYWtzaWtc?=
 =?us-ascii?Q?YXBwZGF0YVxyb2FtaW5nXDA5ZDg0OWI2LTMyZDMtNGE0MC04NWVlLTZiODRi?=
 =?us-ascii?Q?YTI5ZTM1Ylxtc2dzXG1zZy05MTNmNTM2Mi0wYzMzLTExZWUtODA1OS03MGI1?=
 =?us-ascii?Q?ZTgwODU1ZDVcYW1lLXRlc3RcOTEzZjUzNjQtMGMzMy0xMWVlLTgwNTktNzBi?=
 =?us-ascii?Q?NWU4MDg1NWQ1Ym9keS5odG1sIiBzej0iMTkwNzYiIHQ9IjEzMzMxMzg2MjEy?=
 =?us-ascii?Q?NDkwMjY3NiIgaD0icTNkMnUzRGk4U2JPaUlCT1ZrTHFobFJZOUZnPSIgaWQ9?=
 =?us-ascii?Q?IiIgYmw9IjAiIGJvPSIxIiBjaT0iY0FBQUFFUkhVMVJTUlVGTkNnVUFBTlFG?=
 =?us-ascii?Q?QUFBVUdaZFRRS0RaQVRLSDEvbnlQQ2d6TW9mWCtmSThLRE1JQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFCd0FBQUFkQUFBQU9RQUFBRHdCQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUVCQVFBQkFBQUFmMElHdEFBQUFBQUFBQUFBQUFBQUFIUUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUVBQUFBVUFBQUFTQUFBQUdjQVpRQnVBR1VBY2dCaEFIUUFid0J5?=
 =?us-ascii?Q?QUFBQWJRQnBBR01BY2dCdkFITUFid0JtQUhRQUlBQjNBRzhBY2dCa0FDQUFN?=
 =?us-ascii?Q?UUExQUNBQUtBQm1BR2tBYkFCMEFHVUFjZ0JsQUdRQUlBQnRBR1VBWkFCcEFI?=
 =?us-ascii?Q?VUFiUUFwQUFBQW5nQUFBR0VBWkFCa0FISUFaUUJ6QUhNQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQWdBQUFBQUFBQUFBQUFBQUFRQUFBQUFBQUFBQ0FBQUFBQUNlQUFB?=
 =?us-ascii?Q?QVl3QjFBSE1BZEFCdkFHMEFYd0J3QUdVQWNnQnpBRzhBYmdBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFCQUFBQUFBQUFBQUlBQUFBQUFKNEFBQUJqQUhVQWN3QjBBRzhB?=
 =?us-ascii?Q?YlFCZkFIQUFhQUJ2QUc0QVpRQnVBSFVBYlFCaUFHVUFjZ0FBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
x-dg-rorf: true
x-titus-metadata-40: eyJDYXRlZ29yeUxhYmVscyI6IiIsIk1ldGFkYXRhIjp7Im5zIjoiaHR0cDpcL1wvd3d3LnRpdHVzLmNvbVwvbnNcL01lcmN1cnkgU3lzdGVtcyIsImlkIjoiNDBkNjdmZjAtYzE1NC00YmFmLTk0NzktZWMxY2Y3NGUxODFkIiwicHJvcHMiOlt7Im4iOiJtcmN5UHJvcHJpZXRhcnkiLCJ2YWxzIjpbeyJ2YWx1ZSI6Ik1lcmN1cnkifV19LHsibiI6Im1yY3lUZWNoRGF0YSIsInZhbHMiOlt7InZhbHVlIjoiTm8ifV19LHsibiI6Im1yY3lDb3VudHJ5Q29udHJvbCIsInZhbHMiOltdfSx7Im4iOiJtcmN5SnVyaXNkaWN0aW9uIiwidmFscyI6W119LHsibiI6Im1yY3lVU09yaWdpbiIsInZhbHMiOltdfSx7Im4iOiJtcmN5Q1VJIiwidmFscyI6W3sidmFsdWUiOiJObyJ9XX0seyJuIjoibXJjeUZPVU8iLCJ2YWxzIjpbeyJ2YWx1ZSI6Ik5vIn1dfSx7Im4iOiJtcmN5RkNJIiwidmFscyI6W3sidmFsdWUiOiJObyJ9XX0seyJuIjoibXJjeVBJSVBISSIsInZhbHMiOlt7InZhbHVlIjoiTm8ifV19LHsibiI6Im1yY3lWaXN1YWxNYXJraW5ncyIsInZhbHMiOlt7InZhbHVlIjoiWWVzIn1dfV19LCJTdWJqZWN0TGFiZWxzIjpbXSwiVE1DVmVyc2lvbiI6IjIwLjMuMjA0OC4xIiwiVHJ1c3RlZExhYmVsSGFzaCI6IlZ2MGlUMkl6Rkp2VFZoa2ZCKzgwcWZDRVQ5alZqQk9qRHN2MWlLaEw4a0FleUVtaUpRWitiUCtpOXZScHFOXC94In0=
x-dg-refone: =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFJQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBRUFBQUFBQUFBQUFnQUFBQUFBbmdBQUFHTUFkUUJ6QUhR?=
 =?us-ascii?Q?QWJ3QnRBRjhBY3dCekFHNEFYd0JrQUdFQWN3Qm9BRjhBZGdBd0FESUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQVFB?=
 =?us-ascii?Q?QUFBQUFBQUFDQUFBQUFBQ2VBQUFBWXdCMUFITUFkQUJ2QUcwQVh3QnpBSE1B?=
 =?us-ascii?Q?YmdCZkFHc0FaUUI1QUhjQWJ3QnlBR1FBY3dBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUJBQUFBQUFBQUFBSUFBQUFB?=
 =?us-ascii?Q?QUo0QUFBQmpBSFVBY3dCMEFHOEFiUUJmQUhNQWN3QnVBRjhBYmdCdkFHUUFa?=
 =?us-ascii?Q?UUJzQUdrQWJRQnBBSFFBWlFCeUFGOEFkZ0F3QURJQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFFQUFBQUFBQUFBQWdBQUFBQUFuZ0FBQUdNQWRRQnpB?=
 =?us-ascii?Q?SFFBYndCdEFGOEFjd0J6QUc0QVh3QnpBSEFBWVFCakFHVUFYd0IyQURBQU1n?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?UUFBQUFBQUFBQUNBQUFBQUFDZUFBQUFaUUJ0QUdFQWFRQnNBRjhBWVFCa0FH?=
 =?us-ascii?Q?UUFjZ0JsQUhNQWN3QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFEQUFBQUFBQUFBQUFBQUFBQkFBQUFBQUFBQUFJQUFB?=
 =?us-ascii?Q?QUFBQT09Ii8+PC9tZXRhPg=3D=3D?=
x-dg-reftwo: QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFRQUFBQUFBQUFBQUFBQUFBUUFBQUFBQUFBQUNBQUFBQUFBPSIvPjwvbWV0YT4=
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN2P110MB1190:EE_|BN2P110MB1090:EE_
x-ms-office365-filtering-correlation-id: 0d607620-6418-4979-0cc6-08db6e577710
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0
x-microsoft-antispam-message-info: c7+M/E1MPuZr4/8xsDLyq8vLWZEln+t0+7JFeMy/yZKqYx+VCDYfslrDt0gpfzuC4LNgJgcsy/61TT7T8x4UZljb/akNaRHgrAH+ZFVMOLTV+gbcoR2tkaHRFM0EPwgOnqDpHiMCN7COKNGagSddTk1piBX3gQaGiaai19NcrRI0dNnlUc1VvTyad0f4v44Kw85byoh6DAM+exKD2oKmBso7kY10K18QYG31jocK7SP9iOCT9tfLTUSC4QtlQRheJIRRTdxG8EqNs5EQlH+e42cCslLPHJZTlA30Vy7NBPunbH+DNFBZHnPMZ9VAH4zgyjMgsWRWrQkKTvNEVAWslTKJFnQAAyRFOVG0xKirs0rW4iuttIkfg8COovoKX1YYKvoecoiP0VaDkMophCpHJ8Yvx0Wu1ujG6li5yIy4WUMtSxmFMgGuYJUHoSCgJqW4me3rhYiexuT0EQZUjV/myrVXleliNkZ/jVAA/A7/PgVeXMjrf2tIhmDK3KrQX5rXA/+6tlaTePYB2wdkkJsewkiPNwLluiWa2QEm6t8eUw8P+iQW0iUznCFqvE/08rBa
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230028)(4636009)(366004)(396003)(136003)(39830400003)(451199021)(8936002)(66946007)(8676002)(76116006)(5660300002)(52536014)(64756008)(6916009)(66476007)(66556008)(66446008)(2906002)(41300700001)(71200400001)(508600001)(7696005)(122000001)(55016003)(186003)(9686003)(53546011)(83380400001)(33656002)(6506007)(40140700001)(166002)(86362001)(38070700005)(41320700001)(38100700002);
 DIR:OUT; SFP:1102
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?fbntGo/+QaH+c/F8DKUIVcdob+Wp1fo3CaJRyb/Ix5Jk+TleK0Rjybvmsb1e?=
 =?us-ascii?Q?E8lqPntZm/ZCRqojBYQFedHfy/Hsg7+kAj5FbiA0cVljklwp9F1dgGpk7KIR?=
 =?us-ascii?Q?0z+7CFUhOo+B66P5lsGOkpYUHSbo5os5ntavUGWKBp9xZN+UYK5k+5rXXIbn?=
 =?us-ascii?Q?pw0bbrUjEk5IELzgpVjpINTpv03YAJTo8g2tSwQzPVwFBzl9UJrBNGzTP/Ys?=
 =?us-ascii?Q?HetQPJaU4kVP6ogu+F2dVKAyGUp1Ih38dzpXjhDOgo3fxbxXvzA3W1Ly6JkP?=
 =?us-ascii?Q?KQLOsa/5gHFo84t6Jtwh8bmvfA5y+GcmeYP94r1raoTY8hb9jgbYBNJ09jvz?=
 =?us-ascii?Q?5YJ7NDsNRdnGUJsGP9AbYXRjjJUrGPUwnkIed7FcKMVlUJRwm2Ocx5kZyoaa?=
 =?us-ascii?Q?yKGH9XXAZ3J+eX2yg5K4Wu3zL5w3TAFPwYDzEOzL3lkKYiYUv4h5QP2FKUgO?=
 =?us-ascii?Q?mBjNTf0UOHO8KTGYqMcfuxniEYuzVTW+Uop+WhVBWz59Z0AqKXcszbdapNMx?=
 =?us-ascii?Q?zMcJHk9aiZkBU2nNwmQat7xTs59mERX4PNbwMWcIAX43aEo6E02ies1xfOol?=
 =?us-ascii?Q?8boWQ94t/rNJSdTjKY1sWgCXChyi3EC1FewzGFQLU5uPBk2jPXK/rNxIquBz?=
 =?us-ascii?Q?rIa3Qrz+PDPjYNTlcfhXJf9woHmyCFX59eifLXukVowk6Oap5UzjkNtw9CG4?=
 =?us-ascii?Q?TRZ2w7Dz6JM5RZAaHmryHkqMyoD57JOf3qvAN87H+H/8s3mLmzP28HcGTd10?=
 =?us-ascii?Q?QrV8ZzHKt0QByPI2loHgwm79XRBDJ3UE3hOT6Rw4UHp29vIRAPBwObbsgp1j?=
 =?us-ascii?Q?QQ81qYoTFhZ2A4R66AjJuHfOklnM/MeFy7FWk4ZlUTwhOtn0mxxuGFZsRJBC?=
 =?us-ascii?Q?oN6d4hYuMzccUJbcFW611wZTQWMVedUzKMmlFG0kf8sSNz03YHNB/UcV+I3L?=
 =?us-ascii?Q?GKghoda2g9waPmXIZh8ljts4y3AczYcFb+Pn86nVIdgrE2SEFdXwdeWlgxnV?=
 =?us-ascii?Q?k2fEfwwUKcj+ha23lPh+sI4nZ1RN8e9Rs4vSsahLa2nezE/AoAurNoJlmZ9Y?=
 =?us-ascii?Q?3/uKzqAAjQitJHrgFxdWg7116t5RYWJc+1cQpGj3ajPWRz8kFSQMl1cbKcAL?=
 =?us-ascii?Q?f+W2T0KoJ78/q33PV/cFgVDG5FFPn+3550SXXCIOueUCYIKx5Sq5A/sszlsz?=
 =?us-ascii?Q?XF4AGRoDAfylC4SL0MZbyydm4/eo6VuE0H1BxAjb9Ly75UlJXzK3W4jkqEvq?=
 =?us-ascii?Q?suZhrVgfFOlfDnKWuPnRQcj2unhJC4jvNhPPBYVIa352h6AcZjsNWYHQSAQs?=
 =?us-ascii?Q?jA24WTNIKe8QTrmDUL1qJkdxkU0uOfkyvmaaHL5mtJBkJvigp+Y3fM553niz?=
 =?us-ascii?Q?xbO5Pznv/PTpuk9ueyyp3l6qfvtaeKx11ZWgUd+4nLvwi1i4/ub8mz73L5zR?=
 =?us-ascii?Q?25g+RFjWFQENDqqs+gVM00sUZOJVPAhEPZhaRduB2JiS3/22Y7FahDdqImCj?=
 =?us-ascii?Q?CuveugsYo1v+BzrZ1t/XHzv0QYGb+A6Siv/qWBGE/8I3ajWs5EMN+2vkrPMU?=
 =?us-ascii?Q?jglwGusetueoJRpqGP4=3D?=
MIME-Version: 1.0
X-OriginatorOrg: mrcy.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d607620-6418-4979-0cc6-08db6e577710
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Jun 2023 10:50:14.1321 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ae022af9-8e07-4e09-958c-f7be7ce07d70
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN2P110MB1090
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: mrcy.com
Content-Language: en-US
Content-Type: multipart/alternative;
 boundary="_000_BN2P110MB1190647526DB7DF820B182F19258ABN2P110MB1190NAMP_"
Received-SPF: pass client-ip=170.10.133.150; envelope-from=fred.baksik@mrcy.com;
 helo=us-smtp-delivery-150.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_KAM_HTML_FONT_INVALID=0.01,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 16 Jun 2023 10:50:22 -0000

--_000_BN2P110MB1190647526DB7DF820B182F19258ABN2P110MB1190NAMP_
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

I tried report this issue to the bug-grub mailing list but didn't see the B=
ug Tracker get updated.
I'd like to get this reported so anyone else using multiboot2 to boot and e=
mbedded RTOS knows of this problem.

I also supplied a patch that fixes the issue.

Regards,
Fred Baksik
Sr Prin Software Engineer
Systems | Mission
Mercury Systems
6675 Shiloh Road East, Alpharetta, GA 30005
+1 978.967.3405<tel:+1%20978.967.3405> office

fred.baksik@mrcy.com<mailto:fred.baksik@mrcy.com> | mrcy.com<https://www.mr=
cy.com/>

From: Baksik, Fred [USA]
Sent: Wednesday, May 24, 2023 9:14 AM
To: bug-grub@gnu.org
Subject: grub-2.06 fails to load 64bit Multiboot2 ELF with regions above 4G=
iB

GRUB2 fails to load a Multiboot2 ELF with loadable regions above 4GiB.  The=
 error seen is "segment crosses 4 GiB border".

The 4 GiB border check was added as part of "multiboot2: Add support for re=
locatable images" commit a620876e3b32e4ea0c9a7b3541fcb9a4dd4fb9eb.
I believe this check should only apply when the multiboot2 image supports r=
elocation via the MULTIBOOT_HEADER_TAG_RELOCATABLE tag.

Subject: [PATCH] multiboot2: check 4GiB limit for relocatable images only

---
grub-core/loader/multiboot_elfxx.c | 9 +++++----
1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multiboo=
t_elfxx.c
index f2318e0..0ac11f0 100644
--- a/grub-core/loader/multiboot_elfxx.c
+++ b/grub-core/loader/multiboot_elfxx.c
@@ -92,10 +92,6 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *ml=
d)
    highest_load =3D grub_max (highest_load, phdr(i)->p_paddr + phdr(i)->p_=
memsz);
       }

-#ifdef MULTIBOOT_LOAD_ELF64
-  if (highest_load >=3D 0x100000000)
-    return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border");
-#endif

   if (mld->relocatable)
     {
@@ -106,6 +102,11 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *=
mld)
              (long) mld->align, mld->preference, load_size,
              mld->avoid_efi_boot_services);

+#ifdef MULTIBOOT_LOAD_ELF64
+      if (highest_load >=3D 0x100000000)
+        return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border"=
);
+#endif
+
       if (load_size > mld->max_addr || mld->min_addr > mld->max_addr - loa=
d_size)
    return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address and/or loa=
d size");

--
2.31.1

Fred Baksik
Sr Prin Software Engineer
Systems | Mission
Mercury Systems
6675 Shiloh Road East, Alpharetta, GA 30005
+1 978.967.3405<tel:+1%20978.967.3405> office

fred.baksik@mrcy.com<mailto:fred.baksik@mrcy.com> | mrcy.com<https://www.mr=
cy.com/>


--_000_BN2P110MB1190647526DB7DF820B182F19258ABN2P110MB1190NAMP_
Content-Type: text/html; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
=09{font-family:"Cambria Math";
=09panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
=09{font-family:Calibri;
=09panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
=09{margin:0in;
=09font-size:11.0pt;
=09font-family:"Calibri",sans-serif;}
a:link, span.MsoHyperlink
=09{mso-style-priority:99;
=09color:#0563C1;
=09text-decoration:underline;}
span.EmailStyle19
=09{mso-style-type:personal-reply;
=09font-family:"Calibri",sans-serif;
=09color:windowtext;}
.MsoChpDefault
=09{mso-style-type:export-only;
=09font-size:10.0pt;}
@page WordSection1
=09{size:8.5in 11.0in;
=09margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
=09{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"#0563C1" vlink=3D"#954F72" style=3D"word-wrap:=
break-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">I tried report this issue to the bug-grub mailing li=
st but didn&#8217;t see the Bug Tracker get updated.<o:p></o:p></p>
<p class=3D"MsoNormal">I&#8217;d like to get this reported so anyone else u=
sing multiboot2 to boot and embedded RTOS knows of this problem.<o:p></o:p>=
</p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">I also supplied a patch that fixes the issue.<o:p></=
o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Regards,<o:p></o:p></p>
<div>
<p class=3D"MsoNormal"><b><span style=3D"font-size:9.5pt">Fred Baksik</span=
></b><span style=3D"font-size:9.5pt"><br>
<span style=3D"color:gray">Sr Prin Software Engineer<br>
Systems | Mission</span><o:p></o:p></span></p>
<p class=3D"MsoNormal"><b><span style=3D"font-size:8.0pt">Mercury Systems</=
span></b><span style=3D"font-size:4.0pt"><br>
</span><span style=3D"font-size:8.0pt;color:gray">6675 Shiloh Road East, Al=
pharetta, GA 30005<br>
<a href=3D"tel:+1%20978.967.3405"><span style=3D"color:windowtext">+1 978.9=
67.3405</span></a>&nbsp;office<br>
<br>
<u><a href=3D"mailto:fred.baksik@mrcy.com" target=3D"_TOP"><span style=3D"c=
olor:windowtext">fred.baksik@mrcy.com</span></a></u>&nbsp;|&nbsp;<b><u><a h=
ref=3D"https://www.mrcy.com/" target=3D"_TOP" title=3D"mrcy.com"><span styl=
e=3D"color:windowtext">mrcy.com</span></a></u></b><o:p></o:p></span></p>
</div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<div>
<div style=3D"border:none;border-top:solid #E1E1E1 1.0pt;padding:3.0pt 0in =
0in 0in">
<p class=3D"MsoNormal"><a name=3D"_____replyseparator"></a><b>From:</b> Bak=
sik, Fred [USA]
<br>
<b>Sent:</b> Wednesday, May 24, 2023 9:14 AM<br>
<b>To:</b> bug-grub@gnu.org<br>
<b>Subject:</b> grub-2.06 fails to load 64bit Multiboot2 ELF with regions a=
bove 4GiB<o:p></o:p></p>
</div>
</div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">GRUB2 fails to load a Multiboot2 ELF with loadable r=
egions above 4GiB.&nbsp; The error seen is &#8220;<span style=3D"font-famil=
y:&quot;Courier New&quot;,serif">segment crosses 4 GiB border&#8221;.<o:p><=
/o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal">The 4 GiB border check was added as part of &#8220;m=
ultiboot2: Add support for relocatable images&#8221; commit a620876e3b32e4e=
a0c9a7b3541fcb9a4dd4fb9eb.<o:p></o:p></p>
<p class=3D"MsoNormal">I believe this check should only apply when the mult=
iboot2 image supports relocation via the MULTIBOOT_HEADER_TAG_RELOCATABLE t=
ag.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">Subject: [PATCH] multiboot2: check 4GiB limit for relocatable images =
only<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">---<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">grub-core/loader/multiboot_elfxx.c | 9 +++++----<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">1 file changed, 5 insertions(+), 4 deletions(-)<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/mu=
ltiboot_elfxx.c<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">index f2318e0..0ac11f0 100644<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">--- a/grub-core/loader/multiboot_elfxx.c<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">+++ b/grub-core/loader/multiboot_elfxx.c<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">@@ -92,10 +92,6 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data=
_t *mld)<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">&nbsp;&nbsp;&nbsp; highest_load =3D grub_max (highest_load, phdr(i)-&=
gt;p_paddr + phdr(i)-&gt;p_memsz);<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">-#ifdef MULTIBOOT_LOAD_ELF64<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">-&nbsp; if (highest_load &gt;=3D 0x100000000)<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">-&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_BAD_OS, &quot;segment=
 crosses 4 GiB border&quot;);<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">-#endif<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">&nbsp;&nbsp;&nbsp;if (mld-&gt;relocatable)<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">&nbsp;&nbsp;&nbsp;&nbsp; {<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">@@ -106,6 +102,11 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_da=
ta_t *mld)<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&n=
bsp;&nbsp;(long) mld-&gt;align, mld-&gt;preference, load_size,<o:p></o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&n=
bsp;&nbsp;mld-&gt;avoid_efi_boot_services);<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">+#ifdef MULTIBOOT_LOAD_ELF64<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (highest_load &gt;=3D 0x100000000)=
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return grub_error (GRUB_E=
RR_BAD_OS, &quot;segment crosses 4 GiB border&quot;);<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">+#endif<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">+<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (load_size &gt; mld-&gt;max_a=
ddr || mld-&gt;min_addr &gt; mld-&gt;max_addr - load_size)<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_BAD_OS, &quot;invalid =
min/max address and/or load size&quot;);<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">-- <o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-family:&quot;Courier New&quot;,s=
erif">2.31.1<o:p></o:p></span></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><b><span style=3D"font-size:9.5pt">Fred Baksik</span=
></b><span style=3D"font-size:9.5pt"><br>
<span style=3D"color:gray">Sr Prin Software Engineer<br>
Systems | Mission</span><o:p></o:p></span></p>
<p class=3D"MsoNormal"><b><span style=3D"font-size:8.0pt">Mercury Systems</=
span></b><span style=3D"font-size:4.0pt"><br>
</span><span style=3D"font-size:8.0pt;color:gray">6675 Shiloh Road East, Al=
pharetta, GA 30005<br>
<a href=3D"tel:+1%20978.967.3405"><span style=3D"color:windowtext">+1 978.9=
67.3405</span></a>&nbsp;office<br>
<br>
<u><a href=3D"mailto:fred.baksik@mrcy.com" target=3D"_TOP"><span style=3D"c=
olor:windowtext">fred.baksik@mrcy.com</span></a></u>&nbsp;|&nbsp;<b><u><a h=
ref=3D"https://www.mrcy.com/" target=3D"_TOP" title=3D"mrcy.com"><span styl=
e=3D"color:windowtext">mrcy.com</span></a></u></b><o:p></o:p></span></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
</div>
</body>
</html>

--_000_BN2P110MB1190647526DB7DF820B182F19258ABN2P110MB1190NAMP_--


