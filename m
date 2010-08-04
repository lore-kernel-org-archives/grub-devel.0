Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OgeWg-0001qi-OR
	for mharc-grub-devel@gnu.org; Wed, 04 Aug 2010 10:00:58 -0400
Received: from [140.186.70.92] (port=55300 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OgeWd-0001mf-1c
	for grub-devel@gnu.org; Wed, 04 Aug 2010 10:00:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OgeWb-0003eO-Vg
	for grub-devel@gnu.org; Wed, 04 Aug 2010 10:00:54 -0400
Received: from mail-pv0-f169.google.com ([74.125.83.169]:39541)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OgeWb-0003eH-My
	for grub-devel@gnu.org; Wed, 04 Aug 2010 10:00:53 -0400
Received: by pvc30 with SMTP id 30so4460297pvc.0
	for <grub-devel@gnu.org>; Wed, 04 Aug 2010 07:00:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=GPtg4a9xG/3nNr0FGSp7uBm7Si9yv4o0BB9qL/+v0P8=;
	b=g/0w5Rcd2iFpc4/b0j1jtBwzJBoOyCSO7ItPtcJltO0HSgJKBzeaeRfLdC/AFpKr+3
	gQjF54h06pssIjjDP+5f/iLp3vXKPNpIfkHlH+rBE+4fmEnzCFkB+V/he1BsBa7gKxCF
	g6S9AZXMBwJzo8m7JHdN84GfadlfrvhGe88mA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=nycpDP8eIc3vWfseeiCUDCo3803XkJ0mbCW13U/SEBAF7W2M+Piejla2+LLRfK4jtg
	Kq1XPW9krqsYkgxAKpcZYfMQ93ek1NuSR4adVyM9DW/RmMqHiC078MBR86ZdLmJFeJCl
	cLD/z5LzDxahxK/Nz+9L9DE9qe8x/vLETtLsU=
MIME-Version: 1.0
Received: by 10.142.73.1 with SMTP id v1mr7703139wfa.29.1280930452809; Wed, 04 
	Aug 2010 07:00:52 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.158.146 with HTTP; Wed, 4 Aug 2010 07:00:52 -0700 (PDT)
In-Reply-To: <AANLkTinT=JKEahHZ0tnN7NRq8OuqMCvki68CTjvsvGOn@mail.gmail.com>
References: <AANLkTinT=JKEahHZ0tnN7NRq8OuqMCvki68CTjvsvGOn@mail.gmail.com>
Date: Wed, 4 Aug 2010 16:00:52 +0200
X-Google-Sender-Auth: l9KLqm0tZcDkmUsPMBYD1ieVRIM
Message-ID: <AANLkTimpK9zvhQ7=WH-KbazjU4nGEvtHKo3zhRSWLbm-@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-setup on ZFS (Re: [PATCH] Enable `grub-probe -t device' 
	resolution on ZFS)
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
X-List-Received-Date: Wed, 04 Aug 2010 14:00:56 -0000

I'd also point out that the device where grub-setup will embed
core.img is a minor issue here, since it's trivial to run grub-setup
multiple times.  The real problem is putting /boot/grub/ in a
mirrored filesystem so that either copy of core.img will be able
to access this directory from any of the disks.

Or if you're serious into this, from a combination of disks in a
non-mirror multi-device pool.

I think both goals require some work in zfs.mod.

