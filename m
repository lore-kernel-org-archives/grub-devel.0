Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gEe1z-0001uu-1L
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2018 13:30:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50739)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1gEe1w-0001tT-8A
	for grub-devel@gnu.org; Mon, 22 Oct 2018 13:30:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1gEe1q-00075M-I8
	for grub-devel@gnu.org; Mon, 22 Oct 2018 13:30:16 -0400
Received: from smtp-34-i6.italiaonline.it ([213.209.14.34]:56096
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@libero.it>) id 1gEe1p-00070S-Rs
	for grub-devel@gnu.org; Mon, 22 Oct 2018 13:30:10 -0400
Received: from venice.bhome ([94.38.16.140]) by smtp-34.iol.local with ESMTPA
	id Ee1mgPeG98KmnEe1ngfjqd; Mon, 22 Oct 2018 19:30:07 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2014;
	t=1540229407; bh=Ru0hkDCnaRUdfL3IrkfOcBxB5HR2E5F6wMM1j3OQPrI=;
	h=From:To:Cc:Subject:Date;
	b=swILWBcHcLJt6jTlcVU8ploNSsFIo64TZvUlNJT7U3qg9dkIJfM7pMskU5utif7vZ
	Yy3jWL1ghuCUeIczWQu3ywlpd5Xj0q3l5rGLnMuqICL4na1nz6YlNxWNotyClj6PW5
	KWIPtMLio+UzS8wtdFjx3sJyhVMSDczmsy4QXrrTY1qzTbuyKY+RLrHTUbyTcf7H8q
	nWlsxlJRVjE24dBLodXYX8izMbUpX4Mu7Xz/0s8Zy05Pw1qAwiy/CCWYFlqDlKdMTh
	ehrDuofAPTcOQXaWOTWAQWbH/NoH/VogYdpcp/ds/JRmCgh1ExPmeWFVak/vjtLKE5
	glBx2xHFS8gCg==
X-CNFS-Analysis: v=2.3 cv=ZbLMyfdA c=1 sm=1 tr=0
	a=nqgIlLay6LNLiZJCVl9G2Q==:117 a=nqgIlLay6LNLiZJCVl9G2Q==:17
	a=w60_XKZnyPJrU-4HUZIA:9
From: Goffredo Baroncelli <kreijack@libero.it>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH V11] Add support for BTRFS raid5/6 to GRUB
Date: Mon, 22 Oct 2018 19:29:30 +0200
Message-Id: <20181022172938.7936-1-kreijack@libero.it>
X-Mailer: git-send-email 2.19.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4wfJvyyIplO+6vgvpWc9eEVU/vpTmFyC2IZWpGC/oFu/TCD6AVc7F1wJRYas8Fy4i9a0VVLMnEJkyQZ1jmoOkW21KYSoe23rk1f/sNZ+AkERY+91kgBPX4
	KyxjdkwbFX8hZz/jViqqxmFGnPkVLUiT5PeRRzGuvSlkHDLSB6USUglwGwuRwzSTY4wbmTiTL2mHyy/GSbE5GSLXJAi6iW4HBkA607SGXc/4br/83t8vchSZ
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 213.209.14.34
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
X-List-Received-Date: Mon, 22 Oct 2018 17:30:18 -0000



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
    a fully agreement about this text. NB: the update are relate only to
    comments
v8: - patch 2,5,6,8 received an Review-by Daniel, and were unchanged from
    the last time (only minor cleanup in the commit description requested by
    Daniel)
    - patch 1 received some adjustement to the variables description due to
      the different terminology between BTRFS and other RAID implementatio.
      Added a description for the "nparities" variable.
    - patch 3 removed some unnecessary curly brackets (change request by Daniel)
    - patch 4 received an improved commit description about why and how
      the function find_device() is changed
    - patch 7 received an update which transforms a i = 0; while(i..) i++; in
      for( i = 0..... ; i++);
    - patch 9 received an update to the comment
v9: - patch 1: update comments
    - patch 4: update commit messages
    - patch 7: added a comment about accessing an array of structs
      after another structs; changed if(err == GRUB_ERR_NONE) in if(!err)
      changed if(err != GRUB_ERR_NONE) in if(err)
v10:- patch 1: update comments (replace might with can)
    - patch 4: add a Signed off by Daniel
    - patch 7: drop an empty line; changed some text in grub_dprintf;
      reversed the logic of an if (if(!is_raid56) A else B -> if(is_raid5) B
      else A); add a space between the function name and the '('
    - patch 9: update the wording in the comment; s/raid6/RAID 6/ in 
      grub_dprintf()
v11:- patch 7: removed redundant buffers[i].data_is_valid = 0; (2x);
      updated log messages (READ FAILED instead of FAILED)

BR
G.Baroncelli



