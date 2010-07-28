Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oe8bT-0003Vu-7x
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 11:31:31 -0400
Received: from [140.186.70.92] (port=52665 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oe8bL-0003VB-G0
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:31:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Oe8bK-0000Fm-GW
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:31:23 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:58961)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Oe8bK-0000FS-81
	for grub-devel@gnu.org; Wed, 28 Jul 2010 11:31:22 -0400
Received: by wyg36 with SMTP id 36so4861803wyg.0
	for <grub-devel@gnu.org>; Wed, 28 Jul 2010 08:31:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=0O6LTUrZ3KlESYSNz24xbI+2fhOGtA7WYkKfdSplOew=;
	b=HIZbKcTEui3aKpIa6WQ3hDmkv3C82dWTkdjLylG2pppcR03RQOLRsLfb2XnhKPfVT3
	ufMK0ReeErw/O6N2b+rraN91oQusKzxZQKXWA6O+BqLx0pCBcbts2d8mGiDPqht7A01O
	ZZ+aGnKv3GpGmYf/z9WdkmTV7f1TRFAhpzIxg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=WYcygfeBaSFegq/r01jij5sH4CYHRdu9FtDDnOQfkyIPOJzSPcuzlom0BRXp8HRPFK
	/EMvSL0MdDSsinmjXjovV5Hvi2xQvuw8FJM7gsPKyBFOYAu/h+FfpnGhPTYgxunBqvxT
	LxX77dKBRmwaDXPK1tbW87lUnre/YVjb6bns4=
MIME-Version: 1.0
Received: by 10.216.89.149 with SMTP id c21mr4121275wef.73.1280331080636; Wed, 
	28 Jul 2010 08:31:20 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Wed, 28 Jul 2010 08:31:19 -0700 (PDT)
In-Reply-To: <4C5040DF.7070707@gmail.com>
References: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
	<4C476C56.3070106@gmail.com>
	<alpine.GSO.2.00.1007211455180.101472@oretfbsg.ybpny>
	<AANLkTinn8nQaqrqv-OO54JNrKk5gbdo-4iRbT-sAeRB1@mail.gmail.com>
	<AANLkTik6RrDUPXuGbQeOusge_AJntOBzNuuisNDHoGM5@mail.gmail.com>
	<4C5040DF.7070707@gmail.com>
Date: Wed, 28 Jul 2010 17:31:19 +0200
X-Google-Sender-Auth: v3ewisEcCTL5JyE2dv5KerQQT5Y
Message-ID: <AANLkTindZ2DTCQSPCzDSvYd4zhg7=MPL3tvUYBK=zb22@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: ZFS on Debian GNU/kFreeBSD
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
X-List-Received-Date: Wed, 28 Jul 2010 15:31:30 -0000

2010/7/28, Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> I don't think that the design needs changes but I'm open to discussion.

My proposal seemed like an improvement in design, which I wanted to do befo=
re
dealing with grub-install/grub-mkconfig. But obviously I've missed some det=
ails,
and things aren't as nice as they appear at first.

So I'll move on to next step now. Thanks for the explanation :-)

