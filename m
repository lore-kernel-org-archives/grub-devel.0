Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfZK2-0002l2-Ul
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 09:10:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfZJz-0002iQ-Cn
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:10:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfZJy-0002hs-Ry
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:10:50 -0400
Received: from [199.232.76.173] (port=55678 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfZJy-0002hh-IR
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:10:50 -0400
Received: from ey-out-1920.google.com ([74.125.78.148]:46957)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfZJy-0003Lc-A0
	for grub-devel@gnu.org; Mon, 24 Aug 2009 09:10:50 -0400
Received: by ey-out-1920.google.com with SMTP id 5so702563eyb.24
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 06:10:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Af+lwGRN7MsoK1nNEDkCMGyuCHSflb7sPLyIP8znUYo=;
	b=m4m3RqFayOqW41i1EQE6nTI6/bCnYQEB0dMttLaT4GMNz8QIk1dpI+AQDwt/12uB/C
	PQuShEiaw9fpq2r+fF6vP9JTSr9gzX9ywacFAGTHTgH/H4nf1gTYJLXnKRfPXl9na/nI
	q3vCB614bvnaN33nS93paIJ1DZ7g0Kp6kidno=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=JQEW/zumvf0cMYPqlQMBYfEDcfVhFCwWI4wEstVoUJRvqcm/0jIMv94rISBHk8uV+Y
	tdKyCOpYJZxEjQ0n3JMQbPqL23HNZGG05HkbtoiHYqoB43cg7MtgadpGc0u+WSFrzgb5
	hptmZ+zuk4g/XgqfPwqeUwxiIY1ZNgu3kQzoQ=
MIME-Version: 1.0
Received: by 10.210.80.17 with SMTP id d17mr4324051ebb.67.1251119448457; Mon, 
	24 Aug 2009 06:10:48 -0700 (PDT)
In-Reply-To: <d7ead6de0908231128t65191c02le7f420792be35e78@mail.gmail.com>
References: <d7ead6de0908231128t65191c02le7f420792be35e78@mail.gmail.com>
Date: Mon, 24 Aug 2009 15:10:48 +0200
Message-ID: <d7ead6de0908240610h466723a6ra9ac0f74471e829@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Add --root=DEVICE parameter support when boot NetBSD.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Aug 2009 13:10:51 -0000

Committed as approved by Robert Millan for fast-track acception.

On Sun, Aug 23, 2009 at 8:28 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> Currently grub2 tries to guess root device name in OS notation basing
> on BIOS number. This fails in multiple cases. This patch lets user
> specify root device.
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


