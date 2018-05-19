Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fK62I-0001If-Uh
	for mharc-grub-devel@gnu.org; Sat, 19 May 2018 13:52:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34656)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1fK62G-0001Gy-3X
	for grub-devel@gnu.org; Sat, 19 May 2018 13:52:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1fK62A-000866-Lk
	for grub-devel@gnu.org; Sat, 19 May 2018 13:52:49 -0400
Received: from mail-oi0-x244.google.com ([2607:f8b0:4003:c06::244]:36236)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1fK62A-00085u-ER
	for grub-devel@gnu.org; Sat, 19 May 2018 13:52:46 -0400
Received: by mail-oi0-x244.google.com with SMTP id v2-v6so9826531oif.3
	for <grub-devel@gnu.org>; Sat, 19 May 2018 10:52:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=Rx9FEC9KGX0ZuSEJkeP7Z6d4JaissqJ4LQMdMO5JpfI=;
	b=xGxNrWKFcOctH7fUxyVk/vU88YzZl1rshix9mMlfxwMLwDXfbkDQvnJCXgSGRBPpCu
	lweRufKj/IU2FB9nLzw6T0+cZUzDJlYUKFuBPo2rDcbCV93Mxmnx4Hikd3Lb9+Xrx6Ec
	k6N8n2YRuCkHf5lIf0k6qE9xw+vbd1zgd0Dn2Y0OL/T1kwyC4++aIrO/92NzZbMpjgtL
	4gmccCPN1IQDhBmmRJBcxjivCwyGHjNARPYCDtrpswi/dwKDw09Fn5EnLP24/D3eXrSE
	qUdqpbb3+zjDO+n1hDMWA4XAHho4nDO06p8j07yPW9g7PS5vdYw6QSu/DZFtHFYfkiY8
	vW9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=Rx9FEC9KGX0ZuSEJkeP7Z6d4JaissqJ4LQMdMO5JpfI=;
	b=c7J4UmYqhlBUdxIcYcrn6cC9fbAawSr56qG+udK14yV+6eVD7OxW3UQ/t7mDa1AWIO
	dfSduN89RqmnQnrygO6fRjqteWepNp7BLpjxokoN5LMKxKkZJGfQlupNiFfVvu8NliCJ
	F/xH/HBkNWzUVI7KZitUweazU9oeqR41LiSHMMD2kqZ8v3ZqdTZHco/bDGDBFvGCo3xy
	cO+Sxi1rCLQ8dAMlACiUlN6ui+bkTKaTtXFC/V8UK68SKNdC/ZbFI9brWVod1SGWCV9s
	haPKU6LjTJSpd62OclEBvqJwS1B+vJxlFKYlD2VAW7FmTBwKsPeS1cz4941y3vC7g08U
	EYGw==
X-Gm-Message-State: ALKqPwf027PqTl36qOhA5+3revlpeppfgMruwoJBfxazAY/Lm5VCsKJK
	4HsQz5cmkNRhuXwqLGN9g8g4x5XGNoEvsj4CWWAHSw==
X-Google-Smtp-Source: AB8JxZqzJ2GoesXzGFaZz0SVunZlOLZs6WdpncKLlcM1NCkvYCuB9SyevoQPSy0+aarXgDhbWqacNn/otujAz60t8ho=
X-Received: by 2002:aca:1303:: with SMTP id
	e3-v6mr8597551oii.322.1526752365318; 
	Sat, 19 May 2018 10:52:45 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 2002:a9d:3784:0:0:0:0:0 with HTTP; Sat, 19 May 2018 10:52:44
	-0700 (PDT)
X-Originating-IP: [69.7.113.20]
In-Reply-To: <20180516090011.GA24959@router-fw-old.local.net-space.pl>
References: <ce584ae1-ee62-2dcb-9366-eb0a6df6e98e@sandeen.net>
	<20180516090011.GA24959@router-fw-old.local.net-space.pl>
From: Chris Murphy <lists@colorremedies.com>
Date: Sat, 19 May 2018 11:52:44 -0600
X-Google-Sender-Auth: c8x9HyvHkhP3IdLtVvBt18jpEpI
Message-ID: <CAJCQCtQxE7W=M3fp6f=1MXKqgG8sZusMoL3KqNN0VM6cHbd5Vg@mail.gmail.com>
Subject: Re: [GRUB PATCH] xfs: accept filesystem with sparse inodes
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Eric Sandeen <sandeen@sandeen.net>,
	The development of GNU GRUB <grub-devel@gnu.org>, 
	Peter Jones <pjones@redhat.com>, linux-xfs <linux-xfs@vger.kernel.org>, 
	Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::244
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
X-List-Received-Date: Sat, 19 May 2018 17:52:53 -0000

On Wed, May 16, 2018 at 3:00 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Tue, May 15, 2018 at 02:55:55PM -0500, Eric Sandeen wrote:
>> The sparse inode metadata format became a mkfs.xfs default in
>> xfsprogs-4.16.0, and such filesystems are now rejected by grub as
>> containing an incompatible feature.
>>
>> In essence, this feature allows xfs to allocate inodes into fragmented
>> freespace.  (Without this feature, if xfs could not allocate contiguous
>> space for 64 new inodes, inode creation would fail.)
>>
>> In practice, the disk format change is restricted to the inode btree,
>> which as far as I can tell is not used by grub.  If all you're doing
>> today is parsing a directory, reading an inode number, and converting
>> that inode number to a disk location, then ignoring this feature
>> should be fine, so I've added it to XFS_SB_FEAT_INCOMPAT_SUPPORTED
>>
>> I did some brief testing of this patch by hacking up the regression
>> tests to completely fragment freespace on the test xfs filesystem, and
>> then write a large-ish number of inodes to consume any existing
>> contiguous 64-inode chunk.  This way any files the grub tests add and
>> traverse would be in such a fragmented inode allocation.  Tests passed,
>> but I'm not sure how to cleanly integrate that into the test harness.
>>
>> Signed-off-by: Eric Sandeen <sandeen@redhat.com>
>
> Eric, thank you for posting the patch. LGTM.
>
> Chris, may I ask you to test it and add your "Tested-by:" if it works?

Fedora openQA (which caught the bug) now passes. I did a separate test
making sure sparse inode feature is enabled and grub-probe,
grub-install, grub-mkconfig report no problem. So yeah feel free to
Tested-by to me.

-- 
Chris Murphy

