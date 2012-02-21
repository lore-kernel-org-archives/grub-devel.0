Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RzsKJ-0003w8-2d
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 11:12:27 -0500
Received: from eggs.gnu.org ([140.186.70.92]:40102)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RzsKE-0003vk-E5
	for grub-devel@gnu.org; Tue, 21 Feb 2012 11:12:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RzsK7-0000QY-Lp
	for grub-devel@gnu.org; Tue, 21 Feb 2012 11:12:22 -0500
Received: from mail-ww0-f41.google.com ([74.125.82.41]:65060)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RzsK7-0000QO-G6
	for grub-devel@gnu.org; Tue, 21 Feb 2012 11:12:15 -0500
Received: by wgbdt11 with SMTP id dt11so4867348wgb.0
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 08:12:14 -0800 (PST)
Received-SPF: pass (google.com: domain of phcoder@gmail.com designates
	10.180.101.200 as permitted sender) client-ip=10.180.101.200; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of phcoder@gmail.com
	designates 10.180.101.200 as permitted sender)
	smtp.mail=phcoder@gmail.com;
	dkim=pass header.i=phcoder@gmail.com
Received: from mr.google.com ([10.180.101.200])
	by 10.180.101.200 with SMTP id fi8mr26841897wib.20.1329840734863
	(num_hops = 1); Tue, 21 Feb 2012 08:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	bh=wM3G++4shUMv6/tHbVclDqo/Fcw/xZl7j7mFxfVDVQ8=;
	b=TgEBehCUGBD0Vfjd/Tz6VEDTKOgyWV5zb0Hzx5xBfsJOO7jjYwXiyfnO7RZD4mdb1X
	K/D4Bt31fD89rNCi2Tv0YVRadwquLH7uUg89E6f7NcJ93yt0hdpI5di6N4e6dHz7UXAv
	53Z8h2JHa3Hxx8EOyPQ8TVuu+UzTTj1goHsWs=
Received: by 10.180.101.200 with SMTP id fi8mr22352587wib.20.1329840734752;
	Tue, 21 Feb 2012 08:12:14 -0800 (PST)
Received: from debian.x201.phnet (public-docking-hg-2-013.ethz.ch.
	[129.132.247.13])
	by mx.google.com with ESMTPS id by3sm23450516wib.3.2012.02.21.08.12.13
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 21 Feb 2012 08:12:13 -0800 (PST)
Message-ID: <4F43C25C.2040106@gmail.com>
Date: Tue, 21 Feb 2012 17:12:12 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120216 Icedove/8.0
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Freeze on 27 February
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.41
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
X-List-Received-Date: Tue, 21 Feb 2012 16:12:25 -0000

Hello, it's to announce that from 27th of February the GRUB will be 
frozen for 2.00 release. From that date on, no new features will be 
committed only bugfixes.
If you have a patch which you think should be included in 2.00 you can 
ping me about it but I might answer that it's postponed after 2.00
@Richard Laager: Which of ZFS patches aren't committed yet? It's a bit 
tricky to see which ones were superseeded.

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


