Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aBzVa-0001Zz-MX
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2015 01:36:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47194)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBzVY-0001Zq-0D
	for grub-devel@gnu.org; Thu, 24 Dec 2015 01:36:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBzVX-0001m7-43
	for grub-devel@gnu.org; Thu, 24 Dec 2015 01:36:15 -0500
Received: from mail-oi0-x22e.google.com ([2607:f8b0:4003:c06::22e]:36857)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBzVW-0001lu-Uu
	for grub-devel@gnu.org; Thu, 24 Dec 2015 01:36:15 -0500
Received: by mail-oi0-x22e.google.com with SMTP id o62so129542681oif.3
	for <grub-devel@gnu.org>; Wed, 23 Dec 2015 22:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=eVxeTcjLVobx008Y/EYHjLH8uH1SQUGJUEsZgwjbzlI=;
	b=SvN5G5RCpWxmZJxG5tnRsiCbQCh8T0kume4nX9my7OtFCq65EarqSYVVpl4Rtvc++o
	Ott/SHgpzP52GVUeM9FZRwcrhZsLy4qL3Rr3MWPaJlcnWDLGZUTNm/Gkggd+2QHenLNq
	tif1CpfGDr2ANWCqbTaZe0roodbluohP3pgji+aaYwoOgoecus2MGv3fcwJb9Svk+bVK
	bBaUE1L6aBfYe2mg2hBaYdSrcdasS40CkgE5MRRw7jm6l6tBUeV5uY3hlDmvhgUL+Fsm
	1jd8v2eAPaZQz+LMFOgx+JV7SQBJcGUE2daN/yowIC3TYzYV3bL1X98rgVQRwVXB3WMj
	+wOA==
MIME-Version: 1.0
X-Received: by 10.202.205.19 with SMTP id d19mr16802445oig.1.1450938974254;
	Wed, 23 Dec 2015 22:36:14 -0800 (PST)
Received: by 10.202.45.20 with HTTP; Wed, 23 Dec 2015 22:36:14 -0800 (PST)
In-Reply-To: <1270231450389111@web9h.yandex.ru>
References: <2551361450360508@web21g.yandex.ru>
	<1270231450389111@web9h.yandex.ru>
Date: Thu, 24 Dec 2015 09:36:14 +0300
Message-ID: <CAA91j0WqcBEkb12pqf-Es6jetNAsSywPgo05QT9vTDK2YkVv1w@mail.gmail.com>
Subject: Re: A strange situation in the Git
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::22e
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
X-List-Received-Date: Thu, 24 Dec 2015 06:36:16 -0000

seems to work now.

On Fri, Dec 18, 2015 at 12:51 AM, Empty Empty <toadron@yandex.ru> wrote:
> But why is it hidden?
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

