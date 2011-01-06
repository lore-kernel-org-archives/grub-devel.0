Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PauQ9-0004LA-E0
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 13:18:45 -0500
Received: from [140.186.70.92] (port=42519 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PauQ6-0004JL-8C
	for grub-devel@gnu.org; Thu, 06 Jan 2011 13:18:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1PauQ4-0001ul-W9
	for grub-devel@gnu.org; Thu, 06 Jan 2011 13:18:42 -0500
Received: from mail-ew0-f41.google.com ([209.85.215.41]:32943)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1PauQ4-0001uf-Qf
	for grub-devel@gnu.org; Thu, 06 Jan 2011 13:18:40 -0500
Received: by ewy27 with SMTP id 27so8217898ewy.0
	for <grub-devel@gnu.org>; Thu, 06 Jan 2011 10:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=X3LdCAg08fL34HDriLO6Zr1sQK0eTj4gZWC0mJclfUw=;
	b=xYv+QnjsVGQnjE8O18D1Ex5jXL5LojTYg5ELfLcyQA+QpN4++lSZoImShryp5Jl2Z9
	QuiJJLpjMDbT5utlTTsC9CLOUY6WyqctE8pkCgRlQbA0y+7EJJ1Pmr5xwcyRJ4owWNnI
	94+S+1q+fJJ/+DBj3Lr82/JwxEh0Vm7k3baGw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=Uw3HOEkNq2DCxsi+bBwaJA280ggy9f9CZEAfEtDaRTPOYtntRAWFiUB5RqBeubaQcg
	67eewCWWyL2BT4tcFcOAetHGfO8/y2MqhKDZmV387BZq0y++MhfZ5eIouro0pRtiDZyk
	qbNux71nwVIS4EVfx2IXh0MEKFZGGQjA+jeNQ=
Received: by 10.216.7.205 with SMTP id 55mr717625wep.96.1294337919776;
	Thu, 06 Jan 2011 10:18:39 -0800 (PST)
Received: from [147.210.128.210] (laptop-147-210-128-210.labri.fr
	[147.210.128.210])
	by mx.google.com with ESMTPS id r38sm11943814weq.23.2011.01.06.10.18.38
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 06 Jan 2011 10:18:39 -0800 (PST)
Message-ID: <4D26077C.1060106@gmail.com>
Date: Thu, 06 Jan 2011 19:18:36 +0100
From: =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; NetBSD i386; en-US;
	rv:1.9.2.11) Gecko/20101130 Lightning/1.0b3pre Lanikai/3.1.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4D25FEC8.7020500@gmail.com> <4D260132.4050607@gmail.com>
In-Reply-To: <4D260132.4050607@gmail.com>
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
X-List-Received-Date: Thu, 06 Jan 2011 18:18:43 -0000

On 01/06/2011 18:51, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> This means that HAVE_DEVICE_MAPPER is defined. It shouldn't be. Can you
> post config.log?

(Too big for the list.)

http://pastebin.com/YnFzxHKP

Grégoire

