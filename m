Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yj29R-0004cu-Pe
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2015 05:01:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46276)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yj29P-0004Y4-2l
	for grub-devel@gnu.org; Fri, 17 Apr 2015 05:01:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yj29M-0000JO-JX
	for grub-devel@gnu.org; Fri, 17 Apr 2015 05:01:27 -0400
Received: from mail-qc0-x229.google.com ([2607:f8b0:400d:c01::229]:33354)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yj29M-0000JI-Fy
	for grub-devel@gnu.org; Fri, 17 Apr 2015 05:01:24 -0400
Received: by qcrf4 with SMTP id f4so20376192qcr.0
	for <grub-devel@gnu.org>; Fri, 17 Apr 2015 02:01:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=h0vqkgnOJOw9eGxhTMtSCPnQU0GO2daWGzNKF0wpKIM=;
	b=aEN6pOz29wszbQpwq+DAao6m/bFcQ1O59pqfz42LEntdLkuepcqaN8vJpz0ishcTi3
	TKiQh1rCLJnsARhOGUiId6LRcbmlMsOq4DV+hlMeajMW1IGDPXX6a4xdYrfCx3Xb0JtY
	B2arCP/eMmjcw1u5x7YGUj4If5vvMcytpGSc/724doT0819aBkLt6dUPXT5Npp2i7GLz
	XJdLkf/x/kMlRZ15ndS81cR3vFO82elEPC2LumQQMWTSJi0m+drgWaMHGBdtozH1TavU
	A7o+ox67Y3HDVqULCiJzUS61azDPuJ9DUORf64m6IfmviU9xSrghnR3zxxViYfSGHwt5
	VnVQ==
MIME-Version: 1.0
X-Received: by 10.140.89.200 with SMTP id v66mr2128441qgd.50.1429261283937;
	Fri, 17 Apr 2015 02:01:23 -0700 (PDT)
Received: by 10.140.142.207 with HTTP; Fri, 17 Apr 2015 02:01:23 -0700 (PDT)
In-Reply-To: <20150417064100.GB8017@linux-dsax.tai.apac.novell.com>
References: <1429088709-924-1-git-send-email-mchang@suse.com>
	<1429088709-924-4-git-send-email-mchang@suse.com>
	<20150416225819.7819ee12@opensuse.site>
	<20150417064100.GB8017@linux-dsax.tai.apac.novell.com>
Date: Fri, 17 Apr 2015 12:01:23 +0300
Message-ID: <CAA91j0XO0vKdo98GG+RBT3oNncct7JoT0Mi9d3Tx_2+QjP7_5Q@mail.gmail.com>
Subject: Re: [PATCH 3/3] Use UEFI MAC device as default configured by
	net_bootp6
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::229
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
X-List-Received-Date: Fri, 17 Apr 2015 09:01:28 -0000

On Fri, Apr 17, 2015 at 9:41 AM, Michael Chang <mchang@suse.com> wrote:
>>
>> Right now I am not even able to netboot in QEMU. Booting from CD and
>> attempting to read anything over net results in random failure.
>
> Are you using OVMF from openSUSE Factory

Virtualization repo.

 >
I was actually using it to
> test and verify the UEFI netboot, it works for me without problem for
> IPv4 and IPv6 network.
>

This is highly timing dependent so may differ for host, qemu, number
and speed of CPU versions etc.

>>
>> There is patch suggested in bug report
>> https://savannah.gnu.org/bugs/index.php?41731 but it currently crashes
>> OVMF so I cannot test it. Also it effectively makes multiple efinet on
>> single HW card useless anyway (it will open exclusively IPv4 instance
>> thus blocking any access to MAC device using SNP).
>
> Yes, I have to skip that patch to test IPv6 netboot, somehow it doesn't
> work with it ...
>

Try to enable serial console (-serial stdio) and see if OVMF crashed.

>>
>> So it looks like efinet needs redesign anyway.
>
> Agreed, but I'm not dare to do that so that's why I created this
> workaround patch.
>
> Let me know should I continue carrying it in the patch set or not? In my
> tests, without it somehow the net transfer stalls a lot due to multiple
> efinet card instance is configured ...
>

I have an idea what happens, I'll try to work on it at weekend. It
should make your patch unnecessary.

