Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMvSA-0007rv-JT
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 02:11:50 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53428)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <thomas.frauendorfer@googlemail.com>)
	id 1SMvS3-0007rU-Cy
	for grub-devel@gnu.org; Wed, 25 Apr 2012 02:11:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <thomas.frauendorfer@googlemail.com>)
	id 1SMvS1-0004Ps-RL
	for grub-devel@gnu.org; Wed, 25 Apr 2012 02:11:42 -0400
Received: from mail-pz0-f51.google.com ([209.85.210.51]:55941)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <thomas.frauendorfer@googlemail.com>)
	id 1SMvS1-0004Pj-IG
	for grub-devel@gnu.org; Wed, 25 Apr 2012 02:11:41 -0400
Received: by dadz8 with SMTP id z8so1932340dad.38
	for <grub-devel@gnu.org>; Tue, 24 Apr 2012 23:11:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=85YcON/bA1r+GewgGyjwFHqPiX5MiZkGXSzeJ5mfx7s=;
	b=HF5QwA1wOG4+ZZA36HCumlkHstJBWoOYeCLhQV+A2H8jZu83gA/z71LUGymoZY15ch
	Dj3l8acLNkZixT7sEZxnkN73lyTR7ZXoeYeGezhDb2DrKHv7/DAbanJGADf/kbubuEAJ
	0nSAp00lUzT4lfcnZ1GrOzyXy/NH/52hHNZuq27BQGgz1ygYLfzEaKbPXq4GG12DiUnI
	OWb3vOMjTh4QRjpE2J6yarpfUiVII2DICMcoTdZhtLPmsrumnKrYvsLS0dBtVDYNGHcc
	TPLJkjaHRDBttDU6IJT8WKOOMmZxPCxM6nwROD2qVuVJT5z2SWowd4FTUKq4WQ/cBR9Y
	HvVQ==
MIME-Version: 1.0
Received: by 10.68.221.10 with SMTP id qa10mr4792044pbc.139.1335334299392;
	Tue, 24 Apr 2012 23:11:39 -0700 (PDT)
Received: by 10.68.41.97 with HTTP; Tue, 24 Apr 2012 23:11:38 -0700 (PDT)
In-Reply-To: <CAF-6-Q1xAD1GwvOW9SSfsnoxRokxbpOaAynNekwmxFemCmASpg@mail.gmail.com>
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
	<CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
	<4F957816.9030104@gmail.com>
	<CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
	<CAChj19PPZZif5AQaRe8Nx=Uwa7ot-SNM-=B3AhZ+U9Gftd1VOQ@mail.gmail.com>
	<CAF-6-Q1xAD1GwvOW9SSfsnoxRokxbpOaAynNekwmxFemCmASpg@mail.gmail.com>
Date: Wed, 25 Apr 2012 08:11:38 +0200
Message-ID: <CAChj19Oz38KvSQbTn6EGOQ4UNp4hiptKpVL1Pp18rqWfBBj+vA@mail.gmail.com>
Subject: Re: [PATCH] bug fix for ntfs
From: Thomas Frauendorfer <thomas.frauendorfer@googlemail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.210.51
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
X-List-Received-Date: Wed, 25 Apr 2012 06:11:49 -0000

On Wed, Apr 25, 2012 at 5:01 AM, Bean <bean123ch@gmail.com> wrote:
> Thanks for the info, I don't have any 4K drive to test. You can check
> if ntfs fs driver is working properly since I don't remember if I have
> made the 1024 MFT assumption elsewhere.

I don't know yet when I will have the time to test it because the 4k
drives are test hardware at work.

