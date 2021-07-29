Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m91p6-0002Xw-F4
	for mharc-grub-devel@gnu.org; Thu, 29 Jul 2021 04:55:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37316)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Mislav.Stublic@logicbricks.com>)
 id 1m91p4-0002Xi-T1
 for grub-devel@gnu.org; Thu, 29 Jul 2021 04:55:22 -0400
Received: from mail.logicbricks.com ([89.201.165.134]:35386)
 by eggs.gnu.org with esmtps (TLS1.2:RSA_AES_128_CBC_SHA1:128)
 (Exim 4.90_1) (envelope-from <Mislav.Stublic@logicbricks.com>)
 id 1m91p2-0003ps-NF
 for grub-devel@gnu.org; Thu, 29 Jul 2021 04:55:22 -0400
From: =?iso-8859-2?Q?Mislav_Stubli=E6?= <Mislav.Stublic@logicbricks.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Device tree support for x86 on Linux
Thread-Topic: Device tree support for x86 on Linux
Thread-Index: AdeEVHcRxNhdOEmAT9KkpYBYTk6QxA==
Date: Thu, 29 Jul 2021 08:43:45 +0000
Message-ID: <6DF2B90AE826754EAEE52A5F86D6E41C787A312A@mail.xylon.local>
Accept-Language: en-US, hr-HR
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Received-SPF: pass client-ip=89.201.165.134;
 envelope-from=Mislav.Stublic@logicbricks.com; helo=mail.logicbricks.com
X-Spam_score_int: 0
X-Spam_score: 0.0
X-Spam_bar: /
X-Spam_report: (0.0 / 5.0 requ) SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 29 Jul 2021 08:55:23 -0000

Hi,

I am planning to add support for device tree loading on x86 with
UEFI and Linux as i understand this is currently not supported. We need
this for a board we are developing so i would test my patches in our
development environment.

I have gone through current x86 loader code and some similar use cases
so i  believe i could provide a patch but i also have some questions.

Is this a feature you would accept upstream?

As for technical questions, for this to work grub would need to set
setup_data pointer (part of setup_header for linux kernel) that points
to memory holding loaded dtb. But i'm not sure if such memory can
just be allocated with grub_zalloc or is there some other allocation
mechanism that would guarantee this will be preserved once control is
handed over to linux kernel.

Mislav


----- Disclaimer -----
This e-mail message and its attachments may contain privileged and/or confi=
dential information. Please do not read the message if You are not its desi=
gnated recipient. If You have received this message by mistake, please info=
rm its sender and destroy the original message and its attachments without =
reading or storing of any kind. Any unauthorized use, distribution, reprodu=
ction or publication of this message is forbidden.

----- Pravne napomene -----
Ova elektronicka poruka i njeni prilozi mogu sadrzavati povlastene informac=
ije i/ili povjerljive informacije. Molimo Vas da poruku ne citate ako niste=
 njen naznaceni primatelj. Ako ste ovu poruku primili greskom, molimo Vas d=
a o tome obavijestite posiljatelja i da izvornu poruku i njene privitke uni=
stite bez citanja ili bilo kakvog pohranjivanja. Svaka neovlastena upotreba=
, distribucija, reprodukcija ili priopcavanje ove poruke zabranjena je.

