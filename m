Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nYjNN-0001RD-LY
	for mharc-grub-devel@gnu.org; Mon, 28 Mar 2022 03:01:18 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33646)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1nYjNL-0001Oj-M0
 for grub-devel@gnu.org; Mon, 28 Mar 2022 03:01:16 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.111.102]:50616)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1nYjNE-0003Ui-D0
 for grub-devel@gnu.org; Mon, 28 Mar 2022 03:01:13 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1648450863;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=AoQ9ld3qLFasqZeaPe9F/ALJCI3/rNIVeeBgF5F7rT8=;
 b=An4CIxr+NaWOtnZglBWJvdqIwWcTygOo0ZdposGwVB7Ua5wUk0phr/DRGo5o/JoIkQyTcU
 2tyOZ0ttA5H9FdIsga3Ip4zYrsjR4z28j3q2DNmvQcwOYSh77rqCFO8AqOtPIjZ2lzZFZK
 SOf9YpYdC8fi3X9cwt7hxoG/fAZoixU=
Received: from EUR01-VE1-obe.outbound.protection.outlook.com
 (mail-ve1eur01lp2057.outbound.protection.outlook.com [104.47.1.57]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 de-mta-6-fDVLQFjeNz-OWyD3liXyQA-1; Mon, 28 Mar 2022 09:01:02 +0200
X-MC-Unique: fDVLQFjeNz-OWyD3liXyQA-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=J9WkfW6Y8odbn4pbMXj0Ozd2I2DxDb3MQLpt52eUUmWpE5ef4WYlBJitjKx+7ekxwqyQETb25XOrZkqnYw9nCIoMRmKzYQhX7tm041sWPtFR47Ex324sy4x3tyVPXrc4ljTKAe1A5ecZQDSOfO4ypUAGrkDAa9hRFM1tIs+vZkuTcocKh6ghPHHddWCQ+lYtatoyGkAZJbVF/u4rd7U19E0DnlCxyVlyfDVMArQ2IK1OqrgROVdoxmltC+NsZURNN8X6LmnRZRnQ6R1nyc1gxXxmpzmpLS782oOw/MbMBRN7svBJPLHu/yFDk15xTIGA0U8lbzxx/UV2stnKxZ2ljw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dWp9dsSrKQgtJqtBLeJF8ngUPQXlFMmmRlpRXZ64ArA=;
 b=T61sQkyomIMCoYspGs5YNBiV0dtDY2D/med4SMueOfRc3QAz3i0LZ/QWQuJpd0uw4vJAoO92WKAbG6KAJstNtYWA8zDfQr6gioGWzMfZJSBoe31QMH0w+E/ckUmhkwWl+mn6/+fYcX5H7CElSULBsfASPFcgdn+JpsQ2hs3swV3XqppXs4AIJXyTBVZTmRaALg7pOVWoSYb8lJOrecssO+mLVruD27UbQGSmk3TuTxkvcRQV5O7ra76UAoW9++6CSNCPIOehm9jf1k/14E0wYjug5vgdj0YBHavPlinqwhdcbHTbRefxK09G0qq6s1BndMc1g8AJDOq5QFYyxLHecA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by VI1PR04MB5949.eurprd04.prod.outlook.com (2603:10a6:803:da::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5102.22; Mon, 28 Mar
 2022 07:00:59 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::2d29:445:cc37:a97f]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::2d29:445:cc37:a97f%4]) with mapi id 15.20.5102.022; Mon, 28 Mar 2022
 07:00:59 +0000
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 0/3] Fix GCC 12 build error
Date: Mon, 28 Mar 2022 15:00:51 +0800
Message-ID: <20220328070054.13497-1-mchang@suse.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: HKAPR04CA0006.apcprd04.prod.outlook.com
 (2603:1096:203:d0::16) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 4edf539e-1dd4-44f4-1a06-08da1088b6c2
