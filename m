Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NPT6n-000179-I6
	for mharc-grub-devel@gnu.org; Mon, 28 Dec 2009 22:50:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NPT6l-00016s-OE
	for grub-devel@gnu.org; Mon, 28 Dec 2009 22:50:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NPT6h-00016C-AR
	for grub-devel@gnu.org; Mon, 28 Dec 2009 22:50:55 -0500
Received: from [199.232.76.173] (port=40125 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NPT6h-000169-1u
	for grub-devel@gnu.org; Mon, 28 Dec 2009 22:50:51 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:45490)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NPT6g-0005YU-Sj
	for grub-devel@gnu.org; Mon, 28 Dec 2009 22:50:51 -0500
Received: by yxe29 with SMTP id 29so30761701yxe.14
	for <grub-devel@gnu.org>; Mon, 28 Dec 2009 19:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=Km41yCavDY0glCuGqpK4aufwffYyvhWtPBuAxPFzLIg=;
	b=PxpD0DTnQRQzhGuJtyuikCmjy1ewaTUpMiRAebja7DOhzlPLBlXx+Xg+HJBrMLtKls
	Un82mlkz2H2Rh9VRHbQJWPHIUIJHezjRqId2ocC0+krmdcKixWfh3Kx4ud9x9tP8vbw0
	IfiQGvcF2qikTdX3p87zewbwFcFydbbiMBnrM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=UHd1ARFhK6grJP4TyPQQJIbsMexEvHOAcJwytchOb1zsbALaP7JAaC6eXKhCFAsa/P
	wng8BvbPD4D8jX0Tb5oAafdPSfuqfPrcKFwd51lbefFFOsV5YvscP03XTzbVmnyzYReu
	aEEtAkhkX8b7ARb/hg3izRfx4XjZw7B1wAQUQ=
Received: by 10.150.237.9 with SMTP id k9mr23961012ybh.108.1262058649649;
	Mon, 28 Dec 2009 19:50:49 -0800 (PST)
Received: from ?192.168.0.75? (cpe-24-174-183-197.satx.res.rr.com
	[24.174.183.197])
	by mx.google.com with ESMTPS id 21sm4951283yxe.1.2009.12.28.19.50.48
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 28 Dec 2009 19:50:48 -0800 (PST)
Message-ID: <4B397C97.90107@gmail.com>
Date: Mon, 28 Dec 2009 21:50:47 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B1D3D7E.5000909@gmail.com>
	<20091207192128.GG6439@riva.ucam.org>	<20091209215253.GH7093@thorin>
	<4B20225C.40807@gmail.com>	<1260398055.2881.14.camel@fz.local>
	<4B203295.2020102@gmail.com>	<1260404737.2881.27.camel@fz.local>	<4B208FAA.6020709@gmail.com>
	<1260440124.2890.5.camel@fz.local>	<4B211FC5.3080404@gmail.com>
	<20091224211319.GE12122@thorin>
In-Reply-To: <20091224211319.GE12122@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: autogen.sh warnings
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
X-List-Received-Date: Tue, 29 Dec 2009 03:50:56 -0000

Robert Millan wrote:
> On Thu, Dec 10, 2009 at 10:20:21AM -0600, Bruce Dubbs wrote:
>> Felix Zielcke wrote:
>>> Am Donnerstag, den 10.12.2009, 00:05 -0600 schrieb Bruce Dubbs:
>>>> On the other hand, config.guess is used to get build_cpu and build_os 
>>>> and I don't see that being used at all right now by grub. 
>>> Well just after the part you quoted from me, I thought I made it clear
>>> that the output of config.guess is used as an argument for config.sub
>>> So you just need both. At least as long as autoconf doestn't get
>>> changed.
>> Exactly.  I originally said that config.guess was required by configure  
>> even though the output not used.  As you pointed out to me, config.sub  
>> output is used.
>>
>> This all goes back to the overall build process.  I've been thinking  
>> about it a lot, but I'm not ready to offer any suggestions yet.
> 
> What is exactly the problem?  

Using automake without Makefile.am is non-standard and not provided for 
within automake.  The only thing we use automake for is to copy 
config.{guess,sub} to the root of the root of the source.

Also, building as one large monolithic Makefile with includes built via 
scripts is probably not optimal from a comprehension point of view.

> Our use of config.{guess,sub} is pretty standard,
> at least as far as invoking the scripts is concerned.

Yes, as we discussed, they are used in configure.

   -- Bruce



