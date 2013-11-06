Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ve66m-0003r5-L5
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2013 11:37:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46518)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve66d-0003oc-Cx
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:37:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve66X-0005j3-Ee
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:37:23 -0500
Received: from smtp.citrix.com ([66.165.176.89]:24171)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve66X-0005iy-9E
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:37:17 -0500
X-IronPort-AV: E=Sophos;i="4.93,647,1378857600"; d="scan'208";a="71233988"
Received: from accessns.citrite.net (HELO FTLPEX01CL01.citrite.net)
	([10.9.154.239])
	by FTLPIPO01.CITRIX.COM with ESMTP; 06 Nov 2013 16:37:16 +0000
Received: from LONPEX01CL01.citrite.net (10.30.203.101) by
	FTLPEX01CL01.citrite.net (10.13.107.78) with Microsoft SMTP Server
	(TLS) id 14.2.342.4; Wed, 6 Nov 2013 11:37:15 -0500
Received: from [10.80.2.80] (10.30.203.1) by LONPEX01CL01.citrite.net
	(10.30.203.101) with Microsoft SMTP Server id 14.2.342.4;
	Wed, 6 Nov 2013 16:37:14 +0000
Message-ID: <1383755834.26213.137.camel@kazak.uk.xensource.com>
Subject: Re: [Xen-devel] pvgrub2 for ARM
From: Ian Campbell <Ian.Campbell@citrix.com>
To: Samuel Thibault <samuel.thibault@ens-lyon.org>
Date: Wed, 6 Nov 2013 16:37:14 +0000
In-Reply-To: <20131106163159.GF6075@type.bordeaux.inria.fr>
References: <527A3D68.30908@gmail.com>
	<20131106163159.GF6075@type.bordeaux.inria.fr>
Organization: Citrix Systems, Inc.
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-3 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Originating-IP: [10.30.203.1]
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
Cc: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>, "xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 06 Nov 2013 16:37:29 -0000

On Wed, 2013-11-06 at 17:31 +0100, Samuel Thibault wrote:
> Vladimir 'φ-coder/phcoder' Serbinenko, le Wed 06 Nov 2013 14:00:24 +0100, a écrit :
> > Are there machines for under $100 on which xen runs?
> 
> Couldn't qemu be used?

I don't believe it implements the virtualisation extensions.

Ian.



