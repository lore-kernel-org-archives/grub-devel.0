Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xip9L-0006fz-B0
	for mharc-grub-devel@gnu.org; Mon, 27 Oct 2014 14:36:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43564)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xip9C-0006cI-0S
	for grub-devel@gnu.org; Mon, 27 Oct 2014 14:36:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xip92-0008QX-8p
	for grub-devel@gnu.org; Mon, 27 Oct 2014 14:36:05 -0400
Received: from [50.115.112.57] (port=54875 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xip92-0008QO-3E
	for grub-devel@gnu.org; Mon, 27 Oct 2014 14:35:56 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:51399
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1Xip90-001SfU-FO; Mon, 27 Oct 2014 12:35:54 -0600
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: building grub2 on a Mac, possible bug
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAJ0EP43xy6t5x1KOBXBfh3BoQyg10UB35MO4hXH1nndrF-50fA@mail.gmail.com>
Date: Mon, 27 Oct 2014 12:35:53 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <73947B6C-E710-4A58-8813-7B85B9E32EEE@colorremedies.com>
References: <F68DA301-E98C-48C7-BA53-4FB56B1801B2@colorremedies.com>
	<20141027062419.26221a73@opensuse.site>
	<CAJ0EP43xy6t5x1KOBXBfh3BoQyg10UB35MO4hXH1nndrF-50fA@mail.gmail.com>
To: Mike Gilbert <floppym@gentoo.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 27 Oct 2014 18:36:13 -0000


On Oct 27, 2014, at 11:46 AM, Mike Gilbert <floppym@gentoo.org> wrote:

> ./configure --build=3Dx86_64-pc-linux-gnu

OK so do ./configure --build=3Dx86_64-pc-linux-gnu --platform=3Defi

?

Passing only --platform=3Defi did seem to work: it compiled and =
grub-install works.

Chris Murphy


