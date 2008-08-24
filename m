Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KXHPo-0008LU-8Y
	for mharc-grub-devel@gnu.org; Sun, 24 Aug 2008 11:22:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KXHPm-0008Kr-0C
	for grub-devel@gnu.org; Sun, 24 Aug 2008 11:22:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KXHPk-0008KW-Iy
	for grub-devel@gnu.org; Sun, 24 Aug 2008 11:22:01 -0400
Received: from [199.232.76.173] (port=44887 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KXHPk-0008KT-CJ
	for grub-devel@gnu.org; Sun, 24 Aug 2008 11:22:00 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:29420)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KXHPj-0007Su-On
	for grub-devel@gnu.org; Sun, 24 Aug 2008 11:22:00 -0400
Received: by ti-out-0910.google.com with SMTP id u5so687002tia.10
	for <grub-devel@gnu.org>; Sun, 24 Aug 2008 08:21:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=ipKdRoOXI01f7lm0VQbgrHaZJJbXbsBQ/sLiayLh2bc=;
	b=K4hhigJmCHGVT2SfFLxWawq5iJefUm2w+rQTQ/GOaU8tKe376YbFjSz80u8G9vO6gw
	y01e0KiW+OJjkNIcxcuIs48k56QqsXJP3aPvj94uZsjbPD580iVTxr+cr35E7eZ/4Y/L
	tHqyGK0+TBTukjbukrbyHAN69kvRnhA4HjZ1w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=W2+b1/fWEMR4u+KeVWC+O36d4/DVo7oprvp/SMQLgIL1ckVLqHSX+T7ldKjEHFKY8q
	+3h5sXp0V5Rj2z9Q405VmcgixO3z5jPKAOD5Y2D6CEa/eix+Q9LbWmLxJnZoBAYGl3ZH
	cHunuimuJG6vKlFSUE2/GJNhDj37hu+gBYXDI=
Received: by 10.110.109.12 with SMTP id h12mr3801795tic.34.1219590717072;
	Sun, 24 Aug 2008 08:11:57 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 24 Aug 2008 08:11:57 -0700 (PDT)
Message-ID: <ca0f59980808240811w1fe2a926t601c2d97487561fc@mail.gmail.com>
Date: Sun, 24 Aug 2008 23:11:57 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1219582113.4801.8.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808230711t2fdabb4ev448f2851c7e77222@mail.gmail.com>
	<48B156D5.4020203@t-online.de> <1219582113.4801.8.camel@fz.local>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Mingw support for grub2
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
X-List-Received-Date: Sun, 24 Aug 2008 15:22:02 -0000

On Sun, Aug 24, 2008 at 8:48 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Sonntag, den 24.08.2008, 14:40 +0200 schrieb Christian Franke:
>
>> I would suggest to add AC_CHECK_FUNC(asprintf) to configure.
>> asprintf() is a GNU extension and not part of C99 or POSIX.
>>
> See my [RFC] GNU extention topic.
> There's already in configure.ac a check for #define _GNU_SOURCE which is
> needed for asprintf to be defined.
> Thugh I don't know much of cygwin/mingw stuff.

Hi,

I just check, _GNU_SOURCE is defined for mingw, but asprintf is still
missing. I guess mingw implementation is not so completed.

-- 
Bean


