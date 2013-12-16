Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VsWvz-0007Co-0b
	for mharc-grub-devel@gnu.org; Mon, 16 Dec 2013 07:06:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46909)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1VsWvp-0007A5-Fb
	for grub-devel@gnu.org; Mon, 16 Dec 2013 07:06:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1VsWvh-0006hk-Nd
	for grub-devel@gnu.org; Mon, 16 Dec 2013 07:05:53 -0500
Received: from mail3-relais-sop.national.inria.fr ([192.134.164.104]:31055)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1VsWvh-0006hf-Cw
	for grub-devel@gnu.org; Mon, 16 Dec 2013 07:05:45 -0500
X-IronPort-AV: E=Sophos;i="4.95,494,1384297200"; d="scan'208";a="41268800"
Received: from unknown (HELO type.ipv6) ([193.50.110.214])
	by mail3-relais-sop.national.inria.fr with ESMTP/TLS/DHE-RSA-AES128-SHA;
	16 Dec 2013 13:05:43 +0100
Received: from samy by type.ipv6 with local (Exim 4.80)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1VsWvf-0003JC-EV; Mon, 16 Dec 2013 13:05:43 +0100
Date: Mon, 16 Dec 2013 13:05:43 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Ian Campbell <Ian.Campbell@citrix.com>
Subject: Re: [Xen-devel] [PATCH 0/4] Turn-key PV-GRUB2 installation
Message-ID: <20131216120543.GB9840@type.bordeaux.inria.fr>
Mail-Followup-To: Samuel Thibault <samuel.thibault@ens-lyon.org>,
	Ian Campbell <Ian.Campbell@citrix.com>,
	Colin Watson <cjwatson@ubuntu.com>, grub-devel@gnu.org,
	xen-devel@lists.xen.org
References: <20131212153643.GA1431@riva.ucam.org>
	<1387194123.20076.86.camel@kazak.uk.xensource.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1387194123.20076.86.camel@kazak.uk.xensource.com>
User-Agent: Mutt/1.5.21+34 (58baf7c9f32f) (2010-12-30)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.134.164.104
Cc: grub-devel@gnu.org, Colin Watson <cjwatson@ubuntu.com>,
	xen-devel@lists.xen.org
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
X-List-Received-Date: Mon, 16 Dec 2013 12:06:00 -0000

Ian Campbell, le Mon 16 Dec 2013 11:42:03 +0000, a écrit :
> I wonder if it might be possible to chainload somehow from dom0's
> pvgrub1 to a pvgrub2 from within the guest.

I don't see any ground reason why it shouldn't be possible. I don't have
a pvgrub2 image under my hand, but pvgrub1 is able to chainload itself,
for instance.

Samuel

