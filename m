Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHgqC-0000b7-23
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 11:53:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHgqA-0000ZB-Hj
	for grub-devel@gnu.org; Mon, 07 Dec 2009 11:53:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHgq5-0000UY-A0
	for grub-devel@gnu.org; Mon, 07 Dec 2009 11:53:37 -0500
Received: from [199.232.76.173] (port=38364 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHgq4-0000UN-JQ
	for grub-devel@gnu.org; Mon, 07 Dec 2009 11:53:32 -0500
Received: from mail2-relais-roc.national.inria.fr ([192.134.164.83]:31456)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <samuel.thibault@labri.fr>)
	id 1NHgq4-0001LW-Lj
	for grub-devel@gnu.org; Mon, 07 Dec 2009 11:53:32 -0500
X-IronPort-AV: E=Sophos;i="4.47,356,1257116400"; d="scan'208";a="38162267"
Received: from unknown (HELO const.ipv6) ([193.50.110.76])
	by mail2-relais-roc.national.inria.fr with ESMTP/TLS/AES256-SHA;
	07 Dec 2009 17:53:29 +0100
Received: from samy by const.ipv6 with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1NHgq1-0002SU-38
	for grub-devel@gnu.org; Mon, 07 Dec 2009 17:53:29 +0100
Date: Mon, 7 Dec 2009 17:53:29 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091207165329.GE5040@const.bordeaux.inria.fr>
References: <20091207150831.GA8047@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20091207150831.GA8047@thorin>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: my plan for Multiboot 2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Dec 2009 16:53:38 -0000

Robert Millan, le Mon 07 Dec 2009 16:08:31 +0100, a écrit :
>   - Release a new revision of Multiboot 1, with only modifications that don't
>     alter the spec.  I.e. GRUB Legacy continues to be compliant, and we don't
>     change the signature.  These modifications would basically cope with the
>     fact that Multiboot 1 is also usable on non-BIOS platforms, take advantage
>     of modern 64-bit types to define equivalent structures, resolve some
>     ambiguities, etc.

I'm wondering about the multiboot_mod_list structure & 64bits: would
mod_start/end, cmdline and pad become 64bits?

Samuel


