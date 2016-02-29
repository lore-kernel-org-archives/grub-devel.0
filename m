Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aaP0o-0004xO-Um
	for mharc-grub-devel@gnu.org; Mon, 29 Feb 2016 09:41:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40987)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pjones@redhat.com>) id 1aaP0m-0004wW-Cq
	for grub-devel@gnu.org; Mon, 29 Feb 2016 09:41:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pjones@redhat.com>) id 1aaP0i-0006Rd-Tl
	for grub-devel@gnu.org; Mon, 29 Feb 2016 09:41:24 -0500
Received: from mx1.redhat.com ([209.132.183.28]:34928)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pjones@redhat.com>) id 1aaP0i-0006RD-OG
	for grub-devel@gnu.org; Mon, 29 Feb 2016 09:41:20 -0500
Received: from int-mx14.intmail.prod.int.phx2.redhat.com
	(int-mx14.intmail.prod.int.phx2.redhat.com [10.5.11.27])
	by mx1.redhat.com (Postfix) with ESMTPS id BCAED73058
	for <grub-devel@gnu.org>; Mon, 29 Feb 2016 14:41:19 +0000 (UTC)
Received: from redhat.com (ovpn-113-52.phx2.redhat.com [10.3.113.52])
	by int-mx14.intmail.prod.int.phx2.redhat.com (8.14.4/8.14.4) with ESMTP
	id u1TEfHWL011294
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=NO) for <grub-devel@gnu.org>; Mon, 29 Feb 2016 09:41:19 -0500
Date: Mon, 29 Feb 2016 09:41:17 -0500
From: Peter Jones <pjones@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: 2.02~beta3 release
Message-ID: <20160229144116.GA8123@redhat.com>
References: <56D30278.1090204@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <56D30278.1090204@gmail.com>
User-Agent: Mutt/1.5.24 (2015-08-30)
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.27
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.39]);
	Mon, 29 Feb 2016 14:41:19 +0000 (UTC)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Mon, 29 Feb 2016 14:41:25 -0000

On Sun, Feb 28, 2016 at 03:21:44PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Hello, all. I've just released 2.02~beta3. The goal of this release is
> to chase bugs so that we can move to 2.02 release. So from now on if yo=
u
> think that your patch should be included in 2.02 rather than in 2.03,
> please add [2.02] to the beginning of your email subject
>=20
> The tarball is available at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> and signature at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
>=20
> Signed with following fingerprint:
>  E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
>=20
> It's also available as a signed tag grub-2.02-beta3 in official git
> repository.
>=20
> If you don't have xz support alternatively you may consider files
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
> and signature at
> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig

Thanks, this is a great step.  What is the timeline we're planning to
follow?

--=20
        Peter

