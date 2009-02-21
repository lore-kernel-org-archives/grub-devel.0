Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lav29-0000ht-I4
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 11:48:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lav27-0000hm-F3
	for grub-devel@gnu.org; Sat, 21 Feb 2009 11:48:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lav25-0000g2-A3
	for Grub-devel@gnu.org; Sat, 21 Feb 2009 11:48:54 -0500
Received: from [199.232.76.173] (port=42505 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lav25-0000fz-8G
	for Grub-devel@gnu.org; Sat, 21 Feb 2009 11:48:53 -0500
Received: from mail-bw0-f160.google.com ([209.85.218.160]:43998)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1Lav24-00061K-MZ
	for Grub-devel@gnu.org; Sat, 21 Feb 2009 11:48:53 -0500
Received: by bwz4 with SMTP id 4so3615547bwz.18
	for <Grub-devel@gnu.org>; Sat, 21 Feb 2009 08:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=MDdjFnQ+uonQ8/S8dyM4fmBffl6/rJzVusPfR29otPY=;
	b=Dwc4sTWbWXHsq561T0vogtANk2LNp7uqIR2b1AriCh8gi9gMoU6MknC2Lsq8edkQrR
	Euknf0OL8OptwubnyxSCCaEdT90gHXcl8kUBOWRaWY/8Y26pheTj8nDAmC7OLGH5D9gs
	sHX29k3NkmMnaEhxpeL06XTyqfoOAG8a7DDjU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=nI4mSwgJxKmX+eLmXTJKhBfkyPIm+Oh7YGT3qywvyOlYW1ZwxSNmGTO4LAU3u/6c3v
	MA9V1d3CgAmtxbKTZQ5LEBRT9niBokses7fgZlsMCWuDw7tGCMGDcQ8VJCFXp45dlTsn
	P/y330jAHAj0gWlvJFNVN2HDeurnSyreR2bYQ=
MIME-Version: 1.0
Received: by 10.181.149.19 with SMTP id b19mr761016bko.67.1235234930760; Sat, 
	21 Feb 2009 08:48:50 -0800 (PST)
In-Reply-To: <20090221135142.GK16068@thorin>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
	<f9ca530f0902191300m8b742cahd691f038ffd7ff89@mail.gmail.com>
	<499DF97E.1080800@student.ethz.ch>
	<200902200945.51426.michael@gorven.za.net>
	<20090221135142.GK16068@thorin>
Date: Sat, 21 Feb 2009 18:48:50 +0200
Message-ID: <f9ca530f0902210848o19e8b29vd7e8a71d7a9555bb@mail.gmail.com>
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
X-List-Received-Date: Sat, 21 Feb 2009 16:48:56 -0000

On Sat, Feb 21, 2009 at 3:51 PM, Robert Millan <rmh@aybabtu.com> wrote:
> I don't agree with this analogy.  Unlike cryptography, TPMs have been designed
> from the ground up to serve an evil purpose.  They *could* have designed
> them with good intent, for example either of these could apply:
>  - Buyer gets a printed copy of the TPM's private key when they buy a board.
Private part of the endorsement key _never_ leaves the device (if
manufacturer uses the recommended TPM_CreateEndorsementKeyPair
method). Even device manufacturer doesn't know it. Public key is then
signed by manufacturer's certificate. This ensures that the private
key can't be compromised. Besides, you can _disable_ endorsement key
(TPM_DisablePubekRead) to protect your privacy.

TPM also has a notion of "ownership", and it supports ownership change
(which requires physical presence of operator).

>  - An override button that's physically accessible from the chip can be
>    used to disable "hostile mode" and make the TPM sign everything.  From
>    that point physical access can be managed with traditional methods (e.g.
>    locks).
That's not a very good idea.


