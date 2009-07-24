Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUJPQ-0007QW-Ms
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2009 07:57:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUJPP-0007PU-Bv
	for grub-devel@gnu.org; Fri, 24 Jul 2009 07:57:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUJPK-0007NA-4v
	for grub-devel@gnu.org; Fri, 24 Jul 2009 07:57:54 -0400
Received: from [199.232.76.173] (port=46842 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUJPJ-0007N1-Tp
	for grub-devel@gnu.org; Fri, 24 Jul 2009 07:57:49 -0400
Received: from mail3-relais-sop.national.inria.fr ([192.134.164.104]:61221)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <samuel.thibault@labri.fr>)
	id 1MUJPJ-0001ec-7A
	for grub-devel@gnu.org; Fri, 24 Jul 2009 07:57:49 -0400
X-IronPort-AV: E=Sophos;i="4.43,263,1246831200"; d="scan'208";a="31643719"
Received: from unknown (HELO const) ([193.50.110.133])
	by mail3-relais-sop.national.inria.fr with ESMTP/TLS/AES256-SHA;
	24 Jul 2009 13:57:45 +0200
Received: from samy by const with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1MUJPF-0006eR-Au
	for grub-devel@gnu.org; Fri, 24 Jul 2009 13:57:45 +0200
Date: Fri, 24 Jul 2009 13:57:45 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090724115745.GA17465@const.bordeaux.inria.fr>
References: <1248436320.3510.22.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1248436320.3510.22.camel@fz.local>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [Fwd: Bug#532202: grub-pc: behaves strange in virtualbox with a
	disk > 2 TB]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 24 Jul 2009 11:57:55 -0000

Hello,

This is most probably a bug of the BIOS.  I had pushed to bochs' BIOS
a patch to implement LBA48 so as to overcome the LBA28 limitation
(2^28*512 = 128GB), but it still has a 2^32 sectors limitation as all
computations are done with 32bit integers, that's 2TB...

Samuel


