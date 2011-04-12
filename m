Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9VHo-0005Gi-BR
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 00:33:08 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48644)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1Q9VHm-0005Fn-AR
	for grub-devel@gnu.org; Tue, 12 Apr 2011 00:33:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1Q9VHl-0005ws-Fh
	for grub-devel@gnu.org; Tue, 12 Apr 2011 00:33:06 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:49075)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1Q9VHl-0005wj-DM
	for grub-devel@gnu.org; Tue, 12 Apr 2011 00:33:05 -0400
Received: by qwa26 with SMTP id 26so4761609qwa.0
	for <grub-devel@gnu.org>; Mon, 11 Apr 2011 21:33:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=HJJGda1KABP+kpLQNIXK7RmHt7CLc7GOQvXLgJfW6GM=;
	b=gdaNFjI+c2VEum/6yuQu9zK3m0pBN7NRgPdlxG16SZxBYn4xX/75BTwEJKyWedAllK
	k7NrNeNY37ZGuR7geBCjhxlIaxhWPGZtBOZHqs7bwGYHQsGYoWetxJcgx8uTVPKN7r/g
	Tjt/dTyQ/mvADbZVOZFIdgnHguMgzftfHq8fc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=WVke+tH8FSX+ckQ+0zxQKxOKd5Y8OZRFO6bw0cJFt3KrpxkBNLEHhJPkmmMMN7Rkn0
	waq9jyPS9JmNoSL5Ubd367YvTp7Zfie3KAE2Gkap21Qasc2mPuyg3oKkiisOGVtjxYkJ
	5iQbDUJz7k69yQztWIkIYxvJlqf6CUXsva9HA=
MIME-Version: 1.0
Received: by 10.229.40.213 with SMTP id l21mr4790511qce.143.1302582782466;
	Mon, 11 Apr 2011 21:33:02 -0700 (PDT)
Received: by 10.229.141.15 with HTTP; Mon, 11 Apr 2011 21:33:02 -0700 (PDT)
In-Reply-To: <4DA36E7A.4020308@gmail.com>
References: <4DA36E7A.4020308@gmail.com>
Date: Mon, 11 Apr 2011 23:33:02 -0500
Message-ID: <BANLkTik0MqNsgDmCAspG03S27x9ZOH4A2A@mail.gmail.com>
Subject: Re: Automatic module license checking
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.41
Cc: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Apr 2011 04:33:07 -0000

When does this check run?  Seems ridiculous to do this on every boot
cycle, a bootloader should execute as quickly as possible, not try to
solve the world's legal problems.

Just my $0.02

2011/4/11 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Hello, all. Due to recent case of non-compliance with GPL in a project
> using GRUB2 codebase and according to new GNU guidelines I've
> implemented an automatic module license checking. This checks doesn't
> change in nothing the distributor obligation: any GRUB2 module is
> covered by GPLv3(+) (and optionally dual-licensed under another
> license). However, this change makes this compliance requirement
> explicit by requiring author to put a GRUB_MOD_LICENSE macro. Also note
> that everybody is allowed to remove the said check but doing so doesn't
> free from legal GPL obligation. When implementing this check I've added
> a bunch of GRUB_MOD_LICENSE and GRUB_MOD_DUAL_LICENSE, I'll be grateful
> if everyone who sees a problem (e.g. non-correspondance between license
> header and macro) would report it to me and I'll fix it as soon as time
> permits.
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

