Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMubs-0001Bi-Go
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 07:49:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33847)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=849b1dda4=roger.pau@citrix.com>)
	id 1gMubq-00019s-F9
	for grub-devel@gnu.org; Wed, 14 Nov 2018 07:49:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=849b1dda4=roger.pau@citrix.com>)
	id 1gMubk-00010J-JJ
	for grub-devel@gnu.org; Wed, 14 Nov 2018 07:49:29 -0500
Received: from smtp.eu.citrix.com ([185.25.65.24]:47721)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=849b1dda4=roger.pau@citrix.com>)
	id 1gMubk-0000zY-BB
	for grub-devel@gnu.org; Wed, 14 Nov 2018 07:49:24 -0500
X-IronPort-AV: E=Sophos;i="5.56,232,1539648000"; d="scan'208";a="81843468"
Date: Wed, 14 Nov 2018 13:49:16 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@citrix.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
CC: Juergen Gross <jgross@suse.com>, <hans@knorrie.org>, <grub-devel@gnu.org>, 
	<phcoder@gmail.com>, <xen-devel@lists.xen.org>
Subject: Re: [Xen-devel] [PATCH v4 12/19] xen: add PCI MMIO areas to memory map
Message-ID: <20181114124916.7rsijjparzqdc3hr@mac>
References: <20181102123738.16395-1-jgross@suse.com>
	<20181102123738.16395-13-jgross@suse.com>
	<20181109191457.GF4363@olila.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20181109191457.GF4363@olila.i.net-space.pl>
User-Agent: NeoMutt/20180716
X-ClientProxiedBy: AMSPEX02CAS02.citrite.net (10.69.22.113) To
	AMSPEX02CL02.citrite.net (10.69.22.126)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 185.25.65.24
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Nov 2018 12:49:31 -0000

On Fri, Nov 09, 2018 at 08:14:57PM +0100, Daniel Kiper wrote:
> On Fri, Nov 02, 2018 at 01:37:31PM +0100, Juergen Gross wrote:
> > Add possible PCI space MMIO areas as "Reserved" to the memory map in
> > order to avoid using those areas for special Xen pages later.
> >
> > Signed-off-by: Juergen Gross <jgross@suse.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> but I would like to
> here something from Roger here too.

I've almost missed this one, could you please Cc me next time?

Thanks, Roger.

