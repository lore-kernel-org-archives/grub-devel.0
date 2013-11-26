Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlEDP-0001ru-Tt
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 03:41:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37128)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlEDM-0001rQ-Ry
	for grub-devel@gnu.org; Tue, 26 Nov 2013 03:41:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlEDJ-0003dF-Ta
	for grub-devel@gnu.org; Tue, 26 Nov 2013 03:41:48 -0500
Received: from mail-we0-x229.google.com ([2a00:1450:400c:c03::229]:33551)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlEDJ-0003cz-Mx
	for grub-devel@gnu.org; Tue, 26 Nov 2013 03:41:45 -0500
Received: by mail-we0-f169.google.com with SMTP id t60so5088617wes.28
	for <grub-devel@gnu.org>; Tue, 26 Nov 2013 00:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=GZLlUNfxQWb0a2WIkbJ4Kj59HDcUKPUIVk/UyHLL0uI=;
	b=orPOO/EjE78dKTKE23ENE7hocANb0DmAYnPfg9hj+Y/+ywVgQ8X0M/yngnnwWX+fN5
	K58AbgKsrdXpvWiXBo3KqLXkDSMu1df4xUJvjvG2UT1JxCr2sdC/8XkFDZQRYINYslB5
	/x6oDCcbOUYUNForGaCXPvLzZ6gpK1PK97xRUuw3nh+UQ5rqTqk67xxvAXwHcf0FdR2B
	tTJ9GmdXJ58yAn3O24c6OYvOqrmcJOECZ+kSCURA1OnHWc5QkALTw374D6inoiVtf0yI
	KMxgP4XDe+GU5vks7LZcojSY0UIYxd6293m2sB92aUorWmmofgb+9kxgHCM2+2JpvM2Q
	m8DA==
MIME-Version: 1.0
X-Received: by 10.194.173.163 with SMTP id bl3mr26300861wjc.10.1385455304731; 
	Tue, 26 Nov 2013 00:41:44 -0800 (PST)
Received: by 10.216.219.133 with HTTP; Tue, 26 Nov 2013 00:41:44 -0800 (PST)
In-Reply-To: <CAPSTsktXYU+F-F-8LF8Pcu_QMWZ1aOrp=fBeeCVOkCcAhET4Ew@mail.gmail.com>
References: <CAPSTsktXYU+F-F-8LF8Pcu_QMWZ1aOrp=fBeeCVOkCcAhET4Ew@mail.gmail.com>
Date: Tue, 26 Nov 2013 12:41:44 +0400
Message-ID: <CAA91j0XxJA+OzGKAqh8u4McC-9V7zZv97LOqNt6AOCPCPu+_bQ@mail.gmail.com>
Subject: Re: [PATCH v2] Explicitly check for linking format to use for
	efiemu64 module
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: "Raif S. Berent" <zaphod@berentweb.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::229
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 26 Nov 2013 08:41:50 -0000

On Tue, Nov 26, 2013 at 11:53 AM, Beeblebrox <zaphod@berentweb.com> wrote:
> OK, I'll try it. But I need clarification:
>
> * Should I copy the repo and do a git rollback on the copy?

Just setup separate tree to perform build. The actual state does not
really matter; you can use current master, ignore doc build error for
now.

> * Easier to copy only grub/docs to another folder, but how do I start
> the build then? The Makefile in grub/docs will fail just as when run
> from top-level.
>
>>> just copy grub.texi over
> From my current repo, or an older ver?

git clone grub-repo
git bisect start
git bisect bad
git bisect good OLD-COMMIT-ID
cp docs/grub.texi /path/to/build/tree/docs/grub.texi
(cd /path/to/build/tree; make)

git bisect good|bad
cp docs/grub.texi /path/to/build/tree/docs/grub.texi
(cd /path/to/build/tree; make)

...

repeat until you find the first bad commit.man git-bisect.

