Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fHDf8-0008AE-66
	for mharc-grub-devel@gnu.org; Fri, 11 May 2018 15:25:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38327)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fHDf3-0007r8-Et
	for grub-devel@gnu.org; Fri, 11 May 2018 15:25:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fHDey-0001t9-Hv
	for grub-devel@gnu.org; Fri, 11 May 2018 15:25:01 -0400
Received: from mail-wr0-x22c.google.com ([2a00:1450:400c:c0c::22c]:39457)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fHDey-0001sM-Au
	for grub-devel@gnu.org; Fri, 11 May 2018 15:24:56 -0400
Received: by mail-wr0-x22c.google.com with SMTP id q3-v6so6346069wrj.6
	for <grub-devel@gnu.org>; Fri, 11 May 2018 12:24:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id;
	bh=7hBsrSwQw31iELceV43o2tF4tsCs5PqW3DZI3hqZy1I=;
	b=UVm2Ul+zzccEJ9f1D+qKmz4K7h+AD0B7Bq+gxf3egOQ3M6Y5T6daMXq8Oqc7QK6nIU
	4lwcVabPlp+MEUYmo9HTr1LQHAfVOXbZBYPpgJWQAfgsOyyfCYZpjCfeXuU+YAG4oU5h
	7OTjp+dCgPCuqhHEdxXhaPRTPaNmA19/8Us8f7kZI/fnXOSstN+Q7kXxd9ptN0oidOKC
	nV43f70ADO7dLdF0gQslXqT1IBu+Tzm0Op0WYnNfVAxAJTYIcL7DJDh8QZUusbaBirKW
	xfVFc8QD1/LQ9aTdGTw5JXj2Go47xpxGwHcKAypAlirwepygQ15/JMFOILWqQAAShki2
	1V/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id;
	bh=7hBsrSwQw31iELceV43o2tF4tsCs5PqW3DZI3hqZy1I=;
	b=VTH2EmNae0KIL2XxO3s77WshStVFP4C1riMckwfUX0N/ki/bZHqaatu/XTLtFz3ZUV
	mhhVbOhh4dPH2OvRutoJtX5JWNz0NUOocPe9N7/TZzvw9rlw38562BLzf7WzTi8af2Zb
	T/8oq5SIzs1USG5m5ld+tzrg13CpNMB6Ty/lztbV7R1i9HSgxJalQnXDPuftK8q2KQ7j
	rzgWY1Fo8scCg0kQr3eVWGAZ0fPBPHNkPnOWTg27ZK4SURi9qNP3j0/+6F3vCXsMX4gm
	hCWmxw42bddKd5LSg2F8C6olAJnA6TSA1wJ1Fu9vgdm8/+5aOgS92r/RDhkbGP5Wdv8A
	KOjw==
X-Gm-Message-State: ALKqPwc2Mj/h9sTQegH5rnkK3vkrCPqmMR6wkDLohoEV1iqNEb86yCQD
	NdoAIQ/UPz+iPfy+DB7gcfkfWw==
X-Google-Smtp-Source: AB8JxZpZfUwm13b3Xo0aeKjzUIUjEE/s9Yy7HiHYciavMtth2UahkoU8HNjktZF4zV+daXx325dnrg==
X-Received: by 2002:adf:e447:: with SMTP id t7-v6mr194616wrm.143.1526066693613;
	Fri, 11 May 2018 12:24:53 -0700 (PDT)
Received: from venice.bhome (94-38-18-100.adsl-ull.clienti.tiscali.it.
	[94.38.18.100]) by smtp.gmail.com with ESMTPSA id
	m134-v6sm3495664wmg.13.2018.05.11.12.24.52
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 11 May 2018 12:24:52 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Subject: [PATCH V2] Add support for BTRFS raid5/6 to GRUB
Date: Fri, 11 May 2018 21:24:38 +0200
Message-Id: <20180511192446.15942-1-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22c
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
X-List-Received-Date: Fri, 11 May 2018 19:25:04 -0000




Hi All,

the aim of this patches set is to provide support for a BTRFS raid5/6
filesystem in GRUB.

The first patch, implements the basic support for raid5/6. I.e this works when
all the disks are present.

The next 4 patches, are preparatory ones.

The 6th patch implements the raid5 recovery for btrfs (i.e. handling the
disappearing of 1 disk).
The 7th patch makes the code for handling the raid6 recovery more generic.
The last one implements the raid6 recovery for btrfs (i.e. handling the
disappearing up to two disks).

I tested the code in grub-emu, and it works (for me) both with all the disks,
and with some disks missing. I checked the crc32 calculated from grub and
from linux and these matched. Finally I checked if the support for md raid6 
still works properly, and it does (with all the drives and with up to 2 drives
missing)

Comments are welcome.

Changelog
v1: initial support for btrfs raid5/6. No recovery allowed
v2: full support for btrfs raid5/6. Recovery allowed
v3: some minor cleanup suggested by Daniel Kiper; reusing the
    original raid6 recovery code of grub


BR
G.Baroncelli


