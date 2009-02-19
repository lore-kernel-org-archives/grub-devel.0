Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LaB58-0001v0-Vq
	for mharc-grub-devel@gnu.org; Thu, 19 Feb 2009 10:44:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LaB57-0001ul-BA
	for grub-devel@gnu.org; Thu, 19 Feb 2009 10:44:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LaB55-0001uX-Lp
	for grub-devel@gnu.org; Thu, 19 Feb 2009 10:44:56 -0500
Received: from [199.232.76.173] (port=34612 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LaB55-0001uU-H0
	for grub-devel@gnu.org; Thu, 19 Feb 2009 10:44:55 -0500
Received: from fg-out-1718.google.com ([72.14.220.157]:51882)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1LaB55-0001gO-5k
	for grub-devel@gnu.org; Thu, 19 Feb 2009 10:44:55 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1141402fgb.30
	for <grub-devel@gnu.org>; Thu, 19 Feb 2009 07:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=hXrW+OpcnV75de0oZDwpu3wCgAB8/nWXdno0eJJqC9Q=;
	b=pxo6I+tuAarv2URoe5POSo48ni+43Oisy+kVt/6x7a5yOLqfJeb0u6H/SBTJL4g2yv
	h49Dkj0EmPYwyWRWiDvUhyk9Sb2Pq+pUOgjjiK7uXjRcFjb5TaW4jL3y8FZEyJHS2L3E
	cm5jIJOeEhopl9GY0Y4qV1jtHJz0M6KPNy+lQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=njFJIoLp30AzqlV3RqLyaU5Hpho7CmwwcA0aM0X6Uenj0EFDaU6w6CysOVTIKmPWqz
	W5UXJLEXzZhKCwY2ZtL2wp5/NdFXlTctJrF3i8nJScBAQgU3AgCpNsC2zWKrdfy6oSa/
	APJIQnz64+pDiU4XLd3JC2HA3g2WtwxLiI0EQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.96.18 with SMTP id t18mr404717fgb.17.1235058292711; Thu, 19 
	Feb 2009 07:44:52 -0800 (PST)
In-Reply-To: <499D7526.70907@gmail.com>
References: <f9ca530f0902180110x3e8a0983l62947441d7129231@mail.gmail.com>
	<499C7809.6030203@student.ethz.ch>
	<f9ca530f0902190221u6bd5eb8bm4ace59f7c531249c@mail.gmail.com>
	<499D7526.70907@gmail.com>
Date: Thu, 19 Feb 2009 16:44:52 +0100
X-Google-Sender-Auth: 0841c62bfa5bfeda
Message-ID: <a5d587fb0902190744r21b3903cx331365f056cd79db@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Thu, 19 Feb 2009 15:44:57 -0000

2009/2/19 phcoder <phcoder@gmail.com>:
> First of all your system is still totally vulnerable to emanation and power
> analysis or hw tampering. By reflashing bios one can bypass all tpm
> protections (don't say it's difficult because it's closed source and so on.
> Look at all closed source obfuscations/pseudo-protections that get cracked
> every day)

This is interesting. I have not thought about the way the BIOS is
protected from tampering. You can probably read the BIOS and verify
the signature with the TPM chip but there is nothing that can attest
the machine actually used this BIOS for booting.

Since the BIOS is not stored in the TPM chip and must be able to reset
the TPM  chip into a good state at least when the power is removed
from the board it must be possible to not use the BIOS at all and
leave the TPM chip in good or resettable state.

The hard part is initializing the hardware without the use of the
original BIOS - the specifics of initializing various chips are not
public, and probably depend on companion hardware and/or trace length
on the particular board as well.


Thanks

Michal


