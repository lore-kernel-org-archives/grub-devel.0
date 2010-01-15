Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NVaGe-0001m4-8I
	for mharc-grub-devel@gnu.org; Thu, 14 Jan 2010 19:42:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NVaGc-0001lK-GA
	for grub-devel@gnu.org; Thu, 14 Jan 2010 19:42:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NVaGY-0001il-0j
	for grub-devel@gnu.org; Thu, 14 Jan 2010 19:42:22 -0500
Received: from [199.232.76.173] (port=44958 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NVaGX-0001ie-QS
	for grub-devel@gnu.org; Thu, 14 Jan 2010 19:42:17 -0500
Received: from mail-ew0-f209.google.com ([209.85.219.209]:40551)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gregoire.sutre@gmail.com>) id 1NVaGX-0006aD-C5
	for grub-devel@gnu.org; Thu, 14 Jan 2010 19:42:17 -0500
Received: by ewy1 with SMTP id 1so150704ewy.8
	for <grub-devel@gnu.org>; Thu, 14 Jan 2010 16:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=asxLNz2mIo8uutf7bLB7N9LoKf1GiMk+IbrS2xpSko0=;
	b=kqu8HD+AqaeqS5nkEFeWi7IG0VeZsaDr8gK7rVSnwr9PDV2+PBFxp0VeuMyewxlaRC
	WG3wYZ7eYytk7x8rMWIid5V3rlzbmRVHjNdOFALgVZCg/xPRxriYNEVa2ZHQoV4f4z32
	Kya0RGC0N1hWKYFZk/EeYzt3bBxcPuTSmCVAY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=RQ4NkSm/nFuF4PKme/tvtVuQzZcSe4vck++Nih/FG8XZuM/zy1qvacVEdD6nQPke1X
	mbnIls9lHJzpux0tgu+BseRDeZsW8RzxPvSo4y/nRly1OBkzFBtBZ1rl0Z1b19NuPdxv
	JewJlm9LVsB/VO+iQQTOW35ErrbGqKHf0ulLQ=
Received: by 10.213.103.130 with SMTP id k2mr1625388ebo.61.1263516132155;
	Thu, 14 Jan 2010 16:42:12 -0800 (PST)
Received: from ?192.168.1.50? (c2433-1-88-160-112-182.fbx.proxad.net
	[88.160.112.182])
	by mx.google.com with ESMTPS id 10sm1854538eyd.29.2010.01.14.16.42.11
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 14 Jan 2010 16:42:11 -0800 (PST)
Message-ID: <4B4FB9E3.9010004@gmail.com>
Date: Fri, 15 Jan 2010 01:42:11 +0100
From: =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090707)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B4F4C05.8070003@gmail.com>	<B8990809-FB7C-46AF-9398-059301C98EE8@sun.com>	<4B4FA7BD.2030403@labri.fr>
	<alpine.GSO.2.00.1001141541350.12423@oretfbsg.Jrfg.Fha.PBZ>
In-Reply-To: <alpine.GSO.2.00.1001141541350.12423@oretfbsg.Jrfg.Fha.PBZ>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [multiboot] command-line format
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
X-List-Received-Date: Fri, 15 Jan 2010 00:42:22 -0000

Seth Goldberg wrote:

>  Linux doesn't use multiboot -- it has its own convention for passing 
> information between the boot loader and the kernel.

Ok.  I was refering to Robert's email mentioning wraplinux:

http://lists.gnu.org/archive/html/grub-devel/2010-01/msg00046.html

I glanced over the code, and it looks like they only add a multiboot 
header.  I did not see any code to access the multiboot information 
structure (which contains the multiboot command line).

Grégoire


