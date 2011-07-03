Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QdIj9-00036o-2t
	for mharc-grub-devel@gnu.org; Sun, 03 Jul 2011 05:12:31 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47861)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1QdIj6-00036a-0W
	for grub-devel@gnu.org; Sun, 03 Jul 2011 05:12:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1QdIj5-00070H-2W
	for grub-devel@gnu.org; Sun, 03 Jul 2011 05:12:27 -0400
Received: from mail-pv0-f169.google.com ([74.125.83.169]:38260)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1QdIj4-00070B-QZ
	for grub-devel@gnu.org; Sun, 03 Jul 2011 05:12:26 -0400
Received: by pvc12 with SMTP id 12so4814980pvc.0
	for <grub-devel@gnu.org>; Sun, 03 Jul 2011 02:12:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	bh=EfMGzyz5fzQAq54ZFD+3nlKprqtqGRJZ4U0giKVviH0=;
	b=lpYV3nV1ABhcEqdXu9H2F7Kcw4BJUB6o0MVd5bBf8TEL7YZSCBxB/eeWRleP1t84fn
	7MH5un02yHDvS/GvdUqYniyGgQcVxmOHr/s5ugjsvXe6hCHuPcB6+G45xOYQeN9rUPTQ
	ap7gQ4waPCM5p6QRb69g6GPJLXBMLJXudkEDo=
Received: by 10.142.226.3 with SMTP id y3mr2422468wfg.132.1309684345389;
	Sun, 03 Jul 2011 02:12:25 -0700 (PDT)
Received: from [192.168.0.4] ([58.120.217.138])
	by mx.google.com with ESMTPS id d15sm3356212wfl.6.2011.07.03.02.12.22
	(version=SSLv3 cipher=OTHER); Sun, 03 Jul 2011 02:12:24 -0700 (PDT)
Message-ID: <4E10326B.5070406@gmail.com>
Date: Sun, 03 Jul 2011 18:12:11 +0900
From: =?UTF-8?B?6rmA66+87KSA?= <goodwin7hongyang@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.17) Gecko/20110516 Thunderbird/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: How about boot Virtual Disk Drive like VHD, DSK, VDI, VMDK without
	bootmgr?
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.83.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 03 Jul 2011 09:12:29 -0000

I think that's impossible because Micro$oft have VHD licence. So this is 
big dream.
However, I think that's possible about booting other virtual disk file 
with only grub2.

p.s: I'm a korean student. So my translation can't be perfect. Sorry...

