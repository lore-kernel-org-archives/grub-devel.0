Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2PlB-0001bd-E2
	for mharc-grub-devel@gnu.org; Mon, 26 Oct 2009 09:37:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2Pl7-0001a8-Lc
	for grub-devel@gnu.org; Mon, 26 Oct 2009 09:37:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2Pl3-0001YH-CP
	for grub-devel@gnu.org; Mon, 26 Oct 2009 09:37:17 -0400
Received: from [199.232.76.173] (port=43175 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2Pl3-0001YC-70
	for grub-devel@gnu.org; Mon, 26 Oct 2009 09:37:13 -0400
Received: from mail2-relais-roc.national.inria.fr ([192.134.164.83]:48030)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <samuel.thibault@labri.fr>)
	id 1N2Pl2-0005EO-My
	for grub-devel@gnu.org; Mon, 26 Oct 2009 09:37:13 -0400
X-IronPort-AV: E=Sophos;i="4.44,626,1249250400"; d="scan'208";a="35621916"
Received: from unknown (HELO const.ipv6) ([193.50.110.76])
	by mail2-relais-roc.national.inria.fr with ESMTP/TLS/AES256-SHA;
	26 Oct 2009 14:37:10 +0100
Received: from samy by const.ipv6 with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1N2Pl0-0000x4-0h
	for grub-devel@gnu.org; Mon, 26 Oct 2009 14:37:10 +0100
Date: Mon, 26 Oct 2009 14:37:09 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091026133709.GI4643@const.bordeaux.inria.fr>
References: <20091021181301.GA4419@const.famille.thibault.fr>
	<20091026014001.GA4518@const.famille.thibault.fr>
	<20091026014848.GA32685@thorin>
	<20091026020116.GC4518@const.famille.thibault.fr>
	<20091026123613.GA4893@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20091026123613.GA4893@thorin>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH,HURD] Fix GNU/Hurd menu entry generation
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
X-List-Received-Date: Mon, 26 Oct 2009 13:37:17 -0000

Robert Millan, le Mon 26 Oct 2009 13:36:13 +0100, a écrit :
> On Mon, Oct 26, 2009 at 03:01:16AM +0100, Samuel Thibault wrote:
> > > Did you observe wrong entry generation in grub-mkconfig?
> > 
> > I didn't try that part of my patch as there are other things that
> > prevent grub2 from working from inside GNU/Hurd itself.
> 
> Which are these?

Various things that we never took the time to implement, like
discovering disks & such.

Samuel


