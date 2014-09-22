Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XW9pj-0001G4-Ut
	for mharc-grub-devel@gnu.org; Mon, 22 Sep 2014 16:03:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57261)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michael.marineau@coreos.com>) id 1XW9pi-0001Dm-2Z
	for grub-devel@gnu.org; Mon, 22 Sep 2014 16:03:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michael.marineau@coreos.com>) id 1XW9pg-00009T-UC
	for grub-devel@gnu.org; Mon, 22 Sep 2014 16:03:38 -0400
Received: from mail-wi0-x232.google.com ([2a00:1450:400c:c05::232]:36825)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michael.marineau@coreos.com>) id 1XW9pg-000090-Mv
	for grub-devel@gnu.org; Mon, 22 Sep 2014 16:03:36 -0400
Received: by mail-wi0-f178.google.com with SMTP id z2so3776276wiv.5
	for <grub-devel@gnu.org>; Mon, 22 Sep 2014 13:03:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=GBd6PoJHt96rEGsGOeGNRsFDfLZp/9iT3v2YYGJcpUk=;
	b=eLrzTt3VAzD6S7GfUy8Qwu0wR8PumG4sI0pEk6xdTolt7KjZFlbJkm9dsMr2Y/77la
	+NOlpUrsni1Cq++JLf3ZTSUEKHexaoJLCDXtPmQdPuM9iuvLFrV9u/dsvIXRIzSsgPvg
	3oeLr9a/tJtup3Y5nha5A8OssRbc93ig0XaQE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=GBd6PoJHt96rEGsGOeGNRsFDfLZp/9iT3v2YYGJcpUk=;
	b=EURaC9fbr1l3Ulk5RCB67nAQkM4/OGQfPT6MAP2BZiFwvocn0AnqHvob6QKSp17tur
	XSphTTK5qB4vTWqz+a5WWLCQBjP4ccuAKwLG15GgsWCJFNBt7K6U6q8V0aki6R2VXcRn
	GrYYKk1n3V7iAvUxFbRC3jsLp/L3tSE/bDIjkaUB9BLR5gw97RfSsxYjdO8rpvvJhfD4
	kYgT4ZOx4bVJrYZjnLAonGZbN9D6wJl1k0lGu+XadyVhv5F0tCY91Ac42rw3Q4/Br4Rt
	XYDLLpFW1VgW4VeK8p6j8dnuDS4LHVwxfGghfmsj3ULto5Obrd8P/Yo12Jw5O5CepXHC
	MSZw==
X-Gm-Message-State: ALoCoQkwgdF8lVfzlqJr5m1R0ijqLwNGJaifp8TTLizbEzDVx7CHbRWTiGUprfTUNLH2g7g93RsH
MIME-Version: 1.0
X-Received: by 10.180.13.42 with SMTP id e10mr534614wic.1.1411416210773; Mon,
	22 Sep 2014 13:03:30 -0700 (PDT)
Received: by 10.194.16.38 with HTTP; Mon, 22 Sep 2014 13:03:30 -0700 (PDT)
In-Reply-To: <20140922231957.18ebb350@opensuse.site>
References: <1411412346-4003-1-git-send-email-michael.marineau@coreos.com>
	<20140922231957.18ebb350@opensuse.site>
Date: Mon, 22 Sep 2014 13:03:30 -0700
Message-ID: <CAGr1u3tXADU3ehWZTtUN42CLGYno4rAp1t9rYs8rT+ohsBf_KQ@mail.gmail.com>
Subject: Re: [RFC PATCH] Add new partition type API and convert GPT type
	checks.
From: Michael Marineau <michael.marineau@coreos.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::232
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
X-List-Received-Date: Mon, 22 Sep 2014 20:03:39 -0000

On Mon, Sep 22, 2014 at 12:19 PM, Andrei Borzenkov <arvidjaar@gmail.com> wr=
ote:
> =D0=92 Mon, 22 Sep 2014 11:59:06 -0700
> Michael Marineau <michael.marineau@coreos.com> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>
>> This introduces a new type() function for partmaps modeled after the
>> label() and uuid() functions for filesystems. A likely future extension
>> will be support partition labels and uuids as well.
>
> Is there other partition type beyond GPT that supports it? What
> advantages it has over using filesystem label or uuid?

From a quick glance through the other partmap modules looks like amiga
has parttype and apple has a parttype and partname. msdos of course
just has one byte types. As far as I can tell it is only GPT that has
all three: type, label, and uuid. I've started with just type since
that is what I need to make use of and copying the code to re-read the
type field yet again felt silly. My final goal is actually a module
that will search for two partitions of the same type and select
between them based on some other metadata. Since searching by
partition type is already a common task in the grub code base
providing an API to do so seemed like a good starting point. Others
will likely find extending this to support label and uuid more useful.
For example with GPT the Linux kernel can use
"root=3DPARTUUID=3D<someuuid>" directly, unlike LABEL=3D or UUID=3D which m=
ust
be implemented in an initrd.

>
>>                                                    This is in
>> preparation for adding more functionality like a search.part_type
>> command.
>>
>
> What is use case? search is expected to return a single object; but you
> cannot presume uniqueness of partition of given type. That's different
> from label or uuid.

search.part_type is really just a useful test case for me but it could
be useful for finding the EFI System partition and similar special
boot partitions. It will be easy to extend to support
search.part_label or search.part_uuid which would be useful when
paired with root=3DPARTUUID=3D or when the filesystem information is
unknown or not significant.

