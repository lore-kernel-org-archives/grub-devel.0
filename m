Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fnCFf-0002qe-5i
	for mharc-grub-devel@gnu.org; Tue, 07 Aug 2018 20:22:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53627)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <decui@microsoft.com>) id 1fnCFc-0002qJ-S0
	for grub-devel@gnu.org; Tue, 07 Aug 2018 20:22:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <decui@microsoft.com>) id 1fnCFZ-0004pt-NJ
	for grub-devel@gnu.org; Tue, 07 Aug 2018 20:22:56 -0400
Received: from mail-hk2apc01on0132.outbound.protection.outlook.com
	([104.47.124.132]:55078
	helo=APC01-HK2-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <decui@microsoft.com>) id 1fnCFZ-0004p3-12
	for grub-devel@gnu.org; Tue, 07 Aug 2018 20:22:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
	s=selector1;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=ciK11/G6aaOopJf9/MOggE/CamMNn7ffXfjSak9NMV8=;
	b=Y3quR0LIJMz39TWppCmwc0vzcC2/maXpHl9PP1aT0o7oAzIl6HUbB00LCM28luace/BTibB1DkdLbaDwMZrpAl9vCRNVLjLXSGWMB+e7cRugIof/idFmdmgksh3IBzX1TAgrQiVtnRciWs91yMreLahQC7NKN+eHy7miQSqDWFc=
Received: from PU1P153MB0169.APCP153.PROD.OUTLOOK.COM (10.170.189.13) by
	PU1P153MB0105.APCP153.PROD.OUTLOOK.COM (10.170.188.10) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1059.3; Wed, 8 Aug 2018 00:22:48 +0000
Received: from PU1P153MB0169.APCP153.PROD.OUTLOOK.COM
	([fe80::1418:b5be:28f1:ffa3]) by PU1P153MB0169.APCP153.PROD.OUTLOOK.COM
	([fe80::1418:b5be:28f1:ffa3%3]) with mapi id 15.20.1059.007;
	Wed, 8 Aug 2018 00:23:42 +0000
From: Dexuan Cui <decui@microsoft.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Questions about grub_video_set_mode() 
Thread-Topic: Questions about grub_video_set_mode() 
Thread-Index: AdQuqXKeMuxws7Y7Qg2MkkKNvvBIkw==
Date: Wed, 8 Aug 2018 00:23:42 +0000
Message-ID: <PU1P153MB0169A76C9F032E22A5BA8301BF260@PU1P153MB0169.APCP153.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Owner=decui@microsoft.com;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2018-08-08T00:22:46.2834087Z;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Application=Microsoft
	Azure Information Protection;
	MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Extended_MSFT_Method=Automatic;
	Sensitivity=General
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=decui@microsoft.com; 
x-originating-ip: [2001:4898:80e8:b:7888:6d26:ddf7:8ec0]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; PU1P153MB0105;
	6:beUkS8KQZKA77Amnwk629SR5s33ZcKLsniUF+ENUVkPzag3tdL6/otHOFbgEGthxcHjJO7ECkJB+Y9PDoRaPVr1gN3it9ueobB5+6jQWtOTkmx53qSi9COw+JPEEhR9wgi9pZGQ55IvyFYYCWY3JeHcXweAIDAOGV1TTO/SkjdSwq2LSlClQFv20UuwNqARkOJg8+ohM5DPrVmUr5/Lh1wO5wSn9Vj/cSNqFWu9qa9UEtCm/HgXILr9eojcZJMKKU9T4HzQZ6Ie7nzlflHR0oXt3PmboLC5ji6jz6+Z5FGZXC4tvDxustobjKVhY8tOwADyKt8j8dAhuAWxY/qwNDjnOLZJl4ggMkWmiJSEZbjzP1a0EXDJ7Gqiu9GwVyQO64zFTD86LenZOpZdaTlo719bzsjDBR4A9ppdmNDgyYTcaYg8S1zXwT360Yz0Dks4dftU1FiUhl1OsBIMCzV18Aw==;
	5:/1zAD8omZ+2cDPqDjMQFLKpcWCmzgn8ktCxJQPbUc/r80zgo7VFN8W9A+ds0+RKHKlIhJnpLIjyXhp3SyVHZjEWwilJQq0PdADVJg5qZqt7xXYvQfQ8JDoIiL5c1hzx2i1IqWOnl2hd/yA4y2tgxD7K2t/l8EnBnXOv3U8DhGQ0=;
	7:FUdJOLVSAboQNwsHEoJCkB3DvQvGLMYMTQk3UOwK9dWK3pjR2G83McuISsEBJqVjBjSZ0ZgoZAKZZBnuqRD0PEGajSrny4tR2DCty+y+j2Li5A8q5Fs3e+tIJhGy1xLHPbUR4bxK8AEpJgDvZBOUVbv6ICAa1MDicZR1tqp1/qt+lBB3hMBAt287xesa+PsVzOT3JwXtxCefa/cdAEMjVJ0wxujZngzDhND3U1HyHr6PTd/mp5ZwdGWy4VkTRFap
