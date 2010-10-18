Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P7wzC-0002jk-US
	for mharc-grub-devel@gnu.org; Mon, 18 Oct 2010 17:11:15 -0400
Received: from [140.186.70.92] (port=49849 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P7wz9-0002hk-CD
	for grub-devel@gnu.org; Mon, 18 Oct 2010 17:11:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1P7wz8-0002aJ-DS
	for grub-devel@gnu.org; Mon, 18 Oct 2010 17:11:11 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:51312)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1P7wz8-0002Zq-8J
	for grub-devel@gnu.org; Mon, 18 Oct 2010 17:11:10 -0400
Received: by wwb24 with SMTP id 24so796906wwb.30
	for <grub-devel@gnu.org>; Mon, 18 Oct 2010 14:11:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=DXZMqw33xrBFcrFDo/hFNpSXo5UfK6wzPyzGQP1jWhQ=;
	b=up/o1OBfBtHnFgjOVsk7yBxakg0MKowOa0Ko6MZ8xPGMdeIEM49sJDrtEm9M+JWvpq
	s4LptJNfpFNV9KvWeYv7o5mkKrVJC4qo1p7NScsXVS25rwh0rMDnV8cSJXIWaT3rTIo7
	b6kygoRFcOQRTs8OpD5xHUQYh21XzZNv2D/MQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=mO4MQuG6aPnD3A4VJ3nIW9l2XqddK/83tdtPCb2Yu9C1Jp+kA7yr37CQcGQAQXyF7F
	PWB5i+fxlRLYzz7GUFVdEFO1o54+ILN8hkLEOO0LJdUPOV8m2qZbUqlcABoSvhffUjgy
	fIU83CNJCoTe9y3n4fyCKipj1XC+CcuyJu3/w=
Received: by 10.227.157.3 with SMTP id z3mr5138498wbw.173.1287436267991;
	Mon, 18 Oct 2010 14:11:07 -0700 (PDT)
Received: from [192.168.1.50] (c2433-1-88-160-112-182.fbx.proxad.net
	[88.160.112.182])
	by mx.google.com with ESMTPS id w8sm570459wei.21.2010.10.18.14.11.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 18 Oct 2010 14:11:07 -0700 (PDT)
Message-ID: <4CBCB7E8.7060405@gmail.com>
Date: Mon, 18 Oct 2010 23:11:04 +0200
From: =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.12) Gecko/20100913 Iceowl/1.0b1 Icedove/3.0.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4C9B8003.4090003@gmail.com> <4CB3460B.4010409@gmail.com>
	<4CB9B0E7.3090009@gmail.com>
In-Reply-To: <4CB9B0E7.3090009@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Portable mktemp invocation?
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
X-List-Received-Date: Mon, 18 Oct 2010 21:11:12 -0000

On 10/16/2010 04:04 PM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Go ahead for mainline

Thanks, it's committed.

Grégoire

