Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OevWu-000888-KC
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2010 15:46:04 -0400
Received: from [140.186.70.92] (port=35826 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OevWr-00086P-J5
	for grub-devel@gnu.org; Fri, 30 Jul 2010 15:46:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OevWq-0003kp-6a
	for grub-devel@gnu.org; Fri, 30 Jul 2010 15:46:01 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:65423)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OevWq-0003kf-0K
	for grub-devel@gnu.org; Fri, 30 Jul 2010 15:46:00 -0400
Received: by wwi14 with SMTP id 14so1400224wwi.30
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 12:45:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=GYFLqu21eCDvv/HI+zdLVBpvLpXgm/oXSVAw2nKiffA=;
	b=Xve3+bLdC33zPjDApiyn0HWXPFCK2Cc6Om759AfKY78SqyN8Ui+4AQS8/4Jt7BkQbA
	D3RgZQszQkZOKJ2RhA1wFOVj/m34MtSQyRD1JTy2zgfifcVZ550KjFvrZnOinf0tgA/Y
	9ZYIsnacaP55MVJIQdTy8A/s8u4E+PzjQKTKI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=YsCs9Mq1wGt/oGX2UEXfRU66VJD3gMJpuAfN0BEjmm5k7v3mWe+hQ8bEwxSvEoCKLd
	TuljG/K/KRoihygxbuSbc/IVFUwKeQzb5v7v1v/SZr6zRhJrLtELkYTwsLtfeZzhw7GB
	NewIcqJfswvbVLoS7/IIc73+8zXQn0t6OKurI=
MIME-Version: 1.0
Received: by 10.216.93.16 with SMTP id k16mr2108026wef.78.1280519159030; Fri, 
	30 Jul 2010 12:45:59 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Fri, 30 Jul 2010 12:45:58 -0700 (PDT)
In-Reply-To: <F95A8E8E-1C4B-48FF-9FE7-0D7783DFB5EA@oracle.com>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
	<alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
	<AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
	<F95A8E8E-1C4B-48FF-9FE7-0D7783DFB5EA@oracle.com>
Date: Fri, 30 Jul 2010 21:45:58 +0200
X-Google-Sender-Auth: A8HmPhUnxbZYV4SZOr2aY1XDQgM
Message-ID: <AANLkTimOWWxMjBXTtu9bY3C-q0V8xh4oefHJW52mz=uy@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Enable `grub-probe -t device' resolution on ZFS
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
X-List-Received-Date: Fri, 30 Jul 2010 19:46:03 -0000

2010/7/30, Seth Goldberg <seth.goldberg@oracle.com>:
> Don't forget to check the state of the device also.

Can you be more specific?  I notice a "state" integer variable associated
with the pool (none associated with the device), which has a zero-value in
my case (I assume this indicates no error).

What kind of errors can it indicate?  Should we care even?  Keep in mind
this routine is, given a pool that is known to be mounted, merely determining
its underlying devices, not asserting anything about its well-being.

