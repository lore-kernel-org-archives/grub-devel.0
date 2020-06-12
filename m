Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjbMp-0000Ai-KA
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2020 00:32:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51496)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bdk@unb.ca>) id 1jjXsS-0005mr-Fl
 for grub-devel@gnu.org; Thu, 11 Jun 2020 20:49:00 -0400
Received: from mail-eopbgr660111.outbound.protection.outlook.com
 ([40.107.66.111]:32419 helo=CAN01-QB1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bdk@unb.ca>) id 1jjXsP-000767-Tr
 for grub-devel@gnu.org; Thu, 11 Jun 2020 20:49:00 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=OA5klHXpfIukPwq2KEC4qF6oNEMP33lXKXbbzpz1c6HtFvgcLAV2e/eKf5agWrGz76M8Fft9IvrWuIfUBHbMwT92GoIlRx7RqS6PwCve+VcBJuzpXDWC7J0cIrRTuath6ke3q+jS84TSDvDU9maO4+QgJKuaC0L9asI6BRkEPOAVu8/mazMakY75vQr7M8Clcg2Z0Jv0wp55+rbiblEHZQPF3C4XmIucf2Ei5IA+hhVdsJpyzjHRj+u7ZVPfvWbQLFPmEvQDth8Ndsk/dpdiBAxeT5BvqngN/24xdLJZmyyW2D68L7kEFXtWWquiGX01fCPVgsmZiCOWA10XflnOTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p++wLAQP2iZCzhiPZHK9EtdGM/vSyyxTaXjHIM2Edh8=;
 b=k+5Hv77UTKvLqmyygRFyyebpe36hisaP7wM27jeIk3rq1AEjiJZtyCXe5T3yPkMi9o0gxya49dTm3L6eBm4ONVx4i3lQT44zCy4+ODNE92WitzECG0gLr811r1TbqHTJnuhRnT8yAVOMYETXvakhVYboT9STQo7hKP8wpvIG/buP303DyElvGASN4PpVJ3QuUyRdGap61Qc4Sneag9K1ePBlTMRG2BFKrBnGLSGxUc+Swst/x1+0o5QVZDTTBeLnZmt4Q8CXAqjWKjVakCbDPJ8R47+XVaVvOanFk0mu3EjMiHLGv/087B9R9FWkxpAiCWbXeikeNAmA6Mcxwlz6rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=unb.ca; dmarc=pass action=none header.from=unb.ca; dkim=pass
 header.d=unb.ca; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=unbcloud.onmicrosoft.com; s=selector1-unbcloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p++wLAQP2iZCzhiPZHK9EtdGM/vSyyxTaXjHIM2Edh8=;
 b=E8N/pG1pxmiHxsbseCJJZtKR6Ew3Sd58gcsxTtphmSQvt5NAlvlRbHD0smwyr7jfAlLyRdyz+9bKsNB8zxggVRD4HsTg+H8WSGNPMfLfapMASyxhGB5dXsVYM06EzyCiQNhptkbwsR9ek9ExZgP8Co6XQx3X9anTol+ZoaKYPpc=
Received: from YQXPR0101MB2102.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c00:1c::20) by YQXPR0101MB0918.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c00:21::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3088.19; Fri, 12 Jun
 2020 00:33:49 +0000
Received: from YQXPR0101MB2102.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::95ca:1b08:9070:68ff]) by YQXPR0101MB2102.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::95ca:1b08:9070:68ff%5]) with mapi id 15.20.3066.023; Fri, 12 Jun 2020
 00:33:49 +0000
