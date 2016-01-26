Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aO85H-0003bm-Rg
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2016 13:11:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59233)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO85F-0003b5-Vf
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:11:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO85B-0003G5-4j
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:11:17 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:48805
	helo=homiemail-a69.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO85A-0003Fo-Sb
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:11:13 -0500
Received: from homiemail-a69.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a69.g.dreamhost.com (Postfix) with ESMTP id B48A0400DE712
	for <grub-devel@gnu.org>; Tue, 26 Jan 2016 10:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=
	mime-version:content-type:content-transfer-encoding:date:from:to
	:subject:message-id; s=shealevy.com; bh=oCtMYS0eOoQiXPRUieBGSP0Q
	GZ8=; b=UAnysLxkMAYADACZ/PZxyp9S+engSzvSw0pVXRkpbqD9xP6behK2vHgZ
	YYVZN/xD16vl9Ae9f3ZGpaxXgGQfAEOKDmSU3vk+hlmSfx4pGZ3URdBRusVZCJ0q
	vBwvhsFYKamu06CeUx2XB0sJe3oU+2Oq21nupjXCkaLYxoVAsxs=
Received: from webmail.shealevy.com (caiajhbihbdd.dreamhost.com
	[208.97.187.133]) (Authenticated sender: shea@shealevy.com)
	by homiemail-a69.g.dreamhost.com (Postfix) with ESMTPA id A3DB1400F7724
	for <grub-devel@gnu.org>; Tue, 26 Jan 2016 10:11:09 -0800 (PST)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Tue, 26 Jan 2016 13:11:09 -0500
From: Shea Levy <shea@shealevy.com>
To: <grub-devel@gnu.org>
Subject: New module for android bootimg filesystem
Message-ID: <5a54589b028c738597d8eed153db0964@shealevy.com>
X-Sender: shea@shealevy.com
User-Agent: Roundcube Webmail/0.8.2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 208.113.200.129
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
X-List-Received-Date: Tue, 26 Jan 2016 18:11:19 -0000

Hello all,

On the android-bootimg branch of my github fork [1], I've implemented 
initial support for the android bootimg format[2]. Currently the kernel 
and ramdisk are accessible on the filesystem; future work may include 
exporting the kernel command line, expected memory offsets, etc. somehow 
(perhaps in a file that sets some grub variables that is meant to be 
source'd). The developer's manual doesn't mention how to submit changes 
using git; should I squash this all down into one commit, send a patch 
per commit, or something else?

Thanks,
Shea

[1]: https://github.com/shlevy/grub/tree/android-bootimg
[2]: 
https://android.googlesource.com/platform/system/core/+/506d233e7ac8ca4efa80768153d842c296477f99/mkbootimg/bootimg.h

