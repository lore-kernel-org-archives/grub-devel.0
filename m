Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bXrSk-0006MV-BB
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2016 11:00:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50446)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1bXrSc-0006Lw-SW
	for grub-devel@gnu.org; Thu, 11 Aug 2016 11:00:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1bXrSX-0008Ps-8P
	for grub-devel@gnu.org; Thu, 11 Aug 2016 10:59:54 -0400
Received: from mail-ua0-x22c.google.com ([2607:f8b0:400c:c08::22c]:34512)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1bXrSX-0008P7-17
	for grub-devel@gnu.org; Thu, 11 Aug 2016 10:59:49 -0400
Received: by mail-ua0-x22c.google.com with SMTP id k90so10480917uak.1
	for <grub-devel@gnu.org>; Thu, 11 Aug 2016 07:59:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=hPMZeC3jBDx/zjToCCu/MTnMy7lLH27+wKk2LcgwU+c=;
	b=FcEg9Sj4sJFskM+8y9I7riRngJmw8XLOKxp+NzDUUsY6dGdP91nzgRaBwFex+EU5Hq
	bYfOqBQjlm0orwhqiXRyFhTl9MELtanMglvBjdeMIqENdgjwcWUWm370K6YCcbu3TeWA
	b6vOLvZIeXDwWCnVLbToQvSnEr4E3Fw9EC4IrdaYsmt4GQXTTC0h9IkJt5aVxvwBjqXU
	NvHWPg/4YcMkHyqm1sIyGzFmSHMGddJGcWmFMNvA24PbFlXK9cYmR6o57k841kwdPCG8
	HuEGbQnKi23BwKNsxIfEiiZkYxzxX4O3xuT6xCBog9k01NrX8Q+TjRHFvV1hOuWY0vmh
	yHKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=hPMZeC3jBDx/zjToCCu/MTnMy7lLH27+wKk2LcgwU+c=;
	b=A3saU7Yi+dalRcPNOkQHryIkoLBsC5xqPKQMufk1zdWBEJCSlYjTwP/VILC1DD/EvW
	lp/crLauBovGqh8Rqg4V6iUqUf9/lBmSUGQXj3BUKHVNIBoSSz5C5t9OGRqfJ8DVmkoH
	jd/VTOsPpfOs2ocI3kR2ZEvOc6JJ/5Pae0FuRIMptvOg1R/0fUMhhwhEfNkh8UtNbWjx
	Em0zoKVkPPhgAtRBHRZvFptw0IJTKpEzpyk+aEDUzu78QsyrHkJhKIv0Hrsym6D9wzvD
	rBjSNpt5hnnj4ztZSCtcyga4f0YQhIIw4bkr750iZJezrIbSFHnLy6wptvGUjqS7JkUX
	Ao7A==
X-Gm-Message-State: AEkoouvWkAX8RGnkWchpomJNv/3Ja1tMPw6CuMSohUgNAqohN70pV6EWCLrKmA7vyXVijdFM6FDaw2mtt3BqEA==
X-Received: by 10.31.128.80 with SMTP id b77mr4186754vkd.31.1470927587457;
	Thu, 11 Aug 2016 07:59:47 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.176.69.146 with HTTP; Thu, 11 Aug 2016 07:59:47 -0700 (PDT)
In-Reply-To: <87h9armw0q.fsf@adirat.com>
References: <87h9armw0q.fsf@adirat.com>
From: David Michael <fedora.dm0@gmail.com>
Date: Thu, 11 Aug 2016 07:59:47 -0700
Message-ID: <CAEvUa7nrL7k8L9rYtSM+NmPgWjdzsNwNWSwrPV2WgVJWAZ1Pnw@mail.gmail.com>
Subject: Re: State of SMBIOS patches
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Aug 2016 15:00:01 -0000

On Thu, Aug 11, 2016 at 3:37 AM, Ioan-Adrian Ratiu <adrian.ratiu@ni.com> wrote:
> What's the status of these patches? Do they need more work?

I believe I've addressed all the comments the patches received with
v6.  Last I've heard, the maintainer wants to wait until version 2.03
to merge new features.  Hopefully someone can correct me if this is no
longer the case and/or if the patches do have remaining issues.

Thanks.

David

