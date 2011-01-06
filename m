Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PavI8-0006GH-DM
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 14:14:32 -0500
Received: from [140.186.70.92] (port=33948 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PavI5-0006FC-UQ
	for grub-devel@gnu.org; Thu, 06 Jan 2011 14:14:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1PavI4-0005nc-Sz
	for grub-devel@gnu.org; Thu, 06 Jan 2011 14:14:29 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:42392)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1PavI4-0005nW-NR
	for grub-devel@gnu.org; Thu, 06 Jan 2011 14:14:28 -0500
Received: by wwb17 with SMTP id 17so17220008wwb.30
	for <grub-devel@gnu.org>; Thu, 06 Jan 2011 11:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=xjCe8qAjZSqtyR8utzUd8hsk+t5mRSJP9EednWAi4n0=;
	b=dQ+HklimZW19C2YbjWmnl/gaCSxEXWyPvrSoOIHfr7C3BT76Ct7N1dK8yhUOHNT/Yg
	eaVoSULSPHmW8eT3vWYfAC609PXv1XsMaVoV2TcCBUOgXe5DDspJYSJxIwth1l9pYnCf
	DiE3Ay8pNwFc+4ZPBaxwTWGIWuSxBz9PC6XOU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=leMGayaujeLbx5GqcPAiAqSytCxFoHqSwvG0xuq4JaEudvy8JWlWwdJKaRssAUhvZO
	smArWiAnIadq2iKjQtIrK1vsjBmia4xjompp2m76J/kB2DH3s4H3HVL4iU3JJE1hcl+v
	FWTFfSBcPLozQTuuQn8hifnZlSpPUzVcOPKxI=
Received: by 10.216.50.72 with SMTP id y50mr837385web.28.1294341229620;
	Thu, 06 Jan 2011 11:13:49 -0800 (PST)
Received: from [147.210.128.210] (laptop-147-210-128-210.labri.fr
	[147.210.128.210])
	by mx.google.com with ESMTPS id n1sm11971627weq.7.2011.01.06.11.13.46
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 06 Jan 2011 11:13:48 -0800 (PST)
Message-ID: <4D261469.8050009@gmail.com>
Date: Thu, 06 Jan 2011 20:13:45 +0100
From: =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; NetBSD i386; en-US;
	rv:1.9.2.11) Gecko/20101130 Lightning/1.0b3pre Lanikai/3.1.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4D25FEC8.7020500@gmail.com> <4D260132.4050607@gmail.com>
	<4D26077C.1060106@gmail.com>
In-Reply-To: <4D26077C.1060106@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Build failure on NetBSD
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
X-List-Received-Date: Thu, 06 Jan 2011 19:14:31 -0000

On 01/06/2011 19:18, Grégoire Sutre wrote:
> On 01/06/2011 18:51, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
>> This means that HAVE_DEVICE_MAPPER is defined. It shouldn't be. Can you
>> post config.log?

On this system, there is a /lib/libdevmapper.so but no libdevmapper.h.
Afaics, configure does not check for libdevmapper.h.

Grégoire

