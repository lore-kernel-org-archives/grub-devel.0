Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIItg-0001EE-Mu
	for mharc-grub-devel@gnu.org; Mon, 14 May 2018 15:12:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49015)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1fIIte-0001Dn-NH
	for grub-devel@gnu.org; Mon, 14 May 2018 15:12:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1fIIta-00019P-Jb
	for grub-devel@gnu.org; Mon, 14 May 2018 15:12:34 -0400
Received: from mail-ot0-x22f.google.com ([2607:f8b0:4003:c0f::22f]:46175)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1fIIta-00016I-BI
	for grub-devel@gnu.org; Mon, 14 May 2018 15:12:30 -0400
Received: by mail-ot0-x22f.google.com with SMTP id t1-v6so15575932ott.13
	for <grub-devel@gnu.org>; Mon, 14 May 2018 12:12:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:from:date:message-id:subject:to;
	bh=bFK88KUpVg5tgWC6KTJ8ohnzSo903ttW3GrcoJop/RA=;
	b=y+CXTDsrZNhCXu2YA7l3bK6jVfBoBAUxLw+zKVHKi3az5VY3HklnuRG9SvUpgb23vC
	xUL7pVvRQKQFRsOo9eBhDfp0e1ug343vK2aQiZfIg9ck+CsfsP9dSv6Ndwr6/1O+x3Ay
	S4PoxOSYpDvJkmkjToxIFu7m10WoCM0deNW6zDasEzqI7sAMPNaJl4FPOFPJkdWUhdBl
	EsUTHTv/EWpfSnHv/OobOiIrNpjBFyPlBCmO0ljBmjcNP70leicyaSardnOmEo46ofs1
	zTFTIT3OZItU9WVRZUlH2BTdx5AACsP/QHs5pJwtXxyikKdBQEq6qRBAqPYVIlGKsaZK
	ovVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:from:date:message-id:subject
	:to; bh=bFK88KUpVg5tgWC6KTJ8ohnzSo903ttW3GrcoJop/RA=;
	b=OQ9TN1USNpQaZzgmhSRWID7Ejz/020QfXDju2r0Nda7UBYiIjFdrK3uq/3J+wyg14F
	hXh4e5Hx5f/wo85kS9G2Zy5fVBxkyxlDL/nQCF3hibGV5yESSW4Jf3NMGJX1MjV4+Cap
	yNe88KLneQezcxI8NdU07kaUYOohjNH781NJCzc0JoNoXxVWiq2vqsjJk7toddkjKjKE
	OpsCQjgn7AUoXVC5OXXMm4dpjA3cHI56dgk+yjVdFJUQR75QkQE7wZv1f96SYX5Kyg1C
	qmAjcZJHvL/2K3e6jUnhuCFK/dTN7+Nojkt607x2BJoAbPzzk7Zi6hKaXX5Kk8Uhkw5C
	YKkg==
X-Gm-Message-State: ALKqPweN6pi3KFI4gKrWnM8O3k7EoYuNGoYCqZ45r1DWlDEDErun9JH2
	Yc6PertvE/k4WImzUosG45EiuH2Q+R2oVGG8006btOngEfk=
X-Google-Smtp-Source: AB8JxZoBzqWP+gdj6B3ANRBma3+jFGegkuXgHmRD7ftyFLXdPivGQOUDgnbhN/F0QOM4M3pl0sQsw6vwaEd1brXnAJU=
X-Received: by 2002:a9d:2687:: with SMTP id l7-v6mr7886135otb.97.1526325147988;
	Mon, 14 May 2018 12:12:27 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 2002:a9d:3784:0:0:0:0:0 with HTTP; Mon, 14 May 2018 12:12:27
	-0700 (PDT)
X-Originating-IP: [69.7.113.20]
From: Chris Murphy <lists@colorremedies.com>
Date: Mon, 14 May 2018 13:12:27 -0600
X-Google-Sender-Auth: 1ZkDUsJwBNMtpOdCcUgBawOjAc4
Message-ID: <CAJCQCtQVdBXPi-xPeZnCLxZ4phKjcCEBQy4Yd2mGKVobELyjvA@mail.gmail.com>
Subject: xfsprogs 4.16.0 format change, GRUB error unknown filesystem
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c0f::22f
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
X-List-Received-Date: Mon, 14 May 2018 19:12:35 -0000

Hi,

xfsprogs 4.16.0 defaults to enabling "sparse inode" which is not
compatible with GRUB.

Downstream bug in Fedora, grub-probe fails so grub-install can't work;
and on systems with an already properly installed core.img with XFS
support, it can't read an XFS file system with this feature set.
https://bugzilla.redhat.com/show_bug.cgi?id=1575797

Make them default
https://www.spinics.net/lists/linux-xfs/msg16598.html

Change description, page 48
https://mirrors.edge.kernel.org/pub/linux/utils/fs/xfs/docs/xfs_filesystem_structure.pdf

It'd be helpful to know the approximate time frame for getting this
fixed, to know whether for Fedora 29 /boot on XFS should be inhibited
until a proper tested patch for GRUB exists.

Thanks,


-- 
Chris Murphy

