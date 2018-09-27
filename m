Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g5b8J-00048P-W3
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2018 14:35:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41028)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1g5b8G-000482-4f
	for grub-devel@gnu.org; Thu, 27 Sep 2018 14:35:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1g5b83-00026h-5S
	for grub-devel@gnu.org; Thu, 27 Sep 2018 14:35:19 -0400
Received: from smtp-34-i6.italiaonline.it ([213.209.14.34]:35615
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@libero.it>) id 1g5b82-00025l-RP
	for grub-devel@gnu.org; Thu, 27 Sep 2018 14:35:11 -0400
Received: from venice.bhome ([84.223.214.84]) by smtp-34.iol.local with ESMTPA
	id 5b7zg9O8gq9Au5b7zgnnkz; Thu, 27 Sep 2018 20:35:09 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2014;
	t=1538073309; bh=xzrGJRbbLKGs+zuzkAnzBP4k6pBlAGhFC4Mybtf85ng=;
	h=From:To:Cc:Subject:Date;
	b=emEzrwI5iWefeCFV6IbJaNZSfeC2aOQhWyvsWWtuEwVVXWQ7DKELt7oCwWk/iu+Zn
	TQ3LcVJFt17JbxZ4JaszDhEh0co7oyiJ6ybX+G1FTrr1b6zPsnFXHlxesCBZqHumWt
	MOn5l7iPUJfLlGcCHaXzXDsCKBcMsDpqZh+Yq8GFTMQKPkaTn4SauOxMQoQqll05QX
	UmrKdmPC6/tDakLyy2lXCGYE604u5vfqI6k9kCFfPxEzEd2eNDmvWSCwoTRARWAhYA
	Xbh0N6VJNRAcpXswTXfqdUx+bMLy76VTTP5reZz/5/esIkC5twob1Bgv3BnEFy6S43
	4azr4plpXunuw==
X-CNFS-Analysis: v=2.3 cv=OoWeNB3t c=1 sm=1 tr=0
	a=8ZjQKV1YVqnHfcWpVNE1cw==:117 a=8ZjQKV1YVqnHfcWpVNE1cw==:17
	a=NnT0400YhERKIBjdJvUA:9
From: Goffredo Baroncelli <kreijack@libero.it>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH V8] Add support for BTRFS raid5/6 to GRUB
Date: Thu, 27 Sep 2018 20:34:55 +0200
Message-Id: <20180927183504.18078-1-kreijack@libero.it>
X-Mailer: git-send-email 2.19.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4wfL/vEvcNZAVkMgN0x0lqMyryNKSt8cem0CjCDzWYBv4tZcCtX00y07D11FOopKJMFRLDu8U3Bu2lulnTJmIViZxvxOV9oBPfihw1ckSb+9MHUwO8MFYG
	Cj5EEU//wkCz2E6bWUQRQAuUOpyuBGePtaj/bJUQZTlusWPZsQcgpGseuInrh0BbTemhFqRyT6wXNSu4prwBvovz2KOZMQo6iMqUwbi/HEnYLBXKzz7mjOkD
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
X-List-Received-Date: Thu, 27 Sep 2018 18:35:27 -0000


i All,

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

BR
G.Baroncelli

--
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5



