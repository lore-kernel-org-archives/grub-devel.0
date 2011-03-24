Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q2m7K-0005uV-Fs
	for mharc-grub-devel@gnu.org; Thu, 24 Mar 2011 11:06:30 -0400
Received: from [140.186.70.92] (port=40082 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q2m7F-0005sF-NF
	for grub-devel@gnu.org; Thu, 24 Mar 2011 11:06:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1Q2m7E-0003Fo-Ny
	for grub-devel@gnu.org; Thu, 24 Mar 2011 11:06:25 -0400
Received: from mailto2.verwaltung.uni-muenchen.de ([141.84.149.7]:54813)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1Q2m7C-0003Eq-G2; Thu, 24 Mar 2011 11:06:22 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6294"; a="1914430"
X-IronPort-AV: E=Sophos;i="4.63,237,1299452400"; 
   d="scan'208";a="1914430"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout2.verwaltung.uni-muenchen.de with ESMTP;
	24 Mar 2011 16:06:18 +0100
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Thu, 24 Mar 2011 16:06:18 +0100
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F602C47A30@ex2.zuv.uni-muenchen.de>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Re: Full documentation for GRUB2
Thread-Index: AcvqNQb9F6DTwulwTayMUjk3QGU1dA==
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: <help-grub@gnu.org>,
	<grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 141.84.149.7
Cc: 
Subject: Re: Full documentation for GRUB2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Mar 2011 15:06:29 -0000

Hi Bill & Robert,

[...]
> > Is there some complete official documentation of GRUB2, or is GRUB2 =
full
> > documentation only in source code?;-)
>
> I think the Grub2 developers would welcome volunteers to help write
> documentation.

this is kind of a hen & egg problem.

I would love to help improving the documentation (as I did already for
Grub Legacy), but I have no idea where to start. Currently I see that=20
the "official" Grub Manual is in a difficult state. It appears to me
that it is a copy of the Grub Legacy manual, where some parts are
updated others are plainly wrong (due to being only copied), e.g.
the remark in the second paragraph of chapter 3 Installation
http://www.gnu.org/software/grub/manual/grub.html#Installation
where it is stated that you could install grub by running grub
itself from a floppy, which isn't possible with Grub 2 anymore.

I have no idea how I can find out how to use modules where I=20
have to guess how to use them. There was a nice remark on
by phcoder on the request list that there are usb mass storage
and uhci & ehci modules, which I tried and I was able to confirm
that insmod'ing uhci.mod and usbms.mod on a system, which is not
able to boot via bios from usb, enabled this system to boot
from usb by chainloading (usb0)+1. But it is very time consuming
and frustrating to experiment with different modules just for=20
documentation.

How can I find out more information about the modules?

Is digging into the source an option, is documentation available
there in comments? I was not able to browse source in Savannah's
Bazaar since this option is apparently broken?

BTW: I ask for mercy for cross-posting this to help-grub and grub-devel
     but I am really unsure where it should go ...

regards
--
  Bernhard Treutwein

