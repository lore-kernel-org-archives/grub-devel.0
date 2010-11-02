Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PE1Co-0003VQ-Bo
	for mharc-grub-devel@gnu.org; Thu, 04 Nov 2010 10:54:22 -0400
Received: from [140.186.70.92] (port=51549 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PDQM9-0006O6-RC
	for grub-devel@gnu.org; Tue, 02 Nov 2010 19:33:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <idv1985@gmail.com>) id 1PDQM8-0004L9-Kr
	for grub-devel@gnu.org; Tue, 02 Nov 2010 19:33:33 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:42262)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <idv1985@gmail.com>) id 1PDQM8-0004Kv-G2
	for grub-devel@gnu.org; Tue, 02 Nov 2010 19:33:32 -0400
Received: by ewy25 with SMTP id 25so5621ewy.0
	for <grub-devel@gnu.org>; Tue, 02 Nov 2010 16:33:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=UMPnoXFOMN7/JfgRlzBTZ6+kpLeGzxtlzhY6aj2n/q0=;
	b=t+qL4DC+JESQFQl2Nh2KA71hhd7Bne6YbkJQhxUnbzmu3YaN8sAgewp5BGD35P9N71
	Do83J5tP0PrSnmA+/uxhLZ+gytLDO+VEDXJpU8fNhh4x16l7FDwHigaCGqI7Yythw87a
	9nypRI41djU4XRcMJs4URAxTz72h6mDLoLuOg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=Y7diVmAYLAbfFKRAuKwagyrgE2IXJJ7Ud3bD7+2tN6X0BpjXNOaClSQIml0UnrO0In
	1TJnfNFigfz3zmvYK5jyLhCvf98iWeUn4P4GC+HTdKRdhyf5K03PIIc0uD+SKtoB/oIc
	aeNLfRydkR1Xcf3Ih1LjIZ5quwvjqqJ4D0ZBo=
Received: by 10.14.45.14 with SMTP id o14mr166269eeb.11.1288740810685;
	Tue, 02 Nov 2010 16:33:30 -0700 (PDT)
Received: from [192.168.0.128] ([194.186.188.97])
	by mx.google.com with ESMTPS id x54sm5946109eeh.5.2010.11.02.16.33.29
	(version=SSLv3 cipher=RC4-MD5); Tue, 02 Nov 2010 16:33:30 -0700 (PDT)
Message-ID: <4CD09FC7.604@gmail.com>
Date: Wed, 03 Nov 2010 02:33:27 +0300
From: Dmitry Ilyin <idv1985@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.15) Gecko/20101027 Thunderbird/3.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <239CEBDEE83EB949A48B6DB812AA19F601B54EA8@ex2.zuv.uni-muenchen.de>
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F601B54EA8@ex2.zuv.uni-muenchen.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Mailman-Approved-At: Thu, 04 Nov 2010 10:54:19 -0400
Subject: Re: Again: Future of grub commands setup and install ?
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
X-List-Received-Date: Tue, 02 Nov 2010 23:33:35 -0000

25.10.2010 12:20, Treutwein Bernhard пишет:
> about 1.5 months ago, I asked about the "Future of grub commands setup and
> install" (sorrily I have put that thread below some other thread), see:
> http://lists.gnu.org/archive/html/grub-devel/2010-09/msg00096.html
>
> The reason for asking is that I rarely have an installed linux on systems
> with grub and therefore have difficulties to do the simple
>
> 	grub-install /dev/sda
>
> but I also see that there is no reason at all to reinvent/program things
> again and again.
>
> I summarize the replies with and ask for comments for a request for
> enhancement:
>
> I think it would be very desirable to have (at least optionally) a micro
> linux distribution (e.g. linux-libre with busybox or something similar) or at
> least have some instructions how to setup such an micro distribution for
> almost sole use by grub. It would allow for "escaping" grub as boot loader
> into a boot-loader configuration environment.
>
> any opinions?
>
> regards
> --
>    Bernhard
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>    
Use this http://rip.7bf.de/current/

download http://rip.7bf.de/current/RIPLinuX-11.1.grub2.iso
use this as livecd to install grub2 or copy kernel and initramfs to 
target system or flash to boot it when needed
there is also
www.supergrubdisk.org

