Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1adZF6-0008Rb-Tp
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2016 03:13:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58516)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1adZF5-0008QH-6k
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:13:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1adZF4-00020M-D7
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:13:15 -0500
Received: from mail-ig0-x233.google.com ([2607:f8b0:4001:c05::233]:35155)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1adZF4-00020A-8C
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:13:14 -0500
Received: by mail-ig0-x233.google.com with SMTP id vf5so5991978igb.0
	for <grub-devel@gnu.org>; Wed, 09 Mar 2016 00:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=yP3P/UaTHfjsSXBwvpmUANMT3Wt/R6tOom9OHGcyaAc=;
	b=h57RTWCps6v4PckDj570J+qrzYnny4G0HeiVD+72uE4EX/feXg9/Fp2P7bmgsH3GTO
	ARsi9X2po8QJ20YCkEzUnpooDTQrIEee4xLFCI3vGAqN0UlI/U/9F7QV7P/+HjxSY1C3
	4wvgwy2y8hWjW7Hyq98qe5rWAdvGNpn4JBh/Df2pCecRF3FCbi5QJtA1VfsmzNAODQV1
	rhiDiNmjG0CCkXnMyrST3ZwxCP2e6u4u20oAeO5fo0HQdcCPeChPbMcdikAtwCsoUwY7
	B4X7bA/3I0UEKdG2TXboJKNPyJ63blUY3ZgVwJOmyCRxYFcg0113yruA7zHKg/vTkUvq
	mUgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=yP3P/UaTHfjsSXBwvpmUANMT3Wt/R6tOom9OHGcyaAc=;
	b=maP7gmln30ec195tVSXV/P9BUlE30K+igDO+CayXf119SfXMIaHLnPvN35dEbnSNvT
	p5OUt0s8Y+XxW/U05dKbnJcAa6kyu9K/XmcWTeGnB5g+91SY+6ypUEB8wVDKOWpwSPnz
	iDKY2nxPjnqO83qntLg6PiAI6GyjnZmnaoP8bAyOnNzM8WUHO3wy1U0LG8qMJFZQpIar
	r3Ymx3aW/nAbMm32BNn1KW0m/55oqwpWYKrUTJNfzR6EKMn/a3G6BIrC9tFRqwy/pui1
	isri+XgM4zEpurD68bDtXnZPheWvb9ClE+0aCZfpPgSrmV3TC2rr0dLhTULKeql0hpew
	XQLw==
X-Gm-Message-State: AD7BkJICPVZrsm7QERX6L3/0yG8i2Adv2RPmN3BFQv/RBZ3iGMeubxDQ9xrm+egsKk/QJQ0wqUm1UrLgvr9BsQ==
MIME-Version: 1.0
X-Received: by 10.50.79.167 with SMTP id k7mr22228884igx.27.1457511193465;
	Wed, 09 Mar 2016 00:13:13 -0800 (PST)
Received: by 10.107.164.38 with HTTP; Wed, 9 Mar 2016 00:13:13 -0800 (PST)
In-Reply-To: <20160309075446.GC26686@linux-dsax.tai.apac.novell.com>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160309063845.GA20621@aepfle.de>
	<20160309075446.GC26686@linux-dsax.tai.apac.novell.com>
Date: Wed, 9 Mar 2016 11:13:13 +0300
Message-ID: <CAA91j0VeQ5TUEvObeOt4s6rBQ_ZG5j_cenO426SvcZJ=5E7DtA@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrey Borzenkov <arvidjaar@gmail.com>, Colin Watson <cjwatson@debian.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::233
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
X-List-Received-Date: Wed, 09 Mar 2016 08:13:16 -0000

On Wed, Mar 9, 2016 at 10:54 AM, Michael Chang <mchang@suse.com> wrote:
> On Wed, Mar 09, 2016 at 07:38:45AM +0100, Olaf Hering wrote:
>> On Wed, Mar 02, Vladimir 'phcoder' Serbinenko wrote:
>>
>> > I would like to come up with a complete list of 2.02 blockers in one week time,
>> > so that we can have a reasonable timeline
>>
>> Did anyone took the time to fix btrfs support (convert it from handling
>> btrfs as filesystem into that what it really is: a container of subvolumes)?
>
> I think the first thing to decide is the path scheme on a subvolume to
> be used in grub config. Currently it's treated as if no subvolume and
> use path from topmost tree. It's good to get btrfs handled consistently
> as other file systems but sacrificing the abilty to be always boot from
> default subvolume.
>

It is hardly 2.02 material, so should be discussed separately.

