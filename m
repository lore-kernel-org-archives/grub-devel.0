Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PSr6D-0007Nt-4R
	for mharc-grub-devel@gnu.org; Wed, 15 Dec 2010 08:08:53 -0500
Received: from [140.186.70.92] (port=53725 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PSr67-0007L4-86
	for grub-devel@gnu.org; Wed, 15 Dec 2010 08:08:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1PSr3r-0005Re-4V
	for grub-devel@gnu.org; Wed, 15 Dec 2010 08:06:28 -0500
Received: from mail-iw0-f180.google.com ([209.85.214.180]:65025)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1PSr3r-0005RC-1V
	for grub-devel@gnu.org; Wed, 15 Dec 2010 08:06:27 -0500
Received: by iwn37 with SMTP id 37so1965213iwn.39
	for <grub-devel@gnu.org>; Wed, 15 Dec 2010 05:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:cc:content-type:content-transfer-encoding;
	bh=Bj8E7oiStYG+osxp1clAinaAtcC9QknP3BQUMYjbZmw=;
	b=Qtn9/YPAb5BCptySCVjjMRrDCStyDUyqZWztpFsW//vLpxZ0iQcpKZKtCMgRf0r4F9
	fRYCw+v1jQMtx2E1GETF8jj8UdAuBn1FJiXwdH0b5t46RkCLjglLGYuysVxFo3Ne2EzI
	wH+VoGZuVy6hzNEt9CpzvtRN6cSPCFbowCYTY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	b=Khbxu051xaJLiFIK/aSUanbURnQkbP9y8pexIve11zFXoE2Nbk61xsLycqBmY3tLXl
	MB78ytL3V5zAk/Y73+mu4rQx6k/mtfKyYImAE7JBla2tx8enCiBna7z4PcfKQlnK8BfM
	8ZVIauz6cJ89qDOKrPB18OQ4QzCfhIQIZjkwU=
MIME-Version: 1.0
Received: by 10.231.191.4 with SMTP id dk4mr4772760ibb.31.1292418385840; Wed,
	15 Dec 2010 05:06:25 -0800 (PST)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.8.233 with HTTP; Wed, 15 Dec 2010 05:06:25 -0800 (PST)
In-Reply-To: <AANLkTi=4c4PXnnC=2_CxvmiB2OFptDk0z8qBH_sKgWmG@mail.gmail.com>
References: <AANLkTi=4c4PXnnC=2_CxvmiB2OFptDk0z8qBH_sKgWmG@mail.gmail.com>
Date: Wed, 15 Dec 2010 14:06:25 +0100
X-Google-Sender-Auth: tgz-ZxljHLf6_RLtYvnH-R0NOTQ
Message-ID: <AANLkTim2yQ-OZFE+TfisrMeAGLpXpOVJg6Ci1TaoGgv9@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Nathan Coulson <conathan@gmail.com>
Subject: Re: grub-extras legal and technical status (was Re: ZFS imported
	into GRUB)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Dec 2010 13:08:50 -0000

2010/12/15 Nathan Coulson <conathan@gmail.com>:
> That would be me (http://nathancoulson.com/proj_grub2_915.shtml).
> Made a few years back, based upon the original 915resolution
> (According to LICENSE.txt from 915resolution, 915resolution is in the
> public domain). =C2=A0Since KMS was added to the linux kernel, though, I
> have not done any maintenance on it (although it looks like some
> distributions have added onto this work).
>
> Oh, and just to clarify, I never licensed it under the GPL3. =C2=A0I have=
 a
> passing familiarity with the GPL and other licenses, but at the time I
> wrote this I was not sure how it should have been licensed (My only
> concern when it came to licensing is that I did not change much from
> 915resolution, and 915resolution was not my work).
>
> According to LICENSE.txt from 915resolution 0.5.3 package,
> http://915resolution.mango-lang.org/, 915resolution is in the Public
> Domain.

Hi Nathan,

First off, thanks for porting 915resolution to GRUB, I think it has
been useful to many users since then.

I believe the multiple license headers in 915resolution.c correctly
reflect the copyright status (or lack thereof) and license from the
changes made by each party.  Back in the day I took special care
to document them (but if you think I made a mistake, then please
let me know about it).

The COPYING file specifies license terms that can be applied
to the whole.  In this case it's accurate in saying that GPL
terms can be applied to the result.  This doesn't imply that you
licensed any code under GPL, only that your license terms
(or in this case, your lack of copyright assertion) are compatible
with the GPL.

--=20
Robert Millan