X-MS-TrafficTypeDiagnostic: VI1PR04MB5949:EE_
X-Microsoft-Antispam-PRVS: <VI1PR04MB5949048BE6740DBCD4D3D9C9AB1D9@VI1PR04MB5949.eurprd04.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: WqnpTtDO3wDoN7+pY9RMGeDN3UcHZjYyXilRT7Nb6jUR+oQEmPvirpg4b6p+2jaWRg3tGMk5KysE9MIQYnyomMmgpabTrCovsU2NlpmLBdlbrTRl5AQkRnCQz2elMhdSyIJHdSPeVwy+Zjf+3ef40XARwzP3SUF4GtIhPzXXUW8zqbaZhZQsAyUDXzY58u3qPxP6WpYTW7+c8K876ppvW2kCtE3L8TF9fU81wlmhKO6L0DOB8RE8eyo9kxQWefOxYTAvZFwI2F/iYqYDPlThrHdlqOVdZaJNN9kr2c6/nYz3NXmU2jEzsX/NfomcjwdgCjYiyFdq6oTPguINc91vy/FyYOW8Dmb5Q1kN2EDM643xyFxn6IR6i+lrNH+G3lHKDn0YkNZEqbpIj7UsLmN5i/9ei8bnfYJ2BirJEmsqyXEIIm7RiAnY56cmtrQxfYFPLugUUDXryBeBTzsezgS2GublIIZgU/FjPVFbSInCe0xuwDhI7FflGoOJ9zBXNxluxF4uypd70ulNYb7GAtR4WiaORTG7wjnODU9MY7Cey3ojUlIfG1x8H/FjJ8VRxNnOjPs8asib1LWAdWIjXnBWGCi15jhY2yptMxWtFDcD8FHqqMK/vTSP3TrA8uVX8QjENIRPwedJHp+yn4xrEbEf+S+TOcZOOISgG8jNwfbhttM4BGhVNgr3eNtZgcXzwb/W
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(66556008)(66476007)(66946007)(1076003)(5660300002)(6486002)(186003)(8676002)(508600001)(83380400001)(6916009)(6666004)(86362001)(316002)(2616005)(6506007)(2906002)(6512007)(8936002)(36756003)(38100700002)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?H9FbTpH/sbSY0kdzAaZWNcJR4fsvSIEMDGqygsj9HzMKdQVV5tZyDMb0mqpd?=
 =?us-ascii?Q?O8oiuVON2tObw3PTuXXOr0PHzIQWdcaiO2I1Ez5On/7fcAzWrW1Wxasaaul4?=
 =?us-ascii?Q?NQVJ08VGfZI5UuJKqBp4a+mjbNCUfqhU5AqJiXbgIZBz7LvX9Ka+v/OPTi89?=
 =?us-ascii?Q?Z99Llwu778eJ5eZsv35tdlA8W3OlftKTNRLn47CeBT6CnmmdxEARR/JgkfAL?=
 =?us-ascii?Q?B7fYtBgu1OF6VFWgtxpAIGRSEOYKVXpwdtEct60qxQicHTHPxGKuM2a7tLoT?=
 =?us-ascii?Q?MtTzL7uwk1tCNz0b4E8Crcnh/2xmRdvoQzRt1kBJUnThpofAjjSiyQFNAnxS?=
 =?us-ascii?Q?UibgEH5zs1VG4Gl5Ygdt0FqoqNnQbQ4FKtn+aQV885AHk1oDD3TQRA+usTnX?=
 =?us-ascii?Q?weNsMTvwWaJobqFAlP3NG0/7/j9s/BUfdH1T3Fu0aPGpNpk7NfJFdyODiyLO?=
 =?us-ascii?Q?BW8ntYNh4bmE5jNwzN1yKzvTJ0XowYWzgBBBOzn6z4rjBqWbrVL1OeE+UqNi?=
 =?us-ascii?Q?RsCrnuuozWg3D6LYOjgMTRYl7lhxeMaVYTFghgk2rdpaKdoONen40gg87FdK?=
 =?us-ascii?Q?BAod9zXZYcJ9AhTM4pS8C5qm93FoAB2e0ymT8rQD9ntz/s6jo7vJwBQWl43O?=
 =?us-ascii?Q?y3aaDHKjbTQRYD+fpcH5nffksWfOlPqu1TimPlcJkEnLnBGHefUXgSs6olDW?=
 =?us-ascii?Q?/VaBotflIXSru7nbn9BOTHbI9dXZA+WVAnd4ZV+L1CQtx7j7VMgdkmsjk1V/?=
 =?us-ascii?Q?Du3KL6y5csS2iqlaFCZfmEP4J7UNDElLMZWg1htL9J4GUtqdl+2JwGIabbmo?=
 =?us-ascii?Q?N1B02quPHmXb+AuImR5rxYadkb5N1+B4Eep+UsXNzhtf8iTnGooGjLmgvv7H?=
 =?us-ascii?Q?tZ/gXipkun0TgPErV/XAPRyBqvTmeN6gyIlcJam8mooEMg8VxnJwiIEzyPlB?=
 =?us-ascii?Q?/gaqUiZYBoLygFR8QqMzlVENBghWj4SE3ALSgK1d2LEjTJL3mUBccBevcdQG?=
 =?us-ascii?Q?kEDKhJVaMQqDAirnvcOHn1+KUzUD+54gQ0PAxdH0wyYQjQIUX+XBcPhnYWSU?=
 =?us-ascii?Q?fkXdK29AAvTZA9lFFKsErKEn6iQ/m3r48Z08u2EAUdwH4XlVFvA+nT4bzqzH?=
 =?us-ascii?Q?dWUSvW9/D15+fYh3P2enSO6HWOzSNfAx4dijl/r7UTc3beormPLr3Ojyvp1v?=
 =?us-ascii?Q?mva5eUts+jmvSI8/Lomhnrws3iQxOcY3cAfnQye151lu9jVZ6YOvx24x6612?=
 =?us-ascii?Q?H+8zL6lODAkkKHxWlPlGzoIgsA33C96PQKq94iHF+3d1eJ8WCoyTb/GUY/vt?=
 =?us-ascii?Q?W2P2yEdWCxAX0OeLNVLE2crKO9P2+9voQC5p5+vwAlSbU58t/VTcueeIPr62?=
 =?us-ascii?Q?Try/EyPypZm0rTYt8Ffnvx81UzvkqvgL7U0kwT19OPScomYSbl+o/EeSaQLa?=
 =?us-ascii?Q?sPS57PJFIU+351qxac3svKgCIVp8143u/7tqoSZYIYTH6MA74HRhoN0hpIQc?=
 =?us-ascii?Q?imz1S3ZARqwBktF0EwZEt5/IdtTHiIJlXDjxi2kt1YQJSwkmvLC6zmqf4R2i?=
 =?us-ascii?Q?pT8o7NXVxLuQ20JKbCyrBwkpX4fGyZXwjw+2rD0BL2SiSTNBmg2GRXGGzYD+?=
 =?us-ascii?Q?EwNTS6OA5J9huneJEMNsYwejkgOh6l0mwkiSSh3+J3IvYMD7QBd/18cz4EQO?=
 =?us-ascii?Q?N3edvXCIklSauDypW41IMmxFyr1Vmq4B/S9lsJAo2nxIa5Kr8S/zsSiG+n4U?=
 =?us-ascii?Q?VjaojDOhzYf7FZdu2gz/JqSSbdwaryUwvUj6DuPED66wMyqsyfnPw/UbrqnK?=
