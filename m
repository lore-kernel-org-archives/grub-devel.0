Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cepHV-0001af-IX
	for mharc-grub-devel@gnu.org; Fri, 17 Feb 2017 15:37:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58625)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1cepHT-0001Yz-9l
	for grub-devel@gnu.org; Fri, 17 Feb 2017 15:37:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1cepHQ-00040Y-3Z
	for grub-devel@gnu.org; Fri, 17 Feb 2017 15:37:27 -0500
Received: from mail-wr0-x236.google.com ([2a00:1450:400c:c0c::236]:34565)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <adrian15sgd@gmail.com>)
	id 1cepHP-0003zv-T5
	for grub-devel@gnu.org; Fri, 17 Feb 2017 15:37:24 -0500
Received: by mail-wr0-x236.google.com with SMTP id z61so36075611wrc.1
	for <grub-devel@gnu.org>; Fri, 17 Feb 2017 12:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-transfer-encoding;
	bh=Eok//9ll8ES7vwc48yvVJ1O+z+JOry/UCtkG3+SKolY=;
	b=Ox88XGASha8fcpHPTAXAAeuCNI9+dJSN8uyW51NcMZHSaCkAOu/mXTrK50c8+gKUSn
	3igM7HJqNUpgFEirFSpCXjOhZkEnrDMZ16UUZa9CanguNTQUS18k3CPgg/B0IqM9ZyyS
	0j64pvsDYjbyxWu5i48AEklgOYPsyaBsTAv+QAdc8TKO+MWL6dfRgeYOI4YKYPf5Oz6i
	RBLTfojzf4D7vbG06LqFk0cTvrqw7MVvoU2bfV4Rg0DcLvSsiTOWpB0cTOxM2L+fSjge
	to7nrr/AX2CHHNtqqH3w7rz130O/pYiMKmYeD5DTS9YvHGB7b35Bt5LtbIo4E+3hJDAQ
	EdhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:message-id:date:from:user-agent:mime-version:to
	:subject:content-transfer-encoding;
	bh=Eok//9ll8ES7vwc48yvVJ1O+z+JOry/UCtkG3+SKolY=;
	b=dLYB0N6t/mAO2QAQ4UGSwSqjqVxlhPVqKDmd5NPuD5fRZf7kxfCGyDUKX9pH2OuL7m
	kXNvXZgxYdjIREYp+KUtSs3vPB9JzavrdPmlqCEdwPv8Kkx55j3GFQ7X5p6B8ylvlBwW
	3KpjM1wJ+1dr04oSvyNqkiNhNCJM5lLRiTLXG915vtOtQUV9MvWemA0/84N9RElmIg2B
	jPIonRQ/ZHLrPXEIg/iikAGsZnWznfDwDgQ9Vn6DZtUM3xkz3fUFs97akVK/dvyW9C6d
	SvGVZFujZMJvQWRqUy+gzykRhp38dqPb55loIVcBFhcxmfLcwbz0GvUYSvlGRK+rNb5M
	gR0A==
X-Gm-Message-State: AMke39nYhTqnPEF60ozAuR2YUDyqIRBwNel0RkjuDrpKBXQG90DnF9Scj9GiDPrM0UjnZg==
X-Received: by 10.223.163.136 with SMTP id l8mr8627438wrb.42.1487363842512;
	Fri, 17 Feb 2017 12:37:22 -0800 (PST)
Received: from [192.168.10.45] (79.red-193-152-181.dynamicip.rima-tde.net.
	[193.152.181.79]) by smtp.gmail.com with ESMTPSA id
	q4sm14268961wrc.35.2017.02.17.12.37.21 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 17 Feb 2017 12:37:21 -0800 (PST)
Message-ID: <58A75EFF.2010209@gmail.com>
Date: Fri, 17 Feb 2017 21:37:19 +0100
From: adrian15 <adrian15sgd@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.8.0
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Super Grub2 Disk 2.02s7 released (GRUB 2.02~rc1)
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c0c::236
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
X-List-Received-Date: Fri, 17 Feb 2017 20:37:28 -0000

Super Grub2 Disk 2.02s7 has been released.
Downloads and more details here: 
http://www.supergrubdisk.org/2017/02/17/super-grub2-disk-2-02s7-released/

Super Grub2 Disk is a live cd that helps you to boot into most any 
Operating System (OS) even if you cannot boot into it by normal means.

At its core it uses GRUB 2.

This last version features GRUB 2.02~rc1 which was recently announced.

   You can test GRUB in many ways, installing it on your system might be 
one of them. Probably it's the best one because you hardly use GRUB as 
if it was a live cd/usb. But sometimes this is not possible.




   By the means of using Super Grub2 Disk, which it's a live cd/usb you 
can easily test it and see if there are some problems on this version 
without even touching your hard disk.

   You probably want to use the options:
* Boot manually...
* grub.cfg (GRUB2 configuration files)

to examine how GRUB 2.02~rc1 deals with your current grub.cfg file 
compared to your current installed GRUB.




   Disclaimer: Although we use upstream GRUB sources at 2.02~rc1 git tag 
as a base for building Super Grub2 Disk this should not be considered as 
an official GRUB release. If you ever report a bug based on your Super 
Grub2 Disk 2.02s7 experience please mention it just in case the problem 
might arise because of different ./configure switches used.

   Note: In order to put Super Grub2 Disk image into a usb device use 
'dd' command. Be aware that your usb device will be completely erased.

adrian15
-- 
Support free software. Donate to Super Grub Disk. Apoya el software 
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

