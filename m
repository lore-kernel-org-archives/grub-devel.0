Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PJYpW-0000n3-Et
	for mharc-grub-devel@gnu.org; Fri, 19 Nov 2010 16:49:14 -0500
Received: from [140.186.70.92] (port=44935 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PJYpU-0000ms-7j
	for grub-devel@gnu.org; Fri, 19 Nov 2010 16:49:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <metatechbe@gmail.com>) id 1PJYpS-0002Cj-9r
	for grub-devel@gnu.org; Fri, 19 Nov 2010 16:49:12 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:54558)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <metatechbe@gmail.com>) id 1PJYpS-00029n-6n
	for grub-devel@gnu.org; Fri, 19 Nov 2010 16:49:10 -0500
Received: by mail-iw0-f169.google.com with SMTP id 33so383753iwn.0
	for <grub-devel@gnu.org>; Fri, 19 Nov 2010 13:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=9Pq00X+Y4riEYUn7tLanfRgWct9AkCVb/sFz0HPgnP0=;
	b=TibP4hcPK6fSJfnHLlANaGmU4O9w9egL/kppJWq44UC5f3oguN/mXWi78yVcAAKBTS
	W3Bn6Qqy/7uE8LmxXS+BMFqbKHgYLDWthFiugW3AMH01p0w3ydRbykIVGZf+yx8ZgJnO
	3+aN0Ric7JT1dVqH/ZgIvboMWrRxylCnHi/zk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=ZMkvROqdR3WP/PvbgBlv1PPEsR5R7Bkk/BiQ7eS8g26fsCicaQlfa0wNCgmKtZP5sn
	xIrNS+1bwppIXI1jvVh2jOme8HyGeo1AjyOFYPwbD3uDnjxhxD60De8JkJ39mZmc1ZM+
	AtB4vlA2jCt2+RrBjKDLG9EPNcP1ZGP8DxsNo=
Received: by 10.231.34.6 with SMTP id j6mr2632731ibd.93.1290203349848; Fri, 19
	Nov 2010 13:49:09 -0800 (PST)
MIME-Version: 1.0
Received: by 10.231.15.70 with HTTP; Fri, 19 Nov 2010 13:48:39 -0800 (PST)
In-Reply-To: <AANLkTingGQGZcjzXf3qZVUwzB=iCUE8q5P87d+2mdcDW@mail.gmail.com>
References: <AANLkTingGQGZcjzXf3qZVUwzB=iCUE8q5P87d+2mdcDW@mail.gmail.com>
From: Metatech <metatechbe@gmail.com>
Date: Fri, 19 Nov 2010 22:48:39 +0100
Message-ID: <AANLkTikZPbx00V0bsqyYBT+q8wc6FVkYF2yWU8i3XFto@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Key remapping changed between 1.98 and trunk ?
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
X-List-Received-Date: Fri, 19 Nov 2010 21:49:13 -0000

On 19 November 2010 22:13, Metatech <metatechbe@gmail.com> wrote:
> On Fri, 12 Nov 2010 18:26:15, metatech wrote :
>
>> set F1=ctrl-x
>> With grub 1.98, this works fine, but with grub trunk, this does not work.
>

Hello,

I noticed afterwards that grub 1.99(beta) conveniently already defines
some alternate keys :
F2 for Ctrl-C
F10 for Ctrl-X
It is even documented on the screen !  It was so visible that I did
not see it :-(
I'm glad that what I needed is actually already available...

Regards,

metatech

