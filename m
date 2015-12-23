Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aBdNm-0003UP-Gi
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2015 01:58:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58286)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBdNk-0003UB-3r
	for grub-devel@gnu.org; Wed, 23 Dec 2015 01:58:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBdNj-0003DF-34
	for grub-devel@gnu.org; Wed, 23 Dec 2015 01:58:44 -0500
Received: from mail-ob0-x234.google.com ([2607:f8b0:4003:c01::234]:33133)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBdNi-0003DB-Tw
	for grub-devel@gnu.org; Wed, 23 Dec 2015 01:58:43 -0500
Received: by mail-ob0-x234.google.com with SMTP id bx1so42306379obb.0
	for <grub-devel@gnu.org>; Tue, 22 Dec 2015 22:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=XSY/k54+qb6yzuEpX4eBmUuzjj/pN07TYCG9x9VAkgQ=;
	b=v2BqtZKQUuGA577dPqK8ab0l29PNdLeVlpblxMxwTUEAP70cKZHTmv1iRbtO/lmWs/
	QjDHJAWd+hPB066iIia4OJ6itPhC0JL5sUO6pel9QwKSsl9AST/m9hIYv6uZnWOBKzUZ
	Eib7+ND0L1THBQjOGlvXHsuqNhGcJb0LefNbFDWtw5QRRR6FwWFDir9XpT8U+K+zFmkY
	wgRFyJYzZsQleZBYT3FsHttG/ohqzK0k+AqUE6xvfbBS9Hu5l/tfEfjDRn+zgiqZDgBS
	g8FaHA5bk+Xzr9NXusQ0P81KMULpR/XfAc8oZN9YogkI2Pj4Z49XjP3Y27RQh7/OFqVJ
	25hQ==
MIME-Version: 1.0
X-Received: by 10.60.138.166 with SMTP id qr6mr13059925oeb.50.1450853922408;
	Tue, 22 Dec 2015 22:58:42 -0800 (PST)
Received: by 10.202.45.20 with HTTP; Tue, 22 Dec 2015 22:58:42 -0800 (PST)
In-Reply-To: <567969EB.1090109@riseup.net>
References: <567969EB.1090109@riseup.net>
Date: Wed, 23 Dec 2015 09:58:42 +0300
Message-ID: <CAA91j0XxsdOXj1BrHPPYHNGoDrqy7eW3irtjfbn2MSZ61zWk6w@mail.gmail.com>
Subject: Re: [PATCH] Allow to add/change menu entry class defaults.
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, ypid@riseup.net
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c01::234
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
X-List-Received-Date: Wed, 23 Dec 2015 06:58:45 -0000

On Tue, Dec 22, 2015 at 6:19 PM, Robin Schneider <ypid@riseup.net> wrote:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA512
>
> Useful for changing the default access level for menu entries when using
> GRUBs password protection feature.
>
> Ansible role which makes use of this patch:
> https://github.com/debops/ansible-grub/pull/7
>

That's overcomplicated. The first class found wins and you will not
define them unless you have them. So just having

class="$GRUB_..._CLASS --class ..."

is really enough.

> Let me know what you think.
>

I'm not sure I like turning grub-mkconfig into kitchen sink, but yes,
that probably makes sense. It allows easy vendor-specific icons
without need to patch grub every time.

> -CLASS="--class gnu-linux --class gnu --class os --class xen"

I guess "--class xen" should be in front as most specific (unrelated
to your patch).

I have half baked patch lying around that tries to use more sensible
icons in os-prober as well. May be it's time to revisit it.

