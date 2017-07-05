Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dSriT-0006iB-Bm
	for mharc-grub-devel@gnu.org; Wed, 05 Jul 2017 17:20:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41558)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from
	<3AVhdWQUKCvYkhe37emmejc.amkepsZ-bctcjels.mpe@flex--matthewgarrett.bounces.google.com>)
	id 1dSriR-0006eV-1G
	for grub-devel@gnu.org; Wed, 05 Jul 2017 17:20:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from
	<3AVhdWQUKCvYkhe37emmejc.amkepsZ-bctcjels.mpe@flex--matthewgarrett.bounces.google.com>)
	id 1dSriQ-0007ce-DX
	for grub-devel@gnu.org; Wed, 05 Jul 2017 17:20:06 -0400
Received: from mail-pf0-x249.google.com ([2607:f8b0:400e:c00::249]:36107)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from
	<3AVhdWQUKCvYkhe37emmejc.amkepsZ-bctcjels.mpe@flex--matthewgarrett.bounces.google.com>)
	id 1dSriQ-0007bI-7J
	for grub-devel@gnu.org; Wed, 05 Jul 2017 17:20:06 -0400
Received: by mail-pf0-x249.google.com with SMTP id z6so78476pfk.3
	for <grub-devel@gnu.org>; Wed, 05 Jul 2017 14:20:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:date:message-id:subject:from:to;
	bh=xNbVejz0rMTI+fvr/Eg2huPAUvilGilc6EpM+i3NOvA=;
	b=p2334RReaGYdDMaqVWiWuqOZD5mUZJXRHXKfEopfZWRQo/B+XhEf3D198ABP+dt2Yd
	XtxOp1cZ16bWkObvkE8prixwTvLVhC9f4/3VxlpL5GS1IUC50PHkAPP0Hbvdn2amJqx3
	OUYWJYW5mghXvjAAPUjDCe9ilYFvbzbyYalT2vcnSjS3sd196hVQhqAWG55mO5xnotVL
	fYIChx0M909+UerWv4ejltPVN1aepQf7HK/hfa0+vkS4YOtO840HT2u6QRg3XIgjk/aE
	tyDU0RjzV97yMAreOgv0oJw4pZosk98R+d9nd8HHK24ENd41NLFSzkmREqbdtwhzuyLz
	zu+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=xNbVejz0rMTI+fvr/Eg2huPAUvilGilc6EpM+i3NOvA=;
	b=IrDkPvWGuYFfDu0/D8KFZqNwKacrNUUWPdTbw3eJiEd2YUW7fP+nb54l/J6qaXVsi0
	lZXNVamafBvy75LvopWpacLM8qRW82ZcqWeYMSKqc9L9i+KG1zJ2VPkzVmT3Ki29MF9z
	LNPMZDiN5F5eFYwKm3nYxiVXkYbu/tfxN6AtBbTHaZrqu9Q9Rdfa+ctpzfBtGu2DNe31
	x70jSeYvorK66moq4vtnTjfJlg7cjqxVfvul48S2t84OD8mgqUk2bpET6sBRgIFqN4Xh
	G3/SOjUNJ3aadJVsZK5YjIDVgJNOYnJqEBzDaal2nNm7Vhr2vlrYAvkYDIadYs+CdvZh
	tyVA==
X-Gm-Message-State: AIVw112Lh61XgJODI66XOC1VsaXg0QTLYabdc/4+YSkZYhbM+uW1kuQE
	uYiFnNwUImn+AjUlbTUFqcGuH4HitIJay8/9xiwZh5ozD8FXzRFIu8JXjemCnd4o7vFHZEVA9SI
	BZtTp0unG
MIME-Version: 1.0
X-Received: by 10.99.157.11 with SMTP id i11mr125115pgd.165.1499289601894;
	Wed, 05 Jul 2017 14:20:01 -0700 (PDT)
Date: Wed,  5 Jul 2017 14:19:55 -0700
Message-Id: <20170705211957.116885-1-mjg59@google.com>
X-Mailer: git-send-email 2.13.2.725.g09c95d1e9-goog
Subject: Add TPM measured boot support
From: Matthew Garrett <mjg59@google.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c00::249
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
X-List-Received-Date: Wed, 05 Jul 2017 21:20:08 -0000

This patchset extends the verifier framework to support verifying commands
executed by Grub, and makes use of this to add support for measuring files
and commands executed by grub into the TPM on UEFI-based systems.


