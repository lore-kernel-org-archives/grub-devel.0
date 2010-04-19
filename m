Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O3sId-0002uf-C5
	for mharc-grub-devel@gnu.org; Mon, 19 Apr 2010 10:50:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O3sIa-0002sW-OA
	for grub-devel@gnu.org; Mon, 19 Apr 2010 10:50:08 -0400
Received: from [140.186.70.92] (port=42803 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O3sIZ-0002rP-AP
	for grub-devel@gnu.org; Mon, 19 Apr 2010 10:50:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1O3sIT-0006BH-OU
	for grub-devel@gnu.org; Mon, 19 Apr 2010 10:50:07 -0400
Received: from mail-pv0-f169.google.com ([74.125.83.169]:37690)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1O3sIT-00069k-7Z
	for grub-devel@gnu.org; Mon, 19 Apr 2010 10:50:01 -0400
Received: by pvg11 with SMTP id 11so3885016pvg.0
	for <grub-devel@gnu.org>; Mon, 19 Apr 2010 07:50:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:received:message-id:subject:from:to:content-type;
	bh=GMFt2ML2XrLvsi0ZwBUYuFi93g0LVxf9bzbHKXfEFPA=;
	b=hT56lYhi10aunriNxMIjuRTNsnON1SrEpc+d5atxCDwcJ6+7/wdmwRjVRhbwL6CySf
	BrozorLuUm5Ijd6xAjk4BW+KGKtKJn9UDF2mn9wEj6KBFiLrYKw6mJyNZ5Er+uUnZEm7
	c7Jy7hBxhiK1a+/ReUg126XiGICDAPou7tUGI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=mDK04Y6UvPkUQ+OCMUtVfmxzPcxSTFz4yBNtYzJMO5PzOiJo919ioaTkqpUVNTWixu
	6dQoTftcU9G01/8Q0DlnIfFzEeavi0/Lj67Mzp7OjGea0YRfeTZOnpqEpCAs/Tfg9zvq
	sWJwEARR3mSJMqkoMLfEQ6OxaW3qLGu8E9iUg=
MIME-Version: 1.0
Received: by 10.142.156.10 with HTTP; Mon, 19 Apr 2010 07:49:59 -0700 (PDT)
In-Reply-To: <4BC9DD7F.3030701@t-online.de>
References: <4BC60B1D.8080609@t-online.de> <4BC9D233.9090307@gmail.com>
	<4BC9DD7F.3030701@t-online.de>
Date: Mon, 19 Apr 2010 20:19:59 +0530
Received: by 10.142.249.27 with SMTP id w27mr698772wfh.188.1271688599885; Mon, 
	19 Apr 2010 07:49:59 -0700 (PDT)
Message-ID: <z2yd019d53c1004190749o77ee87b0o34d6b15c9d654678@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix Cygwin path handling
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 19 Apr 2010 14:50:09 -0000

On Sat, Apr 17, 2010 at 9:40 PM, Christian Franke
<Christian.Franke@t-online.de> wrote:
>
> As far as I understand "Bazaar workflow for GRUB"
> (http://lists.gnu.org/archive/html/grub-devel/2010-01/msg00175.html) such
> changes should be 'bzr push'ed to e.g. '.../branches/feature-foo' (e.g.
> '.../branches/cygwin-path' in this case) after review has finished.
>
> Is this workflow still valid or is there a more current document?
>


That is the only workflow document we have.  I had to add couple of
more sections to it, but I haven't done that yet :-(

We are not strictly following that document :-)  We are deciding --
informally over IRC -- whether a patch can go to trunk (mainline) or
to experimental case-by-case basis, based on the fix/feature severity.



-- 
bvk.chaitanya


