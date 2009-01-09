Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LLJZJ-00032g-Ru
	for mharc-grub-devel@gnu.org; Fri, 09 Jan 2009 10:46:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LLJZH-0002zB-M5
	for grub-devel@gnu.org; Fri, 09 Jan 2009 10:46:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LLJZF-0002wW-MW
	for grub-devel@gnu.org; Fri, 09 Jan 2009 10:46:38 -0500
Received: from [199.232.76.173] (port=39305 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LLJZF-0002wK-Ge
	for grub-devel@gnu.org; Fri, 09 Jan 2009 10:46:37 -0500
Received: from mailbigip.dreamhost.com ([208.97.132.5]:57739
	helo=homiemail-a2.g.dreamhost.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <turkersezer@tsdesign.info>) id 1LLJZF-0002Ud-4X
	for grub-devel@gnu.org; Fri, 09 Jan 2009 10:46:37 -0500
Received: from [10.0.0.30] (unknown [193.255.128.97])
	by homiemail-a2.g.dreamhost.com (Postfix) with ESMTP id 40820D2709
	for <grub-devel@gnu.org>; Fri,  9 Jan 2009 07:46:30 -0800 (PST)
From: =?iso-8859-1?q?T=FCrker_SEZER?= <turkersezer@tsdesign.info>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 9 Jan 2009 17:46:19 +0200
User-Agent: KMail/1.9.10
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<200901081659.34166.turkersezer@tsdesign.info>
	<ca0f59980901082239oa137e79ibc79f1a42c69de5c@mail.gmail.com>
In-Reply-To: <ca0f59980901082239oa137e79ibc79f1a42c69de5c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200901091746.20130.turkersezer@tsdesign.info>
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Fri, 09 Jan 2009 15:46:39 -0000

On Friday 09 January 2009 08:39:49 Bean wrote:
> If the grub menu doesn't show at all, it's probably because efi
> firmware is 64-bit, perhaps you can try the x86_64-efi version.

I couldnt compile grub2 with x86_64-efi parameter. It gives error=20
like 'configure: error: platform "x86_64-efi" is not supported for target=20
CPU "i386"' or 'CPU "x86_64"' etc.

I tried to use

=2E/configure --with-platform=3Dx86_64-efi  and
=2E/configure --with-platform=3Dx86_64-efi --target=3Dx86_64-apple


I have
32 bit Pardus Linux installed on Intel Core 2 Duo T 5750,
32 bit Pardus Linux installed on Intel Pentium Dual CPU E2180,
64 bit Fedora Linux installed on AMD Athlon 64 Proccessor 3000+ and
64 bit MacOS X Server Leopard installed on 8-core Intel Xserve.


Could you tell me how can i compile grub2 as usable and which machine is=20
suitable to compile grub2 with these parameters.


I wanna test grub2 on 64bit efi firmware and give you feedback about it. Ma=
y=20
be i can also help developing of grub with this work.

T=FCrker


