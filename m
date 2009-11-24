Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCv2f-00071T-9c
	for mharc-grub-devel@gnu.org; Tue, 24 Nov 2009 08:02:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCv2d-00071E-FJ
	for grub-devel@gnu.org; Tue, 24 Nov 2009 08:02:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCv2X-0006zs-Td
	for grub-devel@gnu.org; Tue, 24 Nov 2009 08:02:46 -0500
Received: from [199.232.76.173] (port=49780 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCv2X-0006zc-5W
	for grub-devel@gnu.org; Tue, 24 Nov 2009 08:02:41 -0500
Received: from mail1-relais-roc.national.inria.fr ([192.134.164.82]:4150)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <samuel.thibault@labri.fr>)
	id 1NCv2U-0003JW-Qt
	for grub-devel@gnu.org; Tue, 24 Nov 2009 08:02:39 -0500
X-IronPort-AV: E=Sophos;i="4.47,278,1257116400"; d="scan'208";a="40701649"
Received: from unknown (HELO const.ipv6) ([193.50.110.76])
	by mail1-relais-roc.national.inria.fr with ESMTP/TLS/AES256-SHA;
	24 Nov 2009 14:02:35 +0100
Received: from samy by const.ipv6 with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1NCv2R-0001P5-Eu
	for grub-devel@gnu.org; Tue, 24 Nov 2009 14:02:35 +0100
Date: Tue, 24 Nov 2009 14:02:35 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091124130235.GA5154@const.bordeaux.inria.fr>
References: <d7ead6de0908010737x319a647eodb696abd6f6d56a@mail.gmail.com>
	<20090801150529.GD23133@thorin>
	<d7ead6de0908010813j6c39661i573f14aad16b3f56@mail.gmail.com>
	<20090802213836.GD15139@thorin>
	<d7ead6de0908021442p5168a0d7ie641a84e889c02ff@mail.gmail.com>
	<20090802224120.GJ15139@thorin>
	<d7ead6de0908140820i4898ed36v4be0dd2ad7b7c8d8@mail.gmail.com>
	<20091124112101.GA20451@fencepost.gnu.org>
	<20091124113437.GA32380@thorin> <20091124114822.GA32552@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20091124114822.GA32552@thorin>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] Don't pass filename in multiboot command line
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
X-List-Received-Date: Tue, 24 Nov 2009 13:02:47 -0000

Robert Millan, le Tue 24 Nov 2009 12:48:22 +0100, a écrit :
> On Tue, Nov 24, 2009 at 12:34:37PM +0100, Robert Millan wrote:
> > You're right.  We should have documented this better.  Perhaps by mentioning
> > it in NEWS and in the release announcement.  Sorry about that.
> 
> And in spite of that, both versions comply with the letter of the Multiboot
> specification.  Always keep in mind, when implementing a standard you must
> follow the text and not the reference implementation.  Never make any
> assumptions about what an implementation can do other than what is
> explicitly described in the text.

But when the standard doesn't say anything and thus you can't rely
on anything, you're doomed...  And thus you default to following the
reference implementation.

Samuel


