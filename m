Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VgdRP-0002mz-6S
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2013 11:37:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53257)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VgdRH-0002km-Qb
	for grub-devel@gnu.org; Wed, 13 Nov 2013 11:37:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VgdRC-000374-R7
	for grub-devel@gnu.org; Wed, 13 Nov 2013 11:37:11 -0500
Received: from smtp.citrix.com ([66.165.176.89]:24018)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VgdRC-00036C-Km
	for grub-devel@gnu.org; Wed, 13 Nov 2013 11:37:06 -0500
X-IronPort-AV: E=Sophos;i="4.93,693,1378857600"; d="scan'208";a="74102996"
Received: from accessns.citrite.net (HELO FTLPEX01CL03.citrite.net)
	([10.9.154.239])
	by FTLPIPO01.CITRIX.COM with ESMTP; 13 Nov 2013 16:37:04 +0000
Received: from [10.80.2.80] (10.80.2.80) by FTLPEX01CL03.citrite.net
	(10.13.107.80) with Microsoft SMTP Server id 14.2.342.4;
	Wed, 13 Nov 2013 11:37:03 -0500
Message-ID: <1384360619.29080.0.camel@kazak.uk.xensource.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
From: Ian Campbell <Ian.Campbell@citrix.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
Date: Wed, 13 Nov 2013 16:36:59 +0000
In-Reply-To: <527EA084.6000706@gmail.com>
References: <527EA084.6000706@gmail.com>
Organization: Citrix Systems, Inc.
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-3 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Originating-IP: [10.80.2.80]
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Wed, 13 Nov 2013 16:37:16 -0000

On Sat, 2013-11-09 at 21:52 +0100, Vladimir 'φ-coder/phcoder' Serbinenko
wrote:
> Hello, all. pvgrub2 has just became part of upstream grub as ports i386-xen and x86_64-xen.
> http://git.savannah.gnu.org/cgit/grub.git

I was just talking to some folks here and we thought this might make an
interesting topic for a talk at fosdem e.g. in the virt and iaas room.
http://lists.xen.org/archives/html/xen-devel/2013-10/msg01824.html
http://www.xenproject.org/about/events/viewevent/74-fosdem-2014-virtualization-and-iaas-devroom.html

I guess you have some interesting war stories from doing a pv port and
all the kexec/launching stuff?

Ian.




