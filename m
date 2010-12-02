Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1POE3Y-0002jM-Hn
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2010 13:39:00 -0500
Received: from [140.186.70.92] (port=46580 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1POE3X-0002gu-5b
	for grub-devel@gnu.org; Thu, 02 Dec 2010 13:39:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1POE3V-0004uy-5f
	for grub-devel@gnu.org; Thu, 02 Dec 2010 13:38:59 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:57202)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1POE3V-0004uU-2T
	for grub-devel@gnu.org; Thu, 02 Dec 2010 13:38:57 -0500
Received: by iwn41 with SMTP id 41so1694917iwn.0
	for <grub-devel@gnu.org>; Thu, 02 Dec 2010 10:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=jR2TIoBUfXiUZkdJnXwE84Z7CdLMkNO9evtUvANN2r4=;
	b=t7FvP1l56m2i03DKDw8xPJ0IFnKJMRhTfxcFvCPKoCknk0MxIlakP3Q10trQKTYVzt
	tKJUz3okawEq3lmynmNz/R1ynH8e+9kIrDfGaCWOp6A7KySjamjfExPMiXglEPlr+Jtr
	PjCeu8i3davwUDqO7CH2RbxZ0kFXV2ZfZASS8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=WddfpmtHJjrQzc+FJuPP0hFt/vgqd8ln+Q3jUYpS8H+/LH1+I9k6QzNnsvuUaEsajn
	JV745QKJVHB7ngPCzoASMJp8jREkv1D12Bao0P7f2O+gYV6vla/d9ObbY9TR6v8jZbiL
	xqVQy9Bc47KRp4wLKOge4GhVZUVe5D6JGTyGg=
MIME-Version: 1.0
Received: by 10.231.36.197 with SMTP id u5mr574853ibd.131.1291315136002; Thu,
	02 Dec 2010 10:38:56 -0800 (PST)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.8.233 with HTTP; Thu, 2 Dec 2010 10:38:55 -0800 (PST)
In-Reply-To: <AANLkTikZ0WWJJHjx45wg3pbPKLqkxcpmBueUpEbw5QOG@mail.gmail.com>
References: <AANLkTimy=6UqfWMnXHKK1DVNaxpEZU7CvMpneUHKor3e@mail.gmail.com>
	<AANLkTikZ0WWJJHjx45wg3pbPKLqkxcpmBueUpEbw5QOG@mail.gmail.com>
Date: Thu, 2 Dec 2010 19:38:55 +0100
X-Google-Sender-Auth: B0wxgvqIcZuJ9VUHrYMDnALJqjc
Message-ID: <AANLkTiknRKq4z+mQ++08AuZQMYMK8NW6VtEHYtQMDx71@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: ZFS imported into GRUB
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
X-List-Received-Date: Thu, 02 Dec 2010 18:39:00 -0000

2010/12/2 KESHAV P.R. <skodabenz@gmail.com>:
> What about other grub-extras?

We have analyzed those on a case-by-case basis.  grub-extras
is a collection of 3rd party add-ons to GRUB.  These don't
necessarily need to be made part of GRUB, but they're
useful in certain situations and this is why the grub-extras
project provides them.

We don't think there are legal problems with the code in
grub-extras, but when it comes to official GRUB we follow
high standards when it comes to this matter.

Legal issues are often underestimated, but they're
dangerous.  One thing is to lose a feature, a different
one is leaving the GNU system without its bootloader.

-- 
Robert Millan

