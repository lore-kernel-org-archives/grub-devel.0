Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rzv0j-0006Xx-Dq
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 14:04:25 -0500
Received: from eggs.gnu.org ([140.186.70.92]:37016)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Rzv0d-0006XM-Br
	for grub-devel@gnu.org; Tue, 21 Feb 2012 14:04:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Rzv0Z-0007eK-A5
	for grub-devel@gnu.org; Tue, 21 Feb 2012 14:04:19 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:43800)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Rzv0Z-0007cC-4J
	for grub-devel@gnu.org; Tue, 21 Feb 2012 14:04:15 -0500
Received: from mail-bk0-f41.google.com (mail-bk0-f41.google.com
	[209.85.214.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 0B67B641F7
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 19:04:12 +0000 (UTC)
Received: by bkty12 with SMTP id y12so6923208bkt.0
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 11:04:10 -0800 (PST)
Received-SPF: pass (google.com: domain of floppym@gentoo.org designates
	10.205.120.132 as permitted sender) client-ip=10.205.120.132; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of floppym@gentoo.org
	designates 10.205.120.132 as permitted sender)
	smtp.mail=floppym@gentoo.org
Received: from mr.google.com ([10.205.120.132])
	by 10.205.120.132 with SMTP id fy4mr14278343bkc.23.1329851050264
	(num_hops = 1); Tue, 21 Feb 2012 11:04:10 -0800 (PST)
MIME-Version: 1.0
Received: by 10.205.120.132 with SMTP id fy4mr11553569bkc.23.1329851050158;
	Tue, 21 Feb 2012 11:04:10 -0800 (PST)
Received: by 10.204.152.213 with HTTP; Tue, 21 Feb 2012 11:04:10 -0800 (PST)
Date: Tue, 21 Feb 2012 14:04:10 -0500
Message-ID: <CAJ0EP411inWBu2Hf54O=pN81SYQW2EX09e1XgM9OjEQhyER7Jg@mail.gmail.com>
Subject: disable-libzfs configure flag (Re: Freeze on 27 February)
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Feb 2012 19:04:24 -0000

2012/2/21 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Hello, it's to announce that from 27th of February the GRUB will be froze=
n
> for 2.00 release. From that date on, no new features will be committed on=
ly
> bugfixes.
> If you have a patch which you think should be included in 2.00 you can pi=
ng
> me about it but I might answer that it's postponed after 2.00

It would be really great if you would reconsider the --disable-libzfs
flag that was proposed a few weeks ago.

We figured out my build problem, but the "automagic" dependency still
exists. If you don't add the configure flag, that means I have the
following choices for packaging the software on Gentoo Linux:

1. I can have the ebuild (package spec) depend on libzfs
unconditionally; not really an option given the experimental nature of
the library.
2. I can add a "blocker" for grub + libzfs, meaning that a user may
not install grub and libzfs at the same time.
3. I can patch configure.ac myself. This is likely the path I would take.

Having this in the 2.00 release would save me some patching at the
distro level. I can repost a clean patch if needed.

