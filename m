Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OoBV8-0008Tc-5G
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2010 04:38:30 -0400
Received: from [140.186.70.92] (port=56633 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OoBV4-0008TD-Hv
	for grub-devel@gnu.org; Wed, 25 Aug 2010 04:38:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OoBV3-0008WC-Lz
	for grub-devel@gnu.org; Wed, 25 Aug 2010 04:38:26 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:54063)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OoBV3-0008W5-HF
	for grub-devel@gnu.org; Wed, 25 Aug 2010 04:38:25 -0400
Received: by eyg7 with SMTP id 7so112048eyg.0
	for <grub-devel@gnu.org>; Wed, 25 Aug 2010 01:38:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=0wIPL4cSIUGN8WlD32xOMG7hI7QaBd4paEc0FXfUBIc=;
	b=tTkXJjTPJ7cw21wGKA1eWsJAKimGELAhoQooJIB2g0XcildmoWix2NSchNAdrZOJ50
	VlmjE2F75RyVBCdqzo1sJZLUWw60OOp29IwHSi/Zh6P2lK67zFlDwduxlAVqhqa4KdKt
	41ZbCuIQwXKtnpP+lHiPLB/1CsoslGExo2y3o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Qi7nYm981LV34YNTt9qVF8jGbew5+kpildD+Amh5nJr4w6gcOCyb9QC23qz6OKoHAW
	r0/11MCdgqWFNTdEmG5pwHmvY2tn4Sm/gb6LoKKzmxUeZjGlJa2AOWW46Dk7Si/GbpgR
	N38xwbU0jUmDT8iQLiWSOKkTVCxynkC28iVtQ=
MIME-Version: 1.0
Received: by 10.213.54.140 with SMTP id q12mr5177206ebg.71.1282725504670; Wed,
	25 Aug 2010 01:38:24 -0700 (PDT)
Received: by 10.14.119.144 with HTTP; Wed, 25 Aug 2010 01:38:24 -0700 (PDT)
In-Reply-To: <AANLkTimoAULKAuVC82H8QwfYcYW3-_at=zGFKMnh_0Hk@mail.gmail.com>
References: <AANLkTimoAULKAuVC82H8QwfYcYW3-_at=zGFKMnh_0Hk@mail.gmail.com>
Date: Wed, 25 Aug 2010 14:08:24 +0530
Message-ID: <AANLkTi=5KRfJ3FNLL_k5T0uLBnRGNHOOppP6saTkQq3p@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Syntax options for dynamic menu generation in grub-script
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
X-List-Received-Date: Wed, 25 Aug 2010 08:38:27 -0000

Other option Jordan_U and I talked about was:  When user presses "e",
positional parameters should be replaced with their exact values in
the source code displayed by menu editor.

Problem with this approach is, "shift" command becomes meaning less
and doesn't work inside menuentry definitions.  More serious problem
would be, when user modifies the values corresponding to positional
parameters, we need to update "$@", "$*", etc. variables
appropriately, which is lot more complex.  IMO this solution isn't
worth the gain.




-- 
bvk.chaitanya

