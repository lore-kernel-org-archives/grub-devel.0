Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBznf-000465-La
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 19:23:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBzne-000460-8e
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:23:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBznY-00042T-HA
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:23:12 -0400
Received: from [199.232.76.173] (port=51939 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBznY-00042K-Dh
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:23:08 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:37732)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MBznY-0002G8-38
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:23:08 -0400
Received: by bwz5 with SMTP id 5so384974bwz.42
	for <grub-devel@gnu.org>; Wed, 03 Jun 2009 16:23:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=rnLy/7XmIKdw3N8tgcwDr/p0Jpou3GmkKkGsmgyXHwQ=;
	b=YluG+Jw5/x8p9PIQ0++SULbI6NSBD3vd/kwawtZA12i/Kq9bE4OvN4w5u5DosFsgQZ
	b6t8Gr88yIJnoofiaFMpcV4rHUUDwghib1crSvz1s5VjGNfv6JLJS4C6YBzio6kMCrA5
	MbPyQcMoHXgCClSywR0jyMtKu1TK5C/qOO5Vc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=fCq0eZ9enNyJgRekpH/9TGsQFziHTJI6R/2mcZD3Aga5ANIVlupfJAVIkyjeyt2E7G
	gzZ3dZq9ZspGwUl2ux5ji9rbbxC2XHmNa/cQdwIJ2+ae5Du2tVD+qitNzeombqcQFiH6
	9udr7rJdibdJMRjWcDiPWEVhHNTrqlxj2OiMk=
MIME-Version: 1.0
Received: by 10.204.117.141 with SMTP id r13mr1352582bkq.207.1244071386682; 
	Wed, 03 Jun 2009 16:23:06 -0700 (PDT)
In-Reply-To: <1244064732.3407.20.camel@fz.local>
References: <1244064732.3407.20.camel@fz.local>
Date: Thu, 4 Jun 2009 01:23:06 +0200
Message-ID: <d7ead6de0906031623o14f2beb9sdb7951cfeec62a13@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI and 32bit vs. 64bit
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
X-List-Received-Date: Wed, 03 Jun 2009 23:23:14 -0000

On Wed, Jun 3, 2009 at 11:32 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Hello,
>
> just talked with a guy from the debian-boot people about using grub-efi
> for the Intel Mac Users.
> Is there any way avaible in Linux to detect somehow if the EFI is 64bit
> or 32bit?
If you EFI-boot linux then its architecture is also the one of efi
(afaik linux doesn't support efi64 with i386 kernel or otherway round)
If it's not the only reasonable way is to use dmidecode's output
(especially ProductName)
> Maybe some list of CPUs which could be grep'ed from /proc/cpuinfo or so?
> I read on refit page that Apple introducted fat binaries, which would
> work on both, but can they actually be created outside of MacOSX?
fat binary is just a concateneting of 2 binaries with an extra header.
So it's quite easy to create one
> Or is there maybe another solution to solve this problem?
>
> --
> Felix Zielcke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


