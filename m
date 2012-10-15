Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TNmHm-0007D9-Es
	for mharc-grub-devel@gnu.org; Mon, 15 Oct 2012 11:08:54 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46491)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djvasi@gmail.com>) id 1TNmHj-0007Bj-Bn
	for grub-devel@gnu.org; Mon, 15 Oct 2012 11:08:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <djvasi@gmail.com>) id 1TNmHb-0001q3-Li
	for grub-devel@gnu.org; Mon, 15 Oct 2012 11:08:51 -0400
Received: from mail-vb0-f41.google.com ([209.85.212.41]:47332)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djvasi@gmail.com>) id 1TNmHb-0001pv-H8
	for grub-devel@gnu.org; Mon, 15 Oct 2012 11:08:43 -0400
Received: by mail-vb0-f41.google.com with SMTP id v13so6202679vbk.0
	for <grub-devel@gnu.org>; Mon, 15 Oct 2012 08:08:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:cc:content-type;
	bh=dad4zUg4290cg2mXEgsjc1LBTgKriOqeHSCnGy1Pbmc=;
	b=J7GuFPHJoiTwrDQa64bCnd8CW3FrjFRUMsaHW6X/KlwCyeCS8mDWEhFAL3DVEw+5OW
	TTHPfyEwOV1p4XzZ9eBrO6h6jjZ7N5QsPkD1QiKV8tu5FRC+DSP5ZDCVeZ41CGMojzaw
	Nu+qicdZej/btG1W1EXq5wOij18teHkqX3aQB90l3xbC6XCPEAap/PuCwV5xHyrT5ihe
	vmv1Npt1sGkmXDmUQVmRczYK48R3YHkiGTNQ+/7sJKpJjr1ZTe/e9etorgEnM0FkeHLg
	6P4++vPxHLc56Tmn8YqTxSN6yZ0muc8bvJfwF+n9iHTNXwVqLOhQy6pK7Qck3trOX8IQ
	z8kA==
Received: by 10.58.211.37 with SMTP id mz5mr7127114vec.30.1350313722653; Mon,
	15 Oct 2012 08:08:42 -0700 (PDT)
MIME-Version: 1.0
Sender: djvasi@gmail.com
Received: by 10.58.69.8 with HTTP; Mon, 15 Oct 2012 08:08:12 -0700 (PDT)
In-Reply-To: <20121012160954.GH17188@riva.dynamic.greenend.org.uk>
References: <20121012160954.GH17188@riva.dynamic.greenend.org.uk>
From: Dave Vasilevsky <dave@vasilevsky.ca>
Date: Mon, 15 Oct 2012 11:08:12 -0400
X-Google-Sender-Auth: z3kqyKadHwkwDgNQTt2_iVMTK3w
Message-ID: <CAAoseZQMsiLr6kYMPio5EKZq=Yf6SQykQBksKzsy9=ajxZp+Fg@mail.gmail.com>
Subject: Re: [PATCH] Ignore symlink traversal failures in grub-mount readdir
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.41
Cc: cjwatson@ubuntu.com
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
X-List-Received-Date: Mon, 15 Oct 2012 15:08:53 -0000

> call_fill will then try to open them with
> grub_file_open, and get GRUB_ERR_BAD_FILE_TYPE because it's ultimately a
> directory not a regular file.  It then causes the whole readdir call to
> fail.  The net effect is that if you, for example, have a symlink
> anywhere in the top level of a filesystem, then the entire filesystem
> appears empty in grub-mount.

I used this extremely kludgy fix:
http://bazaar.launchpad.net/~djvasi/grub/mac-grub-mount/revision/4246#util/grub-mount.c
. It just assumes that if we get GRUB_ERR_BAD_FILE_TYPE, it must have
been a symlink to a directory, and presents it as such. Obviously this
is also a temporary hack, not sure if it's any better or worse than
yours.

Cheers,
Dave Vasilevsky

