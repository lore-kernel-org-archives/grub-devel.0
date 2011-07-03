Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QdjZx-0000PV-9H
	for mharc-grub-devel@gnu.org; Mon, 04 Jul 2011 09:52:49 -0400
Received: from eggs.gnu.org ([140.186.70.92]:35891)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1QdFH6-00067j-7T
	for grub-devel@gnu.org; Sun, 03 Jul 2011 01:31:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1QdFH5-00008K-3m
	for grub-devel@gnu.org; Sun, 03 Jul 2011 01:31:20 -0400
Received: from mail-pv0-f169.google.com ([74.125.83.169]:64491)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <goodwin7hongyang@gmail.com>) id 1QdFH4-00008F-RB
	for grub-devel@gnu.org; Sun, 03 Jul 2011 01:31:19 -0400
Received: by pvc12 with SMTP id 12so4731563pvc.0
	for <grub-devel@gnu.org>; Sat, 02 Jul 2011 22:31:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	bh=HFhA0EYpahfSmNfy3PmYsbop/1vsZ3rXAtHgnVwnDHU=;
	b=YWZff9JlBdbK3gaECUyxrvfgZsvT7v4KG1Jg2VfdendVDviYhru8Q+qlXSYCSdrKXu
	K5m5skOkCY8nsHVTWnDpzDguu+AySzI/Aie4RK/auQOV6C26rgoUlbIBArTY773+Vt95
	uK5pYp+FfgWAg5+yQ+2OeAoSMQXpNwjO9gTzc=
Received: by 10.142.50.4 with SMTP id x4mr1423666wfx.426.1309671077068;
	Sat, 02 Jul 2011 22:31:17 -0700 (PDT)
Received: from [192.168.0.4] ([58.120.217.138])
	by mx.google.com with ESMTPS id k2sm3242564wfe.15.2011.07.02.22.31.14
	(version=SSLv3 cipher=OTHER); Sat, 02 Jul 2011 22:31:16 -0700 (PDT)
Message-ID: <4E0FFE97.3070509@gmail.com>
Date: Sun, 03 Jul 2011 14:31:03 +0900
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
X-Mailman-Approved-At: Mon, 04 Jul 2011 09:52:48 -0400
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
X-List-Received-Date: Sun, 03 Jul 2011 05:31:21 -0000

I think that's impossible because Micro$oft have VHD licence. So this is 
big dream.
However, I think boot other virtual disk file with only grub2.

p.s:This is not useful imformation. I'm a korean student. So my 
translation can't be perfect. Sorry...

