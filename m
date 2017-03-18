Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cpLf3-00072y-4h
	for mharc-grub-devel@gnu.org; Sat, 18 Mar 2017 17:13:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35295)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1cpLf0-00072R-Ei
	for grub-devel@gnu.org; Sat, 18 Mar 2017 17:13:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1cpLex-0005V4-C4
	for grub-devel@gnu.org; Sat, 18 Mar 2017 17:13:14 -0400
Received: from mail-wr0-x22f.google.com ([2a00:1450:400c:c0c::22f]:36817)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <adrian15sgd@gmail.com>)
	id 1cpLex-0005Uy-4c
	for grub-devel@gnu.org; Sat, 18 Mar 2017 17:13:11 -0400
Received: by mail-wr0-x22f.google.com with SMTP id u108so70857888wrb.3
	for <grub-devel@gnu.org>; Sat, 18 Mar 2017 14:13:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-transfer-encoding;
	bh=dKFKQpu/hDKWsjfQzN6vxqRnLDKpCVCgq4lTYtE+6K0=;
	b=Hqxv12RlKv9p0M6Gc98LWoL+uhimlDnAyT3ml43BF2KMw1hqMjtKy7bR40YvvG5Szt
	bltiC0BR38k50fIkbB01FO83LL0MQAp3X/Ala3OcGG1h46b9c+97tMYANkDyJYRLzYM1
	4wUTjBbH1/5HZWkXUUYF8nqEGlRchQcgxnAGauwOWf6B+4iq8JFN5iJ2dPhFkgb1rofn
	O3K1+YEqcCqE4updZypU3IzJVE4cIqLOzsTcmeRs9cGJ+Q6bg7kziS9bbgnwN/tj4bEq
	3xoehU523SmRq/ZS7/mhvX0PNP5qFnE5BrhFS5IHdpot6+VusHh2CqN0k45jEtKDFthn
	9+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:message-id:date:from:user-agent:mime-version:to
	:subject:content-transfer-encoding;
	bh=dKFKQpu/hDKWsjfQzN6vxqRnLDKpCVCgq4lTYtE+6K0=;
	b=HHrudWj0IzvkdynqDD+43t00+x0f3biFwbF8WGFMZiV8ZRgyKiQkLelrvnJjqPG5Kv
	K8gWLjZOxGfKMNnarHdX00idvUbuD1sTpjbxXQD5/+IMwy2WlmhqnJklVbCtnhF7OuLq
	/tgm3zqGVn/GHlwpHnFASlUMLbiOKze6CcebSfE1fco6e2yZgPtuOYMv4gnqivqioemm
	Eq5XjlWwibzhvdAkoqfa/rfq7weBWTxSjH/p6/C5QC9gLwMCffjzrel0GwaOssvcFc7i
	poYh3FmSnVCIxq9NxtvQyRxPPLgIVIxUpnHOo8qcAd7GorLbrMUYMIYLK2rBpkmrtjjp
	2tgQ==
X-Gm-Message-State: AFeK/H1uyw+txyQlS5ObVAz4tpI2nu9WNQJd2d0p7EVcvACb3HydNmFH0o0bTWBLj/zKcQ==
X-Received: by 10.223.132.163 with SMTP id 32mr18964471wrg.147.1489871589838; 
	Sat, 18 Mar 2017 14:13:09 -0700 (PDT)
Received: from [192.168.10.45] (222.red-88-27-19.staticip.rima-tde.net.
	[88.27.19.222]) by smtp.gmail.com with ESMTPSA id
	j80sm7510494wmd.14.2017.03.18.14.13.09 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 18 Mar 2017 14:13:09 -0700 (PDT)
Message-ID: <58CDA2E3.100@gmail.com>
Date: Sat, 18 Mar 2017 22:13:07 +0100
From: adrian15 <adrian15sgd@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.8.0
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Super Grub2 Disk 2.02s8 released (GRUB 2.02~rc2)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22f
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
X-List-Received-Date: Sat, 18 Mar 2017 21:13:15 -0000

Super Grub2 Disk 2.02s8 has been released.
Downloads and more details here:
http://www.supergrubdisk.org/2017/03/18/super-grub2-disk-2-02s8-released/

Super Grub2 Disk is a live cd that helps you to boot into most any
Operating System (OS) even if you cannot boot into it by normal means.

At its core it uses GRUB 2.

This last version features GRUB 2.02~rc2 which was recently announced.

  You can test GRUB in many ways, installing it on your system might be
one of them. Probably it's the best one because you hardly use GRUB as
if it was a live cd/usb. But sometimes this is not possible.




  By the means of using Super Grub2 Disk, which it's a live cd/usb you
can easily test it and see if there are some problems on this version
without even touching your hard disk.

  You probably want to use the options:
* Boot manually...
* grub.cfg (GRUB2 configuration files)

to examine how GRUB 2.02~rc2 deals with your current grub.cfg file
compared to your current installed GRUB.




  Disclaimer: Although we use upstream GRUB sources at 2.02~rc2 git tag
as a base for building Super Grub2 Disk this should not be considered as
an official GRUB release. If you ever report a bug based on your Super
Grub2 Disk 2.02s8 experience please mention it just in case the problem
might arise because of different ./configure switches used.

  Note: In order to put Super Grub2 Disk image into a usb device use
'dd' command. Be aware that your usb device will be completely erased.
If you write the destination device where to write Super Grub2 Disk
device you might end up losing your internal hard disk content.

adrian15
-- 
Support free software. Donate to Super Grub Disk. Apoya el software
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