X-MS-Exchange-AntiSpam-MessageData-1: HbIvutDU/XmRwg==
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4edf539e-1dd4-44f4-1a06-08da1088b6c2
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Mar 2022 07:00:59.5366 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: //zFqnT7iX5fJOkCbi83Hr9D4wOpt80icQ+cp1lusT1pQGKfwTJc0kwB5xTfgk5Y
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB5949
Received-SPF: pass client-ip=194.104.111.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 28 Mar 2022 07:01:16 -0000

The tested gcc version is:

 abuild@mazu:~> gcc --version
 gcc (SUSE Linux) 12.0.1 20220307 (experimental) [revision 40c1d4a07e5798c0=
1e4364336c9617550744861d]
 Copyright (C) 2022 Free Software Foundation, Inc.
 This is free software; see the source for copying conditions.  There is NO
 warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=
.

Although it may not catch all build errors as there are quite many
combinations of cpu architecture and platform which grub supports. The
work is as far as I can get right now and I'd like to have them reviewed
before anyone running into similar problems.

v2:
Fix -Werror=3Darray-bounds array subscript 0 is outside array bounds
1. Replace null with NULL in commit message
2. Add explain to do variable shuffling in commit message
3. Change macro grub_absolute_pointer definition to include/grub/types.h
4. Use grub_addr_t as pointer type in grub_absolute_pointer
5. Use asm keyword instead of __asm__
6. Mention RELOC_HIDE() macro in the comment of grub_absolute_pointer

Thanks,
Michael

Michael Chang (3):
  mkimage: Fix dangling pointer may be used error
  Fix -Werror=3Darray-bounds array subscript 0 is outside array bounds
  reed_solomon: Fix array subscript 0 is outside array bounds

 grub-core/bus/cs5536.c                |  4 ++--
 grub-core/commands/acpi.c             |  4 ++--
 grub-core/commands/efi/loadbios.c     |  9 +++++----
 grub-core/commands/i386/pc/drivemap.c |  8 +++++---
 grub-core/commands/i386/pc/sendkey.c  | 12 ++++++------
 grub-core/disk/i386/pc/biosdisk.c     |  4 ++--
 grub-core/fs/cbfs.c                   |  2 +-
 grub-core/kern/i386/pc/acpi.c         |  4 ++--
 grub-core/kern/i386/pc/mmap.c         |  2 +-
 grub-core/lib/reed_solomon.c          |  9 +++++++++
 grub-core/loader/i386/multiboot_mbi.c |  2 +-
 grub-core/loader/multiboot_mbi2.c     |  4 ++--
 grub-core/mmap/i386/pc/mmap.c         | 26 +++++++++++++-------------
 grub-core/net/drivers/i386/pc/pxe.c   | 12 ++++++------
 grub-core/term/i386/pc/console.c      |  5 ++---
 grub-core/term/i386/pc/vga_text.c     |  6 +++---
 grub-core/term/ns8250.c               |  7 ++++++-
 grub-core/video/i386/pc/vbe.c         |  6 +++---
 include/grub/types.h                  | 24 ++++++++++++++++++++++++
 util/mkimage.c                        | 21 +++++++++++++++++++++
 20 files changed, 116 insertions(+), 55 deletions(-)

--=20
2.34.1


