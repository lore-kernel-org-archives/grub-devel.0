Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NyOeD-0003km-3c
	for mharc-grub-devel@gnu.org; Sun, 04 Apr 2010 08:09:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NyOeA-0003ho-3r
	for grub-devel@gnu.org; Sun, 04 Apr 2010 08:09:46 -0400
Received: from [140.186.70.92] (port=36731 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NyOe8-0003gY-IC
	for grub-devel@gnu.org; Sun, 04 Apr 2010 08:09:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1NyOe7-0007ws-6u
	for grub-devel@gnu.org; Sun, 04 Apr 2010 08:09:44 -0400
Received: from web113213.mail.gq1.yahoo.com ([98.136.164.166]:40138)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1NyOe6-0007wk-UO
	for grub-devel@gnu.org; Sun, 04 Apr 2010 08:09:43 -0400
Received: (qmail 98231 invoked by uid 60001); 4 Apr 2010 12:09:41 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1270382981; bh=iMVVF1RBlirzXgTV1fgNSfgBFRCpVRYDkD+T455P8bw=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=36nKNPMFeoeJII4bseDsHUouHY1ujcCWdR0NQEVk1r7DLkHGqCp2tUjgp3LuFJU5fn9705wCK/B5eobPj2S2CBMahyAzFMbGxUFsxBFoIufz3Wjo3YAah5hUr5mQSEy8m/qrdTwSRBVudBBpvEcTljMuuTLDEwsw1P1l7DamCNU=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=kxyufIyEw20Gk7MLoAENSdlVgBMD22+lBp9UNzVN9aevJhLBcSS4E5amxufvXGoMneiMfcd1icVdjXp0fVKtviPeUlk3ctKJQd9cDCVxOVkPzygnb1R3es1fwFNPTzCpmp8jv1ue3xFLH1aKfEcLMW80JdumMlMcn/0Co1zqoaA=;
Message-ID: <419466.97212.qm@web113213.mail.gq1.yahoo.com>
X-YMail-OSG: hKTek8EVM1lBL3VQ34gFAfL2ehyBuUA.Xd.hJzIvavfm7nl
	Lz7TW4GzGA24DaSPX8NwzDOlFkB2LO8TPR4DGaB6RjmCKNDNMFzBUVq_eOOp
	1_GQIXlIJ0KMIY.hbnQupVaVc8kPwJ8SMSqVawhG28swhsxVAsJkD1Pu2uT3
	_saAWOsUjoQGYGnp4m_M9WLiSkk0X.PKxOUCmJnBKH5q4DlIpwKtsz4p_eR0
	NmSVTZ3iLCUekY4cs09lbDXwbQEBTVzcQp9f1oy50xtKqecCfwrkLXQkXqYz
	2s6.x4Ck-
Received: from [86.123.128.64] by web113213.mail.gq1.yahoo.com via HTTP;
	Sun, 04 Apr 2010 05:09:41 PDT
X-Mailer: YahooMailRC/324.3 YahooMailWebService/0.8.100.260964
References: <b1ebdcad1003282019y48cede03u97a40b6ade1009e4@mail.gmail.com>
Date: Sun, 4 Apr 2010 05:09:41 -0700 (PDT)
From: Bogdan <love4boobies@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <b1ebdcad1003282019y48cede03u97a40b6ade1009e4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
Subject: Re: Multiboot2 Suggestions
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 04 Apr 2010 12:09:46 -0000

This thread has the right name so I'll just reply here.

0) It should be specified in Multiboot 2 that Multiboot 1 can optionally be
supported by boot loaders when a different magic number is used.

1) The boot loader should calibrate timers that need this. I don't know about
other architectures, but in x86(-64) systems, these are the RDTSC and the
LAPIC. Needless to say, this must also be done when such hardware is
present.

2) I've seen this proposed before and turned down but it's my list of suggestions
and I'm free to repeat it :) A language tag passed by the boot loader would be
nice - that way Multiboot-compliant boot loaders could have a simple menu to
select the language for any of the operating systems installed. It would make
it easier for the user, who otherwise needs to know what to pass to cmdline.

3) On x86-64 systems, the boot loader should be able to boot in long mode.
I remember talking to Vladimir on IRC about paging and he said he prefered
to always have the simplest form of paging initialized by the boot loader --
disabled in the case of protected mode and identity-mapped in the case of
long mode. I think that is fair.

Regards,
Bogdan


      


