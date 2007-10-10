Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ifd4W-00005L-SX
	for mharc-grub-devel@gnu.org; Wed, 10 Oct 2007 11:02:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ifd4U-0008Vz-Tt
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:02:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ifd4Q-0008UA-7t
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:02:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ifd4Q-0008U5-2R
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:01:58 -0400
Received: from rv-out-0910.google.com ([209.85.198.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1Ifd4O-0003u0-FP
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:01:57 -0400
Received: by rv-out-0910.google.com with SMTP id c27so191832rvf
	for <grub-devel@gnu.org>; Wed, 10 Oct 2007 08:01:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=iNAwZE9S91VgZmZ4CBRHwngXCAARhzOb7vd0jngsV50=;
	b=KAGUAmJnjhHT09zQdgW5rlpgxC7NITYyJK6qWISvYqOWjGWNV25lCLd7GqigVE/GxlmoDT9YT1NakE4+FAMkKI3Fqb5FGcXNnBcy8jcUAN+jLN1UjLMXei2n26861phwMoacwsIo4Xdm9jYsFAP2mJtodxbrDoKztUzG4bDNrr0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=fRr3JeefypOy4ypas8ZKq7eZZVbVg/Q0PmKKlnfVsKZreofjzftAv6Cv0ZiwrG4aNJS+4i04ZhFjDjD0V2oZd65zMMZuTxv8dijBN0twujFhanFE9EmrsGpxbKSTVoguIj30D7y00ikl/kX1EiAC7BYA+solG/DeZM7xDmgn/Yw=
Received: by 10.115.79.1 with SMTP id g1mr912071wal.1192028504135;
	Wed, 10 Oct 2007 08:01:44 -0700 (PDT)
Received: by 10.114.26.2 with HTTP; Wed, 10 Oct 2007 08:01:44 -0700 (PDT)
Message-ID: <8a2a06bb0710100801p6741f1b0u60074014479eaf26@mail.gmail.com>
Date: Wed, 10 Oct 2007 17:01:44 +0200
From: "Marcin Kurek" <morgoth6@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071007154204.GA8149@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20071007154204.GA8149@thorin>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bring initial context to a known state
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
X-List-Received-Date: Wed, 10 Oct 2007 15:02:03 -0000

Hell[o]

> When GRUB starts initial_context is in an unknown state.  This can lead to
> GRUB detecting bogus variables from it.  Attached patch zeroes that struct
> during initialisation to avoid that.

This change broken command line argument handling for ieee1275.
Arguments are read by grub_machine_init() in this case and zeroing is
done just after that.

I guess it should be placed before grub_machine_init() to avoid this problem.

-- 
--- Marcin 'Morgoth' Kurek ---


