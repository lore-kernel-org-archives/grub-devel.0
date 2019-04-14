Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hFlJa-0000du-8J
	for mharc-grub-devel@gnu.org; Sun, 14 Apr 2019 16:01:22 -0400
Received: from eggs.gnu.org ([209.51.188.92]:40385)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1hFlJY-0000dj-Ow
	for grub-devel@gnu.org; Sun, 14 Apr 2019 16:01:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1hFlJX-0008Ia-LU
	for grub-devel@gnu.org; Sun, 14 Apr 2019 16:01:20 -0400
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330]:36366)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <adrian15sgd@gmail.com>)
	id 1hFlJX-0008ID-E6
	for grub-devel@gnu.org; Sun, 14 Apr 2019 16:01:19 -0400
Received: by mail-wm1-x330.google.com with SMTP id h18so17506860wml.1
	for <grub-devel@gnu.org>; Sun, 14 Apr 2019 13:01:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:subject:to:message-id:date:user-agent:mime-version
	:content-language:content-transfer-encoding;
	bh=7j67uUoq70aaTMZSPZWzMYxY94xfhG8NBg/oUQYlljo=;
	b=SxGo7c0MshUqeGdysxpxD+gMzPHFjFpQGEerFhsgBoBi5EdXatybN/p8VXSzVnHL1/
	mLcMzsd5HLohziv+HFeCjKaGu84D7e70jQGGLSvPMz4SfRKKJo/QgvG5WHwrKviIpND1
	cnoiB63hG7UIohz75Yj+YciSI6FxL4Zk1UgvLwtNNgRu44uTzGSsUxTk9lRsRoNNSf6a
	7jZV6+kQaaXAb9Ve05TDafJ9lta9xaVbsEq0dSlrka5c3X3EgdEtJRYhWCFJtuF0YKVf
	sWabLUqsXbF0Jl5Jinc0mwYbpDy83j2jvneKOVdeFkhrymH3NViR6Xn/mTTZB6c7eec+
	YkcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:subject:to:message-id:date:user-agent
	:mime-version:content-language:content-transfer-encoding;
	bh=7j67uUoq70aaTMZSPZWzMYxY94xfhG8NBg/oUQYlljo=;
	b=C61QHxbRU2yLBXlLm1wBQlzZEP3k5xAEzSyVXUhMwES8kXqbc7uSOlzXVgGlv7LIOV
	M1Uv2Aotg9ywykWhEuMQMIyamKdFPcn9z2bs56IYIby1O8V1KkKyjdbM2ltY9CUSuMzO
	QH01ePpemisETYTCz6W7ybgGweGvpCNJqkMPuuCxAYKtkgM4WetRZkM0Feuicv78tM+A
	T3xl8cWep7dOEsJ9ffvJc9W66g7vX6wu4cItpcNQD+HzF/4P32IgSGak8o8S1gRRcj0z
	Fx6OvCIUgj8Cr8pbuwJWg6zGH5grzGgj3igkxD02I11UL1Tv9BC89ZzRjdYwwe/dA0Hp
	vTmQ==
X-Gm-Message-State: APjAAAVbyaZuIY86r5S/nT2xxWRTPi+PjZN1zKJdG27D3b6eiOtD4aEb
	Yo2kYK5Yw0l6ekFYNtsY6lhQSMbm
X-Google-Smtp-Source: APXvYqwJg+coA1Uc3qjq49Ha1CipCvGFlhJUZ5GnCIzypGdj638stNJS/pm4aqUEq7JQDm0PgvYK0g==
X-Received: by 2002:a7b:c76c:: with SMTP id x12mr19383261wmk.97.1555272078374; 
	Sun, 14 Apr 2019 13:01:18 -0700 (PDT)
Received: from [192.168.1.131] (static.79.221.213.82.ibercom.com.
	[82.213.221.79]) by smtp.gmail.com with ESMTPSA id
	k9sm67951451wru.55.2019.04.14.13.01.15 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 14 Apr 2019 13:01:17 -0700 (PDT)
From: adrian15 <adrian15sgd@gmail.com>
Subject: Super Grub2 Disk 2.04rc1s1 beta 4 released (GRUB 2.04~rc1)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <a7c4b042-f119-e85e-7d82-956d067cf101@gmail.com>
Date: Sun, 14 Apr 2019 22:01:11 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: es
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::330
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
X-List-Received-Date: Sun, 14 Apr 2019 20:01:21 -0000

Super Grub2 Disk 2.04rc1s1 beta 4 has been released.
Downloads and more details here:
https://www.supergrubdisk.org/2019/04/14/super-grub2-disk-2-04rc1s1-beta-4-released/

Super Grub2 Disk is a live cd that helps you to boot into most any
Operating System (OS) even if you cannot boot into it by normal means.

At its core it uses GRUB 2.

This last version features GRUB 2.04~rc1 which was recently announced.

  You can test GRUB in many ways, installing it on your system might be
one of them. Probably it's the best one because you hardly use GRUB as
if it was a live cd/usb. But sometimes this is not possible.




  By the means of using Super Grub2 Disk, which it's a live cd/usb you
can easily test it and see if there are some problems on this version
without even touching your hard disk.

  You probably want to use the options:
* Boot manually...
* grub.cfg (GRUB2 configuration files)

to examine how GRUB 2.04~rc1 deals with your current grub.cfg file
compared to your current installed GRUB.




  Disclaimer: Although we use upstream GRUB sources at 2.04~rc1 git tag
as a base for building Super Grub2 Disk this should not be considered as
an official GRUB release. If you ever report a bug based on your Super
Grub2 Disk 2.04rc1s1 beta 4 experience please mention it just in case
the problem
might arise because of different ./configure switches used.

  Note: In order to put Super Grub2 Disk image into a usb device use
'dd' command. Be aware that your usb device will be completely erased.
If you write the destination device where to write Super Grub2 Disk
device you might end up losing your internal hard disk content.

adrian15
-- 
Support free software. Donate to Super Grub Disk. Apoya el software
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

