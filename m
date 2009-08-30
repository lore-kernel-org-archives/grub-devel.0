Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MhjPX-0000TG-V9
	for mharc-grub-devel@gnu.org; Sun, 30 Aug 2009 08:21:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MhjPW-0000Rw-7f
	for grub-devel@gnu.org; Sun, 30 Aug 2009 08:21:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MhjPR-0000RS-Hp
	for grub-devel@gnu.org; Sun, 30 Aug 2009 08:21:29 -0400
Received: from [199.232.76.173] (port=33175 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MhjPR-0000RP-B8
	for grub-devel@gnu.org; Sun, 30 Aug 2009 08:21:25 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:53555)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MhjPQ-0005rB-WC
	for grub-devel@gnu.org; Sun, 30 Aug 2009 08:21:25 -0400
Received: by bwz22 with SMTP id 22so2871178bwz.42
	for <grub-devel@gnu.org>; Sun, 30 Aug 2009 05:21:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=AC/Fk8sypNP231O9Lpe/ORDFYDvS2IKfOqVdg2pTSng=;
	b=hP3FM7SFKMAGQwJPekLQHYU77DMoo9fY8zuD6HkfA93hL1XHAJ+ACMSPKARsEsn17g
	ZcQjtkFgXqVwv2fc05mIPaigpePGckQ1ZEKgX3QLOlYwAiz8uFPZbCXKcWzMVEP/cHV0
	CxuLNhP7IBXzooek44T3/VM3qSBhz555dD9N0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=DzgtuFZRw3JXqcxZNO6C5Epr+iy2q3K/aktwlRxt8TgVMmuC3pC3G4wJtwnPYDqEmu
	yXt1YBRVewoGtcw24NVK3c4/L+zTP4YjGniwFhKlsFGpNPBS88gBCXKRmmNjkMUAwOPN
	U/HpbSVCpm0rJ9LaMeUWngOFe1jV4qadB17Jk=
MIME-Version: 1.0
Received: by 10.204.160.143 with SMTP id n15mr3068657bkx.183.1251634882858; 
	Sun, 30 Aug 2009 05:21:22 -0700 (PDT)
Date: Sun, 30 Aug 2009 14:21:22 +0200
Message-ID: <d7ead6de0908300521g49834a90j2b28a95ecff1e9c4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFC] Long environment variables.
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
X-List-Received-Date: Sun, 30 Aug 2009 12:21:30 -0000

Currently we don't have a reliable autodetector to pass hardware info
to xnu kernel.
I wanted to let user specify it through environment variables - it
allows user to e.g. correct wrong entry in dump at boot time. E.g:
XNU.DeviceProperties.0.path.0=ACPI:167985616:0
XNU.DeviceProperties.0.path.1=PCI:0:2
XNU.DeviceProperties.0.property.AAPL01,DataJustify=01000000
XNU.DeviceProperties.0.property.AAPL01,Pipe=01000000
...
But the problem is that in some dumps I recieved from users one of
variables is 64K binary.
As all values in hardware info are binaries they are all hexified.
So it makes 128K environment variable. One problem is that 'set'
floods the terminal and another problem is that source <dump> takes
noticeable time.
Solutions to consider (ideas collected over freenode):
1) make set truncate variables on output unless user passes "set -a"
or perhaps instead of displaying variable say
'%s' is %d bytes long.
unless user specifies 'set -a'
Additionally make a command loadenvfile for fast loading of environment lists.
2) Not use environment variables for this at all. Load binary dumps.
Eventually have dedicated commands to modify device-properties. This
perhaps makes faster booting too. (no hexification/dehexification).
This allows to load dumps from dumping tool without preparsing done by
userspace tool (not a real issue, dumper is userspace too).
3) Use environment variables for only part of device-properties. It's
both ad-hoc and hard to get right. I would avoid this solution.
What do you think?
-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


