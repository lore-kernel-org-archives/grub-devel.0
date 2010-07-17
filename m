Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OZyyP-0000pV-CQ
	for mharc-grub-devel@gnu.org; Sat, 17 Jul 2010 00:26:01 -0400
Received: from [140.186.70.92] (port=60792 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OZyyL-0000nU-QJ
	for grub-devel@gnu.org; Sat, 17 Jul 2010 00:25:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OZyyK-00024r-RY
	for grub-devel@gnu.org; Sat, 17 Jul 2010 00:25:57 -0400
Received: from mail-gx0-f169.google.com ([209.85.161.169]:58182)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OZyyK-00024c-OE
	for grub-devel@gnu.org; Sat, 17 Jul 2010 00:25:56 -0400
Received: by gxk4 with SMTP id 4so2024142gxk.0
	for <grub-devel@gnu.org>; Fri, 16 Jul 2010 21:25:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=oSbnrlo/H252m87qBhbw2kGGUAJfG78uQo+tc2cz9Ho=;
	b=G5KCMbADJF5a5xjT8WBIriq6qpFV2Oo/cXMNR5pKmcd0GRwOWE99w8cBOPMIAFS6Ms
	bXIwAXrvxkF4DVpnaAqNjYe4RQaDVtunDnBo9+6NyAgNZefNL1KF1Ozp5EXpMWd132AH
	ivfFdX3c/uc4k/yyhQ0EVBpx9mFX8IISADJtA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=vuofP2yCGWbqM2DrKJt9gAn7hibhoHEvlT72tALH5gPM6Ji7ZYdQ0grIO83e9HrnZF
	YqLkfOH3JPsu09BCZ6eURyxWytCJejwNgCFK3y3kb86lfiU2GOY0PDBpnRZxLRzN1Yp/
	DFGUKwBjcE0F9FDAenTfcTIXsxJYHRMzY8H+I=
MIME-Version: 1.0
Received: by 10.100.210.12 with SMTP id i12mr2290096ang.22.1279340755121; Fri, 
	16 Jul 2010 21:25:55 -0700 (PDT)
Received: by 10.100.120.13 with HTTP; Fri, 16 Jul 2010 21:25:55 -0700 (PDT)
In-Reply-To: <4C28D4AA.2080107@gmail.com>
References: <AANLkTikXgdJg17Nse3rujLtBTUkhm_THLKzinpPFsCSP@mail.gmail.com>
	<4C28D4AA.2080107@gmail.com>
Date: Sat, 17 Jul 2010 09:55:55 +0530
Message-ID: <AANLkTilQ-jMuaE0JDeEqQf3QO3m86mhtx2S4Y3mzZNVe@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Multiline double and single quote strings in GRUB script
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
X-List-Received-Date: Sat, 17 Jul 2010 04:25:59 -0000

Committed into exp.


-- 
bvk.chaitanya

