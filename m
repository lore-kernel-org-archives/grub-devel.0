Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMsUK-0004j0-RR
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2012 23:01:52 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36456)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMsUH-0004ij-MU
	for grub-devel@gnu.org; Tue, 24 Apr 2012 23:01:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMsUF-0000GB-PQ
	for grub-devel@gnu.org; Tue, 24 Apr 2012 23:01:49 -0400
Received: from mail-qa0-f41.google.com ([209.85.216.41]:34508)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMsUF-0000Fi-ID
	for grub-devel@gnu.org; Tue, 24 Apr 2012 23:01:47 -0400
Received: by qabg27 with SMTP id g27so1121222qab.0
	for <grub-devel@gnu.org>; Tue, 24 Apr 2012 20:01:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=2etH6OUAuGKErKndasgrD03+0M1wL+kG8ssTrFiZiu0=;
	b=osALDjt8xguAOL8KWHIjESyqpVBEH+CXrWXYN8O0cbfhHSijQ00q3UpTkxepbwFpsh
	0D6UpdjDfIG/N+jdt/JmECCZOHcHwYTdE5ZYUkI+4xPElW1pZpfC/fMzkVzRnk2yLcuM
	hAC0re/D/dkLLdm87PkruERQfryWuxXKWaEEzp8R/R5QfNOKCWSALni7cedMOa6SAaTF
	UZ6GTn8N7S+x5J5FP1YNV9EFx67UKppSwT+KyYQHSP7Yd7yDYWvSlWA6ialKgs0RJgJq
	KN5W5n4l6sCjGAr8OmdRF2zOpCOvWSxzJ2nvtfeERfetHyOas6EucfkGtR9qNYUk5EcI
	RDXw==
MIME-Version: 1.0
Received: by 10.224.195.195 with SMTP id ed3mr910076qab.65.1335322905139; Tue,
	24 Apr 2012 20:01:45 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Tue, 24 Apr 2012 20:01:45 -0700 (PDT)
In-Reply-To: <CAChj19PPZZif5AQaRe8Nx=Uwa7ot-SNM-=B3AhZ+U9Gftd1VOQ@mail.gmail.com>
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
	<CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
	<4F957816.9030104@gmail.com>
	<CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
	<CAChj19PPZZif5AQaRe8Nx=Uwa7ot-SNM-=B3AhZ+U9Gftd1VOQ@mail.gmail.com>
Date: Wed, 25 Apr 2012 11:01:45 +0800
Message-ID: <CAF-6-Q1xAD1GwvOW9SSfsnoxRokxbpOaAynNekwmxFemCmASpg@mail.gmail.com>
Subject: Re: [PATCH] bug fix for ntfs
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.41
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
X-List-Received-Date: Wed, 25 Apr 2012 03:01:50 -0000

Hi,

On Tue, Apr 24, 2012 at 11:36 PM, Thomas Frauendorfer
<thomas.frauendorfer@googlemail.com> wrote:
> When I formated a disk with 4K sectors in Windows it used a complete
> sector for each MFT record. The block size is not relevant for the MFT
> record size, but the sector size of the disk is.

Thanks for the info, I don't have any 4K drive to test. You can check
if ntfs fs driver is working properly since I don't remember if I have
made the 1024 MFT assumption elsewhere.

-- 
Best wishes
Bean

