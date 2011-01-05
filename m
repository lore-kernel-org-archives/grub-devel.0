Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PaPU6-0007ZL-L4
	for mharc-grub-devel@gnu.org; Wed, 05 Jan 2011 04:16:46 -0500
Received: from [140.186.70.92] (port=42874 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PaPU2-0007W1-RZ
	for grub-devel@gnu.org; Wed, 05 Jan 2011 04:16:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bvk.groups@gmail.com>) id 1PaPU1-0001ai-W7
	for grub-devel@gnu.org; Wed, 05 Jan 2011 04:16:42 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:61086)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bvk.groups@gmail.com>) id 1PaPU1-0001aa-Ro
	for grub-devel@gnu.org; Wed, 05 Jan 2011 04:16:41 -0500
Received: by wwb17 with SMTP id 17so15670021wwb.30
	for <grub-devel@gnu.org>; Wed, 05 Jan 2011 01:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=fQ50i3qITT7dHgfG5aH4BIALoE1vLu/dN7l06X/TBqs=;
	b=a+gW2+IYmTUI1qRI+MRlZNo7wR8OwjBm0TAKHHMqFBHnp0bpgfpem414+yKmybUEeb
	uzRzCDrvnD1ESVC+5mLajhvVQE8Dc52j+2DE91cOkluIbMfTUKuacCA09MfIt0R5s2OM
	Gwrm2GSESZC36jjnU/kClO1QsNnopUd0h7s3M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=u6mcYQJFBkjvjlt8YZuqRjv5bvUQvCOm3m7tCrPga6+BKIKL5Xsa8vbO/4Uro3dt0y
	GTE3oe2o/kMHRzuw2NLlIYawhaIvLiLU0lp9M7UEw483IwKT3cBdk3V15kRBsrTd5w5u
	Uu5XIZQPJgxfJnfuVPxJIm3VBbfH6bu3GQ47I=
Received: by 10.227.107.99 with SMTP id a35mr861112wbp.156.1294219000861; Wed,
	05 Jan 2011 01:16:40 -0800 (PST)
MIME-Version: 1.0
Received: by 10.227.154.82 with HTTP; Wed, 5 Jan 2011 01:16:20 -0800 (PST)
In-Reply-To: <AANLkTikHxP6LLOF5u8mMcd=mS9VdivpVVy3p72=_Hoxg@mail.gmail.com>
References: <AANLkTikkfMzdQ+dwo1cAWDV8ApGXv+=1O0y5ZVeNVsDC@mail.gmail.com>
	<20110104104626.GA15515@riva.ucam.org>
	<1294144562.7685.6.camel@Nokia-N900-51-1>
	<20110104125449.GC15515@riva.ucam.org>
	<AANLkTikHxP6LLOF5u8mMcd=mS9VdivpVVy3p72=_Hoxg@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
Date: Wed, 5 Jan 2011 14:46:20 +0530
Message-ID: <AANLkTim5LPEyN1x1SKnGLrvqXQ2bLt9zwVErZKBWeZz9@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Regarding ENV variable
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
X-List-Received-Date: Wed, 05 Jan 2011 09:16:44 -0000

On Wed, Jan 5, 2011 at 2:30 PM, Gnanasekar Loganathan
<l.gnanasekar@gmail.com> wrote:
> Please find the attachment.
>
> grub version 1.98
>

Please use bzr version, which is, 1.99~beta  Its been already fixed.



bvk.chaitanya

