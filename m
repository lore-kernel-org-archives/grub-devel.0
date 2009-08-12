Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbGWs-0006ib-It
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 12:18:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbGWp-0006ho-UD
	for grub-devel@gnu.org; Wed, 12 Aug 2009 12:18:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbGWl-0006fd-9l
	for grub-devel@gnu.org; Wed, 12 Aug 2009 12:18:19 -0400
Received: from [199.232.76.173] (port=57975 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbGWl-0006fW-2q
	for grub-devel@gnu.org; Wed, 12 Aug 2009 12:18:15 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:62609)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MbGWk-0001gY-Bj
	for grub-devel@gnu.org; Wed, 12 Aug 2009 12:18:14 -0400
Received: by fxm1 with SMTP id 1so103350fxm.31
	for <grub-devel@gnu.org>; Wed, 12 Aug 2009 09:18:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PMtfHa8XQoWr0utXNRVTdWnOpUM1zILyG0N0qjDEu8c=;
	b=hqokUQJvAfTC3/Ckeb41vnUCTKr1cmXikWCmjj2uHNKUzCXrpH2lFfxfHN5b1CTpot
	lUHFMrntAinsig1jVxp/SwD1UtOnPTSXUWDZ8BRML1nP7Fa2AIUPGpI7kDW0I32irXus
	SXLJnEmRCtie4KbTSBn62FeV+kXDnnn3r9J+E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=fw7ZIHIHZh7yD0kAGjElDnzW1mqqWkYm1XCZD0tXVjJcsQO6TnQ8sIHt1fsSyseNqx
	npYre2RcWQYssJkasbPvbFryqpZcKZOIeWJXJF/MqLYlc5L/HjV4PKO9uuefTUXK523b
	PCO+bsMjn+/f7u5VlQE7cfxJ2INqMLD95CnuI=
MIME-Version: 1.0
Received: by 10.204.160.66 with SMTP id m2mr124359bkx.156.1250093418267; Wed, 
	12 Aug 2009 09:10:18 -0700 (PDT)
In-Reply-To: <20090812153520.GA11691@riva.ucam.org>
References: <20090812153520.GA11691@riva.ucam.org>
Date: Wed, 12 Aug 2009 18:10:18 +0200
Message-ID: <d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Wed, 12 Aug 2009 16:18:20 -0000

> This is based on previous work in GRUB Legacy by Kristian and Peter
> (CCed). Peter tells me that Red Hat has an assignment already on file,
> and it looks like mine is finally making some progress ...
We would need RedHat and Kristian to sign some papers.

Constants are i386-pc specific. In particular left and right shift are
distinguished but not ctrl or alt. We should either distinguish them
all or none.
Going to real mode to retrieve keyboard status is absolutely
unnecessary: same info is available in BDA. Perhaps our console driver
should switch to BDA altogether but I'm not sure that this will work
since grub2 disables interrupts (tests needed) but it definitly works
with keyboard status. Driver should return a consistent value even if
it doesn't support asynchronous query unless driver ignores modifier
keys altogether (EFI, sigh) or has no way to know if they are pressed
unless they are pressed together with another key. In the case of
at_keyboard it specifically means to return at_keyboard_status
transformed to correct format.
>
> Thanks,
>
> --
> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


