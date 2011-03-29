Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4agL-0008Aq-5S
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2011 11:18:09 -0400
Received: from [140.186.70.92] (port=50113 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4agH-00088X-0o
	for grub-devel@gnu.org; Tue, 29 Mar 2011 11:18:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1Q4agE-0002zQ-GA
	for grub-devel@gnu.org; Tue, 29 Mar 2011 11:18:03 -0400
Received: from mail-yw0-f41.google.com ([209.85.213.41]:49585)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1Q4agE-0002zF-BJ
	for grub-devel@gnu.org; Tue, 29 Mar 2011 11:18:02 -0400
Received: by yws5 with SMTP id 5so138555yws.0
	for <grub-devel@gnu.org>; Tue, 29 Mar 2011 08:18:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=pZVxjmujJdQUAKx8bg8YgqCA2L9HUh/i6fI31kNS0uA=;
	b=UlQ7vgUjHNV2itjYl0bKrg9IUlUZqS0/wrFS4+fQkTMwqmvEx7M/TRTihlYcSZ7Dga
	213MG9J3UOD9gyZEgtoMImir21qLoKUKkEgSwo27XMtDINDu9ygzAmc7dEtyNs9Q1U29
	kQ74GQXvqQSUVn8eABlJW7P5XQx1T8IjgVodo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rUpLsl1mwSFY8mMeR5x0a78EXG5iJW3F/3JpGFi+HUU+JIyGMtDg8iVjAl8ulpK1xE
	qphsuFxod6Sxdkz+h0I2BsTdgkT3IOOYXr8TxFAraug08r5KY/pbJuqFTwgMkKtLo9q4
	lSZRVmaUHH9/plz3i7h7Qjxalx0lLJKLifNaw=
MIME-Version: 1.0
Received: by 10.150.250.3 with SMTP id x3mr228666ybh.333.1301411881367; Tue,
	29 Mar 2011 08:18:01 -0700 (PDT)
Received: by 10.147.89.21 with HTTP; Tue, 29 Mar 2011 08:18:01 -0700 (PDT)
In-Reply-To: <20110329151519.GM9163@riva.ucam.org>
References: <AANLkTikczVsWPQ9BA5Pbwe+8j0Oahkpq-z+Pt35WnZkv@mail.gmail.com>
	<AANLkTimob3+f1M33mRCC0t7h6BqSZRZMZBhYr-hgcksO@mail.gmail.com>
	<20110329151519.GM9163@riva.ucam.org>
Date: Tue, 29 Mar 2011 11:18:01 -0400
Message-ID: <AANLkTi=y5LdY+7zmT2YYY7XqV01=wJJgepXBQsz4M=r-@mail.gmail.com>
From: Gregg Levine <gregg.drwho8@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.213.41
Subject: Re: grub.enbug.org wiki database dump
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
X-List-Received-Date: Tue, 29 Mar 2011 15:18:07 -0000

On Tue, Mar 29, 2011 at 11:15 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Tue, Mar 29, 2011 at 10:28:45AM -0400, Gregg Levine wrote:
>> Which individual are you thinking of? Please explain what you perceive
>> here as the problem.
>
> Gregg, Keshav's mail was sent to a specific individual and CCed to
> grub-devel.
>
> --
> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

Hello!
Understood.
I wanted to make sure it wasn't anything caused by any of the regular
group. Having looked at the site, I now clearly see the problem
exactly as you and I, and of course, Keshav, understand it.

-----
Gregg C Levine gregg.drwho8@gmail.com
"This signature fought the Time Wars, time and again."

