Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2hPg-0000pW-8K
	for mharc-grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34613)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1g2hPd-0000p5-Ty
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1g2hPX-0008Hl-U5
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:19 -0400
Received: from smtp-33-i6.italiaonline.it ([213.209.14.33]:33949
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@libero.it>) id 1g2hPV-0008DM-PJ
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:13 -0400
Received: from venice.bhome ([94.38.18.13]) by smtp-33.iol.local with ESMTPA
	id 2hPRgg79sQGOz2hPSgVZoo; Wed, 19 Sep 2018 20:41:10 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2014;
	t=1537382470; bh=bc/4m3lul6X+6OU3QzVJJT5O8SNZp7sZNMRd0VmzuL0=;
	h=From:To:Cc:Subject:Date;
	b=e1yQ9Q7SdgLtb8gVs4mU/wQGWfay5Aa8LGiSKOEJN/Cmlsvpnnnw+paA/eezDQ2M5
	F0hXhhIehCDqgICNIOcp6Lf3V5eRKsfuxhrnzXmG5bXb9Pq2AdmbwGA2KlNXVFaLX1
	50QYtYFVu+XbGUHADIFLNKmN6huDpe8VopUMaR1//rZB51QyDDkDY+YwOAtE6sjZND
	MyeKqlce/WOlGDb8N0N4rMrF+OuIhKSfki4X4wGQcgX5qWJBSdyjppPZIE6PKQ0UTb
	pwt8ilQzeE+13LnE8pn7W1kMf6yyyob04mekyv4qLum6qCWYVu1if2UwxTwXSr/fkp
	1zymC/1N43u3Q==
X-CNFS-Analysis: v=2.3 cv=OvCeNB3t c=1 sm=1 tr=0
	a=y+pHRDKYf/eurU+tzaSv/w==:117 a=y+pHRDKYf/eurU+tzaSv/w==:17
	a=9GcSug6pxlrLhB0owmQA:9
From: Goffredo Baroncelli <kreijack@libero.it>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH V7] Add support for BTRFS raid5/6 to GRUB
Date: Wed, 19 Sep 2018 20:40:31 +0200
Message-Id: <20180919184040.22540-1-kreijack@libero.it>
X-Mailer: git-send-email 2.19.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4wfAV+F/4m+604L19LSweNl+e5JWUNxmqOYTVG2TlEM2VCbvmdDl+OrBiNMGYi3JdcMpa+HjsKmungD/BuaJRUSoyfiNdD3mQIuOAwJ8/NMz/C1GQn1x6k
	wFdd72nmbHeH+y7LICpd6JvjjCEtsxdlX2FELp1H0V/W+uL+Yi603ySgl/ER0pRDBwNjfYNGIZJFicTmRYFuYtcqJ5ROGZhOkIgRq5CpD2NRhmENQXhyLxyf
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 213.209.14.33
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
X-List-Received-Date: Wed, 19 Sep 2018 18:41:22 -0000





Hi All,

the aim of this patches set is to provide support for a BTRFS raid5/6
filesystem in GRUB.

The first patch, implements the basic support for raid5/6. I.e this works when
all the disks are present.

The next 5 patches, are preparatory ones.

The 7th patch implements the raid5 recovery for btrfs (i.e. handling the
disappearing of 1 disk).
The 8th patch makes the code for handling the raid6 recovery more generic.
The last one implements the raid6 recovery for btrfs (i.e. handling the
disappearing up to two disks).

I tested the code in grub-emu, and it works both with all the disks,
and with some disks missing. I checked the crc32 calculated from grub and
from linux and these matched. Finally I checked if the support for md raid6
still works properly, and it does (with all drives and with up to 2 drives
missing)

Comments are welcome.

Changelog
v1: initial support for btrfs raid5/6. No recovery allowed
v2: full support for btrfs raid5/6. Recovery allowed
v3: some minor cleanup suggested by Daniel Kiper; reusing the
    original raid6 recovery code of grub
v4: Several spell fix; better description of the RAID layout
    in btrfs, and the variables which describes the stripe
    positioning; split the patch #5 in two (#5 and #6)
v5: Several spell fix; improved code comment in patch #1, small
    clean up in the code
v6: Small cleanup; improved the wording in the RAID6 layout
    description; in the function raid6_recover_read_buffer() avoid
    a unnecessary memcpy in case of invalid data;
v7: - patch 2,3,5,6,8 received an Review-by Daniel, and were unchanged from
    the last time (only minor cleanup in the commit description requested by
    Daniel)
    - patch 7 received some small update rearranging a for(), and some
    bracket around if()
    - patch 4, received an update message which explains better why NULL
    is stored in data->devices_attached[]
    - patch 9, received a blank line to separate better a code line from
    a previous comment. A description of 'parities_pos' was added
    - patch 1, received a major update about the variable meaning description
    in the comment. However I suspect that we need some further review to reach
    a fully agreement about this text. NB: the update are relate only to comments

BR
G.Baroncelli

--
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5



