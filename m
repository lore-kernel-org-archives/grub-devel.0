Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dLIsF-0006tI-30
	for mharc-grub-devel@gnu.org; Wed, 14 Jun 2017 20:42:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49020)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from
	<3DNhBWQUKCpM963SW3BB381.zB93EHy-01I183AH.BE3@flex--matthewgarrett.bounces.google.com>)
	id 1dLIsD-0006t5-LT
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:42:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from
	<3DNhBWQUKCpM963SW3BB381.zB93EHy-01I183AH.BE3@flex--matthewgarrett.bounces.google.com>)
	id 1dLIsD-00078f-55
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:42:57 -0400
Received: from mail-oi0-x249.google.com ([2607:f8b0:4003:c06::249]:35705)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from
	<3DNhBWQUKCpM963SW3BB381.zB93EHy-01I183AH.BE3@flex--matthewgarrett.bounces.google.com>)
	id 1dLIsC-00074r-VD
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:42:57 -0400
Received: by mail-oi0-x249.google.com with SMTP id v74so431156oie.2
	for <grub-devel@gnu.org>; Wed, 14 Jun 2017 17:42:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:date:message-id:subject:from:to;
	bh=OA5b67iAK5HkVBHzDTSRT1E9UE1uX0NLCBZHYOa3XHg=;
	b=IamTkTdGxHydrUro7Cvjpz/AaMrYQ4FaVIucyv7qVYOEnjxkOlQToqd5CKKW+cP9U4
	0OZ2jT6B7wjXVbyZokrH3slGOd41kjnZVR7el7nIwgwNijAcFcTjWExxcWjigRLndzmw
	JZ3yRUx0S69OBnMmauwInbAs+4Qlr/G2OLgCOJO1Ykm77JsTlXel/eNW3YXB2HGvR328
	+FWw3T9PkJO8oa7z9WHXfsTOXCM7DwyLgx/AX8ekubYzgigSqTw2RP4kyx8220JQu3z4
	RyFvvv3jU2r9ue4+yZJtUmf6ACyoMzncFUZ72u2I8TJ/HA/BWfvuVagwMX0ex0p/BydJ
	KMuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=OA5b67iAK5HkVBHzDTSRT1E9UE1uX0NLCBZHYOa3XHg=;
	b=oV/vy8sJGJ5bVJyRj9vqqDbfihloNI4vAVkPSfCZqZDVJgE+2i6sHYpiJOE7qJyYQg
	NJy8AaSZP4oaqyrhlKrV70Ryp6fKbuYd5uy6w5UN0UGxu/+6e/p8dQDq9EG9rKwxl2jn
	r7gU4GtkyT2gzVjQFNwwnoPEqW2IxYyOTeyMMgde5C3mseR1kNItx04MBNr6v3IdhZhA
	o5iscphSP3KEuY+AV6KH8rBVbgzbYsk9AOte/TfXC40NA0Uu4v53sp3JLLw83xqwGBuZ
	G7V6OFkaS9ouSYd8ht5V/nb8MP3P6TYZ3RR20Zo7HCba3WapIGckecMx2LNKOf6MaMFF
	OOxA==
X-Gm-Message-State: AKS2vOwzAtMBA1I8GsDAhS0UqTBCzArfTSdQ0X7UjySdsQ8jS+e9IXFN
	5iONos1NUIIXumCPRVI6/gmYhlqz55COsZZOIw0qq+dOazS38exP/c/n5DI9TPVGQVki2IxRNnZ
	U2WQQZtqc
MIME-Version: 1.0
X-Received: by 10.157.14.210 with SMTP id 76mr1558394otj.20.1497487372316;
	Wed, 14 Jun 2017 17:42:52 -0700 (PDT)
Date: Wed, 14 Jun 2017 17:42:42 -0700
Message-Id: <20170615004245.127430-1-mjg59@google.com>
X-Mailer: git-send-email 2.13.1.518.g3df882009-goog
Subject: Add TPM support
From: Matthew Garrett <mjg59@google.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::249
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
X-List-Received-Date: Thu, 15 Jun 2017 00:42:58 -0000

This patchset reworks my earlier TPM support to use the verifiers framework.
It only includes UEFI support right now due to the unclear copyright situation
on the BIOS code from trusted-grub.


