Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PW9Pz-0004TT-9p
	for mharc-grub-devel@gnu.org; Fri, 24 Dec 2010 10:18:55 -0500
Received: from [140.186.70.92] (port=35727 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PVjw6-0005Fp-2X
	for grub-devel@gnu.org; Thu, 23 Dec 2010 07:06:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1PVjw4-0000ZB-Me
	for grub-devel@gnu.org; Thu, 23 Dec 2010 07:06:21 -0500
Received: from mtaout03-winn.ispmail.ntl.com ([81.103.221.49]:43200)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1PVjw4-0000XS-A5
	for grub-devel@gnu.org; Thu, 23 Dec 2010 07:06:20 -0500
Received: from aamtaout04-winn.ispmail.ntl.com ([81.103.221.35])
	by mtaout03-winn.ispmail.ntl.com
	(InterMail vM.7.08.04.00 201-2186-134-20080326) with ESMTP id
	<20101223120604.CULF23441.mtaout03-winn.ispmail.ntl.com@aamtaout04-winn.ispmail.ntl.com>;
	Thu, 23 Dec 2010 12:06:04 +0000
Received: from hopkins.hellion.org.uk ([86.26.0.126])
	by aamtaout04-winn.ispmail.ntl.com
	(InterMail vG.3.00.04.00 201-2196-133-20080908) with ESMTP id
	<20101223120604.XNIU25656.aamtaout04-winn.ispmail.ntl.com@hopkins.hellion.org.uk>;
	Thu, 23 Dec 2010 12:06:04 +0000
Received: from firewall.ctxuk.citrix.com ([62.200.22.2] helo=[10.80.2.42])
	by hopkins.hellion.org.uk with esmtpsa
	(SSL3.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.69)
	(envelope-from <ijc@hellion.org.uk>)
	id 1PVjvj-0005QA-T0; Thu, 23 Dec 2010 12:06:02 +0000
From: Ian Campbell <ijc@hellion.org.uk>
To: Colin Watson <cjwatson@ubuntu.com>
In-Reply-To: <20101223115616.GF12396@riva.ucam.org>
References: <20101223092315.15724.12376.reportbug@localhost.localdomain>
	<20101223115616.GF12396@riva.ucam.org>
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 23 Dec 2010 12:05:53 +0000
Message-ID: <1293105953.22419.15.camel@zakaz.uk.xensource.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 62.200.22.2
X-SA-Exim-Mail-From: ijc@hellion.org.uk
X-SA-Exim-Version: 4.2.1 (built Wed, 25 Jun 2008 17:14:11 +0000)
X-SA-Exim-Scanned: Yes (on hopkins.hellion.org.uk)
X-Cloudmark-Analysis: v=1.1 cv=X0sWjjQ37bMP4yB/pNNinY3VxVB2n/hmdAjhihaCFGs=
	c=1 sm=0 a=4e_cuw7GejIA:10 a=IkcTkHD0fZMA:10 a=AZfGcq7nAAAA:8
	a=4ng9-blHnQQ1Dy3BEE4A:9 a=qylTUL4zmu650lyzHp8A:7
	a=3JmdqP9ZPhKd0kVbTkqtXu6dx00A:4 a=QEXdDO2ut3YA:10
	a=HpAAvcLHHh0Zw7uRqdWCyQ==:117
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
X-Mailman-Approved-At: Fri, 24 Dec 2010 10:18:53 -0500
Cc: grub-devel@gnu.org, 607867-forwarded@bugs.debian.org
Subject: Re: Bug#607867: grub-common: shouty "XEN" in menu items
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
X-List-Received-Date: Thu, 23 Dec 2010 12:06:23 -0000

On Thu, 2010-12-23 at 11:56 +0000, Colin Watson wrote:
> Could you please provide a ChangeLog entry for upstream?

Sure. How about:

2010-12-23  Ian Campbell <ijc@hellion.org.uk>
        * util/grub.d/20_linux_xen.in: Correctly capitalize Xen and
        reorder menu item wording to make it clearer that this entry
        will launch Xen.

> > Although the string is processed with gettext_quoted it doesn't appear to be
> > translated anywhere (or at least I couldn't find where).
> 
> I'm not sure about unstable, but at least the version of GRUB in
> experimental has translations of messages in util/grub.d/.

Ah, I was looking in the upstream bzr. In the Debian bzr the only use of
the old string is in po/grub.pot but not in any po/??.po so I don't
think there is any update required here.

Thanks,
Ian.

-- 
Ian Campbell
Current Noise: Nuclear Assault - Brain Death

Banacek's Eighteenth Polish Proverb:
	The hippo has no sting, but the wise man would rather be sat upon
	by the bee.


