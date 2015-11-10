Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zw3ru-0004G9-Bh
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2015 03:01:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34514)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zw3rm-0004FG-B9
	for grub-devel@gnu.org; Tue, 10 Nov 2015 03:01:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zw3rc-0006Bf-Vb
	for grub-devel@gnu.org; Tue, 10 Nov 2015 03:01:22 -0500
Received: from mail-ob0-x22a.google.com ([2607:f8b0:4003:c01::22a]:35153)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zw3rc-0006BY-QS
	for grub-devel@gnu.org; Tue, 10 Nov 2015 03:01:12 -0500
Received: by obbnk6 with SMTP id nk6so26579751obb.2
	for <grub-devel@gnu.org>; Tue, 10 Nov 2015 00:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=yMQMcwdkSbtiMVEc1yYdz3/xQuSmenRQpC01SEgA7jw=;
	b=bvadhocreANUwvHR3d+/B0UFBJR4I5KBMu4FVjMLK3XUPDSUoZ2OToWUbOX6Vks4oi
	aB46+PsH/VI4pPX1saws0e2SzlCg1kjIBT5R42mheujFHPfolqxzHksfnTPLso44uYcl
	Jp587D27NgH7ddh9Q9TnwCJPYoH5w9mNeEkhfKxpsaMXySRki9Sb1Ev4Viu9orZl+tHz
	0LLjbL2KKDuuIxbjCII56HW1vDnZpjjPgkL92ao4ORbxNluuQRqhtcrKkro1eaapboY1
	QSjf7HTJkcfZBlgHRNTM5PQZtA4cPs0KioZw0xURT+h3LEhL2a1/LXH/xWATbCDDGUS9
	1DiQ==
MIME-Version: 1.0
X-Received: by 10.60.232.42 with SMTP id tl10mr963269oec.29.1447142472189;
	Tue, 10 Nov 2015 00:01:12 -0800 (PST)
Received: by 10.202.102.151 with HTTP; Tue, 10 Nov 2015 00:01:12 -0800 (PST)
In-Reply-To: <562EA2D8.90401@gmail.com>
References: <1671671c705298f7d6e8c7e79805564b3b662548.1445895272.git.eric.snowberg@oracle.com>
	<0c372888b3d2eff761c27e1d133bd9858d0267f9.1445895272.git.eric.snowberg@oracle.com>
	<562EA2D8.90401@gmail.com>
Date: Tue, 10 Nov 2015 11:01:12 +0300
Message-ID: <CAA91j0UdUgM+hZuKqu_4s7tGTrVx5cLwVqq7gVcNgzP8+efezg@mail.gmail.com>
Subject: Re: [PATCH 3/3] ieee1275: ofdisk - don't continue to query block-size
	after we have it
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22a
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
X-List-Received-Date: Tue, 10 Nov 2015 08:01:29 -0000

On Tue, Oct 27, 2015 at 1:02 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 26.10.2015 22:43, Eric Snowberg wrote:
>> Within commit: 87ec3b7fa9061f470616ed927fc140e995831c00 - "Don't continu=
e
>> to query block-size if disk doesn't have it.=E2=80=9D  Disks that return=
ed 0 to the
>> block-size query, still get queried every time.
>>
>> Fix logic in grub_ofdisk_get_block_size so the block size is not request=
ed
>> upon each open since it will not change.
>>
> Is it true for removable disks as well? What about someone unplugging
> USB stick and plugging-in 4K USB HDD?

Does OBP alone have hotplug support until OS is running?

