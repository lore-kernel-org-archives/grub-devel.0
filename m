Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MCNOV-0007f0-2H
	for mharc-grub-devel@gnu.org; Thu, 04 Jun 2009 20:34:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MCNOR-0007cO-30
	for grub-devel@gnu.org; Thu, 04 Jun 2009 20:34:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MCNOM-0007Xm-5p
	for grub-devel@gnu.org; Thu, 04 Jun 2009 20:34:46 -0400
Received: from [199.232.76.173] (port=52860 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MCMRi-0006wb-4F
	for grub-devel@gnu.org; Thu, 04 Jun 2009 19:34:06 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:62672)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MCI6e-0000va-H6
	for grub-devel@gnu.org; Thu, 04 Jun 2009 14:56:04 -0400
Received: by bwz5 with SMTP id 5so1066184bwz.42
	for <grub-devel@gnu.org>; Thu, 04 Jun 2009 11:56:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=bJYCr4m7a/atzEN6JSIj+NCf4xtaHMeepeVyDugQq2g=;
	b=Pu1U0+QpKQgAOlDQDotRvMr0Eo28BivhUzFWamASqkQfbS4PU5ppTaYNJVCfS38amn
	LpRuqAYdwy8K8C1i4gqBvXzwnXlKGhukgqo1y96EX0athDGX/4XodByzvTfnMux/D+1Y
	gdYlFsnwvCScJD9v9xK5pee5R9J+T4LSXX8bw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=aNv6Qr9uaaKxWMThmTZqSZzqAEllvdNyZP6IUyVkFcQk/5r0+0HW83xCfefDlF+VnF
	v/fLO+GrMrQW727i6KVQt9phfBk8LlEtKJvzeofHKHoQAWyAFjxU042aKCWuSsRv4tgq
	lzARCnaLK7g2Nt7nHvf4qKkkTFdQbxQDU9IaQ=
MIME-Version: 1.0
Received: by 10.204.117.17 with SMTP id o17mr2297963bkq.145.1244141763337; 
	Thu, 04 Jun 2009 11:56:03 -0700 (PDT)
In-Reply-To: <d7ead6de0906011445k30742b2dx4f0253a4344397bd@mail.gmail.com>
References: <49E3E0FB.1070907@verizon.net>
	<1243764078.22342.10.camel@accesodirecto.casa>
	<d7ead6de0905310436r5fbfb55duabdf1751bbeb5b1a@mail.gmail.com>
	<1243774114.8044.2.camel@accesodirecto.casa>
	<d7ead6de0905310900k4c59b0ddq102cc4d2fccfa5d2@mail.gmail.com>
	<4A22DC18.7000709@t-online.de>
	<1243800832.8044.80.camel@accesodirecto.casa>
	<d7ead6de0906010253s11fd3a00jdd5d5623db71615f@mail.gmail.com>
	<1243888872.27231.2.camel@accesodirecto.casa>
	<d7ead6de0906011445k30742b2dx4f0253a4344397bd@mail.gmail.com>
Date: Thu, 4 Jun 2009 20:56:03 +0200
Message-ID: <d7ead6de0906041156y42b5021es9eb51a4c60d427ca@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Fri, 05 Jun 2009 00:34:47 -0000

>> I think the other
>> part of the patch should be committed right now, though.
> This might be a problem ;) (we still have no repository online:( )
Commited



-- 
Regards
Vladimir 'phcoder' Serbinenko


