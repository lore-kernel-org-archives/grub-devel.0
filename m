Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NX5gQ-0003Kx-7T
	for mharc-grub-devel@gnu.org; Mon, 18 Jan 2010 23:27:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NX5gP-0003Kk-3J
	for grub-devel@gnu.org; Mon, 18 Jan 2010 23:27:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NX5gK-0003K4-G5
	for grub-devel@gnu.org; Mon, 18 Jan 2010 23:27:12 -0500
Received: from [199.232.76.173] (port=39723 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NX5gK-0003K1-AK
	for grub-devel@gnu.org; Mon, 18 Jan 2010 23:27:08 -0500
Received: from mail-qy0-f201.google.com ([209.85.221.201]:43606)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NX5gK-00037g-3R
	for grub-devel@gnu.org; Mon, 18 Jan 2010 23:27:08 -0500
Received: by qyk39 with SMTP id 39so2129004qyk.27
	for <grub-devel@gnu.org>; Mon, 18 Jan 2010 20:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=HtCWdUtqvQ9mNXxyJgWkAOrE7XLg8voBkac7aM0XRqw=;
	b=P0SMM0pC87hXKKkA5B83ksdPleuWFmSls4b7utu8zOqf5yxtsn5f+VjT6kusjyO1in
	b2mBiY0zdz9wCM9Yh2vsKbzsyeJPSExUDWB+mn17bqQAoY+oFdFbQa5gVEi9W/+s4pa1
	mXjBoQ9Ml2s4WuJoUhi6AZuhv8IQGHIUCf/g0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OdXSUBiwUpxQ1Sq1DNtWTIPyfi4Fhk7X2Vl9uKACQPzPD8f7bdLf7TsNgEZbNf7q8X
	bLJHkFJx1a+kNl3PwSAH7nhFMfTTmA5/eKhFg9bb74aEWxSM8dDWyr3jr5ZHdSgTrt5x
	1JGToWiwbPSRLDehl0COWcv6QUW1LeM/HqWeE=
MIME-Version: 1.0
Received: by 10.220.127.84 with SMTP id f20mr2344563vcs.84.1263875227484; Mon, 
	18 Jan 2010 20:27:07 -0800 (PST)
In-Reply-To: <20100118181536.GV5847@riva.ucam.org>
References: <d019d53c1001140131v7c451e56o9f21e3cd2d2eb3ea@mail.gmail.com>
	<20100118094915.342a0469@svelte> <20100118181536.GV5847@riva.ucam.org>
Date: Tue, 19 Jan 2010 09:57:07 +0530
Message-ID: <d019d53c1001182027l402dddf9u75efa6e70539a73@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bazaar workflow for GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Jan 2010 04:27:13 -0000

On Mon, Jan 18, 2010 at 11:45 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
>
> I recommend using a checkout for trunk, because that way bzr takes out a
> write lock on the branch when you start committing and doesn't release
> it until it's finished; it also warns you immediately if you're out of
> date rather than making you commit and try to push before you find out.
> This is a much more robust workflow for shared branches in my
> experience.
>

These are the exact features I want for the trunk branch.  How
different is a checkout from a branch?  Can i create feature
*branch*es from a *checkout*, like in:

bzr checkout sftp://bvk@bzr.sv.gnu.org/srv/bzr/grub/trunk/grub trunk
bzr branch trunk feature-foo

How different would such a feature branch be, from regular branch?


thanks,
-- 
bvk.chaitanya


