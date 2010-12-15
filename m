Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PSmmj-0003ma-It
	for mharc-grub-devel@gnu.org; Wed, 15 Dec 2010 03:32:29 -0500
Received: from [140.186.70.92] (port=59680 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PSmmf-0003kp-La
	for grub-devel@gnu.org; Wed, 15 Dec 2010 03:32:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <conathan@gmail.com>) id 1PSmme-0002sw-8U
	for grub-devel@gnu.org; Wed, 15 Dec 2010 03:32:25 -0500
Received: from mail-qy0-f176.google.com ([209.85.216.176]:39671)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <conathan@gmail.com>) id 1PSmme-0002sn-5R
	for grub-devel@gnu.org; Wed, 15 Dec 2010 03:32:24 -0500
Received: by qyk10 with SMTP id 10so1657445qyk.0
	for <grub-devel@gnu.org>; Wed, 15 Dec 2010 00:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=IQWu86wKg8ClgMAwQze7WYZR19Op20OVmFulrGNX0Cc=;
	b=M3eWy2RJ85zlwZxSvxCvWkG8OXnsLMK+88886VpYq8DJXN73FX0CSPnrovfTpKIpoB
	hgNI1TWNCXp517Lk/0YGjPYGzEoiTcs75WYRpNAJpxEYnsAs6uHa0HjvhsDSejeuQus4
	TO/kn8tXNIYAeNO71rtps5QLVlbaHaQXM4mqU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=AjvWonTz3+9CaTPjYWkkqQS7/hajcTdH0b/wx9gDzNn9gts0zCXNB3fadaI/sgL7Bv
	akt+6gKVIRL2Etl122tlWP0Rhu/E3AY6Sjne0OQWzVSMgg3rSjk+24YEoPb88IFDcHWg
	VNto3RK1IgPX9HqXfTtg287noxuhc53XV2M6o=
MIME-Version: 1.0
Received: by 10.229.246.131 with SMTP id ly3mr491720qcb.51.1292401942482; Wed,
	15 Dec 2010 00:32:22 -0800 (PST)
Received: by 10.229.225.6 with HTTP; Wed, 15 Dec 2010 00:32:22 -0800 (PST)
Date: Wed, 15 Dec 2010 00:32:22 -0800
Message-ID: <AANLkTi=4c4PXnnC=2_CxvmiB2OFptDk0z8qBH_sKgWmG@mail.gmail.com>
From: Nathan Coulson <conathan@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: RE: grub-extras legal and technical status (was Re: ZFS imported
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
X-List-Received-Date: Wed, 15 Dec 2010 08:32:27 -0000

>> 915resolution and ntldr-img (which is grub4dos functionality - right?)
>>are under GPL3 (COPYING files in the respective repos).
> Is mostly an unclean hack adapted from a standalone program by someone else than the original author.

That would be me (http://nathancoulson.com/proj_grub2_915.shtml).
Made a few years back, based upon the original 915resolution
(According to LICENSE.txt from 915resolution, 915resolution is in the
public domain).  Since KMS was added to the linux kernel, though, I
have not done any maintenance on it (although it looks like some
distributions have added onto this work).

Oh, and just to clarify, I never licensed it under the GPL3.  I have a
passing familiarity with the GPL and other licenses, but at the time I
wrote this I was not sure how it should have been licensed (My only
concern when it came to licensing is that I did not change much from
915resolution, and 915resolution was not my work).

According to LICENSE.txt from 915resolution 0.5.3 package,
http://915resolution.mango-lang.org/, 915resolution is in the Public
Domain.

--
Nathan Coulson (conathan)
------
Location: Brittish Columbia, Canada
Timezone: PST (-8)
Webpage: http://www.nathancoulson.com

