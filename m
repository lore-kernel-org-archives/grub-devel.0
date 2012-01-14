Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RlzM8-0007Qs-Vc
	for mharc-grub-devel@gnu.org; Sat, 14 Jan 2012 03:52:56 -0500
Received: from eggs.gnu.org ([140.186.70.92]:45243)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RlzM7-0007Qm-8G
	for grub-devel@gnu.org; Sat, 14 Jan 2012 03:52:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RlzM6-00020m-Cq
	for grub-devel@gnu.org; Sat, 14 Jan 2012 03:52:55 -0500
Received: from mail-we0-f169.google.com ([74.125.82.169]:55255)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RlzM6-00020f-80
	for grub-devel@gnu.org; Sat, 14 Jan 2012 03:52:54 -0500
Received: by wera13 with SMTP id a13so1176590wer.0
	for <grub-devel@gnu.org>; Sat, 14 Jan 2012 00:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	bh=VwH4VGBK5cxzhuuwbY1hXgSO7ntBqJ/W0uJNS0XQ5gQ=;
	b=CcEXup3mxdHzgNuFEQp1yz0/LO3xSwUEjvbIQaIouptgsaOqvX9IzicX6TJ/XJHUyY
	qPJhlmhXsbwVjqEec+MTbaJA3n/BBha/60VWFWj5OUjCK8GGOseoH/Dc2ys4WQZCDbMs
	CqPMbvl0GztzU4Kti8g2IvwZPyxoz7++aSGTY=
Received: by 10.180.82.41 with SMTP id f9mr7318156wiy.7.1326531172965;
	Sat, 14 Jan 2012 00:52:52 -0800 (PST)
Received: from fedora.x201.phnet (113-232.197-178.cust.bluewin.ch.
	[178.197.232.113])
	by mx.google.com with ESMTPS id f36sm14116086wbo.10.2012.01.14.00.52.50
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 14 Jan 2012 00:52:51 -0800 (PST)
Message-ID: <4F114261.7030107@gmail.com>
Date: Sat, 14 Jan 2012 09:52:49 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:9.0) Gecko/20111222 Thunderbird/9.0
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Retiring grub-mkdevicemap
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Sat, 14 Jan 2012 08:52:56 -0000

Hello, all. With the lazy scanning and hints patches grub-mkdevicemap 
was completely excluded from the grub-install, it's not used anymore by 
any other GRUB tool. Does anyone have a reason to keep it around at all?

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


