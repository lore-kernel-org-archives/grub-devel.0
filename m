Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1clYvi-0000zJ-MA
	for mharc-grub-devel@gnu.org; Wed, 08 Mar 2017 05:34:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49818)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kraxel@redhat.com>) id 1clWTy-0000vW-Sk
	for grub-devel@gnu.org; Wed, 08 Mar 2017 02:58:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kraxel@redhat.com>) id 1clWTv-0007Bx-S8
	for grub-devel@gnu.org; Wed, 08 Mar 2017 02:58:02 -0500
Received: from mx1.redhat.com ([209.132.183.28]:34618)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kraxel@redhat.com>) id 1clWTv-0007Bt-Mt
	for grub-devel@gnu.org; Wed, 08 Mar 2017 02:57:59 -0500
Received: from int-mx13.intmail.prod.int.phx2.redhat.com
	(int-mx13.intmail.prod.int.phx2.redhat.com [10.5.11.26])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id 678EB80F97;
	Wed,  8 Mar 2017 07:57:59 +0000 (UTC)
Received: from nilsson.home.kraxel.org (ovpn-116-95.ams2.redhat.com
	[10.36.116.95])
	by int-mx13.intmail.prod.int.phx2.redhat.com (8.14.4/8.14.4) with ESMTP
	id v287vw0b030179; Wed, 8 Mar 2017 02:57:58 -0500
Received: by nilsson.home.kraxel.org (Postfix, from userid 500)
	id 6CBB880B18; Wed,  8 Mar 2017 08:57:56 +0100 (CET)
Message-ID: <1488959876.6514.25.camel@redhat.com>
Subject: Re: [PATCH 0/7] efi: improved correctness, arm unification, and
	cleanup
From: Gerd Hoffmann <kraxel@redhat.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org, Alexander Graf <agraf@suse.de>,
	ard.biesheuvel@linaro.org, Laszlo Ersek <lersek@redhat.com>
Date: Wed, 08 Mar 2017 08:57:56 +0100
In-Reply-To: <20170228223537.9685-1-leif.lindholm@linaro.org>
References: <20170228223537.9685-1-leif.lindholm@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.26
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.27]);
	Wed, 08 Mar 2017 07:57:59 +0000 (UTC)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.132.183.28
X-Mailman-Approved-At: Wed, 08 Mar 2017 05:34:49 -0500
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
X-List-Received-Date: Wed, 08 Mar 2017 07:58:03 -0000

On Di, 2017-02-28 at 22:35 +0000, Leif Lindholm wrote:
> This patch series is really three different ones, but they unite around
> the need for (and the implementation) of more flexible control of memory
> allocation on UEFI systems.

Works fine in my testing, grub loads kernel, initrd, device tree just
fine, kernel successfully unpacks initramfs.

Then the kernel crashes when trying to access the efi variables.  But
that is a kernel bug, not a grub issue (Ard already submitted a fix for
this one).

cheers,
  Gerd


