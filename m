Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rtlsu-0002mt-Pc
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2012 15:06:56 -0500
Received: from eggs.gnu.org ([140.186.70.92]:43033)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Rtlsr-0002l8-HM
	for grub-devel@gnu.org; Sat, 04 Feb 2012 15:06:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Rtlsq-00040l-Ie
	for grub-devel@gnu.org; Sat, 04 Feb 2012 15:06:53 -0500
Received: from mail-wi0-f169.google.com ([209.85.212.169]:56607)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Rtlsq-00040F-Cd
	for grub-devel@gnu.org; Sat, 04 Feb 2012 15:06:52 -0500
Received: by wibhj13 with SMTP id hj13so4771773wib.0
	for <grub-devel@gnu.org>; Sat, 04 Feb 2012 12:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	bh=LaUBiMCe7fNH7QjGlJ9UONY/g2DPzxxlyafKSZ4ppsg=;
	b=Ee15/zRAwbnMi/YM3jneEWrGUNpvET3bxuhQFrLI1Q/V4VDA/HX3lg0l6MKQVlamu1
	KthDcMCHUZClXy6P37G7w9oPqFK738HT9wtt71UeOSqv8Su09F9eEZDefTUKUF6hScET
	sx5ICZF6NtRC0MQKFJq2CsXVCwIk/cnCVwPOw=
Received: by 10.180.76.235 with SMTP id n11mr4403097wiw.11.1328386011701;
	Sat, 04 Feb 2012 12:06:51 -0800 (PST)
Received: from debian.x201.phnet (79-5.62-81.cust.bluewin.ch. [81.62.5.79])
	by mx.google.com with ESMTPS id y1sm29910552wiw.6.2012.02.04.12.06.49
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 04 Feb 2012 12:06:50 -0800 (PST)
Message-ID: <4F2D8FD8.40604@gmail.com>
Date: Sat, 04 Feb 2012 21:06:48 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120104 Icedove/8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [MERGE] Add a --disable-zfs configure flag.
References: <4F2D8D69.8040101@gentoo.org>
In-Reply-To: <4F2D8D69.8040101@gentoo.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.169
Cc: Mike Gilbert <floppym@gentoo.org>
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
X-List-Received-Date: Sat, 04 Feb 2012 20:06:55 -0000

On 04.02.2012 20:56, Mike Gilbert wrote:
> I happen to have the ZFS libraries installed on my machine, but I don't
> want my boot loader to use them. It seems to be broken for me at the
> moment in any case.
>
> I'm new to bazaar and this is my first submission to this mailing list,
> so please let me know if I've done something incorrectly.
It's not maintainable to disable a feature every time we meet an issue 
with a part of code. Could you please detail on your issues?
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


