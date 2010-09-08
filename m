Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtG6g-0006GD-93
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 04:34:14 -0400
Received: from [140.186.70.92] (port=58147 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtG6c-0006FK-N0
	for grub-devel@gnu.org; Wed, 08 Sep 2010 04:34:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OtG6a-0002fP-9C
	for grub-devel@gnu.org; Wed, 08 Sep 2010 04:34:10 -0400
Received: from mail-yx0-f169.google.com ([209.85.213.169]:54234)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OtG6a-0002fC-6z
	for grub-devel@gnu.org; Wed, 08 Sep 2010 04:34:08 -0400
Received: by yxk8 with SMTP id 8so2959495yxk.0
	for <grub-devel@gnu.org>; Wed, 08 Sep 2010 01:34:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=kpiQpoJqGannkzF+BNrya8QtUjUeYVdgz9O1qLXbQeY=;
	b=b0Yal088Z+cYcxHbuHIyVVbvKYsITs0tcHF+ql2OT1icqo9jEgqQG7eKdGFA2FXx0g
	2qIxnD2+vgkAzSI/KPsgrvgZvQWKRCw7WLIszQoqyXmxjdt9KbIPiUvwVuFEeFwpwP2Q
	S603w6NYXIMmsUzs/j7kvOJcA3eFV6m0y7F8s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=X+tKvJXdVDvfFlGVEl2kwtnZOWVfErQVeuCH191rKzM95rz5EwY0o0+PKkI/U/XHz0
	yEFXiYc2hJMak08LZr+1xkGxAN4kSdgL2ccVK0fG02Cy9d8DRu5O3/bPAusIdMh+lRR2
	7op5Y6xA3GdxOHncLJuJDkJK9eikVxC4euQM8=
MIME-Version: 1.0
Received: by 10.151.150.18 with SMTP id c18mr471205ybo.358.1283934846655; Wed,
	08 Sep 2010 01:34:06 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.181.86 with HTTP; Wed, 8 Sep 2010 01:34:06 -0700 (PDT)
In-Reply-To: <AANLkTikkOJAJftfOxj2U=UBJWuYjVri+gfLeU0v4NrxM@mail.gmail.com>
References: <20100907234220.54cf8040@gmail.com>
	<AANLkTimQiGZarAOki_GNeipJLzkxd_dF3Gqu-=3c_Ypw@mail.gmail.com>
	<AANLkTikkOJAJftfOxj2U=UBJWuYjVri+gfLeU0v4NrxM@mail.gmail.com>
Date: Wed, 8 Sep 2010 10:34:06 +0200
X-Google-Sender-Auth: dKJ8uKPMdRMGpap2BwAf3eH4wBo
Message-ID: <AANLkTin4C1RR1Y3XB9o6fXm_gp_P2Hn+aYuO3fi=OgJs@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: LiveCD bootloader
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
X-List-Received-Date: Wed, 08 Sep 2010 08:34:11 -0000

2010/9/8, Brendan Trotter <btrotter@gmail.com>:
> My apologies.
>
> It seems GRUB2 has improved a lot, and doesn't rely on the obsolete
> "standard video mode numbers" anymore. Except for problems caused by
> video modes that are supported by the video card but not supported by
> the monitor; it's mostly only a problem with Linux itself now.

Not with Linux either, just "set gfxpayload=keep" and GRUB will preserve
video mode when giving control to Linux.

-- 
Robert Millan

