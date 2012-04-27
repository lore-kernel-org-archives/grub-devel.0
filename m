Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNmZT-0006aV-6B
	for mharc-grub-devel@gnu.org; Fri, 27 Apr 2012 10:54:55 -0400
Received: from eggs.gnu.org ([208.118.235.92]:54697)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1SNmZL-0006Xo-MD
	for grub-devel@gnu.org; Fri, 27 Apr 2012 10:54:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1SNmZI-0003me-Ub
	for grub-devel@gnu.org; Fri, 27 Apr 2012 10:54:47 -0400
Received: from mail-pz0-f51.google.com ([209.85.210.51]:49561)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1SNmZI-0003m7-Lb
	for grub-devel@gnu.org; Fri, 27 Apr 2012 10:54:44 -0400
Received: by dadz8 with SMTP id z8so968640dad.38
	for <grub-devel@gnu.org>; Fri, 27 Apr 2012 07:54:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=H1xRYpb6PF2vMpxEXUEErcBZbkXeW1SbnL/DMWe8YjM=;
	b=fzDaKF/+PQb1MEHTGeEIBe1lMuLBSVkAGrkyl336NcWvm3eZvHafiHlEeeSTVqPGW+
	h/9Fl34bRvEg/Vb0PzlzWcbAQdTfKAZsyacsPrjHb/aze57FhsirZf9OjvydXMeITH3Z
	QlOflXes6uArYrZ5kjmcWsDOFbrMdCxJtvNov4Va55thC9wf4QzX+s3NdqGvpKrAlAlx
	TVcUdtAdDwzh/Qj7zaroibv9+iAtebsCyrdMs9v29QqY+9VDKZ4tqcBFdEQi++scoAo6
	jsheptz55xTsigXnqotoxd95mzEVSgf4VSq75FVTb+X8RoEYZGjUn53gYz/tUtOsGWFU
	DGng==
Received: by 10.68.129.131 with SMTP id nw3mr12831643pbb.150.1335538481805;
	Fri, 27 Apr 2012 07:54:41 -0700 (PDT)
Received: from shiva.selfip.org ([122.176.30.116])
	by mx.google.com with ESMTPS id d6sm6694017pbi.23.2012.04.27.07.54.39
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 27 Apr 2012 07:54:40 -0700 (PDT)
Date: Fri, 27 Apr 2012 20:24:23 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: grub2  loop back is not working
Message-ID: <20120427202423.1499b925@shiva.selfip.org>
X-Mailer: Claws Mail 3.8.0 (GTK+ 2.24.10; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.210.51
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
X-List-Received-Date: Fri, 27 Apr 2012 14:54:53 -0000


Dear list,

I have upgraded my grub installed in my pendrive from 1.95 to 1.99
And now the .iso images are not booting any more. oOne such configuration
is

`  `  `  `
 menuentry "Ubuntu Live 11.10 64bit" {

	set root=(hd0,2)
        loopback loop (hd0,2)/ubuntu-11.10-desktop-amd64.iso
        linux (loop)/casper/vmlinuz boot=casper iso-scan/filename=/ubuntu-11.10-desktop-amd64.iso noeject noprompt --
        initrd (loop)/casper/initrd.lz
}

` ` ` ` `

I have found only the entry having loop is causing the problem.
How can I use the configuration in grub2 then ?

Thanks

