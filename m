Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OMU2d-0006Vv-Mq
	for mharc-grub-devel@gnu.org; Wed, 09 Jun 2010 18:46:35 -0400
Received: from [140.186.70.92] (port=56680 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OMU1c-0006Ma-4m
	for grub-devel@gnu.org; Wed, 09 Jun 2010 18:46:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <gregoire.sutre@gmail.com>) id 1OMU1Y-0008ES-Jh
	for grub-devel@gnu.org; Wed, 09 Jun 2010 18:45:29 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:64781)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <gregoire.sutre@gmail.com>) id 1OMU1Y-0008EJ-E1
	for grub-devel@gnu.org; Wed, 09 Jun 2010 18:45:28 -0400
Received: by wwb34 with SMTP id 34so1382542wwb.0
	for <grub-devel@gnu.org>; Wed, 09 Jun 2010 15:45:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=x2TJL9xHWN897vsGArY3OQxr3cD8h8M/EFbcEN6AZyI=;
	b=E9JIeL19jbztZER2xq8y6wLcV8W0ezqSwqr8uaJKKvMPICh8tl8QQUwCVirr3/VNUV
	QkACjklbObHt1lMc7851piY/Av4x9bxOsknraxboGNLflMgWsrOmEsOIZlIoxxdN6FmH
	nVDtjP17WZM57a1u2i1GmsJfMXbPuwbo8u9ek=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=QM/heR2FIRJ+OY58AB9SwA0THLawB+XmNBhW27KkVSCTLKw1Lcz3K+lbLFP3nDav66
	rh3y/I/hd9p4DZpiosNvHJZzdY/Rc4IUM4E8Tl/7QnWwbfoxT62iLIHURKjCvY7ZPMU4
	s4BmQMOn5+ETfcxaxQ+6Q/9h/tiI7J0otLjhU=
Received: by 10.227.141.137 with SMTP id m9mr3308481wbu.202.1276123527559;
	Wed, 09 Jun 2010 15:45:27 -0700 (PDT)
Received: from [192.168.1.50] (c2433-1-88-160-112-182.fbx.proxad.net
	[88.160.112.182])
	by mx.google.com with ESMTPS id b14sm4792943wbb.17.2010.06.09.15.45.26
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 09 Jun 2010 15:45:27 -0700 (PDT)
Message-ID: <4C10198B.8000200@gmail.com>
Date: Thu, 10 Jun 2010 00:45:31 +0200
From: =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4C0BE2C7.4020407@gmail.com> <4C0D5AAE.6070504@gmail.com>
In-Reply-To: <4C0D5AAE.6070504@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Which partitioning schemes should be supported by GRUB?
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
X-List-Received-Date: Wed, 09 Jun 2010 22:46:33 -0000

On 06/07/2010 10:46 PM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:

> There are two parts of this question:
> 1) Which partition schemes should GRUB be able to read modules and
> payloads from ? It's platform-indepedent

Agreed.

> and 2 conditions apply:
> - Usage. There are OS which are able to boot from such OS and such
> configuration isn't considered obscure by them.
> - Non-confusability. The risk of false positive of this partition config
> which would prevent normal function is small.
> If at least one condition is met it's worth considering. If both
> conditions are met it should be supported.

Ok.  Regarding confusability, I can see potential problems in the
interpretation of offsets (absolute or relative?), such as for nested
BSD labels (discussed in another thread).  Do you see other potential
causes for confusion?


> 2) Support for embedding.
> Embedding is a potentially dangerous operation so we have to be
> cautious. Using a dedicated embedding partition if it can be
> unambiguously identified as such is a sane solution.

Sure.  As discussed on irc, this would require in-depth changes to
grub-setup, and it's worth another thread...

Grégoire

