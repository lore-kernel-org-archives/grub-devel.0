Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MNShi-0001Hf-NN
	for mharc-grub-devel@gnu.org; Sun, 05 Jul 2009 10:28:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MNShg-0001E7-Tx
	for grub-devel@gnu.org; Sun, 05 Jul 2009 10:28:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MNShc-00014O-Aq
	for grub-devel@gnu.org; Sun, 05 Jul 2009 10:28:28 -0400
Received: from [199.232.76.173] (port=56760 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MNShc-000148-2w
	for grub-devel@gnu.org; Sun, 05 Jul 2009 10:28:24 -0400
Received: from mail-px0-f200.google.com ([209.85.216.200]:42338)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MNShb-0002K0-Ov
	for grub-devel@gnu.org; Sun, 05 Jul 2009 10:28:23 -0400
Received: by pxi38 with SMTP id 38so2160849pxi.14
	for <grub-devel@gnu.org>; Sun, 05 Jul 2009 07:28:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ZcuvPIfUqr7wZtY2iZykNK99zST9aJAr7zxcO3RisqU=;
	b=XR10mYE3w+JgpwTiJt3y/K3lkaHVBFqnBZQOYbn9zquHOu8KffHES+/Nqwlrkb9Lcw
	rvLW08v0Zo8sLIHHSk0U07fPn4rpP3Wzy7cXlUtk54hUX04YQHb9/eoXdko4qGPhSEN8
	1BHIUPvgZebk5wP7E39lDqUDF+bKPbxamn8ss=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Ly+mIYYIOTmuQcfmgBlX0b91W4au8zx8G3RjnDAr+pdwIhaQ4PfIvn6E1ZLpwqINjq
	TshPp/lyiST6BynYsI8RLrIekPzqK17mducQ/7rolQFMDU8b+W0jBBRIr4OZUPA/8JWc
	XUMhw71CR1U1Lw2d4T1z2COY7FPo/NTwHIQCc=
MIME-Version: 1.0
Received: by 10.114.80.9 with SMTP id d9mr5678145wab.81.1246804103009; Sun, 05 
	Jul 2009 07:28:23 -0700 (PDT)
In-Reply-To: <4A50A667.5030800@duboucher.eu>
References: <ca0f59980906210433j1d89d0a6td3a9add7a427ae11@mail.gmail.com>
	<ca0f59980906230227y723b12afw8c825a7dbb160cf3@mail.gmail.com>
	<1245795036.3204.26.camel@mj>
	<ca0f59980906232141i648c03a6s3ac92863b51e807b@mail.gmail.com>
	<1246062150.20234.70.camel@mj>
	<ca0f59980906262053s2fe6bb23ma9318b3f271433d@mail.gmail.com>
	<1246075477.4569.5.camel@mj>
	<ca0f59980906262114l78bc8077v69e70b218a8453e9@mail.gmail.com>
	<ca0f59980907050259n6bfa2e0eg4136d441c04e8d05@mail.gmail.com>
	<4A50A667.5030800@duboucher.eu>
Date: Sun, 5 Jul 2009 22:28:22 +0800
Message-ID: <ca0f59980907050728q6b19838bh9223ad809039d74d@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] File access library for lua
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
X-List-Received-Date: Sun, 05 Jul 2009 14:28:29 -0000

On Sun, Jul 5, 2009 at 9:11 PM, Duboucher Thomas<thomas@duboucher.eu> wrote=
:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> =A0 =A0 =A0 =A0I was reading the code and now I have a question. You are =
creating a
> grub librairy writen in C including useful functions such as
> 'grub.file_open'. But in your implementation, you removed base libraries
> such as 'os' and 'io'. So why don't you just rewrite 'io.open' instead
> of creating 'grub.file_open'?

Hi,

The io library uses many stdio function, such as fopen, which doesn't
exist in grub.

--=20
Bean


