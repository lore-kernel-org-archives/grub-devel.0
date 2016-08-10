Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bXUKC-00077T-HW
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2016 10:17:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53582)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bXUKA-00073j-3Q
	for grub-devel@gnu.org; Wed, 10 Aug 2016 10:17:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bXUK4-00044W-K0
	for grub-devel@gnu.org; Wed, 10 Aug 2016 10:17:36 -0400
Received: from mail-qk0-x234.google.com ([2607:f8b0:400d:c09::234]:33508)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bXUK4-00044E-Fr
	for grub-devel@gnu.org; Wed, 10 Aug 2016 10:17:32 -0400
Received: by mail-qk0-x234.google.com with SMTP id t7so44712703qkh.0
	for <grub-devel@gnu.org>; Wed, 10 Aug 2016 07:17:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=UPeaIrgwTAZ2XD8BMCy6MCpqd/hBAtb3Zeuf2ivm/cM=;
	b=ylxsfZt2lYKcYgS+vcj95nVVlCoWsdXFuPYu5UbCouBL7NmxxAlHjR1yPNBFiFgl4O
	lkxv2Cytt5BHYVRpOInrS+DFCwqMzr0VKFTewCZmgyc8umnHG3tWUYhTmu5QD8kkojwg
	KkPzDJUUbIhMBWhDr5rcTkxCDfap3WnL/Xx+iyJX8G5mB245CsPJAo0yFvTu7Vw22Bwz
	GNz7//RPBU8bX+9qRnBxdcj9CtiLGnj/ZVQsVnzlGAjESakIhBB4vyCoC598QSLjdJtN
	CJZRtwx3e9EMgb5kQ0yYeid/7MiQs5AhErlR/qU2u7+aJhLUWfJjK8R8bj8JxLrD+nOY
	f+qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=UPeaIrgwTAZ2XD8BMCy6MCpqd/hBAtb3Zeuf2ivm/cM=;
	b=bxau9Jd/DoccQMVqCTWvca1XUaVQxXHLilidKT9u2G1eS02YY+zGYM6zFUhKOKHV1g
	wz78FazLvzaqjhTv4QxOgLCbx/y7I4EJFAovAoKkxoAoy0YR3NxYj+h+mlJKgG8CicOU
	96C8BgqOQa9wlATlK0KVnd5YHsPymGWHzWcoYJpW8zX77HkdKDH+fT66acsD0XXGB00r
	ufH2ElGpDZlJ4vgcdVBBrf7ZcKiTonRZevazXuOB29kdtkEryDI4EB/CGKc25zw/qT/L
	mT8blrQV83ke5E3looqjpWmxdcROwq8va5+JucRH84HOfQ+8ZSqtv2IUIWTtF1OB3FwY
	WsIg==
X-Gm-Message-State: AEkoouuVflouqxdzCRpz+3Ui05YaYm4AdxLCy3cENiyZfRmpVO/fP23hOjqmtrq5gHGtzrGXxu6pGu+QvEm1lA==
X-Received: by 10.55.175.3 with SMTP id y3mr4570438qke.150.1470838651962; Wed,
	10 Aug 2016 07:17:31 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.49.65 with HTTP; Wed, 10 Aug 2016 07:17:31 -0700 (PDT)
In-Reply-To: <9689f631-a099-9284-1929-e64dae08c5d8@oracle.com>
References: <9689f631-a099-9284-1929-e64dae08c5d8@oracle.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Wed, 10 Aug 2016 17:17:31 +0300
Message-ID: <CAA91j0U37BhuJ0p2684WoDn=pTTQt5E5eY7HR1cBqVfmnijQfg@mail.gmail.com>
Subject: Re: A black window pop out after I select a boot entry in grub2
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::234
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
X-List-Received-Date: Wed, 10 Aug 2016 14:17:39 -0000

On Tue, Aug 9, 2016 at 12:29 AM, Huangwei Fang <henry.fang@oracle.com> wrote:
> Hi everyone,
>
> When I boot a system, system takes me to the grub screen to select a boot
> entry. After I choose a boot entry, a black window pops out within the
> colorful grub screen. In that window, it prints out the "Loading" boot
> archive message and the progress. That black window gives the bad visual
> part of booting a system. I was wondering how can I disable this black
> window pop out. Does anyone know how to do it or can provide any help?

This is terminal window (same you get when entering CLI) where
messages from commands are displayed (do not forget that menu entry is
simply list of commands, so you *are* entering CLI in a sense). There
is no way to disable it. Several years ago openSUSE tried to make it
transparent, effectively hiding it; patch was dropped although I'm
still not sure if this was some fundamental grub problem or simply
unfortunate theme design.

If you are interested you could try it if it works for you.

While completely removing it may be technically possible (do not open
terminal window and add dummy output that does nothing) I'm not sure
it is good idea. You want to see errors if booting fails. Actually you
want to see where you are stuck as well - so I'd rather add more
output (like marking end of initrd loading).

