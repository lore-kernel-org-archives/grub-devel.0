Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1CfF-0008Ju-02
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2018 11:07:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49305)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hdegoede@redhat.com>) id 1f1CfD-0008JS-06
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:06:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hdegoede@redhat.com>) id 1f1Cf9-0006X3-SZ
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:06:58 -0400
Received: from mail-wm0-f45.google.com ([74.125.82.45]:55383)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <hdegoede@redhat.com>) id 1f1Cf9-0006Wk-LT
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:06:55 -0400
Received: by mail-wm0-f45.google.com with SMTP id b127so4744423wmf.5
	for <grub-devel@gnu.org>; Wed, 28 Mar 2018 08:06:55 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=OBQugPRGYmY19lrClZ8CUOxYwWS6y97wiffiUZcRtFc=;
	b=EfDpN3Ae9AE6CirgwgDskn0DQrwKffUIkD/ks4Wj0bqWlwOuVH86YibUFg3HIQBSR0
	bkQsQpiTLQv7+IncEDo/VIdGnOQTPfqUFuHYdQudnATxrSpoXM0SUWWbbOIq3+V4Ubj4
	ZZXe7VWq0HPhb+pusKDD0Lx5daKEQAyXjayx0rzxkJqz49jeAi13pCqiMm2zKZXvtUPs
	N05t2i7zh7lqIL1IPeSgIxnPautJoTq1M/RFy0TmNJRfHAdBzRJX+DVUhobRukHEIBEs
	8KpdS6vxIDwKBIXWydivsjsnrsv5y85N7ky+dZTlBPjrrRd0PJcW8x4+vt0vXbfL/9M6
	e5tA==
X-Gm-Message-State: AElRT7H597M3x1blZDbn39D9V1Mfl/sD+HfbJOwMMUOXnJdDSoJfEfHJ
	Oz5O1o9wep5KL4Y7rBl1ZckkDQ==
X-Google-Smtp-Source: AIpwx4+PH8lEogSuZcM+16BnW+oIIUps4ayWUlVdPYuz4AjKKOPw/ngo26C9f1JPHaILdvNaRoAAMg==
X-Received: by 10.80.157.205 with SMTP id l13mr3651903edk.291.1522249614625;
	Wed, 28 Mar 2018 08:06:54 -0700 (PDT)
Received: from shalem.localdomain (546A5441.cm-12-3b.dynamic.ziggo.nl.
	[84.106.84.65])
	by smtp.gmail.com with ESMTPSA id z4sm2560881edm.44.2018.03.28.08.06.53
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 28 Mar 2018 08:06:53 -0700 (PDT)
Subject: Re: [PATCH 2/4] Accept Both ESC and F8 as user interrupt keys
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>,
	The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
References: <20180328145028.21555-1-hdegoede@redhat.com>
	<20180328145028.21555-3-hdegoede@redhat.com>
	<20180328145631.7rqxej4yrn5keydr@csclub.uwaterloo.ca>
From: Hans de Goede <hdegoede@redhat.com>
Message-ID: <551a4dfe-9ed6-ef5e-196a-b8e3fc0d3f54@redhat.com>
Date: Wed, 28 Mar 2018 17:06:53 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180328145631.7rqxej4yrn5keydr@csclub.uwaterloo.ca>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.45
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
X-List-Received-Date: Wed, 28 Mar 2018 15:06:59 -0000

Hi,

On 28-03-18 16:56, Lennart Sorensen wrote:
> On Wed, Mar 28, 2018 at 04:50:26PM +0200, Hans de Goede wrote:
>> On most Bay Trail, Cherry Trail and Apollo Lake devices the ESC key is
>> the hotkey to enter the BIOS/EFI setup screen.
>>
>> This makes it hard for the user to show the grub-menu when it is hidden
>> and a short timeout is used, because pressing ESC too early leads to the
>> user entering the BIOS/EFI setup screen.
>>
>> F8 is (almost?) always free (on X86/PC platforms) as Windows uses this for
>> its boot menu, so also accept F8 as interrupt/show-menu key. As an added
>> advantage this is also more discoverable / easier for users coming from
>> Windows.
> 
> I have seen F8 and F12 used as boot menu keys on many systems.  I would
> not consider it usually free.  Maybe it has become less common after
> windows started using it, but it isn't that unusual.  ASUS seems to be
> a major user of F8 for boot menu.  Not exactly an uncommon system board.
> Some Lenovo desktops also use F8 for the boot menu.

Hmm, well people will still be able to use ESC to get the grub boot
menu, rather then the firmware boot-menu on those.

The problem is that our current check for ESC only approach is problematic
because it conflicts with the enter firmware-setup key on almost all Bay Trail,
Cherry Trail and Apollo Lake devices. You need to try hard to find a device
in one of those 3 categories which does not use ESC for this. Note I'm
aware some devices exist, but using ESC for this is really really common
among these devices.

I'm open to other suggestions, but I think we really need to add another
key to avoid the pressing ESC at boot already has another meaning problem
and F8 seems like an ok choice.

Either way thank you for the input on this.

Regards,

Hans

