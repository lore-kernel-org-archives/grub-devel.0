Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTscD-0006yD-AX
	for mharc-grub-devel@gnu.org; Fri, 15 Jun 2018 13:34:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57925)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wjt@endlessm.com>) id 1fTscB-0006wx-VN
	for grub-devel@gnu.org; Fri, 15 Jun 2018 13:34:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wjt@endlessm.com>) id 1fTsc8-0004qt-5s
	for grub-devel@gnu.org; Fri, 15 Jun 2018 13:34:22 -0400
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:54504)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <wjt@endlessm.com>) id 1fTsc7-0004pb-Vu
	for grub-devel@gnu.org; Fri, 15 Jun 2018 13:34:20 -0400
Received: by mail-wm0-x236.google.com with SMTP id o13-v6so4683674wmf.4
	for <grub-devel@gnu.org>; Fri, 15 Jun 2018 10:34:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=endlessm-com.20150623.gappssmtp.com; s=20150623;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=32l0U2QGLNyGZmSfKTPdFbuNOuPtQH49h3c2qA5fNSY=;
	b=FH+oQYYliyDHilcgD+WSew64PT8gvJLiExFgY99h8ACHWVjBwCytmDlLNEUbe9oPD9
	fOtQ3qb+edmFOAiwAUbV4Dj9CNla1UFStBW+pT5lI397BEIp2RQnW80fdB1qOoban8rR
	dDXucWtgREC3KHeYHXQ57+EgIObRxKrbikPn9612NGefG46nnPXlN5Z13YkpqQA2MzhI
	EVgpFDrPZZyI6aYzYoe7nD9PfKD25cVuKw9daoXBltl7gFKRWhz5FMqyj0waT1SDOvHP
	UxgAq8WdnkopyPXP+3QhB9lu+unOik888lZ37I+89J8xbMWkJKJ6gfq5gMsD54ydkWQD
	LO9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=32l0U2QGLNyGZmSfKTPdFbuNOuPtQH49h3c2qA5fNSY=;
	b=tIdEYQqo05qzjjqr2F7B0tBNp6KPaT0fozU9bjw/rGWxBKPpZIlfUOOFkby4ffJjo6
	/SnN1WiTAtREV0/l1bp9CCGumZCiTfopEE62PF07zWHoh2URAdd6d94d+gTYzaEWnNPn
	EnAOWvh6Rdv9iV8AQBAve7UmJiVQaxWF1Tp8rrHrjvbujfNM5UHcWUaQMwcQzX6S59K5
	rsdDaQK8eftU8YOXsbxn3K+oyyjAe296cc+W7fSa40MXLf+b0xJ7vfWPVGw+SVUQcNAh
	+wzlALYLqoCrSXm5IOKtxr0sauM/CNiubaP/VVTh4/oXU/N/DuqPBGDhrqRtm8ikDQa+
	C4Zg==
X-Gm-Message-State: APt69E3dHoi4ZOB8DvsMlulU9guN5cLBhRlI4fEKhOGTWTQdNmzeScXq
	GF1C3QREl3aRJ4EJitJRn061zay2fVM=
X-Google-Smtp-Source: ADUXVKLD7MYj602A+FEAuMlc+2fitIBpazXjwAQdIhNP1kdZPXocfPp6dzUGo8zZRl2l4/d/mzUgPA==
X-Received: by 2002:a1c:992:: with SMTP id 140-v6mr1974882wmj.86.1529084058795;
	Fri, 15 Jun 2018 10:34:18 -0700 (PDT)
Received: from gelf.home (host217-42-208-252.range217-42.btcentralplus.com.
	[217.42.208.252]) by smtp.gmail.com with ESMTPSA id
	e188-v6sm5027558wmf.21.2018.06.15.10.34.17
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 15 Jun 2018 10:34:17 -0700 (PDT)
From: Will Thompson <wjt@endlessm.com>
To: grub-devel@gnu.org
Cc: Will Thompson <wjt@endlessm.com>
Subject: [PATCH 1/1] grub-fs-tester: fix losetup race
Date: Fri, 15 Jun 2018 18:34:04 +0100
Message-Id: <20180615173404.8994-2-wjt@endlessm.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20180615173404.8994-1-wjt@endlessm.com>
References: <20180615173404.8994-1-wjt@endlessm.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Fri, 15 Jun 2018 17:34:25 -0000

If something else on the system is using loopback devices, then the
device that's free at the call to `losetup -f` may not be free in the
following call to try to use it. Instead, find and use the first free
loopback device in a single call to losetup.
---
 tests/util/grub-fs-tester.in | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
index 26bd57a80..ef65fbc93 100644
--- a/tests/util/grub-fs-tester.in
+++ b/tests/util/grub-fs-tester.in
@@ -616,9 +616,8 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
 		    mkdir -p "$MNTPOINTRO"
 		    for i in $(range 0 $((NDEVICES-1)) 1); do
 			dd if=/dev/zero of="$FSIMAGEP${i}.img" count=1 bs=1 seek=$((DISKSIZE-1)) &> /dev/null
-			LODEVICE="$(losetup -f)"
+			LODEVICE=$(losetup --find --show "$FSIMAGEP${i}.img")
 			LODEVICES="$LODEVICES $LODEVICE"
-			losetup "$LODEVICE" "$FSIMAGEP${i}.img"
 			if test "$i" = 0; then
 			    MOUNTDEVICE="$LODEVICE"
 			fi
-- 
2.17.1


