Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z0YXh-0001QP-3s
	for mharc-grub-devel@gnu.org; Thu, 04 Jun 2015 13:02:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35493)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z0YXe-0001PE-DP
	for grub-devel@gnu.org; Thu, 04 Jun 2015 13:02:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z0YXa-0002PQ-9m
	for grub-devel@gnu.org; Thu, 04 Jun 2015 13:02:54 -0400
Received: from mail-lb0-x22b.google.com ([2a00:1450:4010:c04::22b]:34783)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z0YXa-0002P8-2W
	for grub-devel@gnu.org; Thu, 04 Jun 2015 13:02:50 -0400
Received: by lbcmx3 with SMTP id mx3so31216991lbc.1
	for <grub-devel@gnu.org>; Thu, 04 Jun 2015 10:02:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=USDW4YvUj4I1NOcfhzrWSSuf+wc4MJokhliP+ONRBg0=;
	b=mR2sQ7eHkjZyMW7T2BfIXDqhbqqEouj4TMzpkzCysjXMIUpuvgf5si0dG2PSKjtjxn
	xHj51MDehcvqaqcJDR5lqE8aRGKNQfcmBcLogYMLrV1UC725Wyv9A1o6gmf81J3cAV00
	I0RASo8jhiJzlTtaJ7ok1Utxd3/zLrf9Ugu63v+lCTDOJEJbZ/loHikUx/aF2GmFUbDS
	fCLC8nIp6I/6PEwNPjgyyUIOc2kX9BN32Qo2TCIAUBwoQuhk0DL9rwAyIqbzEO6cVr9s
	h7ifeU4WGJQ+crEQqcNq+bEZNwpjIRCk8wr/+6u74vfpkn7HAQgopghXmfuRpfKQPDHj
	+3CQ==
X-Received: by 10.152.197.2 with SMTP id iq2mr38902103lac.103.1433437369283;
	Thu, 04 Jun 2015 10:02:49 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id g3sm906642lam.28.2015.06.04.10.02.48
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 04 Jun 2015 10:02:48 -0700 (PDT)
Date: Thu, 4 Jun 2015 20:02:47 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Toomas Soome <tsoome@me.com>
Subject: Re: multiboot2.h & multiboot_header_tag_module_align
Message-ID: <20150604200247.569a5aef@opensuse.site>
In-Reply-To: <723C8F05-88DB-457E-8F4F-771348A4A9F0@me.com>
References: <B82A32A2-6542-40DC-9271-B42E9184AB17@me.com>
	<55706F68.5080100@gmail.com>
	<BC265572-A17F-45D5-AAEF-E92B3B8D757A@me.com>
	<20150604191914.41653084@opensuse.site>
	<397C2E4D-B5C1-4937-B761-7C5A4A05E527@me.com>
	<20150604193651.75e8ab04@opensuse.site>
	<723C8F05-88DB-457E-8F4F-771348A4A9F0@me.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22b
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
X-List-Received-Date: Thu, 04 Jun 2015 17:02:55 -0000

=D0=92 Thu, 04 Jun 2015 19:46:06 +0300
Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

>=20
> patch attached.=20
>=20
>=20

applied to master and multiboot2 branch. Thanks!

