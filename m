Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PHL1r-0000Yl-Kc
	for mharc-grub-devel@gnu.org; Sat, 13 Nov 2010 13:40:47 -0500
Received: from [140.186.70.92] (port=57424 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PHL1q-0000YA-4P
	for grub-devel@gnu.org; Sat, 13 Nov 2010 13:40:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adhyas@gmail.com>) id 1PHL1o-0003FK-Ii
	for grub-devel@gnu.org; Sat, 13 Nov 2010 13:40:45 -0500
Received: from mail-ww0-f41.google.com ([74.125.82.41]:59368)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adhyas@gmail.com>) id 1PHL1o-0003F5-Bd
	for grub-devel@gnu.org; Sat, 13 Nov 2010 13:40:44 -0500
Received: by wwb29 with SMTP id 29so1324750wwb.0
	for <grub-devel@gnu.org>; Sat, 13 Nov 2010 10:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=RFWEQeP0oKL3YLl37HH7T8RIE5hxYfNL0hK/WZVhaPw=;
	b=ohJojLqpbkcVPloKFbMLbrf3x3JL1SNHY1y+Myj7GcxyTglJSdfYgWvDtZrAZoWbfk
	jUDsbKZlNSEN3goXNqywCWNnioZ9Hy3Ba8HxFdZVfm3XH1+IPKX9A4r0Oh2os7j4koki
	G7iHgbGnU6wf1IXy1SaheKKEwWWR581Omjir8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=BAMsK1yL0Y8V9XiOJROHntS+EWp2YkFo8HXORU4bBZg1pEaQUUXUSFLd04p2CnxD9T
	nuPeHu2bXRRInICLFZ3oDtDIm/rCysx5SELdGXov6wEiC3Z3gAG75uB4HyFc/LUhaiZH
	BfeWBcUe+PG8EOqzh6ZszOzzJDh0THLMgpC2g=
MIME-Version: 1.0
Received: by 10.216.231.82 with SMTP id k60mr3305462weq.64.1289673642483; Sat,
	13 Nov 2010 10:40:42 -0800 (PST)
Received: by 10.216.63.201 with HTTP; Sat, 13 Nov 2010 10:40:42 -0800 (PST)
In-Reply-To: <20101113003023.GR21862@riva.ucam.org>
References: <AANLkTinDNNi3-emidg50GX7Dn5GdciP+2bKVNPdQ04wQ@mail.gmail.com>
	<20101113003023.GR21862@riva.ucam.org>
Date: Sat, 13 Nov 2010 10:40:42 -0800
Message-ID: <AANLkTinJ28G1J+yFFEq-Nt9w6HcWG42ZYX2gCh=1msaC@mail.gmail.com>
From: Adhyas Avasthi <adhyas@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Error in creating the EFI image for Grub2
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
X-List-Received-Date: Sat, 13 Nov 2010 18:40:47 -0000

Thanks for that Colin. It worked for me.

I think I am close to root-causing the issue, I am facing in the VM.
Basically, after making this call from grub_efi_allocate_pages in file
kern/efi/mm.c, I never really return and get an x64 exception. My
guess is that this may have something to do with either the calling
convention we are using, or a mess up of the efi_system_table and
efi_image_header parameters passed to the loader itself.

status = efi_call_4 (b->allocate_pages, type, GRUB_EFI_LOADER_DATA,
pages, &address);

Debugging further to see where the issue may lie. Any pointers to help
are most welcome.

PS: The funny part is that I don't see this issue if I start the VM
with -no-kvm option. I have no idea why, but at this point I don't
really care for the no-kvm option.

Thanks,
Adhyas