From: Brian Kaye <bdk@unb.ca>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Request for a feature
Thread-Topic: Request for a feature
Thread-Index: AQHWQE9LOHL5QxNRYkOQVTaAW8GN0A==
Date: Fri, 12 Jun 2020 00:33:49 +0000
Message-ID: <YQXPR0101MB2102001383B90D0DF452AEE8C2810@YQXPR0101MB2102.CANPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-CA, en-US
Content-Language: en-CA
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=unb.ca;
x-originating-ip: [142.162.52.226]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: bff7cd66-7536-45e6-99e9-08d80e684654
x-ms-traffictypediagnostic: YQXPR0101MB0918:
x-microsoft-antispam-prvs: <YQXPR0101MB091872DC80DE4165ADC569B9C2810@YQXPR0101MB0918.CANPRD01.PROD.OUTLOOK.COM>
x-ms-oob-tlc-oobclassifiers: OLM:3826;
x-forefront-prvs: 0432A04947
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: zL7A7Z973rvPoYTiGt5HF2SgXDkArQS+Fka4jhVSQguRPuns0xN5Y9oVmpaYiSe8bB5NzZT+tcF3DYnse8FLC+uF1m8RV9AlDO8HlDkCOTPBytIrVoOGry7DzO1xmZzylFIm9l1hdasxvp+GY04FGGusY9pQvvlt4rAvSz27u548//PqJR4yYFin7SUDqFjVih6rUP4y4rAaRdMtFb3V7fHHhHv2J06GcTJqhW9+ao4GA89BkeaBcM97KNAdqdvJmvtu+ad9nEdWyBr9T4OsEQIy3v0VLL/ek8W+Yp0MBCWl/dIWQdE7WQ4lDiAY674QMeL1WmpCRqCsx9w05EdrqQ==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:YQXPR0101MB2102.CANPRD01.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFTY:;
 SFS:(376002)(396003)(136003)(366004)(39840400004)(346002)(8936002)(6916009)(71200400001)(83380400001)(66446008)(3480700007)(64756008)(2906002)(33656002)(186003)(478600001)(66556008)(86362001)(26005)(55016002)(52536014)(9686003)(786003)(8676002)(5660300002)(316002)(66476007)(66946007)(4744005)(7696005)(6506007)(76116006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata: QslTocYw+NANs/5ixIYi/T7H/dnkF58fvvOTTO+sUNyH/JXIcI8CO8SC7DyTuoQ+RllEpdGs9fitlf/2cHrBaSXbb8MXmqlNaCCfjTSCsNqS8n/KD2k+UwEv3EvwODl2qrnQDomavKH2qbyIKIJhyKVHRxtQxc1SjOiN1PpFZu+sfKOXd8VFHcWJnGahBHP735zNjhuJ02dgkEpocCCrlOLrXfs6Z/dxg29+LbnBxvO+Kuw5CtjtRFCBuhGs78AEBTAEHOg0sRaXP0VFVQi7ud5hdGi6RSTUkUzPhn3Mbf2c/OGB++Yz5gHZjTWzhfBtuGPiduhDR1JKOQySfxxnpO146ZF11Vo1U7t7Acx77107EPZzMmEG0XlNUCmE1j3/td/Ssjpj4/sy79v2fBfg1Q2fTf447Uphe9q/MNa5DVhMXgmpS6FxSTJzrubMWIWNpZddpDFzF/IW5vimIq8wTBP1j8t2dqaPzf7htFPcXtI=
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: unb.ca
X-MS-Exchange-CrossTenant-Network-Message-Id: bff7cd66-7536-45e6-99e9-08d80e684654
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Jun 2020 00:33:49.1972 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 244e6ed2-339a-47f3-b95c-e45351c198b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hMzlxbi7tN42LsF7AyzeECE0fbkyxFU/7KFN9gBogijA9W9o5T3WyIxnEXPDy4lY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQXPR0101MB0918
Received-SPF: pass client-ip=40.107.66.111; envelope-from=bdk@unb.ca;
 helo=CAN01-QB1-obe.outbound.protection.outlook.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/11 20:48:55
X-ACL-Warn: Detected OS   = Windows NT kernel [generic] [fuzzy]
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-1,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 12 Jun 2020 00:32:34 -0400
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
X-List-Received-Date: Fri, 12 Jun 2020 00:49:00 -0000

I have been able to have grub2 display a background image on my fedora linu=
x system. It works as long as I don't use secure boot. After I have my sele=
ction the image remains on the screen until the boot is complete and I see =
a login screen. Fedora adds a spinner during this process. What I would lik=
e to see is the framebuffer cleared to black (zeroed??) similar to the code=
 in gfxterm_background.c=0A=
  =0A=
=0A=
if (grub_gfxterm_background.bitmap)=0A=
    {=0A=
      grub_video_bitmap_destroy (grub_gfxterm_background.bitmap);=0A=
      grub_gfxterm_background.bitmap =3D 0;=0A=
      grub_gfxterm_background.blend_text_bg =3D 0;=0A=
=0A=
      /* Mark whole screen as dirty.  */=0A=
      grub_gfxterm_schedule_repaint ();=0A=
    }=0A=
=0A=
=0A=
Just don't know where to put the code and what the real code would be.  =0A=
=0A=
Further to this it might be nice to have an image for each of the choices i=
n the grub menu which gets displayed when the menu item is selected.=0A=
=0A=
.....=0A=
=0A=
=0A=
 =

