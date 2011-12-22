Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RdgaV-0007GC-7B
	for mharc-grub-devel@gnu.org; Thu, 22 Dec 2011 06:13:27 -0500
Received: from eggs.gnu.org ([140.186.70.92]:51405)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RdgaN-0007F8-Bm
	for grub-devel@gnu.org; Thu, 22 Dec 2011 06:13:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RdgaH-0003O6-MW
	for grub-devel@gnu.org; Thu, 22 Dec 2011 06:13:19 -0500
Received: from mail-wi0-f169.google.com ([209.85.212.169]:65193)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RdgaH-0003Nh-Fx
	for grub-devel@gnu.org; Thu, 22 Dec 2011 06:13:13 -0500
Received: by wibhq12 with SMTP id hq12so3248653wib.0
	for <grub-devel@gnu.org>; Thu, 22 Dec 2011 03:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=uwA+SeWR81iqquECeGbK825c2lpPFWeyFJjxY57mt2U=;
	b=EedFXdL56jK1uDOCT/rewwEARC0wWpLUM01/0fQ//qIOh92lJl3uEeuVhIm4aqFNQ8
	wqNq7q0A4uIxBcISXn6cgey9QdKkGwpf5Je0ODLIx3rA9um8ZQbWudKqWrc8uBNiHHVi
	Ggw9DDacQzh6zxzgkOXswPf8yX395lqb2x4jo=
Received: by 10.180.90.40 with SMTP id bt8mr22609535wib.4.1324552392466;
	Thu, 22 Dec 2011 03:13:12 -0800 (PST)
Received: from debian.x201.phnet (public-docking-hg-8-016.ethz.ch.
	[195.176.121.16])
	by mx.google.com with ESMTPS id b5sm9320377wbh.4.2011.12.22.03.13.10
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 22 Dec 2011 03:13:11 -0800 (PST)
Message-ID: <4EF310C5.2040004@gmail.com>
Date: Thu, 22 Dec 2011 12:13:09 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.24) Gecko/20111114 Icedove/3.1.16
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Default theme for GRUB 2
References: <CA+dAtZm502WhguSUGTH75XA3hW8bR+ebsNciw2j3WgPJTYrSDQ@mail.gmail.com>
In-Reply-To: <CA+dAtZm502WhguSUGTH75XA3hW8bR+ebsNciw2j3WgPJTYrSDQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.169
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
X-List-Received-Date: Thu, 22 Dec 2011 11:13:26 -0000

Hello, Dalet Omega.
On 22.12.2011 12:11, Dalet Omega wrote:
> Hello,
>
> I composed a theme for GRUB2. You can find it at 
> http://download-mirror.savannah.gnu.org/releases/grub/daletomega/ 
> (uploaded by phcoder). In order to get rid of information texts in the 
> theme.txt, the attached patch is needed. No proprietary material has 
> been used for the theme.
>
That's very good news. At last we have a theme that we can distribute 
with GRUB. I intend to make it the default one.
> Kind Regards
>
> Daletomega
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


