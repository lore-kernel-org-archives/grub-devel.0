Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MCQdO-0006O9-B9
	for mharc-grub-devel@gnu.org; Fri, 05 Jun 2009 00:02:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MCQdM-0006Nr-H5
	for grub-devel@gnu.org; Fri, 05 Jun 2009 00:02:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MCQdJ-0006N5-IQ
	for grub-devel@gnu.org; Fri, 05 Jun 2009 00:02:23 -0400
Received: from [199.232.76.173] (port=44103 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MCQdJ-0006N2-Eb
	for grub-devel@gnu.org; Fri, 05 Jun 2009 00:02:21 -0400
Received: from relay1.mail.masterhost.ru ([83.222.23.61]:11523)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <dron@osrc.info>) id 1MCQdI-00086P-Hg
	for grub-devel@gnu.org; Fri, 05 Jun 2009 00:02:21 -0400
Received: from [UNAVAILABLE] ([91.77.126.33] helo=mdf4.localnet)
	by relay1.mail.masterhost.ru with esmtp 
	envelope from <dron@osrc.info> authenticated with dron@osrc.info
	message id 1MCQd8-000OFy-Fd
	for grub-devel@gnu.org; Fri, 05 Jun 2009 08:02:10 +0400
From: Andrey Valyaev <dron@osrc.info>
Organization: Infosec
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 5 Jun 2009 08:02:00 +0400
User-Agent: KMail/1.11.3 (Linux/2.6.27-gentoo-r8; KDE/4.2.3; i686; ; )
References: <200906032352.51827.dron@osrc.info>
	<200906050007.20241.dron@osrc.info>
	<d7ead6de0906041824i3dfc7e50p180cf73a9747b2fe@mail.gmail.com>
In-Reply-To: <d7ead6de0906041824i3dfc7e50p180cf73a9747b2fe@mail.gmail.com>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="koi8-r"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200906050802.10361.dron@osrc.info>
X-SpamTest-Envelope-From: dron@osrc.info
X-SpamTest-Group-ID: 00000000
X-SpamTest-Info: Profiles 8638 [Jun 04 2009]
X-SpamTest-Info: helo_type=3
X-SpamTest-Info: {UDS BL}
X-SpamTest-Info: {DNSBL Rate: low}
X-SpamTest-Method: none
X-SpamTest-Rate: 30
X-SpamTest-Status: Not detected
X-SpamTest-Status-Extended: not_detected
X-SpamTest-Version: SMTP-Filter Version 3.0.0 [0284], KAS30/Release
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: multiboot take partial mmap
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 05 Jun 2009 04:02:24 -0000

On =F0=D1=D4=CE=C9=C3=C1 05 =C9=C0=CE=D1 2009 05:24:09 Vladimir 'phcoder' S=
erbinenko wrote:

> > Sorry, it's my bug...
> > grub2 place modules to upper pages, but grub-legasy place modules after
> > kernel.
> > I wrong check the modules location for searching temporary kernel memor=
y.
> > mmap work.
> Do you mean that memory map as passed by mainstream grub is ok?
>
> > my loader worked
> > without mmap module.
> Do you mean that you replaced grub_memory_mmap_iterate with
> grub_machine_memory_mmap_iterate? As I already said it's NOT correct.

No, i use r2242 without modification.

> Can you give me more details in a personal mail in Russian so language
> wouldn't be a problem for you?

Thank's.... :)

=2D-=20
Andrey Valyaev
http://mdf-i.blogspot.com


