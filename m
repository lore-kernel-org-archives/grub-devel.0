Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYerx-0004t4-Oa
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2013 12:31:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41241)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VYerq-0004sI-7t
	for grub-devel@gnu.org; Tue, 22 Oct 2013 12:31:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VYerk-0000LZ-5e
	for grub-devel@gnu.org; Tue, 22 Oct 2013 12:31:38 -0400
Received: from smtp02.citrix.com ([66.165.176.63]:15898)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VYerk-0000LP-0y
	for grub-devel@gnu.org; Tue, 22 Oct 2013 12:31:32 -0400
X-IronPort-AV: E=Sophos;i="4.93,549,1378857600"; d="scan'208";a="63441964"
Received: from accessns.citrite.net (HELO FTLPEX01CL02.citrite.net)
	([10.9.154.239])
	by FTLPIPO02.CITRIX.COM with ESMTP; 22 Oct 2013 16:31:31 +0000
Received: from [127.0.0.1] (10.80.16.47) by smtprelay.citrix.com
	(10.13.107.79) with Microsoft SMTP Server id 14.2.342.4;
	Tue, 22 Oct 2013 12:31:28 -0400
Message-ID: <1382459475.18283.36.camel@hastur.hellion.org.uk>
Subject: Re: EFI and multiboot2 devlopment work for Xen
From: Ian Campbell <ian.campbell@citrix.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
Date: Tue, 22 Oct 2013 17:31:15 +0100
In-Reply-To: <5266A716.6030908@gmail.com>
References: <5266620602000078000FCA48@nat28.tlf.novell.com>
	<1382435127.1657.70.camel@hastur.hellion.org.uk>
	<526668A502000078000FCA7B@nat28.tlf.novell.com>
	<20131022134252.GA27302@phenom.dumpdata.com>
	<20131022144309.GA18547@phenom.dumpdata.com>
	<1382455537.8512.11.camel@shinybook.infradead.org>
	<20131022153258.GA12260@srcf.ucam.org>
	<1382456560.8512.24.camel@shinybook.infradead.org>
	<20131022160146.GH3626@debian70-amd64.local.net-space.pl>
	<1382458083.18283.34.camel@hastur.hellion.org.uk>
	<20131022161444.GJ3626@debian70-amd64.local.net-space.pl>
	<5266A716.6030908@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-4+b1 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	"keir@xen.org" <keir@xen.org>, "Woodhouse,
	David" <david.woodhouse@intel.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	Matthew Garrett <mjg59@srcf.ucam.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	Jan Beulich <JBeulich@suse.com>,
	"ross.philipson@citrix.com" <ross.philipson@citrix.com>, "Maliszewski, 
	Richard L" <richard.l.maliszewski@intel.com>,
	"boris.ostrovsky@oracle.com" <boris.ostrovsky@oracle.com>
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
X-List-Received-Date: Tue, 22 Oct 2013 16:31:44 -0000

On Tue, 2013-10-22 at 18:25 +0200, Vladimir 'φ-coder/phcoder' Serbinenko
wrote:
> On 22.10.2013 18:14, Daniel Kiper wrote:
> >> > Are you (going to be) in Edinburgh? Matthew was just explaining a bunch
> >> > of this stuff to me, it might be useful for you to get it from the
> >> > horses mouth instead of laundered through my brain (which is a bit
> >> > addled afterwards ;-)).
> What and when happens in Edinburgh?

LinuxCon right now and Xen Summit on Thursday+Friday this week.

>  It's close enough to me and I might
> be able to free myself if it's for collaboration with xen.

I suppose it is too short notice :-/

>  I'd also like
> to discuss grant tables version issue for pvgrub2 (which is almost ready)

Cool!

Ian.



