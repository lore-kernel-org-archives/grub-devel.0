Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XBSqv-0005Kx-Fs
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2014 14:07:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53842)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XBSql-00058Z-9o
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:07:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XBSqd-0003Gl-Rw
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:07:11 -0400
Received: from smtp.gentoo.org ([140.211.166.183]:58530)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XBSqd-0003GU-Lw
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:07:03 -0400
Received: from mail-ig0-f170.google.com (mail-ig0-f170.google.com
	[209.85.213.170])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id EA45533FFDD
	for <grub-devel@gnu.org>; Sun, 27 Jul 2014 18:07:01 +0000 (UTC)
Received: by mail-ig0-f170.google.com with SMTP id h3so2775366igd.3
	for <grub-devel@gnu.org>; Sun, 27 Jul 2014 11:07:00 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.42.24.211 with SMTP id x19mr4573357icb.95.1406484420022;
	Sun, 27 Jul 2014 11:07:00 -0700 (PDT)
Received: by 10.64.142.17 with HTTP; Sun, 27 Jul 2014 11:06:59 -0700 (PDT)
In-Reply-To: <53CF6732.4030500@gmail.com>
References: <20140403220112.3741074b@opensuse.site>
	<53CF6732.4030500@gmail.com>
Date: Sun, 27 Jul 2014 14:06:59 -0400
Message-ID: <CAJ0EP40S=pWoBqmuzbv5t3V_qDOarbchBBMSqwFp7YOB_p0z3Q@mail.gmail.com>
Subject: Re: HOST_* flags are not used by gnulib
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Sun, 27 Jul 2014 18:07:19 -0000

On Wed, Jul 23, 2014 at 3:41 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 03.04.2014 20:01, Andrey Borzenkov wrote:
>> I noticed that host flags are not propagated to gnulib. This does not
>> feel right; in particular I noticed it because attempt to enable
>> debugging for host tools (HOST_CFLAGS=3D-g) did not work for gnulib file=
s.
>>
> It should be just CFLAGS (refer to INSTALL)

Last I checked, CFLAGS ends up getting used for both host utilities
and at least some of the target/boot code. That might be a bug in the
build system.

