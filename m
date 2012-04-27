Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNpV3-0007Ku-3P
	for mharc-grub-devel@gnu.org; Fri, 27 Apr 2012 14:02:33 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33467)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <albzey@googlemail.com>) id 1SNlnu-0007gQ-Sm
	for grub-devel@gnu.org; Fri, 27 Apr 2012 10:05:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <albzey@googlemail.com>) id 1SNlnn-0001zo-AG
	for grub-devel@gnu.org; Fri, 27 Apr 2012 10:05:46 -0400
Received: from mail-pz0-f51.google.com ([209.85.210.51]:36268)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <albzey@googlemail.com>) id 1SNlnn-0001zQ-12
	for grub-devel@gnu.org; Fri, 27 Apr 2012 10:05:39 -0400
Received: by dadz8 with SMTP id z8so915637dad.38
	for <grub-devel@gnu.org>; Fri, 27 Apr 2012 07:05:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:cc:content-type;
	bh=BOspQrcDoq4ayfPsa6sf70blCa4KyCd7eJQ3aZU4SxM=;
	b=osLBsdRQuxSWdniCPbRznG3QSJr/9XXZQFrDoO4s0mu2Z69TfvSoia2omnyRmP3FPt
	41JVEHA9t5ZjC6xnjwHn4vWuZONmtfHQEqIC1aHxaU24JSnXqZ613txcxjIu9OPR00HP
	Osj09CBPmoI5G2ox8NDlsE5q9S7kxlt4An8bIGYhxMlc04etZk+gChJW1j6YGYyjYB4W
	VNauI6cu0h7IN9TWqfK3RzrROCiKFpbbpkxKe/xrzwit/l179o7QM7LQNQFZiISpLyQc
	Ym1Pv6kIBoQ7VwdQqD9LBCkRwLoucC7kowCNMK/8VqWADTSi3WdZryWyJnklWBDmrOYr
	PZZg==
MIME-Version: 1.0
Received: by 10.68.213.226 with SMTP id nv2mr18757033pbc.94.1335535535678;
	Fri, 27 Apr 2012 07:05:35 -0700 (PDT)
Received: by 10.68.221.138 with HTTP; Fri, 27 Apr 2012 07:05:35 -0700 (PDT)
Date: Fri, 27 Apr 2012 16:05:35 +0200
Message-ID: <CAO1Q+jcf-aQZ704GCoJYvWnM3gyssB9aZwtnRJWEp4VC8T3W3A@mail.gmail.com>
Subject: ReiserFS reading performance patch
From: Albert Zeyer <albzey@googlemail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.210.51
X-Mailman-Approved-At: Fri, 27 Apr 2012 14:02:31 -0400
Cc: Dave Vasilevsky <dave@vasilevsky.ca>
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
X-List-Received-Date: Fri, 27 Apr 2012 14:05:52 -0000

Hi,

A while ago, I improved the grub-mount patches a bit. Mostly:

* Write a simplified compile.py script.
* Remove nested functions. They don't work on Mac because of stack
execution protection.
* Improve ReiserFS reading performance.

The whole fork:
https://github.com/albertz/grub-fuse

The full list of my changes:
https://github.com/albertz/grub-fuse/compare/35be80a3c6c0f1b9d56563221e17728151f51cbd...master

This is based on earlier work on grub-mount. I think that is all this:
https://github.com/albertz/grub-fuse/compare/f5d6558771f1ab2c8d324b23a5b2079a0dfb76a6...35be80a3c6c0f1b9d56563221e17728151f51cbd

I'm not sure wether any of this is of interest here. But maybe the
ReiserFS reading performance patch is, so some more details:

The reading performance was quite bad. Basically, the reading speed on
some position x in some file was linear(!) to x. Thus, reading a file
of length n is quadratic to n. With my patch, it is linear to n, as it
should be.

However, my patch is C++, so I'm not sure wether this is of interest.
Maybe something similar can be recoded in C.

The changes were just done in fs/reiserfs.c in grub_reiserfs_read.
Basically I added:
* _forward_optimal_position(key.directory_id, key.object_id,
initial_position, &current_position, &current_key_offset);
* _save_pos(key.directory_id, key.object_id, current_position,
current_key_offset);
https://github.com/albertz/grub-fuse/blob/master/grub-core/fs/reiserfs.c

The implementations of _forward_optimal_position and _save_pos:
https://github.com/albertz/grub-fuse/blob/master/grub-core/fs/reiserfs_key_cache.cpp

And the cache:
https://github.com/albertz/grub-fuse/blob/master/include/cache.h

I just needed this to grab some huge files from some ReiserFS usb disk
and it greatly helped me. The speed difference for files such as
1GB were *huge*: in the original implementation, it would have taken
about 10-20h, in my, it was about 20-30min.

Regards,
Albert

