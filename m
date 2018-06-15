Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTscE-0006zT-FQ
	for mharc-grub-devel@gnu.org; Fri, 15 Jun 2018 13:34:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57924)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wjt@endlessm.com>) id 1fTscB-0006ww-VM
	for grub-devel@gnu.org; Fri, 15 Jun 2018 13:34:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wjt@endlessm.com>) id 1fTsc7-0004q1-FQ
	for grub-devel@gnu.org; Fri, 15 Jun 2018 13:34:22 -0400
Received: from mail-wr0-x243.google.com ([2a00:1450:400c:c0c::243]:46969)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <wjt@endlessm.com>) id 1fTsc7-0004oZ-8A
	for grub-devel@gnu.org; Fri, 15 Jun 2018 13:34:19 -0400
Received: by mail-wr0-x243.google.com with SMTP id v13-v6so10643997wrp.13
	for <grub-devel@gnu.org>; Fri, 15 Jun 2018 10:34:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=endlessm-com.20150623.gappssmtp.com; s=20150623;
	h=from:to:cc:subject:date:message-id;
	bh=MIvGOWs1ZrEYSU3JmXG3VQDIo+VwMDAcCYt9n+3fi4E=;
	b=jvnWM99YycPN/9pRQsvLzAzLCOry1XxlRZutDlhv5IzWXdaSIoC8lgmRTdZ1qSaY2K
	y+shvg3ltCrMcCXYWru9t2AaJkbbeYeWy5c0NmmtQ9PQUGzoEgs2nu8vrLv67A13IwN2
	+qGet0dL1Nw19IX+N3rZB6lC5AfXELeryvvyYHGwaRY2JYuScFj9TG1l3joQu38ZotOg
	qlHVfdobn+LaskD1rwkuFhpALfY2tb/bNdMlOgAf94LORmNRuznrgpgWssa0kvBL3W02
	rcHAglzW8hFJj+Cvxv959+6ZnN6RecIa9PIVO56suoZF4mzKqvywM177lnlrbkYTevaR
	sBZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=MIvGOWs1ZrEYSU3JmXG3VQDIo+VwMDAcCYt9n+3fi4E=;
	b=CXnVqiROg59/LtG1AiA07gg57wpP8KtKWWr2s5qpr3qmLgt1rhvnsk1Q9rkgw1GhKM
	CPA5IYutZLsDnTdvJNnYnGRGUX3vnDpX/hVyW5G/Gm5yUjAtAvWz16eFw52Aj6eDbpsS
	RzWOFysWhnCFfzgo1TxeZOSmuAfWSp5tR3b+vgweHH5fN0cg4HBFgeOLtWVWAd2DV0/w
	vIGpMfKPU7fXqufM/kp0QTG7vfu3dztqLxWCzLnTWU0XfqA4gkq6TaaFlyUNsXgg849D
	SeJHck+Eq3dg8MdaT+11H6I4A85aMwJ4TUfyEDBivYHHmxeYwff1P4m52bGdTrATw6Xa
	KeHQ==
X-Gm-Message-State: APt69E3wuSYYiV5KJCQ3A/n425OqLV0Eup8MsFCD8ylS7qtM5WOS5aUo
	npiISAIotJ4OPTV10MB45FmCYgvuVkY=
X-Google-Smtp-Source: ADUXVKILh8wqdlBDGolNJwhmj8maQhOuJaXPJUkdw+rdGsBat/HbzAP9Ylh/M4iNtWKXkwqDcfjxXg==
X-Received: by 2002:adf:8ab9:: with SMTP id
	y54-v6mr2344200wry.98.1529084057756; 
	Fri, 15 Jun 2018 10:34:17 -0700 (PDT)
Received: from gelf.home (host217-42-208-252.range217-42.btcentralplus.com.
	[217.42.208.252]) by smtp.gmail.com with ESMTPSA id
	e188-v6sm5027558wmf.21.2018.06.15.10.34.16
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 15 Jun 2018 10:34:16 -0700 (PDT)
From: Will Thompson <wjt@endlessm.com>
To: grub-devel@gnu.org
Cc: Will Thompson <wjt@endlessm.com>
Subject: [PATCH 0/1] grub-fs-tester: fix losetup race
Date: Fri, 15 Jun 2018 18:34:03 +0100
Message-Id: <20180615173404.8994-1-wjt@endlessm.com>
X-Mailer: git-send-email 2.17.1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::243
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

On a build server where other jobs are making use of loop devices, we
occasionally see GRUB's filesystem tests failing with errors like:

  losetup: /tmp/tmp.uMgVEh1vvn/ext2_old_256_1024_1_0.img: failed to set
  up loop device: Device or resource busy

This is because grub-fs-tester runs `losetup --find` to get a free loop
device, then runs `losetup $LODEVICE $FILE` to use it. In between the
two invocations, something else may have started using the free device.

It's easy to reproduce this by running a script like this at the same
time as a fs test:

  while true; do
    x=$(losetup --find --show /path/to/a/file)
    losetup -d $x
  done

The fix is to ask losetup to attach the file to a free loop device, and
print that device to stdout, in a single invocation. (losetup internally
has a retry loop.)

Will Thompson (1):
  grub-fs-tester: fix losetup race

 tests/util/grub-fs-tester.in | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

-- 
2.17.1


