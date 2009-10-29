Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3eTY-0007sM-99
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2009 19:32:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3eTV-0007qc-TU
	for grub-devel@gnu.org; Thu, 29 Oct 2009 19:32:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3eTR-0007oQ-4l
	for grub-devel@gnu.org; Thu, 29 Oct 2009 19:32:13 -0400
Received: from [199.232.76.173] (port=40656 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3eTQ-0007oH-TF
	for grub-devel@gnu.org; Thu, 29 Oct 2009 19:32:08 -0400
Received: from mail-px0-f189.google.com ([209.85.216.189]:36909)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1N3eTQ-0008Q7-Gj
	for grub-devel@gnu.org; Thu, 29 Oct 2009 19:32:08 -0400
Received: by pxi27 with SMTP id 27so1564328pxi.25
	for <grub-devel@gnu.org>; Thu, 29 Oct 2009 16:32:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=duxh+giFYsRAPvSgYJXIk4DcjgumoAmRzIrb8K9mOCk=;
	b=lo9i1irdCbq8/V2IsQO+pR0tlK8brXYSuaYOybEqbF5+yz2K5nF4FA7xhvB6dWuGcC
	zN92CPEg2JlD1oF9G/fRu5F+n8Qqk1Gxd6ZaniAn4BZuEUQODtHFORYKiVaUzvR57cjw
	8SdTvaiVRy5PMdf0tbXKyA7gBZIRkSjK4KOMA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Z4eH4K364dzBz/1TtKu+YjlY+3GxR41RpUVpFtSX7Dhdb3aLe30WJZpg0KrJKlICHA
	Wz4TIOoSejv86WlPPGF1n7A4Lw80xzEtGSGGoTo+LhHsXpXVA2AsCpdvFvoCgPS+sOPf
	jbDJl69N3GerwTydoCTP7KYCcN5FJNYbnso5g=
MIME-Version: 1.0
Sender: andrew.p.clausen@gmail.com
Received: by 10.140.143.11 with SMTP id q11mr36246rvd.180.1256859127838; Thu, 
	29 Oct 2009 16:32:07 -0700 (PDT)
In-Reply-To: <57a6d2110910291438m1652a6b1idb89dd9b628a55b5@mail.gmail.com>
References: <9dd6c8710910291426u5d8923d6gc3eb21ae0ab7ffa7@mail.gmail.com>
	<57a6d2110910291438m1652a6b1idb89dd9b628a55b5@mail.gmail.com>
Date: Thu, 29 Oct 2009 19:32:07 -0400
X-Google-Sender-Auth: 6f54bb2ef2044cfb
Message-ID: <57a6d2110910291632n4bc8d98ay7b883072a49550de@mail.gmail.com>
From: Andrew Clausen <clausen@econ.upenn.edu>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Your grub patch doesn't apply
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
X-List-Received-Date: Thu, 29 Oct 2009 23:32:14 -0000

Hi all,

The updated patch introduced a typo, and didn't compile.  I uploaded
yet another patch.  Sorry for all the noise!

Cheers,
Andrew

2009/10/29 Andrew Clausen <clausen@econ.upenn.edu>:
> Hi all,
>
> My patch for the bug
> https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/463015 apparently
> had some tabbing problems. =C2=A0Jordan Ugga kindly fixed the patch up.
>
> Cheers,
> Andrew
>
>
> ---------- Forwarded message ----------
> From: Jordan Uggla <jordan.uggla@gmail.com>
> Date: 2009/10/29
> Subject: Your grub patch doesn't apply
> To: clausen@econ.upenn.edu
>
>
> When I tried to apply your patch to Ubuntu's grub 1.97 beta4 source it
> did not apply, your indentation is wrong.
>
> I don't know if it's that your mail client mangled the indentation or
> you just were screwed up by the fact that they use tabs and spaces for
> indentation ( ugh ) but you should fix your patch, make sure your
> email ( the whole thing ) can be successfully applied as a patch and
> resend it. Also, you might want to rename dummy_func since your patch
> makes it actually do something. I've attached the patch that ended up
> on the mailing list and the launchpad bug report, and a working patch.
>
> Sorry if you already knew all of that and it was just an oversight /
> MUA bug / error on my end.
>
> Jordan Uggla ( Jordan_U on irc.freenode.net )
>