x-ms-exchange-antispam-srfa-diagnostics: SOS;
x-ms-office365-filtering-correlation-id: 4320e745-0ceb-43ae-2ca6-08d5fcc53244
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989117)(4534165)(4627221)(201703031133081)(201702281549075)(8990107)(5600074)(711020)(4618075)(2017052603328)(7193020);
	SRVR:PU1P153MB0105; 
x-ms-traffictypediagnostic: PU1P153MB0105:
x-microsoft-antispam-prvs: <PU1P153MB0105CFA806B85172C59496ECBF260@PU1P153MB0105.APCP153.PROD.OUTLOOK.COM>
x-exchange-antispam-report-test: UriScan:(22074186197030);
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(6040522)(2401047)(5005006)(8121501046)(10201501046)(3231311)(944501410)(52105095)(93006095)(93001095)(3002001)(6055026)(149027)(150027)(6041310)(20161123564045)(20161123562045)(20161123558120)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123560045)(6072148)(201708071742011)(7699016);
	SRVR:PU1P153MB0105; BCL:0; PCL:0; RULEID:; SRVR:PU1P153MB0105; 
x-forefront-prvs: 07584EDBCD
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(39860400002)(366004)(396003)(346002)(376002)(136003)(51874003)(189003)(199004)(55016002)(10090500001)(53936002)(33656002)(25786009)(2351001)(2900100001)(8936002)(97736004)(14454004)(966005)(6306002)(9686003)(8990500004)(478600001)(476003)(6916009)(10290500003)(68736007)(486006)(6116002)(5640700003)(6436002)(7736002)(5250100002)(4743002)(305945005)(105586002)(316002)(106356001)(2501003)(74316002)(22452003)(2906002)(99286004)(5660300001)(8676002)(81156014)(81166006)(7116003)(14444005)(46003)(256004)(102836004)(6506007)(86612001)(86362001)(7696005)(186003)(21314002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:PU1P153MB0105;
	H:PU1P153MB0169.APCP153.PROD.OUTLOOK.COM; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: microsoft.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: 6A2GQhcXvFw62Ha1ay5r0aEOTEnk1JD1GQjL58f0G1ta/XSlZd90MfNrhhtX7TXZCVMJTBtS678Rs5YL5+3mUDKB6hERzm9ApLCVmWKXcbl03Gc4TdDfsiqSRILCs+H251OLJGd+iJRO+eMKIvXAVRMFPVUeDVnWh0YqdOLOSnQmvs6WSQDFH/me2i1uoP1EY0QgbPyR1MdelTmXl4UB2F5udppNrsrksrQ16rBKSvfwYQVlkVimjSchxVFPGP5GtpU/lLjfeYiECeioqswTaWAao7iqPVf9nSoxIv5F528wmK+oovbIuwhE329C1nqiOcXv6B2cttIdA5PdsPlo7H7hlsbRsWR5ppGnQ+3fHBY=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4320e745-0ceb-43ae-2ca6-08d5fcc53244
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Aug 2018 00:23:42.0765 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PU1P153MB0105
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.124.132
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Aug 2018 00:22:58 -0000

Hi,
I'm debugging a strange grub2 issue in a Linux Virtual Machine running on H=
yper-V.

I have used the latest grub code from https://git.savannah.gnu.org/git/grub=
.git:

commit c79ebcd18cf3e208e9dda5e2ae008f76c92fe451
Date:   Mon Jul 9 19:49:06 2018 +0100
i386: Don't include lib/i386/reset.c in EFI builds

and I can still reproduce the issue.

The issue is that: sometimes, after I reboot the VM, params->lfb_base is
assigned with zero in grub_linux_setup_video(). The issue can't reproduce
when I boot the VM from Powered Off state.

After spending quite some time, I managed to track the issue down to the be=
low error:

grub_linux_boot() -> grub_video_set_mode (tmp, 0, 0) -> return GRUB_ERR_NON=
E;

Please see the end of the mail for the code snippet.

1. When we enter grub_video_set_mode(), grub_video_adapter_active is NOT NU=
LL (it
points to grub_video_vbe_adapter), so grub_video_adapter_active->fini () is=
 called and
we reset grub_video_adapter_active to 0 (i.e. NULL);

2. Since 'modemask' is 0, we return GRUB_ERR_NONE after resetting
grub_video_adapter_active to NULL again;

3. In grub_linux_setup_video(), grub_video_get_driver_id() returns
GRUB_VIDEO_DRIVER_NONE, and grub_linux_setup_video() returns immediately, s=
o
params->lfb_base remains with the defaule zero value!

Questions:
1. What's the point of "grub_memset (&mode_info, 0, sizeof (mode_info))" he=
re?
It's a local variable and nobody really uses it.

2. After the comment:
  /* Valid mode found from adapter, and it has been activated.
                 Specify it as active adapter.  */
  why do we reset the 'grub_video_adapter_active' to NULL?
  It sounds wrong to reset it to NULL while we "specify it as active adapte=
r".

3. When we enter grub_video_set_mode(), grub_video_adapter_active is NOT
NULL -- how is this possible?
I think grub_video_adapter_active is set to a non-zero value only in a late=
r place
in grub_video_set_mode():
   grub_video_adapter_active =3D p;

Maybe grub_video_set_mode() has been called once, before I check the functi=
on?

I assume the grub loader's execution environment doesn't exist any more, af=
ter grub
hands over the exectuion to Linux kernel, and after Linux VM reboots, the B=
IOS starts
to run first, and then hands over the execution to grub, and grub will re-i=
nitialize its
exectuion environment from scratch.

Note: here EFI is not involved at all. This is a Linux booting from MBR.

4. What's the best way to debug grub_video_set_mode()?
  grub_dprintf() can't output anything in this function.
  Does grub support remote debugging via network?
  I know gdb can debug grub in Qemu, but here the issue looks like Hyper-V =
specific.

Looking forward to your help! Thanks in advance!!!

grub-core/video/video.c:
grub_video_set_mode (const char *modestring,
                     unsigned int modemask,
                     unsigned int modevalue)
{

  ......

  /* De-activate last set video adapter.  */
  if (grub_video_adapter_active)
    {
      /* Finalize adapter.  */
      grub_video_adapter_active->fini ();
      if (grub_errno !=3D GRUB_ERR_NONE)
        grub_errno =3D GRUB_ERR_NONE;

      /* Mark active adapter as not set.  */
      grub_video_adapter_active =3D 0;
    }

  /* Loop until all modes has been tested out.  */
  while (next_mode !=3D NULL)
    {
      ......

      /* XXX: we assume that we're in pure text mode if
         no video mode is initialized. Is it always true? */
      if (grub_strcmp (current_mode, "text") =3D=3D 0)
        {
          struct grub_video_mode_info mode_info;

          grub_memset (&mode_info, 0, sizeof (mode_info));
          if (((GRUB_VIDEO_MODE_TYPE_PURE_TEXT & modemask) =3D=3D 0)
              || ((GRUB_VIDEO_MODE_TYPE_PURE_TEXT & modevalue) !=3D 0))
            {
              /* Valid mode found from adapter, and it has been activated.
                 Specify it as active adapter.  */
              grub_video_adapter_active =3D NULL;

              /* Free memory.  */
              grub_free (modevar);

              return GRUB_ERR_NONE;
            }
        }

      ......
    }

    ......
}

Thanks,
-- Dexuan


