Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cWJSQ-0007Mk-I2
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2017 04:01:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39579)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cWJSN-0007LA-So
	for grub-devel@gnu.org; Wed, 25 Jan 2017 04:01:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cWJSM-0005y3-TL
	for grub-devel@gnu.org; Wed, 25 Jan 2017 04:01:31 -0500
Received: from mail-qt0-x243.google.com ([2607:f8b0:400d:c0d::243]:35477)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cWJSM-0005xr-Pl
	for grub-devel@gnu.org; Wed, 25 Jan 2017 04:01:30 -0500
Received: by mail-qt0-x243.google.com with SMTP id f4so30025665qte.2
	for <grub-devel@gnu.org>; Wed, 25 Jan 2017 01:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=iQoUAuu59fGulwcZL/y1qKrO+F1JqO4i7NyeP07g/HI=;
	b=WzFBbqHJ+lpHFHEvrTNgNsyam0mRJabgceQsBUzgQXyXmKhXZ+vC8F4UZU58D5NZPp
	6tWXOyF80w8IOBgOnBmSUq4nqykezPlIu1uMWpBNbKo1EjQeuAmAlArlPNf/G9lWNTs1
	tfHNVv2rTb8HBDeaw7VybjyZMKmGf9k6ZL90MBYDLHyiM0K26gX/XhSU6IvecomG/Zty
	OWLOGdWg6hUUgfzyyktSp3vk9Qgkh0jP+t4K+5+r9mR5bobbsczCAsAZEN13OI7RXp9L
	3DgLrEsoN3RE2/kD0Pq4zsupeY1YrV44A6/mgzevtdWk15k0AVlH9NEtX5ASPW8SmidJ
	AVWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=iQoUAuu59fGulwcZL/y1qKrO+F1JqO4i7NyeP07g/HI=;
	b=Iawf7NddHFeLQhzrv5SPcz/T2y2J1cQv+RHJ0HDK3c/5ih02wiSKxCurqosm809Jrs
	n1ci0F0rXSvgddTgMynyDQPhXXie8agPPI2vK1z4DXgyfA06cKg7ukfCKG1X67bMagdz
	T5GsVBgoNyJ2X4QA9p40OyCugPeGDY+i8PAQgj6KgAj3YR0Kqu93nNGX0DmtUoDi7NZc
	BDXwrhfhP4gFUAAw8fMkVXUluKbJHOozyHVXVSZx/7Q8fF+bgreLJCZAAW9PADwj7PsR
	S71QBxGgaM6uAOUcYh6Ty+JPN70eoIGSNXpqHXUDx3B+wC1wowpkskA31apIlRqz5QHt
	/+PA==
X-Gm-Message-State: AIkVDXL/DkAzyOxfnsGX/mLaZgZV7YswPNztQdveR6qpBy3tqVbYdg/CXyzlq+lLcAjjZjAcyhWpzyxw6bCKQg==
X-Received: by 10.200.40.242 with SMTP id j47mr31956627qtj.24.1485334890187;
	Wed, 25 Jan 2017 01:01:30 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.41.245 with HTTP; Wed, 25 Jan 2017 01:01:29 -0800 (PST)
In-Reply-To: <20170125084953.GE16351@linux-9gqx.suse.de>
References: <1484874801-15420-1-git-send-email-ken.lin@hpe.com>
	<CAA91j0VtpjBk2GzXUR8U_k4sOYpfu2KuNp0gRqwhvApDZCX+RQ@mail.gmail.com>
	<20170125080946.GC16351@linux-9gqx.suse.de>
	<CAA91j0XBeKJRuw8JNRdrZNWZ-8PH3sDbMM=Ew-2b6C1V4QDBEg@mail.gmail.com>
	<20170125084953.GE16351@linux-9gqx.suse.de>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Wed, 25 Jan 2017 12:01:29 +0300
Message-ID: <CAA91j0WFHy1C61Bd320cXp-zN0QW7ZP+j6_k6T1gT-r4q1Vg+A@mail.gmail.com>
Subject: Re: [RFC 0/2] UEFI-based HTTP Boot
To: The development of GNU GRUB <grub-devel@gnu.org>, Ken Lin <ken.lin@hpe.com>,
	"Chang, Clay (HPS OE-Linux TDC)" <clayc@hpe.com>, kengyu@hpe.com,
	ljk@hpe.com, 
	"Ruan, Michael (HPS OE-Linux/VMware TDC)" <michael.ruan@hpe.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::243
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
X-List-Received-Date: Wed, 25 Jan 2017 09:01:33 -0000

On Wed, Jan 25, 2017 at 11:49 AM, Michael Chang <mchang@suse.com> wrote:
> On Wed, Jan 25, 2017 at 11:19:19AM +0300, Andrei Borzenkov wrote:
>> On Wed, Jan 25, 2017 at 11:09 AM, Michael Chang <mchang@suse.com> wrote:
>> > On Fri, Jan 20, 2017 at 05:50:56PM +0300, Andrei Borzenkov wrote:
>> >> On Fri, Jan 20, 2017 at 4:13 AM, Ken Lin <ken.lin@hpe.com> wrote:
>> >> > This RFC patchset is stacked on the previous HTTP boot patchset:
>> >> > https://lists.gnu.org/archive/html/grub-devel/2016-12/msg00088.html
>> >> > It re-uses some code from it, e.g. the DCHPACK
>> >> > with vendor_class_identifier=HTTPClient.
>> >> >
>> >> > Instead of implementing HTTP and HTTPS boot totally from software,
>> >> > UEFI firmware already defines APIs for HTTP(s).
>> >> > Please check UEFI spec. 2.5 and plus for the detail:
>> >> >
>> >> > 28.6 EFI HTTP Protocols
>> >> >
>> >>
>> >> Without reviewing patches themselves - we usually prefer to rely on
>> >> firmware as little as possible. We already have HTTP support, so what
>> >> is missing in grub that requires what amounts to full
>> >> re-implementation? Cannot we rather fix our HTTP support instead? This
>> >> will automatically benefit all supported platforms, of which EFI is
>> >> just one.
>> >
>> > Nothing wrong in providing firmware based approach in addition to grub's native
>> > stack of getting the similar things done.
>>
>> You cannot both shut off all layered protocols on physical adapter and
>> makes use of these layered protocols. This will need to implement
>> alternative networking stack first.
>
> They don't have to be runtime switch to operate at the same time. Make them
> distinct modules, and provid a swith for controlling the image being built. We
> already have --native switch in grub2-install to incorporate native disk modules
> rather than firmware's.
>

These patches hook into network stack of grub. So they either must
comply with this stack (which means - provide alternative network
driver for reasons I mentioned) or they must pretend "efihttp" is
disk.

