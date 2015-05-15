Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YtC0g-0006Pq-BK
	for mharc-grub-devel@gnu.org; Fri, 15 May 2015 05:34:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59433)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YtC0e-0006Pj-Dn
	for grub-devel@gnu.org; Fri, 15 May 2015 05:34:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YtC0d-0007UN-5S
	for grub-devel@gnu.org; Fri, 15 May 2015 05:34:24 -0400
Received: from mail-qk0-x22d.google.com ([2607:f8b0:400d:c09::22d]:34546)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YtC0d-0007UI-19
	for grub-devel@gnu.org; Fri, 15 May 2015 05:34:23 -0400
Received: by qkgx75 with SMTP id x75so66531002qkg.1
	for <grub-devel@gnu.org>; Fri, 15 May 2015 02:34:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=77EDGkqCJxA1HMF+w9H5r2IDl7iBRAImkM5onSr6FJ0=;
	b=QO67rq/qh3a92Wtp39CfUGYK8Turxv0llzHSttx1kjKvjkh3FhVWYy8x72fS9OHGRs
	o6xjo0Ll73Y08wh/FspcPxOgbtf5FS+5YgU+GXRXE5/0e+y2ImM2GE0NncMKBx7+x8P0
	Px28cK4/MkljC2REnAlIujPMlnpFz5dsq9VJWOuR0gzS7cFk8wX241duMFhGbd/hbbl6
	ptzEcCTZXOFwRVD4zXbr2JXP2lgY6u8fEetJCuIi0+IiMNoorEBaggW9nVc8fF4BTQPh
	6OJihoi4luc5EnEVkx8HkoD8vCRXTn2wRJGlCwbRYygZh89qBKh3onwy5QwvW7wFmNHs
	bn1A==
MIME-Version: 1.0
X-Received: by 10.140.235.135 with SMTP id g129mr11799933qhc.74.1431682462528; 
	Fri, 15 May 2015 02:34:22 -0700 (PDT)
Received: by 10.140.142.79 with HTTP; Fri, 15 May 2015 02:34:22 -0700 (PDT)
In-Reply-To: <5555BC53.9030308@pipping.org>
References: <5548F5AB.4080305@pipping.org>
	<20150505203836.30e66cbc@opensuse.site>
	<554A0948.9050301@pipping.org>
	<20150506201645.492f1743@opensuse.site>
	<5551D8CF.8080905@pipping.org>
	<20150512144143.6f4713d0@opensuse.site>
	<5555BC53.9030308@pipping.org>
Date: Fri, 15 May 2015 12:34:22 +0300
Message-ID: <CAA91j0VWd5Jm2jbvHFWUS5TLoj4gXxb9NS-aK=F9rKVRimiTwg@mail.gmail.com>
Subject: Re: Future of installing GRUB to LVM volumes (and loop devices)
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c09::22d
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
X-List-Received-Date: Fri, 15 May 2015 09:34:25 -0000

On Fri, May 15, 2015 at 12:28 PM, Sebastian Pipping
<sebastian@pipping.org> wrote:
>
> I understand that some relations may be hard to impossible to detect.
> The cases that I have are plain parent-child relations, though.
> It would rock the house to get these cases covered again.
>
> (On a side note, text "unknown device type loop0" looks like a bug to me
> since "loop0" is not a type.)
>

It comes from Open Firmware part. May be it should be downgraded to
Info. But as long as it happens in grub-probe only it is OK.

>
>>>> Half working solution would be to assume that it is always child map.
>>>>
>>>> Or you can take shortcut and assume that /dev/mapper/XXXXpY is
>>>> partition of /dev/mapper/XXX but you still will need to verify it.
>>>>
>>>> Patches are welcome.
>>>
>>> I am still wondering: how come it was working in GRUB 2.00 but now
>>> longer is?
>>>
>>
>> But by you said in previous message that HEAD works? Not sure how
>> though :)
>
> That referred to the '(hd0)'-parameter-with-device-map case, only.
>
> This patch to grml-debootstrap says best what has stopped working:
> https://github.com/hartwork/grml-debootstrap/commit/a705ff45c2d053b0d90ec51700e2d25a760106f3
>

Could you please describe your exact configuration that does not work
(including all devices and their relationships) and what does not
work? Sorry if you did it already but I somehow lost track here.

