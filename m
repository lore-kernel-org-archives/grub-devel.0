Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LavBw-0006SZ-Sm
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 11:59:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LavBu-0006Oj-P4
	for grub-devel@gnu.org; Sat, 21 Feb 2009 11:59:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LavBt-0006MA-9X
	for Grub-devel@gnu.org; Sat, 21 Feb 2009 11:59:02 -0500
Received: from [199.232.76.173] (port=43566 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LavBt-0006Lu-22
	for Grub-devel@gnu.org; Sat, 21 Feb 2009 11:59:01 -0500
Received: from mail-bw0-f160.google.com ([209.85.218.160]:47134)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1LavBs-0007ke-Fb
	for Grub-devel@gnu.org; Sat, 21 Feb 2009 11:59:00 -0500
Received: by bwz4 with SMTP id 4so3620335bwz.18
	for <Grub-devel@gnu.org>; Sat, 21 Feb 2009 08:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=2kZEoPc0/gNux4ulNDubFPw/E5io9pTFiumUuIfwrv0=;
	b=lk8r7J4jpJxSEu81pCNliQvkSHvBC5b2IrurIRB3HCpPTUFPdFJfebr4mzLmoq9KCT
	O4unnSOj6vr8PhpQeOOTxlZpboYJ9jRUtNmh4bqDK71OlKCPUlP+J5oOkacaqwSTbnzv
	BHd7nYsuisZMoWNqnUMS9xQ7DdtAps0GmBvu4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=gqA0WfwvoK9mqoRBQ5tWS3WuPvKyrJJM31h4w3oGbu8ynl3nfHUIhZd59Z7X4/EA57
	xxJn93xTjQmSek+zC5hsOeTJwWER3rdR0FSiBLzK3pSE0yRZFssuwLQVfoZc++gr49BS
	BEUmQtp+9BZ43LcbyOkgUbVdhjmvw9MEN5gwM=
MIME-Version: 1.0
Received: by 10.181.218.10 with SMTP id v10mr764487bkq.2.1235235538717; Sat, 
	21 Feb 2009 08:58:58 -0800 (PST)
In-Reply-To: <20090221135142.GK16068@thorin>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
	<f9ca530f0902191300m8b742cahd691f038ffd7ff89@mail.gmail.com>
	<499DF97E.1080800@student.ethz.ch>
	<200902200945.51426.michael@gorven.za.net>
	<20090221135142.GK16068@thorin>
Date: Sat, 21 Feb 2009 18:58:58 +0200
Message-ID: <f9ca530f0902210858w7f52eb8h72777cc387ce6619@mail.gmail.com>
From: Alex Besogonov <alex.besogonov@gmail.com>
To: grub-devel <Grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: A _good_ and valid use for TPM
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
X-List-Received-Date: Sat, 21 Feb 2009 16:59:03 -0000

On Sat, Feb 21, 2009 at 3:51 PM, Robert Millan <rmh@aybabtu.com> wrote:
>  - An override button that's physically accessible from the chip can be
>    used to disable "hostile mode" and make the TPM sign everything.  From
>    that point physical access can be managed with traditional methods (e.g.
>    locks).
> But they didn't.
And actually, they did.
================================
New flexibility in EKs. In the 1.1b specification, endorsement keys
were fixed in the
chip at manufacture. This allowed a certificate to be provided by the
manufacturer for the
key. However, some privacy advocates are worried about the EK becoming
a nonchangeable
identifier (in spite of all the privacy controls around it, which
would make doing
this very difficult). ***As a result, the specification allows a
manufacturer to allow the key to
be removed by the end user and regenerated.*** Of course the
certificate at that point would
become worthless, and it could be very expensive for the end user to
get a new certificate.
================================
https://www.trustedcomputinggroup.org/specs/TSS/TSS_1_2_Errata_A-final.pdf


