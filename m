Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZ1Vj-00057R-Kl
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2009 07:51:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZ1Vh-00057M-OP
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:51:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZ1Vc-00057A-CA
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:51:52 -0400
Received: from [199.232.76.173] (port=34164 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZ1Vc-000577-6T
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:51:48 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:35441)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MZ1Vb-0000RF-PD
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:51:47 -0400
Received: by fxm1 with SMTP id 1so474792fxm.31
	for <grub-devel@gnu.org>; Thu, 06 Aug 2009 04:51:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=V7nR+HWjTwR1WwVZ+dxulmMXKV1dbrMRhFmvaq4Xdug=;
	b=oREhaGObnX1RY6NYNNaEER3tGLMbrHnV0LO53jpw0Kwxq8B8a3hmh0zgbzDur100un
	foEX/9QnlDDQVV2thb/217AnD6Xb8PXIWL7W6MUK30pu5aGSpivyGL7iZGKGvOuNAFbF
	zHGHSGxGYkxidk5heXS2JY53EsLheV2652W7Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Gz/YmIK7s7zfj8YGHuvSpKiicl9J0G8kvTS3VlI91HeyWqslsPtF+GPev5a1lpHzvP
	s2oPFfu1mPWcIw4cPv9MBLOLYKaFqKWXg7LhndOyZ3FmOGi+mrnSKDX3C+lVwVdlrFKq
	bWPV3NZsh6jbWFl05ktDQ+3dnBUscKQZpTI8A=
MIME-Version: 1.0
Received: by 10.204.58.73 with SMTP id f9mr1953978bkh.164.1249559506214; Thu, 
	06 Aug 2009 04:51:46 -0700 (PDT)
In-Reply-To: <5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
	<5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
Date: Thu, 6 Aug 2009 13:51:46 +0200
Message-ID: <d7ead6de0908060451k7897e8d8n990ee01a02fc36b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Thu, 06 Aug 2009 11:51:53 -0000

> Thanks for your kind guidance.
> The kernel path is correct. But after getting your response, I have
> downloaded the iso again and overwrite the existing one in usb-stick.
> Also check the md5sum and it is correct. And something *NEW* has
> happend this time. No more error like before ( invalid magic number )
> . =A0Though not sucees yet. Now grub display "Linux-bzimage" and just
> stick there. No further progress.
>
Do you use amd64 kernel? If so check that your CPU is amd64-capable.
amd64 linux kernel has a behaviour of just hanging on non-amd64
capable CPU instead of outputting an error message
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


