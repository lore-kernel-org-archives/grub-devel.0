Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvSqO-000599-EK
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2012 07:11:20 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36968)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RvSqG-00057S-FW
	for grub-devel@gnu.org; Thu, 09 Feb 2012 07:11:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RvSqA-0003FF-5H
	for grub-devel@gnu.org; Thu, 09 Feb 2012 07:11:12 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:58340)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RvSqA-0003Ez-0n
	for grub-devel@gnu.org; Thu, 09 Feb 2012 07:11:06 -0500
Received: by wgbdt13 with SMTP id dt13so1181897wgb.30
	for <grub-devel@gnu.org>; Thu, 09 Feb 2012 04:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=7u/WWMHrl/RXFXULoVU41QkmioAXEHYJR81KByik6N0=;
	b=an1zKVIwzbShVcs7vuCMMaK77JT9L5eaSCEImAAa20c6r/j6m9Imr8dVwV2a5fG9IQ
	qR1e+stOJn45BozC0a6B0S5gz1uIxeBvoqAq7KCiSwraiN77ezpJfP316R8nE9E9Qn0n
	lL/Sfnejgk0ThJngMyWBTVr/iTn7OrAaKsPYM=
Received: by 10.180.90.225 with SMTP id bz1mr32813304wib.5.1328789465056;
	Thu, 09 Feb 2012 04:11:05 -0800 (PST)
Received: from debian.x201.phnet (227-101.62-81.cust.bluewin.ch.
	[81.62.101.227])
	by mx.google.com with ESMTPS id ho4sm6342637wib.3.2012.02.09.04.11.02
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 09 Feb 2012 04:11:03 -0800 (PST)
Message-ID: <4F33B7D5.5010403@gmail.com>
Date: Thu, 09 Feb 2012 13:11:01 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120104 Icedove/8.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub 1.99 add own module / dep problem
References: <4F33963E.1070406@informatik.hu-berlin.de>
	<4F33AA6C.8060101@gmail.com>
	<4F33B510.30408@informatik.hu-berlin.de>
In-Reply-To: <4F33B510.30408@informatik.hu-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 09 Feb 2012 12:11:18 -0000

On 09.02.2012 12:59, Robert Schumann wrote:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
> Basically it's about NTFS system partition imaging. Relocating of the
> NT bootloader ntldr seems to need a run of "ntfsreloc" with the proper
> BIOS values in CHS format. I'm open to every better idea, but that
> seemed to be the only reliable way (at least on this i386 Win XP
> platform).
>
Have a look at chainloader --bpb and ntldr commands. They both do the 
necessary  patching. You need to change only partition start and bios 
disk values. I don't know the behaviour on a system which supports only 
C/H/S addressing (that would put it around 95, probably even earlier) 
but I'd expect that such an old machine is simply not powerful enough to 
run Windows XP.
Also any modern system, especially with disks over C/H/S limit (8.3GB) 
emulate the same 255/63 geometry

-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


