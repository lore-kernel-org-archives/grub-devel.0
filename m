Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7Dn9-0006sm-0N
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2011 17:28:03 -0400
Received: from [140.186.70.92] (port=39905 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7Dn7-0006pn-54
	for grub-devel@gnu.org; Tue, 05 Apr 2011 17:28:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nicolas.2p.debian@gmail.com>) id 1Q7Dn3-0003LZ-FF
	for grub-devel@gnu.org; Tue, 05 Apr 2011 17:27:58 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:47683)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nicolas.2p.debian@gmail.com>) id 1Q7Dn3-0003LT-9p
	for grub-devel@gnu.org; Tue, 05 Apr 2011 17:27:57 -0400
Received: by wwi18 with SMTP id 18so3156526wwi.0
	for <grub-devel@gnu.org>; Tue, 05 Apr 2011 14:27:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:content-type
	:content-transfer-encoding;
	bh=Ifb3dI+guiYE4VpCMuIUTSQDxCXeh2YhDyjSJ4gfuII=;
	b=biaAXFW/QXsvgUuoUtOE9d4VqpzC9gXqMv//9ShPANM3tDnXMDIKyP5RJ5eNc4TFHH
	zpAU2VITz94x6jHkFFykgPPGuTbYdkAEEVgEZT3dwvK66KAqycgtq2zBYRWVRBrPqwNb
	OmYmhJacwqJaX6ArqHwTSG/34Xr4j9fF6KQRc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	b=co7rYhthsn3JEix8y8MF1mcb7aQ/JttMukJ8tjYgQvaj+uKcQULkw/hCl0d+32H/PP
	KeZ8dpEQnzhutgS7Hr2RO6Ge9u9zKnCjIWDf2iisjMN3y5wEQuQldT05BenE9WhP03c2
	R/xIC7Ycp7u9rjP7lVPF8+ORfP+MQA/jb3Rf8=
Received: by 10.227.178.5 with SMTP id bk5mr157895wbb.173.1302038876425;
	Tue, 05 Apr 2011 14:27:56 -0700 (PDT)
Received: from [192.168.0.101] (eab95-4-88-175-177-37.fbx.proxad.net
	[88.175.177.37])
	by mx.google.com with ESMTPS id o6sm3821201wbo.37.2011.04.05.14.27.54
	(version=SSLv3 cipher=OTHER); Tue, 05 Apr 2011 14:27:55 -0700 (PDT)
Message-ID: <4D9B8959.4090504@gmail.com>
Date: Tue, 05 Apr 2011 23:27:53 +0200
From: =?ISO-8859-1?Q?Nicolas_de_Peslo=FCan?=
 <nicolas.2p.debian@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Icedove/3.0.11
MIME-Version: 1.0
To: Colin Watson <cjwatson@ubuntu.com>
References: <1302008107.14852.20.camel@alexander>
	<4D9B6A7D.4090306@gmail.com>	<1302031960.30533.7.camel@localhost>
	<4D9B7692.2020309@gmail.com> <20110405205306.GJ9163@riva.ucam.org>
In-Reply-To: <20110405205306.GJ9163@riva.ucam.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.41
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] add proper variable quoting to grub-mkconfig_lib (Debian
 bug #612417)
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
X-List-Received-Date: Tue, 05 Apr 2011 21:28:02 -0000

Le 05/04/2011 22:53, Colin Watson a écrit :

> On Unix-like systems, though, and particularly when it comes to shell,
> this often involves knowing about historical behaviour as well as
> current behaviour.

Thanks Colin, for clarifying this!!

Very appreciated.

	Nicolas.

