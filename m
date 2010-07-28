Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Odymi-0002n6-7o
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 01:02:28 -0400
Received: from [140.186.70.92] (port=52695 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Odymd-0002mU-Kj
	for grub-devel@gnu.org; Wed, 28 Jul 2010 01:02:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1Odymc-0003Dg-Et
	for grub-devel@gnu.org; Wed, 28 Jul 2010 01:02:23 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:44551)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1Odymc-0003DR-Ap
	for grub-devel@gnu.org; Wed, 28 Jul 2010 01:02:22 -0400
Received: by eydd26 with SMTP id d26so976640eyd.0
	for <grub-devel@gnu.org>; Tue, 27 Jul 2010 22:02:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=u6F3peBCvc+xtir751ePH1BVeqiA0OY1YlnankVXejo=;
	b=gUhSVGptDXH/PQdYdPZweucLaPwkof6WczNZilAdEeY/hnFVQZ1vi+eO7JX35zyIbB
	Gw725olp75VI9MJpu2UFUEQqXVLHFmGsrI4jC4wtLVXBiHWvHAsr57cU4RESWOSwyj5n
	ymTumIqtHI2yT9M2aNDUUJQdJKWqSIGPzZlOk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=hg0PmLNgFedLY2dAYmtKEv1Y25jxtQItjW8QaKc83r2i4hpSI/9AWyJ6sIqJKR5eK0
	OQZoveNnlpcTIKLaXPRXxYcS2x3Sqk/SW37EDNG4o0mHclz5yv6DMRxydoY0WVkUmS1P
	lTn48AvWuRXYDfdb2OJtAsy9aPkFqs5/NYZ90=
MIME-Version: 1.0
Received: by 10.213.105.207 with SMTP id u15mr7746572ebo.83.1280293340747; 
	Tue, 27 Jul 2010 22:02:20 -0700 (PDT)
Received: by 10.14.22.72 with HTTP; Tue, 27 Jul 2010 22:02:20 -0700 (PDT)
In-Reply-To: <AANLkTikiMicDvYERC3-NasH1NWrO2L40mN9Tka2sCBxY@mail.gmail.com>
References: <AANLkTikiMicDvYERC3-NasH1NWrO2L40mN9Tka2sCBxY@mail.gmail.com>
Date: Wed, 28 Jul 2010 10:32:20 +0530
Message-ID: <AANLkTi=B08kVs7YLvQJZyjN5zKe6_5WpDrq+54fmrtS9@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 build under windows environment.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Jul 2010 05:02:25 -0000

GRUB2 must build fine on cygwin.  You need to have necessary
development packages installed.

If build fails, it is a bug and you can report it.



regards,
bvk.chaitanya

