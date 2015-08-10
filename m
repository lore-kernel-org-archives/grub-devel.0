Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZOnje-0000Ig-4p
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2015 10:07:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZOnjb-0000Hb-Jn
	for grub-devel@gnu.org; Mon, 10 Aug 2015 10:07:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZOnjX-0001j4-L6
	for grub-devel@gnu.org; Mon, 10 Aug 2015 10:07:27 -0400
Received: from mail-oi0-x22d.google.com ([2607:f8b0:4003:c06::22d]:35667)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZOnjX-0001iw-GA
	for grub-devel@gnu.org; Mon, 10 Aug 2015 10:07:23 -0400
Received: by oihn130 with SMTP id n130so88429886oih.2
	for <grub-devel@gnu.org>; Mon, 10 Aug 2015 07:07:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=TBZ4DfBOTs3ZSFLzrsAGDOfjow8t0ft8bh3KzjBFIA4=;
	b=z057vRAOiDQbiRMahktcNsxQRzkJs2ztR3xqtPYj6l43AAZS53WBfvou2/57jn/XuU
	jwMAviKYOHhbsyKrBOspalXRs8f6irhLOlExftSDrRuaChbbFA3NqAkgSTQf36bpWgNf
	9O8rA2JSgrZcZlRajQ+Y+qNe0/w7T7yJxV0X8fUqBdZIYd7Pw85YLzNYKiHWNv1dXja/
	qJgKKa4FKpg7GTbXCESwsUFxDlMY7JZl9JknoyiPuGkcpyqzwNIYhJEaauSuld0RqeMG
	/XCwbn3R2Ui6rgEtxadvj9z+7hQTUYtpo44O0oplwW2UQSiC6ipeMco5z/O2xq+GQXnJ
	r9yQ==
MIME-Version: 1.0
X-Received: by 10.202.77.78 with SMTP id a75mr8383758oib.32.1439215642786;
	Mon, 10 Aug 2015 07:07:22 -0700 (PDT)
Received: by 10.202.214.12 with HTTP; Mon, 10 Aug 2015 07:07:22 -0700 (PDT)
In-Reply-To: <55C8AE69.8000201@fb.com>
References: <1438799799-32097-1-git-send-email-jbacik@fb.com>
	<1438799799-32097-3-git-send-email-jbacik@fb.com>
	<20150809175828.73d61027@opensuse.site> <55C8AE69.8000201@fb.com>
Date: Mon, 10 Aug 2015 17:07:22 +0300
Message-ID: <CAA91j0VDStJ45AkvFHMuXOjqV+28kf07Q11-b46kbj5HCqRUng@mail.gmail.com>
Subject: Re: [PATCH 3/3] net: fix ipv6 routing
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Josef Bacik <jbacik@fb.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22d
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	=?UTF-8?B?5by15paH6I+v?= <mchang@suse.com>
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
X-List-Received-Date: Mon, 10 Aug 2015 14:07:28 -0000

On Mon, Aug 10, 2015 at 5:00 PM, Josef Bacik <jbacik@fb.com> wrote:
> On 08/09/2015 10:58 AM, Andrei Borzenkov wrote:
>>
>> =D0=92 Wed, 5 Aug 2015 14:36:39 -0400
>> Josef Bacik <jbacik@fb.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>>> Currently we cannot talk to ipv6 addresses outside of our local link ar=
ea
>>> because we don't setup our routes properly nor do we talk to the router
>>> properly.  Currently net_ipv6_autoconf adds routes for the local link
>>> prefix and
>>> ties it to the global link device.  This isn't helpful at all, we
>>> completely
>>> drop the router part of the router advertisement.  So instead create a
>>> "default
>>> route" flag in routes and create a new route with the local link prefix
>>> and the
>>> router source address.
>>>
>>
>> Note that RA does not always mean default route. You need to check
>> router lifetime to decide whether to use it as default route.
>
>
> I've been reading the spec a lot recently and I couldn't figure out a way=
 to
> differentiate between a default route and just another route.

Probably I was not clear. You should not use RA to add *any* route
unless it claims to offer one. Your patch did not check for it.
"Default" was wrong here, I did not mean to distinguish between
different types of routes (actually, I am not sure if SLAAC can add
default route in usual sense).


>
> Eesh I just ripped that out didn't I?  Sorry about that, I'll rework this
> again.  I think I'll do like you said above, just kind of create an
> interface with different scopes and that way if you use both slaac and dh=
cp
> and get the same address we don't end up with two different interfaces.  =
And
> then I'll come up with something to tie the routers to the interfaces and
> rework the route stuff so it is a bit cleaner.  This will probably be
> towards the end of the week, I've found some weird timeout problem in the
> TCP stack I'm trying to track down, once I've figured that out I'll rewor=
k
> this patch.  Thanks,
>

Thank you for working on it!

