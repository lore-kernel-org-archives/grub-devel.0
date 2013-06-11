Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UmQVl-0000eo-NN
	for mharc-grub-devel@gnu.org; Tue, 11 Jun 2013 11:29:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57791)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1UmQVh-0000VW-DS
	for grub-devel@gnu.org; Tue, 11 Jun 2013 11:29:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1UmQQC-0000kD-Ui
	for grub-devel@gnu.org; Tue, 11 Jun 2013 11:23:47 -0400
Received: from mail-pb0-x22b.google.com ([2607:f8b0:400e:c01::22b]:38908)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1UmQQC-0000jw-O8
	for grub-devel@gnu.org; Tue, 11 Jun 2013 11:23:44 -0400
Received: by mail-pb0-f43.google.com with SMTP id md12so7568580pbc.30
	for <grub-devel@gnu.org>; Tue, 11 Jun 2013 08:23:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=arCGEjihk6HPEQjwxa/u5E2MladKsku4zKcW1m7cwzg=;
	b=Ri+0iD511bamzMCbk2anfIpXRsL1iJ+XIx0q5EwmTtBRIK+XCjbt0kvwDBx3rSep2w
	Z+XNKG1AFOrtgxA3qX0r20fU6fklqzaylU9XfJe8agrSV2p//YzuBIDgnm/T9giKz4i1
	vWoR/LWLzMoAMyxBWloJcRAYHAgIDGP9kGF0e9qWFK883x30YyqGVAKsGROsz52nq6hv
	rHh23jiweidxCGLOxX1LNhxi8ak2Y9gkcwzo7HC0Ylryep3cdeT4y3GqXvphu93ilo6M
	oEMbYN5Gc7jcc6BQlF5TJC8Bew8uF3rZKZJBDdctr49dhojbTXMe/BLPaUCaXqXTwtYd
	yMWA==
MIME-Version: 1.0
X-Received: by 10.68.113.65 with SMTP id iw1mr14783687pbb.129.1370964223845;
	Tue, 11 Jun 2013 08:23:43 -0700 (PDT)
Received: by 10.70.102.235 with HTTP; Tue, 11 Jun 2013 08:23:43 -0700 (PDT)
In-Reply-To: <20130611184802.7336d060@opensuse.site>
References: <CAEvUa7ki25JDVF_QQnNsVDwWvkpzvd0xBZpTF1EzVqoLvaFx0w@mail.gmail.com>
	<20130607222002.6d37ec61@opensuse.site>
	<CAEvUa7knKT=PJoHQMs8SrBDCW9Hi0+fXNTdL1NJ__0+s0tQcOQ@mail.gmail.com>
	<20130608080051.26e42526@opensuse.site>
	<CAEvUa7=pycMfFiAw8oUVkQ9LDF2R_X4n_NiEck8PX=0itZ01Hg@mail.gmail.com>
	<CAEvUa7nRmfMv4QF4+BZJh0=Zu4SJ0tQG86SDdifHazrAwrdMSw@mail.gmail.com>
	<20130611184802.7336d060@opensuse.site>
Date: Tue, 11 Jun 2013 11:23:43 -0400
Message-ID: <CAEvUa7m=X4h-6ECcroZYkQPJfjbevqeVDiHu7Jmqqkn7HxGKzg@mail.gmail.com>
Subject: Re: [BUG][PATCH] configure.ac: Respect the configured freetype-config
From: David Michael <fedora.dm0@gmail.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c01::22b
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
X-List-Received-Date: Tue, 11 Jun 2013 15:29:29 -0000

Hi,

On Tue, Jun 11, 2013 at 10:48 AM, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
> Does it also work for non-cross build? AFAIK it should, but just to
> confirm?

Yes, I did a native build and verified its grub-mkfont still runs, and
its output files match sha1sums of fonts from my distro's theme
packages.

Thanks.

David

