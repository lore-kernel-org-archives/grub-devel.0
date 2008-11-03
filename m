Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KwzB3-0004cX-0i
	for mharc-grub-devel@gnu.org; Mon, 03 Nov 2008 08:09:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KwzB1-0004cK-NH
	for grub-devel@gnu.org; Mon, 03 Nov 2008 08:09:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KwzB0-0004c8-7E
	for grub-devel@gnu.org; Mon, 03 Nov 2008 08:09:03 -0500
Received: from [199.232.76.173] (port=34890 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KwzB0-0004c5-4Q
	for grub-devel@gnu.org; Mon, 03 Nov 2008 08:09:02 -0500
Received: from ti-out-0910.google.com ([209.85.142.190]:35779)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KwzAz-0005Lw-Je
	for grub-devel@gnu.org; Mon, 03 Nov 2008 08:09:01 -0500
Received: by ti-out-0910.google.com with SMTP id u5so1339546tia.10
	for <grub-devel@gnu.org>; Mon, 03 Nov 2008 05:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=dfaUwepKAyq+wDIt6K+s6lW6f7ZtvQU/Xe9CSg/FE4I=;
	b=dyHH/fnA9ahBiEYMoUwG78qV3nqLaZs8sq/LG2ePxOFcsCqbOEMqEiQC5goo2IvzJa
	1/6H5dywKW92fE5w9KrtKDPkaCbJnbCjEzN388b+h3xyUBsSe/i5TTPGUwRkHcOSkv2k
	CvOeFdlL7J5kYTk+QmEjbZxbHQ/ak3Pyj8/Uw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=VCiFtBdC/fu5rhIjGRZLCUhpFajqWVqjnTU07dzDcNgTqr5Ao0rI7IzMMfhf+se1Tt
	xMpt4oQUiR1v4AyHYq0n3N1DbfPTXEDdO4wQqe1myyIGLCEMVmAZ/PtN/821iGvhzACV
	0Tk1200DW4YCgNjBcgEm2TMoMl9WTPRfLsfos=
Received: by 10.110.62.4 with SMTP id k4mr69624tia.34.1225717738481;
	Mon, 03 Nov 2008 05:08:58 -0800 (PST)
Received: by 10.110.16.5 with HTTP; Mon, 3 Nov 2008 05:08:58 -0800 (PST)
Message-ID: <ca0f59980811030508m559c22d1rcb4552f2531e4a44@mail.gmail.com>
Date: Mon, 3 Nov 2008 21:08:58 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20081102110633.GA28968@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48f46e890809280742r5d30324ei4f5ce3f0b4de11b3@mail.gmail.com>
	<20080928144648.GB26133@thorin>
	<48f46e890809300026mc0b8febn9d1d349216c3f48a@mail.gmail.com>
	<ca0f59980809300114u71ba41f6pd2b9bd1e8d153b5d@mail.gmail.com>
	<48f46e890811020222l33004d66sf31597b3a2aee568@mail.gmail.com>
	<20081102110633.GA28968@thorin>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bug-fix elf.c powerpc ieee1275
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
X-List-Received-Date: Mon, 03 Nov 2008 13:09:03 -0000

On Sun, Nov 2, 2008 at 7:06 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Nov 02, 2008 at 09:22:18PM +1100, peter cros wrote:
>> Thanks for the explanation, but the bug has been a show stopper for
>> powerpc GNU-linux users trying to evaluate grub-ieee1275 since 1509,
>> and is still there in rev 1891.
>>
>> Please can someone apply the reversion now?
>
> Bean, will you commit your patch soon?

Hi,

Oh, I have forgotten about this one, commit it now.

-- 
Bean


