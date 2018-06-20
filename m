Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fVjZW-00069t-Hg
	for mharc-grub-devel@gnu.org; Wed, 20 Jun 2018 16:19:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49193)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matshch@gmail.com>) id 1fVj4j-00045c-Cl
	for grub-devel@gnu.org; Wed, 20 Jun 2018 15:47:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matshch@gmail.com>) id 1fVj4i-0005qi-Ns
	for grub-devel@gnu.org; Wed, 20 Jun 2018 15:47:29 -0400
Received: from mail-wr0-x234.google.com ([2a00:1450:400c:c0c::234]:47002)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matshch@gmail.com>) id 1fVj4i-0005qO-HF
	for grub-devel@gnu.org; Wed, 20 Jun 2018 15:47:28 -0400
Received: by mail-wr0-x234.google.com with SMTP id v13-v6so667753wrp.13
	for <grub-devel@gnu.org>; Wed, 20 Jun 2018 12:47:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=eXBboPaqsUQ5+UxH3T4AM+7ltJfSx5sWjEWbJWakcV8=;
	b=qy8wsRVTtF/4nkT3BQZbnw03jYxkma1ZBW7EukjL6MDlPNWpLWXwojkj5w0DK9zs3m
	yID4oAS50txHiwvgyX0o03MAc8uXa1w0HJtIAuJtmy3zqT8gXCy7BK11b069F0TeqqtY
	U+tB4GsQZ9JG/MAfIxyWwybYcbnddUlyTMFiEwmfECWbhteoGVZo1/5gitFE9JwV+DVO
	gzrGCT5tJ0VyYZvO010POjanpjwFMXucXwxj4aICkMDXWtcqLGQF3W1ixt8ZqkwzQF7m
	e7kWyqa27fcF2ldBWPdSD/PK7ODQBTMK4boOlB9oIN2Mdpm1WSpsczGLVF+2qCx+V5bM
	VTiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=eXBboPaqsUQ5+UxH3T4AM+7ltJfSx5sWjEWbJWakcV8=;
	b=cjZyeyrHp4hYcro82/u0I+/L0Tso2FqxQhH0dEWiT28wMnj0YUKqnRNtvTesm2lIYW
	mrx61KaGJKpg6+92AGeXFcnOChSnxjjlLZJApReR11e48heUfecFtRl5RQjyzgdLfBAy
	Rp1kH8qa7YR3kdc1K/E9TkGhsTesI014SFV0cg/vXvnGiOEwjC3BpbLqQ/vCbIanUrQJ
	Ng2+kDaODI/szTnK4ml4Pp4iwV0xTp8Xb8Qd9r+p1rti7GvFhAy5y4IGEWknhGScn5yz
	VaA80LS/ngd/g8KfwpFJCgyujpjjAyZfwR5QA2PhnneH9fpg5+nokj3AQgSXs9NbC03a
	g2SA==
X-Gm-Message-State: APt69E0u3WyEA9E185yfciq/XwTHL/4ENuubWQJPkkyHZ1GutcqVtU6h
	3KWKbla826DwhnxgcOADd2vzK1QhU86IuzqTKum+anv4
X-Google-Smtp-Source: ADUXVKImABnvK21FcLxdzCtGztoUjgdOrYIj7FzkCaKydIlKay5zFBeSqSctA/SqzyMmaj51OP0qrANcRaqnH2UO5lA=
X-Received: by 2002:adf:b1c2:: with SMTP id r2-v6mr154554wra.221.1529524046727;
	Wed, 20 Jun 2018 12:47:26 -0700 (PDT)
MIME-Version: 1.0
From: Artem Leshchev <matshch@gmail.com>
Date: Wed, 20 Jun 2018 22:47:15 +0300
Message-ID: <CAC9-yw9HOQho30056AFFFquwNPfVT6Tb1DB-K35S5fwsXKQexw@mail.gmail.com>
Subject: Generation of checksums.h in tests
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::234
X-Mailman-Approved-At: Wed, 20 Jun 2018 16:19:17 -0400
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
X-List-Received-Date: Wed, 20 Jun 2018 19:47:30 -0000

Hello.
I'm trying to get grub_func_test PASS and have found, that it depends
on some pregenerated checksums (saved in grub-core/tests/checksums.h),
which itself depends on unifont. In my environment something differs
and checksums doesn't match.

I've found in git log that this file sometimes regenerated for new
versions of GRUB and unifont. I wonder if there is some script to do
this. Looks like there is should be established process for generating
this stuff.

Other interesting question is "golden screenshots" checksums based on.
Are they published somewhere? Can they be generated from checksums.h?

Looking forward for answers.

