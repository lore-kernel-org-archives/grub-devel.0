Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtdtP-0003uH-B6
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 04:21:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtdtN-0003tW-AA
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:21:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtdtI-0003rr-Iu
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:21:16 -0400
Received: from [199.232.76.173] (port=42183 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtdtI-0003rn-FC
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:21:12 -0400
Received: from wf-out-1314.google.com ([209.85.200.169]:2951)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LtdtI-0003FB-5X
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:21:12 -0400
Received: by wf-out-1314.google.com with SMTP id 23so2415205wfg.24
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 01:21:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6CT+3D0PiX89/aPKNeu6hEi5532w7b+3/R/fiwecFxE=;
	b=oY/oYyjFcgb6hTunNS+Ta2eX49PNiRbaZv/nDEyFLt1xUsb5lJNSQnHb9S5lzDdG0W
	fsYVkOTHNnl3M+Wox+a2enK1Ohuq5mscQGz6cQhYtzVbTIwPhzlPRBgls0bAjbEFjW9z
	6cFoIHOwC+t0dzWazy4aixdAk433AaM0+4xVY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=RogXD6HlUycsmOQyrxPaCzLaVmirqdUlg3KeLmsNlsjvS7vWbZSaMCctZuUwmDKE1T
	6pFkkEvxvSLDuUP4fs7FB+XYp5fZN3C2vlB3yzIdw311SrbsQzlyEiiljSm4ydjSn5t6
	y6pNp6sL3tvywfKStGgN3xxPxe2Bi7oEtupXk=
MIME-Version: 1.0
Received: by 10.142.157.9 with SMTP id f9mr3000939wfe.341.1239697271110; Tue, 
	14 Apr 2009 01:21:11 -0700 (PDT)
In-Reply-To: <1239623075.3747.16.camel@fz.local>
References: <1239486733.3685.3.camel@fz.local>
	<1239623075.3747.16.camel@fz.local>
Date: Tue, 14 Apr 2009 18:21:11 +1000
Message-ID: <7abf96460904140121v309ae45dj9ee782221b3c2a77@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] remove BSD partition number from
	install_drive/grub_drive in grub-install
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
X-List-Received-Date: Tue, 14 Apr 2009 08:21:17 -0000

Awesome.

BTW: How do these update to GRUB2 work, I mean to the patches, once
proven automatically get integrated into GRUB2 (and released to the
official website)?

On Mon, Apr 13, 2009 at 9:44 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Samstag, den 11.04.2009, 23:52 +0200 schrieb Felix Zielcke:
>> Hi,
>>
>> on BSD grub-install thinks that you're wanting to do a cross-install
>> when in fact you won't.
>> The problem is that in install_drive the BSD partition number isn't
>> removed before doing the cross-install check.
>> I'm not sure if the regexp is okay so or if it could be better, but at
>> least it works for me.
>
> I commited this now.
> All other variants of the regexp I tried didn't work except that one.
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


