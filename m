Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYfig-0003w3-5F
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2013 13:26:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35664)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <david.woodhouse@intel.com>) id 1VYcoN-0003It-BC
	for grub-devel@gnu.org; Tue, 22 Oct 2013 10:20:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <david.woodhouse@intel.com>) id 1VYcoI-0005qF-Dv
	for grub-devel@gnu.org; Tue, 22 Oct 2013 10:19:55 -0400
Received: from mga09.intel.com ([134.134.136.24]:15296)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <david.woodhouse@intel.com>) id 1VYcoI-0005oQ-80
	for grub-devel@gnu.org; Tue, 22 Oct 2013 10:19:50 -0400
Received: from orsmga001.jf.intel.com ([10.7.209.18])
	by orsmga102.jf.intel.com with ESMTP; 22 Oct 2013 07:16:16 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.93,535,1378882800"; d="scan'208";a="396766084"
Received: from irsmsx102.ger.corp.intel.com ([163.33.3.155])
	by orsmga001.jf.intel.com with ESMTP; 22 Oct 2013 07:19:33 -0700
Received: from irsmsx151.ger.corp.intel.com (163.33.192.59) by
	IRSMSX102.ger.corp.intel.com (163.33.3.155) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Tue, 22 Oct 2013 15:18:52 +0100
Received: from irsmsx105.ger.corp.intel.com ([169.254.7.75]) by
	IRSMSX151.ger.corp.intel.com ([169.254.4.252]) with mapi id
	14.03.0123.003; Tue, 22 Oct 2013 15:18:52 +0100
From: "Woodhouse, David" <david.woodhouse@intel.com>
To: Ian Campbell <ian.campbell@citrix.com>, Konrad Rzeszutek Wilk
	<konrad.wilk@oracle.com>
Subject: Re: EFI and multiboot2 devlopment work for Xen
Thread-Topic: EFI and multiboot2 devlopment work for Xen
Thread-Index: AQHOzl025cADmYb3WkedBDuSo7z4BJn/HKwAgABUwACAAPKqAIAAAVcAgAAD9ICAAAPxgIAAPmUAgAAC24CAABf4ug==
Date: Tue, 22 Oct 2013 14:18:52 +0000
Message-ID: <7gf8ufyngxh0extp8a0ifnrp.1382451526144@email.android.com>
References: <20131021125756.GA3626@debian70-amd64.local.net-space.pl>
	<20131021135437.GD1283@fenchurch.internal.datastacks.com>
	<20131021185758.GD3626@debian70-amd64.local.net-space.pl>
	<1382433990.1657.66.camel@hastur.hellion.org.uk>
	<5266620602000078000FCA48@nat28.tlf.novell.com>
	<1382435127.1657.70.camel@hastur.hellion.org.uk>
	<526668A502000078000FCA7B@nat28.tlf.novell.com>
	<20131022134252.GA27302@phenom.dumpdata.com>,
	<1382449985.18283.12.camel@hastur.hellion.org.uk>
In-Reply-To: <1382449985.18283.12.camel@hastur.hellion.org.uk>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 134.134.136.24
X-Mailman-Approved-At: Tue, 22 Oct 2013 13:26:12 -0400
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, "keir@xen.org" <keir@xen.org>,
	Jan Beulich <JBeulich@suse.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	"ross.philipson@citrix.com" <ross.philipson@citrix.com>,
	"boris.ostrovsky@oracle.com" <boris.ostrovsky@oracle.com>,
	"Maliszewski, Richard L" <richard.l.maliszewski@intel.com>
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
X-List-Received-Date: Tue, 22 Oct 2013 14:20:00 -0000


> I wonder why Linux can't make the EFI calls to fetch them itself?

It can. It does. It prefers to. This is what the "EFI boot stub" is all abo=
ut. But grub2 is crack-inspired and likes to do all kinds of crap that it s=
houldn't. It is an exercise in complexity for complexity's sake. The 'linux=
efi' method is actually not really Linux-specific; it just boots an EFI exe=
cutable (which the bzImage *is* when compiled that way).

Seriously, forget bootloaders (especially grub2) and make it a COFF/PE exec=
utable.  Then everything should just work, including Secure Boot etc.

And bootloaders can still load that, of course.

--
dwmw2
(Apologies for HTML and top-posting; Android mailer is broken.)



-------- Original message --------
From: Ian Campbell <ian.campbell@citrix.com>
Date: 22/10/2013 2:53 PM (GMT+00:00)
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: Jan Beulich <JBeulich@suse.com>,ross.philipson@citrix.com,stefano.stabe=
llini@eu.citrix.com,grub-devel@gnu.org,"Woodhouse, David" <david.woodhouse@=
intel.com>,"Maliszewski, Richard L" <richard.l.maliszewski@intel.com>,xen-d=
evel@lists.xen.org,boris.ostrovsky@oracle.com,Daniel Kiper <daniel.kiper@or=
acle.com>,Peter Jones <pjones@redhat.com>,linux-kernel@vger.kernel.org,keir=
@xen.org
Subject: Re: EFI and multiboot2 devlopment work for Xen


On Tue, 2013-10-22 at 09:42 -0400, Konrad Rzeszutek Wilk wrote:

> Looking at the Fedora GRUB2 source, the 'struct linux_kernel_header' is d=
efined
> in the linux/Documentation/x86/boot.txt and hpa is pretty strict
> about making it backwards compatible. It also seems to support Xen!
>
> (Interestingly enough we do have this structure in the code: see
> setup_header in arch/x86/bzimage.c)

There will be another usage in tools/libxc/...bzimage too

FWIW I think we only use this stuff for the magic number/version and the
payload_offset/length fields, which we do in order to extract the
payload (ELF file) for booting dom0 and domU. It's not AFAIK used for
booting Xen itself or lets say, that's not why I added it ;-)).

> Which in the GRUB2 is being constructed by parsing the EFI
> data structures. But Linux concentrates on the EFI parts and mostly
> ignores the rest. So this is more about passing those EFI values
> downstream.

I wonder why Linux can't make the EFI calls to fetch them itself?

Ian.


